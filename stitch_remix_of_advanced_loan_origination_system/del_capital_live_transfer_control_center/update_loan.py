import re

file_path = r"c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_live_transfer_control_center\Loan.html"

try:
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. Replace tailwind config
    new_config = """<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "on-primary": "#ffffff",
                        "primary": "#ba0013",
                        "secondary-fixed-dim": "#c0c6db",
                        "on-secondary-fixed": "#141b2b",
                        "on-primary-fixed": "#410002",
                        "inverse-on-surface": "#ebf1ff",
                        "surface-variant": "#dce2f3",
                        "surface-container-lowest": "#ffffff",
                        "primary-fixed": "#ffdad6",
                        "primary-container": "#e31e24",
                        "error": "#C4442B",
                        "inverse-primary": "#ffb4ab",
                        "error-container": "#ffdad6",
                        "surface-tint": "#c00014",
                        "on-surface-variant": "#5d3f3c",
                        "secondary-fixed": "#dce2f7",
                        "tertiary-fixed": "#85f8c4",
                        "surface-container": "#E5DED6",
                        "secondary-container": "#DCE3EE",
                        "surface-dim": "#d3daea",
                        "secondary": "#3D4A5C",
                        "outline": "#A69B8D",
                        "on-surface": "#151c27",
                        "on-tertiary-fixed-variant": "#005137",
                        "surface-container-highest": "#dce2f3",
                        "on-secondary-container": "#5c6274",
                        "surface": "#F7F5F0",
                        "on-secondary-fixed-variant": "#2C3A52",
                        "tertiary": "#006848",
                        "on-secondary": "#ffffff",
                        "surface-container-high": "#e2e8f8",
                        "on-error": "#ffffff",
                        "on-background": "#151c27",
                        "on-primary-fixed-variant": "#93000d",
                        "surface-container-low": "#EEE9E3",
                        "inverse-surface": "#2a313d",
                        "on-tertiary": "#ffffff",
                        "background": "#F7F5F0",
                        "on-error-container": "#93000a",
                        "on-tertiary-container": "#eefff3",
                        "on-primary-container": "#fffafa",
                        "on-tertiary-fixed": "#002114",
                        "tertiary-fixed-dim": "#68dba9",
                        "primary-fixed-dim": "#ffb4ab",
                        "surface-bright": "#F7F5F0",
                        "outline-variant": "#E5DFD3",
                        "tertiary-container": "#00845c",
                        "achievement-gold": "#C9A227",
                        "achievement-gold-container": "#F5EBC7",
                        "premium-navy": "#1B2A4A"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "stack-md": "1rem",
                        "margin-mobile": "1rem",
                        "stack-sm": "0.5rem",
                        "gutter": "1.5rem",
                        "container-max": "1440px",
                        "stack-lg": "2rem"
                    },
                    "fontFamily": {
                        "headline-xl": ["Hanken Grotesk"],
                        "headline-lg": ["Hanken Grotesk"],
                        "body-lg": ["Inter"],
                        "label-md": ["Inter"],
                        "body-md": ["Inter"],
                        "data-mono": ["Inter"],
                        "headline-md": ["Hanken Grotesk"]
                    },
                    "fontSize": {
                        "headline-xl": ["32px", { "lineHeight": "40px", "letterSpacing": "-0.02em", "fontWeight": "700" }],
                        "headline-lg": ["24px", { "lineHeight": "32px", "letterSpacing": "-0.01em", "fontWeight": "600" }],
                        "body-lg": ["16px", { "lineHeight": "24px", "fontWeight": "400" }],
                        "label-md": ["12px", { "lineHeight": "16px", "fontWeight": "500" }],
                        "body-md": ["14px", { "lineHeight": "20px", "fontWeight": "400" }],
                        "data-mono": ["14px", { "lineHeight": "20px", "letterSpacing": "0.02em", "fontWeight": "600" }],
                        "headline-md": ["20px", { "lineHeight": "28px", "fontWeight": "600" }]
                    }
                }
            }
        }
    </script>"""

    # Replace the existing config block
    content = re.sub(r'<script id="tailwind-config">.*?</script>', new_config, content, flags=re.DOTALL)

    # Replace classes
    content = re.sub(r'\bbg-white\b', 'bg-surface-container-lowest', content)
    content = re.sub(r'\bborder-white\b', 'border-surface-container-lowest', content)
    content = re.sub(r'\btext-white\b', 'text-on-primary', content)
    
    # Specific targeted replaces to catch edge cases
    content = content.replace("text-blue-800", "text-primary")

    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)

    print("Success")
except Exception as e:
    print(f"Error: {e}")
