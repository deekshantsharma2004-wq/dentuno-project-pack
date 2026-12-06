import "server-only";

import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";

import { AUTH_COOKIE_OPTIONS } from "./cookies";

/**
 * Refreshes the Supabase session once per request and forwards updated
 * cookies on both the request and the response. This is the single
 * refresher — Server Components never refresh (they cannot set cookies),
 * and two refreshers would race into refresh-token reuse revocation.
 *
 * getClaims() verifies the JWT signature. Redirects here are UX only;
 * Postgres RLS is the authorization lock.
 */
function requireEnv(name: string): string {
  const value = process.env[name];
  if (!value) {
    // Fail loud (Guardian F6): a missing env must never become a silent
    // per-request auth failure.
    throw new Error(`Missing required environment variable: ${name}`);
  }
  return value;
}

export async function updateSession(request: NextRequest): Promise<NextResponse> {
  let response = NextResponse.next({ request });

  const supabase = createServerClient(
    requireEnv("NEXT_PUBLIC_SUPABASE_URL"),
    requireEnv("NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY"),
    {
      cookies: {
        getAll() {
          return request.cookies.getAll();
        },
        setAll(cookiesToSet) {
          for (const { name, value } of cookiesToSet) {
            request.cookies.set(name, value);
          }
          response = NextResponse.next({ request });
          for (const { name, value, options } of cookiesToSet) {
            response.cookies.set(name, value, { ...options, ...AUTH_COOKIE_OPTIONS });
          }
        },
      },
    },
  );

  // Verifies the signature and refreshes when expired. Do not replace with
  // getSession(): cookie contents are attacker-controlled input.
  await supabase.auth.getClaims();

  return response;
}
