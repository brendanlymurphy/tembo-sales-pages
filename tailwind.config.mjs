/** @type {import('tailwindcss').Config} */
export default {
  content: ['./src/**/*.{astro,html,js,jsx,md,mdx,svelte,ts,tsx,vue}'],
  theme: {
    extend: {
      colors: {
        tembo: {
          bg: '#141414',
          surface: '#212121',
        },
      },
    },
  },
  plugins: [],
}
