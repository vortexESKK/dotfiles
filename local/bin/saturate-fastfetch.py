import json
import colorsys
import re
import subprocess
from pathlib import Path

home = Path.home()
source = home / ".cache/matugen/fastfetch.jsonc"
target = home / ".config/fastfetch/config.jsonc"
palette = home / ".cache/wal/colors-kitty.conf"

data = json.loads(source.read_text())
logo = data.get("logo", {}).get("color", {})

def saturate(value):
    if not isinstance(value, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", value):
        raise ValueError(f"Cor Matugen inválida: {value!r}")
    rgb = [int(value[i:i+2], 16) / 255 for i in (1, 3, 5)]
    h, s, v = colorsys.rgb_to_hsv(*rgb)
    s = min(0.85, s * 1.5)
    rgb = colorsys.hsv_to_rgb(h, s, v)
    return "#{:02x}{:02x}{:02x}".format(*(round(c * 255) for c in rgb))

c1 = saturate(logo["1"])
c2 = saturate(logo["2"])

text = palette.read_text()
for index, color in ((16, c1), (17, c2)):
    text = re.sub(rf"(?m)^color{index}\\s+.*$", "", text)
    text = text.rstrip() + f"\ncolor{index} {color}\n"

palette.write_text(text)

logo["1"] = "@16"
logo["2"] = "@17"
target.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")

subprocess.run(["pkill", "-SIGUSR1", "-x", "kitty"], check=False)
print(f"Logo atualizada: {c1} / {c2}")
