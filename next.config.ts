import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  devIndicators: false,
  images: {
    unoptimized: true,
  },
  allowedDevOrigins: [
    '192.168.100.10',
    '192.168.100.10:3000',
    '10.84.1.119',
    '10.84.1.119:3000',
    'localhost:3000',
    '127.0.0.1:3000',
    '103.140.22.112',
    '103.140.22.112:8088',
    'kkn-internasional.103.140.22.112.nip.io',
    'kkn.103.140.22.112.nip.io',
    '*.nip.io',
  ],
  async rewrites() {
    return {
      beforeFiles: [
        {
          source: '/uploads/:path*',
          destination: '/api/uploads/:path*',
        },
      ],
    };
  },
};

export default nextConfig;
