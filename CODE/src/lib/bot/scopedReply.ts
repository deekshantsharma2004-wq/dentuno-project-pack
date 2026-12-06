// Scoped clinic bot (M-126): rule-based intents ONLY — timings, address,
// booking link, human handoff. Never diagnosis, drug names/doses, prices,
// result promises or banned words. General-purpose AI chat on WhatsApp is
// banned for +91 numbers (Meta rule, 15 Jan 2026) and is a NEVER item.

export const BANNED_WORDS = [
  "free",
  "painless",
  "best",
  "100%",
  "guaranteed",
  "discount",
  "sasta",
] as const;

export type BotIntent = "timings" | "address" | "booking" | "handoff";

export interface ClinicBotFacts {
  clinicName: string;
  timingsText: string; // clinic-supplied, e.g. "Mon–Sat, 10 AM – 8 PM"
  addressText: string; // clinic-supplied
  bookingUrl: string; // clinic booking link
  phoneText: string; // clinic phone for human handoff
}

const NEVER_PATTERNS: RegExp[] = [
  /diagnos|what is wrong|disease|bimari/i,
  /medicine|tablet|dose|mg\b|dawai|antibiotic/i,
  /price|cost|charge|kitna|fees|rate/i,
  /pain|dard|swelling|sujan|bleeding|khoon/i, // symptoms -> human, never advice
];

export function classifyIntent(text: string): BotIntent {
  const t = text.toLowerCase();
  if (NEVER_PATTERNS.some((re) => re.test(t))) return "handoff";
  if (/time|timing|open|close|kab|hours/.test(t)) return "timings";
  if (/address|location|where|kahan|map|directions/.test(t)) return "address";
  if (/book|appointment|slot|visit/.test(t)) return "booking";
  return "handoff";
}

export function scopedReply(text: string, facts: ClinicBotFacts): string {
  const intent = classifyIntent(text);
  let reply: string;
  switch (intent) {
    case "timings":
      reply = `${facts.clinicName} timings: ${facts.timingsText}. To book a visit: ${facts.bookingUrl}`;
      break;
    case "address":
      reply = `${facts.clinicName} address: ${facts.addressText}. For help, call ${facts.phoneText}.`;
      break;
    case "booking":
      reply = `You can book your visit here: ${facts.bookingUrl}. The clinic will confirm your appointment.`;
      break;
    case "handoff":
      reply = `For this, please speak with the clinic directly: ${facts.phoneText}. You can also book a visit here: ${facts.bookingUrl}`;
      break;
  }
  // Fail-closed: clinic-supplied facts must never smuggle a banned word
  // (price claims, guarantees) into a bot reply.
  if (containsBannedWord(reply)) {
    return `For this, please speak with the clinic directly: ${facts.phoneText}.`;
  }
  return reply;
}

export function containsBannedWord(text: string): boolean {
  const t = text.toLowerCase();
  return BANNED_WORDS.some((w) => t.includes(w));
}
