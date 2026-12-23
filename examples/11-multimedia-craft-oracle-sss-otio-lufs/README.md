# Starter #11: Multimedia Tool -> LLVM Craft Distillation Oracle (`Courts #195–#196`)

Demonstrates Ring-0 zero-float post-production craft invariants distilled from Ring-2 `Blender 5.3` Cycles, `Krita`/`GIMP`, `darktable 5.6`, `Kdenlive 26.x` (`OpenTimelineIO`), and `Audacity 4.0` (`ARITH_FLOAT_OPCODES == 0`, zero Ring-0 GPLv3/float leaks):

1. **Dermal Subsurface Scattering (`SSS`) & Filmic Roll-Off (`-33007` / `-33008`):** Rejects plastic grey Lambertian CGI skin (`sss_red_bleed_bps < 11,800`) and digital blown-out highlights (`> 1.50%` clipped white).
2. **Bidirectional `OpenTimelineIO` (`.otio`) Flick-Exact Track Editing (`-33009` / `-33012`):** Enforces `>= 300 ms` shot holds and `14,700`-Flick sample-locked J-cut / L-cut split-edits.
3. **Audacity 4 Integer Broadcast Mastering (`-33010` / `-33011`):** Enforces `-1.0 dBFS` (`<= 29,204` `Int16`) true-peak ceiling, integer K-weighted `ITU-R BS.1770` loudness window, and `>= 9 dB` (`8x` power) background music ducking under active dialogue.

## Verify Locally

```bash
chmod +x verify.sh && ./verify.sh
```
