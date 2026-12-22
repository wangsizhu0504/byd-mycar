#!/usr/bin/env python3
"""Compare shipped and rebuilt balanced-mode scene pixel budgets."""
from __future__ import annotations

import math

SIZES = [(1280, 720), (1920, 720), (1920, 1080), (2340, 1080)]


def old_idle(w: int, h: int) -> tuple[int, int]:
    fit = 8192.0 / max(w, h)
    d = math.sqrt(2073600.0 / w / h)
    radius = min(fit, min(1.0, d) * 1.125)
    return round(w * radius), round(h * radius)


def new_idle(w: int, h: int) -> tuple[int, int]:
    fit = 8192.0 / max(w, h)
    radius = min(fit, min(1.0, math.sqrt(1600000.0 / w / h)))
    return round(w * radius), round(h * radius)


def main() -> None:
    print(f"{'surface':>11} | {'old idle':>12} | {'new idle':>12} | {'pixels saved':>13} | {'new moving':>12}")
    for w, h in SIZES:
        ow, oh = old_idle(w, h)
        nw, nh = new_idle(w, h)
        old_px, new_px = ow * oh, nw * nh
        mw = round(w * min(8192.0 / max(w, h), min(1.0, math.sqrt(1600000.0 / w / h)) * 0.84))
        mh = round(h * min(8192.0 / max(w, h), min(1.0, math.sqrt(1600000.0 / w / h)) * 0.84))
        print(f"{w}x{h:>5} | {ow:>5}x{oh:<5} | {nw:>5}x{nh:<5} | {(1 - new_px / old_px) * 100:12.1f}% | {mw:>5}x{mh:<5}")


if __name__ == "__main__":
    main()
