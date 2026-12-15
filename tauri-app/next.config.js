/** @type {import('next').NextConfig} */
const nextConfig = {
    output: 'export',
    webpack: (config, { isServer }) => {
        if (!isServer) {
          config.resolve.fallback.fs = false;
          config.resolve.fallback.child_process = false;
          config.resolve.fallback.request = false;
          config.resolve.fallback.net = false;
          config.resolve.fallback.worker_threads = false;
          config.resolve.fallback.tls = false;
        }
        return config;
      },
}

module.exports = nextConfig
