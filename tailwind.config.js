/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        'income': '#10b981',
        'expense': '#f43f5e',
        'accent-primary': '#6366f1',
        'accent-secondary': '#8b5cf6',
      },
      backgroundImage: {
        'glass-gradient': 'linear-gradient(rgba(255, 255, 255, 0.05), rgba(255, 255, 255, 0))',
      },
      backdropBlur: {
        xs: '2px',
      }
    },
  },
  plugins: [],
}
