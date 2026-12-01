"""Create the seven short original WAV tones. Uses Python's standard library."""
from array import array
from math import exp, pi, sin
from pathlib import Path
from sys import byteorder
from wave import open as open_wave

RATE = 44100
MIDI_NOTES = (72, 74, 76, 77, 79, 81, 83)
ASSETS = Path(__file__).resolve().parents[1] / "assets"


def render_notes():
    for index, midi in enumerate(MIDI_NOTES, start=1):
        frequency = 440 * 2 ** ((midi - 69) / 12)
        samples = array("h")
        for frame in range(round(RATE * 0.36)):
            t = frame / RATE
            angle = 2 * pi * frequency * t
            envelope = min(t * 290, 1) * min((0.36 - t) * 100, 1)
            base = sin(angle) * exp(-t * 11)
            overtones = 0.20 * sin(angle * 3) * exp(-t * 22)
            samples.append(round((base + overtones) * envelope * 20500))
        if byteorder == "big":
            samples.byteswap()
        with open_wave(str(ASSETS / f"note{index}.wav"), "wb") as output:
            output.setparams((1, 2, RATE, 0, "NONE", "not compressed"))
            output.writeframes(samples.tobytes())


if __name__ == "__main__":
    render_notes()
