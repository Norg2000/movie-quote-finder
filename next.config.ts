import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // These two flags are the Next.js 16 defaults from create-next-app.
  // Cache Components prerenders a static shell; Partial Prefetching speeds up navigation.
  cacheComponents: true,
  partialPrefetching: true,
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
