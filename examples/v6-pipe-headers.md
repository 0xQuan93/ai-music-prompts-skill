# Suno v6 pipe-style headers (call and response)

A complete Custom-mode prompt that uses the crew's pipe-style section headers, an ending tag, and two voice tags. Community pattern — not an official Suno syntax guarantee. Compare against the colon-style tags in `examples/dark-trap.md` on the same brief if you want a clean A/B.

## Style of Music

```text
Battle-floor UK garage hybrid, 132 BPM. Dry punchy drums, shuffled hats, tight mono sub, one siren stab.
Call-and-response leads: close rhythmic masculine verses, brighter feminine answer on the hook.
Sparse verses, stacked gang chants on the chorus, drums cut under the bridge vocal.
Ends cold after the final chorus — no fade, last hit and silence.
Competitive nocturnal energy, punch over loudness.
```

## Exclude

```text
acoustic ballad, orchestral swell, lo-fi tape mush, long hall reverb, four-on-the-floor EDM build
```

## Lyrics / structure

Pipe form: `[Section | performance cue]`. Put the same important cues in Style (here: call-and-response, drums cut under the bridge, ends cold).

```text
[Intro | filtered drums, kick enters on bar 5]

[Verse 1 | close and rhythmic]
[Singer A, male]
hold the line at the red floor
the chain is listening tonight
(wavez on)

[Pre-Chorus | rising, building into the hook]
count it in
count it loud

[Chorus | full voice, hook up front]
[Both]
WAVEZ ON
(wavez on)
crown the floor before the drop

[Verse 2 | close and rhythmic]
[Singer A, male]
patch it live if the signal breaks
don't leave the crowd in static

[Pre-Chorus | rising, building into the hook]
count it in
count it loud

[Chorus | full voice, hook up front]
[Both]
WAVEZ ON
(wavez on)
crown the floor before the drop

[Bridge | stripped back, voice and sub only]
[Singer B, female]
if the beat falls out
we still hold the line

[Final Chorus | full voice, biggest lift]
[Both]
WAVEZ ON
(wavez on)
crown the floor before the drop

[End | clean ending]
```

## Notes

- Keep every chorus before the last one identical; paste it again rather than writing `[Chorus x2]`.
- Do not put genre / mood / tempo / key tags in Lyrics — those belong in Style.
- After generation, finish levels in a DAW (see `POST-GEN.md` and the mix/master checklist in `SKILL.md`). Don't try to prompt a LUFS number into the model.
- Source trail: crew notes in `research/existing-notes-compiled.md` §5a (Session Sheet / Sunnyvale HQ, community).
