/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: "#005681",
          container: "#0b6fa4",
          fixed: "#cbe6ff",
        },
        secondary: {
          DEFAULT: "#006c46",
          container: "#2e9a6a",
        },
        error: {
          DEFAULT: "#d64545",
          container: "#ffdad6",
        },
        surface: {
          DEFAULT: "#fcf9f8",
          container: "#f0eded",
          low: "#f6f3f2",
          lowest: "#ffffff",
        },
        "clinical-blue": "#0B6FA4",
        "clinical-green": "#2E9A6A",
        "clinical-red": "#D64545",
        "clinical-border": "#E6EEF6",
        "clinical-bg": "#F7FAFC"
      },
      fontFamily: {
        sans: ['Inter', 'sans-serif'],
        merriweather: ['Merriweather', 'serif'],
      }
    },
  },
  plugins: [],
}
