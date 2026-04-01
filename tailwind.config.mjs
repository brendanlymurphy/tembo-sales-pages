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
        accent: {
          DEFAULT: '#00d9e0',
          light: '#00d9e0',
          dark: '#008a8f',
        },
        teal: {
          brand: '#00d9e0',
        },
      },
    },
  },
  plugins: [],
}
