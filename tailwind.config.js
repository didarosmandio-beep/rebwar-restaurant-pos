/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './app/**/*.{js,jsx,ts,tsx}',
    './components/**/*.{js,jsx,ts,tsx}',
    './lib/**/*.{js,jsx,ts,tsx}',
    './public/legacy-js/**/*.js'
  ],
  theme: {
    extend: {
      colors: {
        maroon: {
          50: '#fdf2ed',
          100: '#f9e1d6',
          200: '#f1c2ae',
          600: '#c85a32',
          700: '#a84623',
          800: '#86361b',
          900: '#5e2412'
        },
        charcoal: '#2c1e18',
        cream: '#faf6f2',
        oak: {
          50: '#f4ece4',
          100: '#eae0d5',
          200: '#d6c7b8'
        },
        gold: {
          100: '#f8edd8',
          400: '#e2ba74',
          500: '#d4a359',
          600: '#b8863b',
          700: '#8f6425'
        },
        sage: {
          50: '#f1f6f1',
          100: '#dceadd',
          200: '#bcd5bf',
          400: '#658e63',
          600: '#4d7c0f',
          700: '#2f5233',
          800: '#223e25'
        },
        brick: {
          100: '#fee2e2',
          200: '#fecaca',
          700: '#991b1b'
        }
      },
      fontFamily: {
        sans: ['Inter', 'Noto Sans Arabic', 'sans-serif']
      }
    }
  },
  plugins: []
};
