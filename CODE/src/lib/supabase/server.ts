import "server-only";

import { createServerClient } from "@supabase/ssr";
import { cookies } from "next/headers";

import { AUTH_COOKIE_OPTIONS } from "./cookies";

function requireEnv(name: string): string {
  const value = process.env[name];
  if (!value) {
    throw new Error(`Missing required environment variable: ${name}`);
  }
  return value;
}

/**
 * Per-request Supabase server client (cookie session via @supabase/ssr).
 * Never share one client across requests. Authorization comes from
 * getClaims() + Postgres RLS — never from getSession() on the server.
 */
export async function createClient() {
  const cookieStore = await cookies();
  return createServerClient(
    requireEnv("NEXT_PUBLIC_SUPABASE_URL"),
    requireEnv("NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY"),
    {
      cookies: {
        getAll() {
          return cookieStore.getAll();
        },
        setAll(cookiesToSet) {
          try {
            for (const { name, value, options } of cookiesToSet) {
              cookieStore.set(name, value, { ...options, ...AUTH_COOKIE_OPTIONS });
            }
          } catch (error) {
            // Server Components cannot set cookies. Session refresh happens in
            // proxy.ts and Server Actions, so that specific failure is expected.
            // Any other failure (Guardian F5) is logged, never swallowed: a
            // silently dropped session cookie looks like a random logout.
            const message = error instanceof Error ? error.message : String(error);
            if (!message.includes("Cookies can only be modified")) {
              console.error("session cookie write failed", message);
            }
          }
        },
      },
    },
  );
}
