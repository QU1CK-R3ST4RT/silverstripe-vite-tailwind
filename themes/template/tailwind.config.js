/** @type {import('tailwindcss').Config} */
module.exports = {
    darkMode: 'class',
    content: [
        "./templates/Page.ss",
        "./templates/**/*.ss",
        "./templates/blocks/*.ss",
        "./templates/includes/*.ss",
        "./templates/layout/*.ss",
    ],
    screens: {
        'xs': '400px',
        'sm': '576px',
        'md': '768px',
        'lg': '992px',
        'xl': '1200px',
    },
    theme: {
        extend: {
            colors: {
                primary: {}
            },

            shadows: {
                default: '0 2px 4px 0 rgba(0, 0, 0, 0.10)',
                'md': '0 4px 8px 0 rgba(0, 0, 0, 0.12), 0 2px 4px 0 rgba(0, 0, 0, 0.08)',
                'lg': '0 15px 30px 0 rgba(0, 0, 0, 0.11), 0 5px 15px 0 rgba(0, 0, 0, 0.08)',
                'inner': 'inset 0 2px 4px 0 rgba(0, 0, 0, 0.06)',
                'outline': '0 0 0 3px rgba(52, 144, 220, 0.5)',
                'none': 'none',
            },
        },
    },
}
