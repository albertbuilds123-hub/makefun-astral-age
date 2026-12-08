#!/usr/bin/env bash
# Build the Astral Age Sprint video: "One Minute of Star Magic".
#
# The four stills in assets/ are original images generated for this
# entry (80s New Age space magic fantasy: a hooded violet traveller,
# chrome monoliths, glowing sigils, nebula skies). This script turns
# them into a 45-second vertical video with slow Ken Burns movement,
# 1-second crossfades, and an original synth-pad soundtrack synthesized
# with ffmpeg (no borrowed audio, no samples). Run from this directory:
#   bash build_video.sh
# It writes video.mp4 (1080x1920, H.264 + AAC, 45 s) and keyframes.jpg
# (the 8-still sheet the judge sees, made with the exact commands the
# bounty rules prescribe).

set -euo pipefail
cd "$(dirname "$0")"

# 1. Stills -> 12 s slow-zoom segments (1080x1920, 30 fps).
#    Scenes 1 and 3 zoom gently in, 2 and 4 gently out.
ffmpeg -v error -y -i assets/scene1.webp -vf "scale=2160:3840,zoompan=z='1+0.00033*on':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=360:s=1080x1920:fps=30" -frames:v 360 -c:v libx264 -pix_fmt yuv420p -r 30 /tmp/astral-seg1.mp4
ffmpeg -v error -y -i assets/scene2.webp -vf "scale=2160:3840,zoompan=z='1.12-0.00033*on':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=360:s=1080x1920:fps=30" -frames:v 360 -c:v libx264 -pix_fmt yuv420p -r 30 /tmp/astral-seg2.mp4
ffmpeg -v error -y -i assets/scene3.webp -vf "scale=2160:3840,zoompan=z='1+0.00033*on':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=360:s=1080x1920:fps=30" -frames:v 360 -c:v libx264 -pix_fmt yuv420p -r 30 /tmp/astral-seg3.mp4
ffmpeg -v error -y -i assets/scene4.webp -vf "scale=2160:3840,zoompan=z='1.12-0.00033*on':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=360:s=1080x1920:fps=30" -frames:v 360 -c:v libx264 -pix_fmt yuv420p -r 30 /tmp/astral-seg4.mp4

# 2. Crossfade the four segments (1 s fades) into a 45 s silent video.
ffmpeg -v error -y -i /tmp/astral-seg1.mp4 -i /tmp/astral-seg2.mp4 -i /tmp/astral-seg3.mp4 -i /tmp/astral-seg4.mp4 \
  -filter_complex "[0:v][1:v]xfade=transition=fade:duration=1:offset=11[x1];[x1][2:v]xfade=transition=fade:duration=1:offset=22[x2];[x2][3:v]xfade=transition=fade:duration=1:offset=33[v]" \
  -map "[v]" -c:v libx264 -pix_fmt yuv420p -r 30 -t 45 /tmp/astral-silent.mp4

# 3. Original synth pad: two slow chords (Am9, then Fmaj7) built from
#    pure sine oscillators, breathed with a slow tremolo and given space
#    with echo. No samples, no borrowed audio.
ffmpeg -v error -y -f lavfi -i "sine=frequency=110:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=164.81:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=220:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=246.94:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=261.63:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=880:duration=24:sample_rate=48000" \
  -filter_complex "[0:a]volume=0.30[a0];[1:a]volume=0.22[a1];[2:a]volume=0.20[a2];[3:a]volume=0.14[a3];[4:a]volume=0.16[a4];[5:a]volume=0.03[a5];[a0][a1][a2][a3][a4][a5]amix=inputs=6:normalize=0,tremolo=f=0.1:d=0.35,aecho=0.8:0.7:60|180:0.25|0.15,lowpass=f=1400" \
  /tmp/astral-padA.wav
ffmpeg -v error -y -f lavfi -i "sine=frequency=87.31:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=130.81:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=174.61:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=220:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=329.63:duration=24:sample_rate=48000" \
  -f lavfi -i "sine=frequency=659.25:duration=24:sample_rate=48000" \
  -filter_complex "[0:a]volume=0.30[b0];[1:a]volume=0.22[b1];[2:a]volume=0.20[b2];[3:a]volume=0.16[b3];[4:a]volume=0.14[b4];[5:a]volume=0.04[b5];[b0][b1][b2][b3][b4][b5]amix=inputs=6:normalize=0,tremolo=f=0.1:d=0.35,aecho=0.8:0.7:60|180:0.25|0.15,lowpass=f=1400" \
  /tmp/astral-padB.wav
ffmpeg -v error -y -i /tmp/astral-padA.wav -i /tmp/astral-padB.wav \
  -filter_complex "[0:a][1:a]acrossfade=d=3:c1=tri:c2=tri,afade=t=in:st=0:d=3,afade=t=out:st=41:d=4,volume=0.9" \
  -t 45 /tmp/astral-audio.wav

# 4. Mux picture and sound.
ffmpeg -v error -y -i /tmp/astral-silent.mp4 -i /tmp/astral-audio.wav \
  -c:v copy -c:a aac -b:a 160k -shortest video.mp4

# 5. The 8-still sheet, with the exact commands from the bounty rules.
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" /tmp/astral-still-$i.png
done
ffmpeg -v error -y -i /tmp/astral-still-%d.png -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg

echo "video.mp4: $(ffprobe -v error -show_entries format=duration,size -of csv=p=0 video.mp4)"
echo "keyframes.jpg: $(stat -c%s keyframes.jpg) bytes, $(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 keyframes.jpg)"
