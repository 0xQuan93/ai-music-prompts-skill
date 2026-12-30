# Genre blend: drift phonk base + static accent (vibe-first lyrics)

A Custom-mode prompt that applies the skill's **base + accent** blend and Quan's **vibe-first** lyric stance. Built as the Round E retry pattern: the 808 cowbell sits in the identity line, the lyric is a short mouthfeel chant (not a lore novella), and Memphis-era colour stays in Style.

Compare against the long story lyric in `generations/zaal/round-e-static-rising/` — that brief buried the cowbell on line 3 and missed the genre on both takes.

## Style of Music

```text
Drift phonk with a distorted 808 cowbell lead melody, 130 BPM, Memphis-style.
Hard punchy kick, heavy sliding 808 bass, crisp snare, fast rattling hats.
Cowbell riff repeated on every drop; gritty radio static and fuzz between sections.
Mostly instrumental; low gritty group chant on the hook only, dry and close.
Dark menacing arena energy, punchy clipped mix, tight mono low end.
Ends cold into static — last cowbell hit, then silence.
```

## Exclude

```text
happy bright pop, acoustic guitar, orchestral strings, four-on-the-floor house, long story verses, vocal chops, pitch-shifted vocals, formant effects, long hall reverb, lo-fi chill
```

## Lyrics / structure

Vibe-first: short chant cells, sonic stamps, no plot paragraphs. Pipe cues name what the band does; the same cues are already in Style.

```text
[Intro | cowbell loop, radio static, no drums]
fuzz...
(fuzz)

[Drop | cowbell lead, distorted 808]
fuzz on the Floor
(fuzz on the Floor)
static in the wire

[Break | radio static, drums out]
dial...
dial...

[Drop | cowbell lead, heaviest 808]
Choir on the chain
(on the chain)
static in the wire

[Bridge | whispered chant, fuzz only]
The Zow is listening

[Final Drop | cowbell + group chant]
fuzz on the Floor
(fuzz)
Choir on the chain

[Outro | cowbell into static]
[End | clean ending]
```

## Notes

- **Base** = drift phonk (drums, tempo, 808 skeleton). **Accent** = the cowbell lead + radio-static texture (named in the identity line, not buried).
- Keep the lyric short on texture-led genres. If you need lore, put it in the generation brief — not in every verse.
- Phonetic stamp: `The Zow` (not "The ZAO") per Round D lessons.
- After generation, finish levels in a DAW (see `POST-GEN.md` and the mix/master checklist in `SKILL.md`).
- Source trail: genre blend in `research/existing-notes-compiled.md` §2e; Round E miss in `generations/zaal/round-e-static-rising/`.
