import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "SST basePath repro",
  description: "Minimal reproduction for sst.aws.Nextjs basePath asset routing.",
  icons: {
    icon: "/favicon.svg",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
