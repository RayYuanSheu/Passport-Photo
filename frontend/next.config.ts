import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "standalone",
  experimental: {
    // Photo processing (background removal) can take well over Next's
    // default 30s rewrite proxy timeout. Allow long-running API calls.
    proxyTimeout: 300_000,
  },
  async rewrites() {
    const apiUrl =
      process.env.API_URL || process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000";
    return [
      {
        source: "/api/:path*",
        destination: `${apiUrl}/api/:path*`,
      },
    ];
  },
};

export default nextConfig;
