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

def saturate(value):
    if not isinstance(value, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", value):
        raise ValueError(f"Cor Matugen inválida: {value!r}")

    rgb = [int(value[i:i+2], 16) / 255 for i in (1, 3, 5)]
    h, s, v = colorsys.rgb_to_hsv(*rgb)
    s = min(0.85, s * 1.5)
    rgb = colorsys.hsv_to_rgb(h, s, v)

    return "#{:02x}{:02x}{:02x}".format(
        *(round(c * 255) for c in rgb)
    )

# Captura e satura as cores geradas pelo Matugen
logo = data["logo"]["color"]
display = data["display"]["color"]

colors = {
    16: saturate(logo["1"]),
    17: saturate(logo["2"]),
    18: saturate(display["separator"]),
    19: saturate(display["output"]),
}

key_color = saturate(display["keys"])
title_color = saturate(display["title"])

# Usa a paleta do Kitty em todas as cores do Fastfetch
logo["1"] = "@16"
logo["2"] = "@17"

display["keys"] = "@16"
display["title"] = "@17"
display["separator"] = "@18"
display["output"] = "@19"

for module in data["modules"]:
    if isinstance(module, dict) and module.get("type") == "title":
        module["color"] = {
            "user": "@16",
            "at": "@18",
            "host": "@16"
        }

# Atualiza a paleta do Kitty sem apagar as outras cores
text = palette.read_text()

for index, color in colors.items():
    text = re.sub(rf"(?m)^color{index}\s+.*$", "", text)
    text = text.rstrip() + f"\ncolor{index} {color}\n"

palette.write_text(text)

# Grava a configuração ativa
target.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")

# Atualiza o Kitty em execução
kitty_pids = subprocess.run(
    ["pgrep", "-x", "kitty"],
    capture_output=True,
    text=True
).stdout.splitlines()

if not kitty_pids:
    print("AVISO: nenhum Kitty encontrado.")

for kitty_pid in kitty_pids:
    socket = f"unix:/tmp/kitty-{kitty_pid}"
    result = subprocess.run(
        ["kitten", "@", f"--to={socket}", "set-colors",
         "--all", "--configured", str(palette)],
        capture_output=True,
        text=True
    )

    if result.returncode:
        print(f"ERRO ao atualizar Kitty PID {kitty_pid}: {result.stderr.strip()}")
    else:
        print(f"Kitty PID {kitty_pid}: paleta atualizada.")

print("Paleta dinâmica aplicada ao Fastfetch:")
for index, color in colors.items():
    print(f"  color{index}: {color}")
