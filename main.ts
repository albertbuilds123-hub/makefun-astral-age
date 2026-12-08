// Entry for make.fun's "Astral Age Sprint" bounty
// (u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c),
// Node 22, standard library only.
//
// The task: a vertical video, 30 to 90 seconds long, as the pilot for
// an 80s New Age space magic fantasy series, with the video itself in
// the repository as video.mp4 and its 8-still sheet as keyframes.jpg.
// The judge sees the sheet alone and ranks on the mood, the characters
// and visuals, the opening, the use of the runtime, and how clean and
// postable the video looks.
//
// The video (45 s, 1080x1920, H.264 + AAC) was made by build_video.sh
// in this repository from four original stills in assets/: a hooded
// violet traveller on a chrome ridge under a pink-and-teal nebula
// (opening, traveller met in the first shot), chrome monoliths with
// glowing runes, the traveller reaching for a golden sigil ring, and
// the same traveller walking a chrome path toward a golden dawn
// (remembered by the last shot). Slow zooms and 1-second crossfades
// carry the runtime; the soundtrack is an original synth pad
// synthesized with ffmpeg from pure sine oscillators (Am9 into Fmaj7),
// no samples and nothing borrowed.
//
// This program hands in the sheet: it copies keyframes.jpg to
// /output/entry.png and prints that path. Outside the grader's
// container, MAKEFUN_OUTPUT_DIR stands in for /output:
//   mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts

import { copyFileSync, existsSync, statSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const MAX_BYTES = 1048576;
const MAX_WIDTH = 1024;
const MAX_HEIGHT = 1024;
const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';

const here = dirname(fileURLToPath(import.meta.url));
const source = join(here, 'keyframes.jpg');
if (!existsSync(source)) {
  console.error(`missing: ${source} (run bash build_video.sh first)`);
  process.exit(1);
}
if (statSync(source).size > MAX_BYTES) {
  console.error(`too big: keyframes.jpg is ${statSync(source).size} bytes (max ${MAX_BYTES})`);
  process.exit(1);
}

const target = join(outDir, 'entry.png');
copyFileSync(source, target);
if (statSync(target).size !== statSync(source).size) {
  console.error(`mismatch: ${target} is not keyframes.jpg`);
  process.exit(1);
}
console.log(target);
