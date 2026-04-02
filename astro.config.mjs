import { defineConfig } from 'astro/config';
import tailwind from '@astrojs/tailwind';

export default defineConfig({
  integrations: [tailwind()],
  output: 'static',
  site: 'https://sales.tembo.io',
  trailingSlash: 'always',
  build: {
    format: 'directory',
  },
  vite: {
    json: {
      stringify: false,
    },
  },
});
