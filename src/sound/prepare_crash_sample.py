"""Rebuild the CC0 cymbal reference for Z-MUSIC PCM8 (standard library only).
Usage: python3 src/sound/prepare_crash_sample.py SOURCE.wav OUTPUT_DIRECTORY
See assets/crash/README.md for the pinned original and processing details.
"""
from pathlib import Path
import argparse, hashlib, json, math, struct, wave
from make_drum_samples import encode, move, RATE
SOURCE = Path(__file__).parent / 'assets/crash/SOURCE.json'

def convert(path):
    metadata = json.loads(SOURCE.read_text())
    if hashlib.sha256(path.read_bytes()).hexdigest() != metadata['sha256']:
        raise ValueError('source WAV does not match the pinned CC0 recording')
    with wave.open(str(path), 'rb') as f:
        if f.getnchannels() != 2 or f.getsampwidth() != 2 or f.getframerate() != 44100:
            raise ValueError('expected stereo 16-bit 44100Hz source')
        raw = f.readframes(f.getnframes())
    stereo = list(struct.iter_unpack('<hh', raw))
    mono = [(left + right) / 2 for left, right in stereo]
    # Start at the first audible attack; retain 2s, then fade the final 100ms.
    peak = max(abs(x) for x in mono)
    first = next(i for i,x in enumerate(mono) if abs(x) >= peak * 0.01)
    first = max(0, first - 220)  # 5ms of attack pre-roll
    ratio = 44100 / RATE
    cutoff = 0.45 / ratio
    values = []
    for n in range(RATE * 2):
        position = first + n * ratio
        center = int(position)
        total = weight_sum = 0.0
        # Windowed-sinc antialias filter, 129 source taps.
        for i in range(center - 64, center + 65):
            distance = i - position
            if abs(distance) > 64:
                continue
            x = 2 * cutoff * distance
            sinc = 1.0 if x == 0 else math.sin(math.pi*x)/(math.pi*x)
            weight = 2*cutoff*sinc*(0.5+0.5*math.cos(math.pi*distance/64))
            if 0 <= i < len(mono):
                total += mono[i] * weight
            weight_sum += weight
        values.append(total / weight_sum)
    gain = 900 / max(abs(x) for x in values)
    samples = [round(x*gain*min(1.0,(len(values)-1-i)/(RATE*0.1))) for i,x in enumerate(values)]
    encoded = encode(samples)
    signal,index=-2,0
    decoded=[]
    for byte in encoded:
        for nibble in (byte&15,byte>>4):
            signal,index=move(signal,index,nibble)
            decoded.append(signal*16)
    return encoded, decoded, first

if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('output',type=Path)
    args=parser.parse_args()
    data,decoded,start=convert(args.source)
    args.output.mkdir(parents=True,exist_ok=True)
    (args.output/'CRASH.PCM').write_bytes(data)
    with wave.open(str(args.output/'CRASH_DECODED.wav'),'wb') as f:
        f.setparams((1,2,RATE,0,'NONE','not compressed'))
        f.writeframes(struct.pack('<'+'h'*len(decoded),*decoded))
    print(f'{len(data)} bytes; {len(decoded)/RATE:.3f}s; source start frame {start}; SHA256 {hashlib.sha256(data).hexdigest()}')
