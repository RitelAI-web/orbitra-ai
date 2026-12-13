/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        orbitra: {
          ink: "#080D18",
          navy: "#172B4D",
          blue: "#4F83FF",
          violet: "#A78BFA",
          cyan: "#22D3EE"
        }
      },
      fontFamily: {
        display: ["Space Grotesk", "sans-serif"],
        sans: ["Inter", "Space Grotesk", "sans-serif"]
      }
    }
  },
  plugins: []
};
