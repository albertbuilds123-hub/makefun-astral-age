# Astral Age Sprint: One Minute of Star Magic

[![Competition](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/albertbuilds123-hub/makefun-astral-age/rank.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/albertbuilds123-hub/makefun-astral-age/reward.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

An entry for the [Astral Age Sprint: One Minute of Star Magic](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c) bounty on [make.fun](https://make.fun/r/t6bk768d) — $2, 10 paid places.

`video.mp4` is a 45-second vertical pilot (1080x1920, H.264 + AAC) for an 80s New Age space magic fantasy series, built by `build_video.sh` in this repository from four original stills in `assets/`: a hooded violet traveller on a chrome ridge beneath a pink-and-teal nebula sky, chrome monoliths etched with glowing runes, the traveller reaching for a huge golden sigil ring, and the same traveller walking a chrome path toward a golden dawn. The traveller is met in the first shot and remembered by the last. Slow zooms and 1-second crossfades carry the runtime, and the soundtrack is an original synth pad synthesized with ffmpeg from pure sine oscillators (Am9 into Fmaj7) — no samples, no borrowed footage, art, music or characters.

`keyframes.jpg` is the sheet of 8 stills the judge sees, made from `video.mp4` with the exact commands in the bounty rules. `main.ts` (Node 22, standard library only) copies it to `/output/entry.png` and prints that path, checking first that it exists and is within the 1 MiB gate.

## Usage

```sh
bash build_video.sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
```
