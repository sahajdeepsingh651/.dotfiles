#!/usr/bin/env python3
"""Render an EVA-style HUD wallpaper (original motifs: hex field, rules, bilingual labels)."""
import math, random, subprocess, sys
from pathlib import Path

W, H = 2560, 1600
out = Path(sys.argv[1])
F = Path.home() / ".local/share/fonts/eva"
BAR_B = F / "BarlowCondensed-Bold.ttf"
BAR_M = F / "BarlowCondensed-Medium.ttf"
MONO = F / "ShareTechMono-Regular.ttf"
MIN = F / "ShipporiMincho-Bold.ttf"
AMBER, RED, MINT, INK, DIM, SOFT = "#f08724", "#e31c18", "#5ee39b", "#f4e8dc", "#6e5f55", "#3e230c"
random.seed(4)

mvg = []
def d(s): mvg.append(s)

# hex field, right half — fades with distance from a hot spot
r = 34
hw = math.sqrt(3) * r
cx0, cy0 = 1900, 760
for row in range(-2, int(H / (1.5 * r)) + 3):
    for col in range(-2, int(W / hw) + 3):
        x = col * hw + (hw / 2 if row % 2 else 0)
        y = row * 1.5 * r
        dist = math.hypot(x - cx0, y - cy0)
        if dist > 780 or x < 1050:
            continue
        a = max(0.0, 1 - dist / 780)
        pts = " ".join(f"{x + (r-3)*math.cos(math.radians(60*k+30)):.1f},{y + (r-3)*math.sin(math.radians(60*k+30)):.1f}" for k in range(6))
        hot = dist < 230 and random.random() < 0.35
        if hot:
            d(f"fill {RED} fill-opacity {0.25 + 0.5*a:.2f} stroke {RED} stroke-opacity {0.9*a:.2f} stroke-width 2 polygon {pts}")
        else:
            d(f"fill none stroke {AMBER} stroke-opacity {0.08 + 0.45*a*a:.2f} stroke-width 1.5 polygon {pts}")

# frame rules and corner brackets
d(f"fill none stroke {SOFT} stroke-width 2 line 80,140 {W-80},140 line 80,{H-140} {W-80},{H-140}")
for (x, y, sx, sy) in [(60, 60, 1, 1), (W-60, 60, -1, 1), (60, H-60, 1, -1), (W-60, H-60, -1, -1)]:
    d(f"fill none stroke {AMBER} stroke-width 4 polyline {x},{y+sy*60} {x},{y} {x+sx*60},{y}")

# hazard band, lower left
y0 = H - 260
d(f"fill {AMBER} fill-opacity 0.9 rectangle 80,{y0} 900,{y0+34}")
for i in range(0, 840, 46):
    d(f"fill #060405 polygon {80+i},{y0} {80+i+22},{y0} {80+i+22+34},{y0+34} {80+i+34},{y0+34}")

# synchro readout bars
for i in range(24):
    h = 20 + int(70 * abs(math.sin(i * 0.55)))
    col = AMBER if i < 18 else RED
    d(f"fill {col} fill-opacity 0.85 rectangle {120+i*22},{1060-h} {120+i*22+12},1060")
d(f"fill none stroke {SOFT} stroke-width 2 line 110,1072 660,1072")
d(f"fill {MINT} rectangle 124,800 140,816")

subprocess.run(["magick", "-size", f"{W}x{H}", "xc:#060405",
    # vignette-ish warm glow behind the field
    "(", "-size", f"{W}x{H}", "-define", "gradient:center=1900,760", "-define", "gradient:radii=1400,1100", "radial-gradient:#2a1006-#060405", ")", "-compose", "screen", "-composite", "-compose", "over",
    "-draw", "\n".join(mvg),
    "-fill", AMBER, "-font", str(BAR_B), "-pointsize", "64", "-annotate", "+120+250", "SYNCHRO RATIO",
    "-fill", INK, "-font", str(MIN), "-pointsize", "64", "-annotate", "+560+250", "同調率",
    "-fill", AMBER, "-font", str(BAR_B), "-pointsize", "420", "-annotate", "+100+690", "73.4",
    "-fill", AMBER, "-font", str(BAR_M), "-pointsize", "150", "-annotate", "+760+690", "%",
    "-fill", DIM, "-font", str(MONO), "-pointsize", "30", "-annotate", "+124+770", "A10 TRIM +12  //  LCL 99.98%  //  PLUG DEPTH -17.6",
    "-fill", MINT, "-font", str(MONO), "-pointsize", "30", "-annotate", "+152+820", "NOMINAL",
    "-fill", INK, "-font", str(MONO), "-pointsize", "26", "-annotate", "+124+1110", "CORE OUTPUT",
    "-fill", DIM, "-font", str(MIN), "-pointsize", "26", "-annotate", "+330+1110", "出力観測",
    "-fill", RED, "-font", str(BAR_B), "-pointsize", "88", "-annotate", f"+1540+{H-300}", "PATTERN BLUE",
    "-fill", RED, "-font", str(MIN), "-pointsize", "88", "-annotate", f"+2040+{H-300}", "警告",
    "-fill", DIM, "-font", str(MONO), "-pointsize", "26", "-annotate", f"+1544+{H-250}", "HOSTILE TARGET  //  FIELD STRENGTH AT ABSOLUTE LIMIT",
    "-fill", INK, "-font", str(MIN), "-pointsize", "30", "-annotate", f"+124+{H-180}", "主電源供給システム",
    "-fill", DIM, "-font", str(MONO), "-pointsize", "24", "-annotate", f"+520+{H-180}", "MAIN ENERGY SUPPLY SYSTEM",
    "-fill", DIM, "-font", str(MONO), "-pointsize", "24", "-annotate", "+120+110", "UNIT KESTREL-04 · ACTIVE",
    "-fill", DIM, "-font", str(MONO), "-pointsize", "24", "-annotate", f"+{W-300}+110", "TACTICAL PANEL",
    "-fill", DIM, "-font", str(MIN), "-pointsize", "24", "-annotate", f"+{W-450}+110", "統合戦術盤",
    str(out)], check=True)
print(out)
