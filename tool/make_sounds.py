#!/usr/bin/env python3
"""Oyunun ses efektlerini üretir (yalnızca standart kütüphane).

Kullanım: python3 tool/make_sounds.py
Çıktı: assets/sounds/<Sfx adı>.wav (22,05 kHz, 16 bit, mono)
"""

import math
import random
import struct
import wave
from pathlib import Path

RATE = 22050
OUT = Path(__file__).resolve().parent.parent / "assets" / "sounds"


def tone(freq, start, length, volume=0.4, decay=6.0, bell=0.25, slide=1.0):
    """Yumuşak girişli, sönümlenen tek nota. slide: notanın sonundaki frekans oranı."""
    return dict(freq=freq, start=start, length=length, volume=volume,
                decay=decay, bell=bell, slide=slide)


def render(notes, noise=None):
    total = max(n["start"] + n["length"] for n in notes) + 0.02
    samples = [0.0] * int(total * RATE)
    for n in notes:
        count = int(n["length"] * RATE)
        offset = int(n["start"] * RATE)
        phase = 0.0
        for i in range(count):
            t = i / RATE
            progress = i / count
            phase += 2 * math.pi * n["freq"] * n["slide"] ** progress / RATE
            attack = min(1.0, t / 0.006)
            release = min(1.0, (count - i) / (0.02 * RATE))
            envelope = attack * release * math.exp(-n["decay"] * t)
            wave_value = (math.sin(phase)
                          + n["bell"] * math.sin(2 * phase)
                          + n["bell"] * 0.4 * math.sin(3 * phase))
            samples[offset + i] += n["volume"] * envelope * wave_value
    if noise:
        rng, low = random.Random(7), 0.0
        for i in range(min(len(samples), int(noise["length"] * RATE))):
            low += 0.18 * (rng.uniform(-1, 1) - low)
            samples[i] += noise["volume"] * low * math.exp(-noise["decay"] * i / RATE)
    peak = max(abs(s) for s in samples)
    gain = min(1.0, 0.8 / peak)
    return [s * gain for s in samples]


C5, D5, E5, G5, A5, C6, E6, G6 = 523.25, 587.33, 659.26, 783.99, 880.0, 1046.5, 1318.5, 1568.0

SOUNDS = {
    "tap": render([tone(660, 0, 0.07, 0.35, 40, 0.1, 1.25)]),
    "correct": render([tone(E5, 0, 0.18, 0.4, 10), tone(A5, 0.09, 0.32, 0.45, 8)]),
    "wrong": render([tone(330, 0, 0.18, 0.35, 9, 0.1, 0.92),
                     tone(262, 0.14, 0.28, 0.35, 9, 0.1, 0.92)]),
    "star": render([tone(C6, 0, 0.25, 0.35, 9), tone(E6, 0.07, 0.25, 0.35, 9),
                    tone(G6, 0.14, 0.4, 0.35, 7)]),
    "complete": render([tone(C5, 0, 0.3, 0.35, 5), tone(E5, 0.13, 0.3, 0.35, 5),
                        tone(G5, 0.26, 0.3, 0.35, 5), tone(C6, 0.39, 0.75, 0.42, 4),
                        tone(E5, 0.39, 0.75, 0.2, 4), tone(G5, 0.39, 0.75, 0.2, 4)]),
    "stamp": render([tone(150, 0, 0.2, 0.8, 18, 0.1, 0.5),
                     tone(D5 * 2, 0.2, 0.3, 0.18, 9), tone(A5 * 2, 0.27, 0.4, 0.18, 8)],
                    noise=dict(length=0.09, volume=0.9, decay=45)),
}

if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for name, samples in SOUNDS.items():
        with wave.open(str(OUT / f"{name}.wav"), "wb") as f:
            f.setnchannels(1)
            f.setsampwidth(2)
            f.setframerate(RATE)
            f.writeframes(b"".join(struct.pack("<h", int(s * 32767)) for s in samples))
        print(name, f"{len(samples) / RATE:.2f} s")
