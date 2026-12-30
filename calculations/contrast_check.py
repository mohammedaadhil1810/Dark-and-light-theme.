"""WCAG contrast ratio check for the colours in app_colors.dart.
Target: 4.5:1 for normal text, 3:1 for large text and button borders/icons."""

def lum(hex_colour):
    h = hex_colour.lstrip("#")
    r, g, b = (int(h[i:i+2], 16) / 255 for i in (0, 2, 4))
    def ch(c):
        return c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4
    return 0.2126 * ch(r) + 0.7152 * ch(g) + 0.0722 * ch(b)

def ratio(a, b):
    la, lb = sorted([lum(a), lum(b)], reverse=True)
    return (la + 0.05) / (lb + 0.05)

pairs = [
    ("Light: body text on background", "1B1B1F", "FFFFFF", 4.5),
    ("Light: muted text on background", "5F6368", "FFFFFF", 4.5),
    ("Light: body text on surface", "1B1B1F", "F4F7F6", 4.5),
    ("Light: button label on primary", "FFFFFF", "00695C", 4.5),
    ("Dark: body text on background", "E6E9E8", "121414", 4.5),
    ("Dark: muted text on background", "A8B0AE", "121414", 4.5),
    ("Dark: body text on surface", "E6E9E8", "1E2221", 4.5),
    ("Dark: button label on primary", "003733", "4DB6AC", 4.5),
]

print(f"{'Pair':40} {'Ratio':>7}  Result")
for name, fg, bg, target in pairs:
    r = ratio(fg, bg)
    status = "PASS" if r >= target else "FAIL"
    print(f"{name:40} {r:7.2f}  {status} (needs {target}:1)")
