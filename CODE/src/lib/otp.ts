// Patient OTP helpers (M-141 patient lane, M-52).
// Rules: the plain code is generated server-side, delivered only through
// the message channel, and NEVER returned in any API response. Only its
// hash is stored (patient_otps.code_hash). Verification is timing-safe
// and attempt-capped by the caller.
import { createHmac, randomInt, timingSafeEqual } from "node:crypto";

export const OTP_LENGTH = 6;
export const OTP_TTL_MS = 5 * 60 * 1000;
export const OTP_MAX_ATTEMPTS = 5;

export function generateOtp(): string {
  return String(randomInt(0, 10 ** OTP_LENGTH)).padStart(OTP_LENGTH, "0");
}

/**
 * HMAC-SHA256 keyed by a SERVER secret (env, never stored in the DB).
 * A plain hash of a 6-digit code would be brute-forceable if the table
 * leaked; the secret key makes the stored hash useless without it.
 * The endpoint must also enforce OTP_TTL_MS and OTP_MAX_ATTEMPTS.
 */
export function hashOtp(code: string, serverSecret: string): string {
  return createHmac("sha256", serverSecret).update(code).digest("hex");
}

export function verifyOtp(code: string, storedHash: string, serverSecret: string): boolean {
  const candidate = Buffer.from(hashOtp(code, serverSecret), "hex");
  const stored = Buffer.from(storedHash, "hex");
  if (candidate.length !== stored.length) return false;
  return timingSafeEqual(candidate, stored);
}

/** The only shape an OTP-request endpoint may return. No code, ever (M-52). */
export function otpRequestResponse(): { ok: true; message: string } {
  return { ok: true, message: "A verification code has been sent." };
}
