import "server-only";

/**
 * CSRF guard for custom Route Handlers (M-70).
 *
 * Cookie sessions make CSRF a real risk, so every state-changing custom
 * handler checks the Origin (or Referer fallback) against the request host.
 * SameSite=Lax cookies are the first layer; this check is the second.
 * Server Actions keep their framework protection; custom handlers use this.
 * JSON bodies sent as text/plain (simple-request CSRF) are still refused
 * here because the check runs before any body parsing.
 */
export function isSameOrigin(request: Request): boolean {
  const host = request.headers.get("host");
  if (!host) return false;

  const origin = request.headers.get("origin");
  if (origin) {
    try {
      return new URL(origin).host === host;
    } catch {
      return false;
    }
  }

  const referer = request.headers.get("referer");
  if (referer) {
    try {
      return new URL(referer).host === host;
    } catch {
      return false;
    }
  }

  // No Origin and no Referer on a state-changing request = refuse (fail-closed).
  return false;
}

export function csrfRefusal(): Response {
  return new Response(JSON.stringify({ error: "Request refused." }), {
    status: 403,
    headers: { "content-type": "application/json" },
  });
}
