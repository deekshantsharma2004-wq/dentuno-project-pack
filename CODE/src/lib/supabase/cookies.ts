import type { CookieOptions } from "@supabase/ssr";

/**
 * Forced on every auth cookie the server client writes (M-141 decision).
 * Session cookies are httpOnly: JavaScript never reads a token.
 * There is no browser auth client in Dentuno — sign-in/out run in
 * Server Actions / Route Handlers only.
 */
export const AUTH_COOKIE_OPTIONS: CookieOptions = {
  httpOnly: true,
  secure: process.env.NODE_ENV === "production",
  sameSite: "lax",
  path: "/",
};
