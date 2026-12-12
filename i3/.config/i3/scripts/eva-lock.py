#!/usr/bin/env python3
"""EVA lock screen: render one HUD panel per active monitor onto a root-sized PNG, then i3lock it.

Images are cached per monitor layout in ~/.cache/eva-lock/, so only a new layout costs a render (~1s).
i3lock's own unlock ring is drawn at each monitor's centre, so the panel leaves the centre empty.
"""
import os, re, subprocess, sys
from pathlib import Path

F = Path.home() / ".local/share/fonts/eva"
BAR_B, BAR_M = F / "BarlowCondensed-Bold.ttf", F / "BarlowCondensed-Medium.ttf"
MONO, MIN = F / "ShareTechMono-Regular.ttf", F / "ShipporiMincho-Bold.ttf"
BG, AMBER, RED, INK, DIM, SOFT = "#060405", "#f08724", "#e31c18", "#f4e8dc", "#6e5f55", "#3e230c"
CACHE = Path.home() / ".cache/eva-lock"


def layout():
    out = subprocess.run(["xrandr", "--listactivemonitors"], capture_output=True, text=True, check=True).stdout
    mons = [tuple(map(int, m)) for m in re.findall(r"(\d+)/\d+x(\d+)/\d+\+(\d+)\+(\d+)", out)]
    root = subprocess.run(["xrandr"], capture_output=True, text=True, check=True).stdout
    w, h = map(int, re.search(r"current (\d+) x (\d+)", root).groups())
    return w, h, mons  # mons: (width, height, x, y)


def panel(w, h, path):
    s = min(w / 1920, h / 1200)  # scale type to the monitor
    pt = lambda n: str(max(8, round(n * s)))
    band = max(14, round(26 * s))
    draw = [f"fill {AMBER} rectangle 0,{round(70*s)} {w},{round(70*s)+band}",
            f"fill {AMBER} rectangle 0,{h-round(70*s)-band} {w},{h-round(70*s)}"]
    step = round(44 * s)
    for y0 in (round(70 * s), h - round(70 * s) - band):
        for x in range(-band, w + band, step):
            draw.append(f"fill {BG} polygon {x},{y0} {x+step//2},{y0} {x+step//2+band},{y0+band} {x+band},{y0+band}")
    m, L = round(40 * s), round(70 * s)
    for (x, y, sx, sy) in [(m, round(130*s), 1, 1), (w-m, round(130*s), -1, 1),
                           (m, h-round(130*s), 1, -1), (w-m, h-round(130*s), -1, -1)]:
        draw.append(f"fill none stroke {RED} stroke-width {max(2, round(4*s))} polyline {x},{y+sy*L} {x},{y} {x+sx*L},{y}")
    subprocess.run(["magick", "-size", f"{w}x{h}", f"xc:{BG}", "-draw", "\n".join(draw), "-gravity", "center",
        "-fill", RED, "-font", str(MIN), "-pointsize", pt(150), "-annotate", f"+0-{round(300*s)}", "活動停止",
        "-fill", AMBER, "-font", str(BAR_B), "-pointsize", pt(46), "-annotate", f"+0-{round(150*s)}", "UNIT SUSPENDED  //  ACTIVE TIME LIMIT",
        "-fill", INK, "-font", str(BAR_M), "-pointsize", pt(34), "-annotate", f"+0+{round(170*s)}", "ENTER PASSPHRASE TO RESUME",
        "-fill", DIM, "-font", str(MONO), "-pointsize", pt(22), "-annotate", f"+0+{round(215*s)}", "A10 LINK SEVERED  ·  LCL 99.98%  ·  PLUG DEPTH -17.6",
        "-gravity", "northwest",
        "-fill", DIM, "-font", str(MONO), "-pointsize", pt(22), "-annotate", f"+{round(60*s)}+{round(30*s)}", "UNIT KESTREL-04 · LOCKED",
        str(path)], check=True)


def main():
    w, h, mons = layout()
    key = f"{w}x{h}-" + "-".join(f"{a}x{b}+{c}+{d}" for a, b, c, d in mons)
    CACHE.mkdir(parents=True, exist_ok=True)
    img = CACHE / f"{key}.png"
    if not img.exists():
        args = ["magick", "-size", f"{w}x{h}", f"xc:{BG}"]
        for i, (mw, mh, mx, my) in enumerate(mons):
            p = CACHE / f"panel-{mw}x{mh}.png"
            if not p.exists():
                panel(mw, mh, p)
            args += [str(p), "-geometry", f"+{mx}+{my}", "-composite"]
        subprocess.run(args + [str(img)], check=True)
    if "--render-only" in sys.argv:
        print(img)
        return
    os.execvp("i3lock", ["i3lock", "-e", "-i", str(img)])


if __name__ == "__main__":
    try:
        main()
    except Exception as e:  # never leave the user unable to lock
        print(f"eva-lock: {e}; falling back to plain i3lock", file=sys.stderr)
        os.execvp("i3lock", ["i3lock", "-c", "060405"])
