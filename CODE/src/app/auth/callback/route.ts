import { NextResponse, type NextRequest } from "next/server";

import { createClient } from "@/lib/supabase/server";

/**
 * PKCE callback. The code verifier lives in a cookie written when the flow
 * started, so the exchange must run through the cookie-aware server client
 * in the same browser. A plain supabase-js client here always fails with
 * "code verifier empty" — that bug is designed out by using createClient().
 *
 * The `next` parameter is validated to a local path (open-redirect guard).
 */
export async function GET(request: NextRequest) {
  const { searchParams, origin } = new URL(request.url);
  const code = searchParams.get("code");
  const nextParam = searchParams.get("next") ?? "/";
  // Local path only (Guardian F8): reject protocol-relative, backslash and
  // control-character tricks that browsers may normalize into open redirects.
  const next =
    nextParam.startsWith("/") &&
    !nextParam.startsWith("//") &&
    !nextParam.includes("\\") &&
    !/[\u0000-\u001f\u007f]/.test(nextParam)
      ? nextParam
      : "/";

  if (code) {
    const supabase = await createClient();
    const { error } = await supabase.auth.exchangeCodeForSession(code);
    if (!error) {
      return NextResponse.redirect(`${origin}${next}`);
    }
  }

  return NextResponse.redirect(`${origin}/login?error=Sign-in%20did%20not%20complete.%20Please%20try%20again.`);
}
