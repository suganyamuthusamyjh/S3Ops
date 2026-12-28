import { defineConfig } from 'vite';

const apiProxy = { '/api': 'http://127.0.0.1:3001' };

export default defineConfig({
  esbuild: {
    jsx: 'automatic',
  },
  server: { proxy: apiProxy },
  preview: { proxy: apiProxy },
});
