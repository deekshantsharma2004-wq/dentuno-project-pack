export default async function LoginPage({
  searchParams,
}: {
  searchParams: Promise<{ error?: string }>;
}) {
  const { error } = await searchParams;
  return (
    <main style={{ maxWidth: 480, margin: "0 auto", padding: "64px 20px" }}>
      <p style={{ color: "#0B6E79", fontWeight: 700, letterSpacing: "0.02em" }}>DENTUNO</p>
      <h1 style={{ fontSize: 26, lineHeight: 1.25, margin: "12px 0" }}>Sign in</h1>
      {error ? (
        <p
          role="alert"
          style={{
            background: "#FFF4F4",
            border: "1px solid #E8C4C4",
            borderRadius: 8,
            padding: "12px 14px",
            fontSize: 15,
            lineHeight: 1.5,
            color: "#6B1A1A",
          }}
        >
          {error}
        </p>
      ) : null}
      <p style={{ fontSize: 15, lineHeight: 1.6, color: "#555555" }}>
        Clinic sign-in opens with the clinic screens build. If you reached this
        page from a sign-in link, please use the link again or contact your
        clinic administrator.
      </p>
    </main>
  );
}
