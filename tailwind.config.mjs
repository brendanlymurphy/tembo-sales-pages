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
          DEFAULT: '#0083f5',
          light: '#299bff',
          dark: '#005cad',
        },
        teal: {
          brand: '#00d9e0',
        },
      },
    },
  },
  plugins: [],
}
