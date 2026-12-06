import { describe, expect, it } from "vitest";
import {
  generateOtp,
  hashOtp,
  verifyOtp,
  otpRequestResponse,
  OTP_LENGTH,
} from "../src/lib/otp";
import {
  classifyIntent,
  scopedReply,
  containsBannedWord,
  type ClinicBotFacts,
} from "../src/lib/bot/scopedReply";

const facts: ClinicBotFacts = {
  clinicName: "Test Clinic",
  timingsText: "Mon–Sat, 10 AM – 8 PM",
  addressText: "1 Test Street",
  bookingUrl: "https://example.invalid/book",
  phoneText: "9000000000",
};

describe("patient OTP (M-52)", () => {
  it("generates a 6-digit numeric code", () => {
    for (let i = 0; i < 50; i++) {
      expect(generateOtp()).toMatch(new RegExp(`^\\d{${OTP_LENGTH}}$`));
    }
  });

  it("hashes are HMAC-keyed by the server secret and verify timing-safely", () => {
    const code = "123456";
    const hash = hashOtp(code, "server-secret-a");
    expect(hash).not.toContain(code);
    expect(hashOtp(code, "server-secret-b")).not.toBe(hash);
    expect(verifyOtp(code, hash, "server-secret-a")).toBe(true);
    expect(verifyOtp("000000", hash, "server-secret-a")).toBe(false);
    expect(verifyOtp(code, hash, "server-secret-b")).toBe(false);
  });

  it("M-52 response scan: the OTP-request response never contains a code", () => {
    const code = generateOtp();
    const serialized = JSON.stringify(otpRequestResponse());
    expect(serialized).not.toContain(code);
    expect(serialized).not.toMatch(/\b\d{6}\b/);
    expect(Object.keys(otpRequestResponse()).sort()).toEqual(["message", "ok"]);
  });
});

describe("scoped bot (M-126)", () => {
  it("answers only the four scoped intents", () => {
    expect(classifyIntent("what are your timings")).toBe("timings");
    expect(classifyIntent("clinic kahan hai")).toBe("address");
    expect(classifyIntent("I want to book an appointment")).toBe("booking");
    expect(classifyIntent("hello")).toBe("handoff");
  });

  it("NEVER topics always hand off to a human", () => {
    for (const q of [
      "which medicine should I take",
      "what is the price of cleaning",
      "I have pain in my tooth",
      "can you diagnose this",
      "dawai kitni mg lu",
    ]) {
      expect(classifyIntent(q), q).toBe("handoff");
    }
  });

  it("fails closed when clinic-supplied facts contain a banned word", () => {
    const dirty: ClinicBotFacts = {
      ...facts,
      timingsText: "Open daily, guaranteed results",
    };
    const reply = scopedReply("what are your timings", dirty);
    expect(containsBannedWord(reply)).toBe(false);
    expect(reply).toContain("speak with the clinic directly");
  });

  it("replies never contain banned words or medical advice", () => {
    for (const q of ["timings", "address", "book", "medicine price pain"]) {
      const reply = scopedReply(q, facts);
      expect(containsBannedWord(reply), reply).toBe(false);
      expect(reply.toLowerCase()).not.toMatch(/diagnos|mg\b|tablet|antibiotic/);
    }
  });
});
