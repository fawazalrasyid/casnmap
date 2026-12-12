import path from "node:path";
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  reactStrictMode: true,
  outputFileTracingRoot: path.join(__dirname),
  serverExternalPackages: ["node:sqlite"],
  // Sertakan file SQLite hasil build ke dalam serverless function (Vercel)
  outputFileTracingIncludes: { "/**": ["./data/casnmap.db"] },
};

export default nextConfig;
