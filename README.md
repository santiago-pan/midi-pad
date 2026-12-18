# Touch pads

A touch-first MIDI pad controller for phones and iPads. Sixteen glowing pads, a built-in drum kit, a melodic notes mode, a step sequencer and a piano roll, all in a single HTML file with no dependencies and no build step.

**Try it:** [pads.pancarneiro.com](https://pads.pancarneiro.com). On iPhone or iPad, use *Share → Add to Home Screen* to install it as an app that also works offline.

<p align="center">
  <img src="docs/pads.jpg" alt="The 4 by 4 pad grid in Kit mode, with pads lit while a beat plays" width="300">
  &nbsp;&nbsp;
  <img src="docs/piano-roll.jpg" alt="The piano roll on an iPad, showing a melody, bassline and chords" width="450">
</p>

## Features

**Play**
- 4×4 pad grid with multi-touch. Hit a pad in the centre for a loud note and near the edge for a soft one, or turn on **Full** for maximum velocity every time.
- **Kit mode:** 16 synthesized drum sounds (kick, snare, clap, hats, toms, cowbell, conga, sub bass and more).
- **Notes mode:** play scales (major, minor, minor pentatonic, dorian, chromatic) in any key, with octave shift. Notes use a synth or a tapped-mug sound.
- **Note repeat** at 1/8, 1/16 or 1/32 while a pad is held.
- Knobs for volume, tune, decay and filter.

**Sequence**
- Step sequencer from 1 to 8 bars (16 to 128 steps), with swing and a metronome click.
- **Steps** view to toggle drum hits, with accents.
- **Piano roll** for melodies: tap to add, drag to lengthen, or write notes from the keyboard.
- Bar buttons and **Follow** to edit long patterns one bar at a time.

**Record**
- Record drums and notes live while the pattern loops; how long you hold a pad sets the note length.
- **Snap** to 1/16, 1/8, 1/4 or **Auto**, which leans towards beats and 8ths.
- **Tidy** cleans up a live take: lines up chord notes played slightly apart, merges accidental double taps, evens out runs played at a steady pace and connects short gaps.
- **Count-in** of one bar before recording starts.
- **Delay calibration:** tap along with a click once, and recorded hits are corrected for your device's touch and audio delay. Useful with Bluetooth headphones.
- **Undo and redo** for every edit; a whole take undoes in one step.

**Connect**
- **MIDI out** through Web MIDI: drums send notes 36 to 51 (channel 10 by default) and notes mode sends on its own channel, so you can drive a DAW or hardware synth.

**Also**
- Installable web app that works offline.
- Your pattern and settings are saved on your device.
- Includes an original mug-and-spoon demo groove.

## Keyboard shortcuts

| Key | Action |
| --- | --- |
| `Space` | Play / stop |
| `M` | Metronome on / off |
| `Z X C V` · `A S D F` · `Q W E R` · `1 2 3 4` | The 16 pads, bottom row to top row |
| `Cmd/Ctrl + Z` | Undo |
| `Shift + Cmd/Ctrl + Z` | Redo |

In the piano roll:

| Key | Action |
| --- | --- |
| Arrow keys | Move the cursor |
| Pad keys | Write a note and step forward; hold several for a chord. While playing, notes land at the playhead |
| `Enter` | Add or remove a note |
| `Backspace` / `Delete` | Delete the note under the cursor |
| `Shift + ←/→` | Shorten or lengthen a note |
| `-` / `=` | Length of new notes |

## How it works

- **Sound:** every sound is synthesized live with the Web Audio API (oscillators, filtered noise and envelopes). There are no audio samples.
- **Timing:** a look-ahead scheduler queues notes slightly ahead of time on the audio clock, so playback stays steady even when the page is busy.
- **Input:** pointer events handle multi-touch, and pen pressure is used for velocity when available.
- **Storage:** state is saved in `localStorage`. Nothing is sent to a server.
- **Font:** the typeface, [Chakra Petch](https://fonts.google.com/specimen/Chakra+Petch), loads from Google Fonts.

## Browser support

Pads, sequencer and recording work in current versions of Safari (including iOS and iPadOS), Chrome, Edge and Firefox. MIDI out needs Web MIDI, which Chromium-based browsers and Firefox support but Safari does not. On iPhone and iPad the app plays its built-in sounds only.

## Run locally

No install needed. Serve the folder with any static server:

```bash
python3 -m http.server 8000
```

Then open http://localhost:8000. Opening `index.html` directly also works, apart from installing as an app.

## Deploy

The site is plain static files, so any static host works. `deploy.sh` uploads them to a private S3 bucket served through CloudFront and clears the CDN cache.

1. Create a `.deploy.env` file (it is git-ignored):
   ```bash
   BUCKET=your-bucket-name
   REGION=eu-central-1
   DIST_ID=E1234567890ABC
   ```
   `DIST_ID` is optional; leave it out to skip the cache clear.
2. Run `./deploy.sh` with the AWS CLI signed in.

## Project structure

```
index.html            The whole app: markup, styles and code
manifest.webmanifest  Web app manifest for installing to the home screen
sw.js                 Service worker for offline use
icon-*.png            App icons
deploy.sh             Upload to S3 and clear the CloudFront cache
LICENSE               MIT license
docs/                 Screenshots for this README
```

## License

[MIT](LICENSE)
