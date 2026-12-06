import type { Metadata } from "next";
import type { ReactNode } from "react";

export const metadata: Metadata = {
  title: "Dentuno — Clinic OS for Dental Clinics",
  description:
    "WhatsApp-first clinic OS with flat pricing. Booking, reminders, records and billing in one place.",
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body
        style={{
          margin: 0,
          background: "#FAFAFA",
          color: "#111111",
          fontFamily:
            "Inter, 'Noto Sans Devanagari', system-ui, -apple-system, 'Segoe UI', sans-serif",
        }}
      >
        {children}
      </body>
    </html>
  );
}
