# Post-gen: from a Suno clip to a song

Practical checklist for finishing a generated clip. Distilled from [`research/production-post-processing.md`](research/production-post-processing.md) and the DAW section in [`SKILL.md`](SKILL.md). Numbers are starting points — trust ears and a level-matched reference. Log every step in the generation file's Post-production table: what, which tool, who, and where the output file lives.

## Order that works

```text
pick → fix in Suno → export WAV/stems → check stems → repair artifacts → arrange
→ balance / EQ / compress → vocal chain → space → stereo + mono → glue → reference
→ master → listen on real systems → release pack → log
```

Clean before you shape. Mastering makes artifacts louder, not quieter.

## 1. Pick

- Listen on headphones and a phone speaker.
- Keep the take with the best performance and hook, not the busiest arrangement.
- Write down why, and what still bugs you.

## 2. Fix inside Suno (before export)

- Song Editor: crop, fades, Replace Section for a bad bar or line.
- Extend if it ends early; Remaster (Subtle / Normal) for a cleaner print without rewriting the song.
- Cover only for a bigger restyle. Each of these spends credits — log them.
- **Remove FX (Get Dry)** in Studio when a "raw close vocal" still comes back wet (common in our logs).

## 3. Export

- **WAV, not MP3.** Converting MP3 → WAV does not restore discarded detail.
- Stems only if you will mix. Prefer the smallest split you need (vocals + instrumental is often enough). Do not re-split an already-split stem.
- Name files `<song>-gen<N>-<clip>-<stem>.wav` and keep them in one folder. Note the folder in the log.
- **Udio note:** audio / stem downloads are currently disabled under Udio's UMG partnership terms — use Suno for release-bound tracks until that changes.

## 4. Check stems before mixing

Suno regenerates stems rather than carving the mix (vendor claim). Always check:

1. Line stems up at the same start.
2. Sum them and A/B against the original full mix.
3. If the sum sounds thin, hollow, or phasey, fix phase / completeness before EQ and compression.
4. A stem that falls apart (wavy, glitchy, barely recognizable) is usually faster to regenerate than to repair.

## 5. Diagnose the artifact

Loop a phrase with a held vowel, a consonant, and a gap. "The highs hurt" is not a diagnosis.

| What you hear | Likely problem | First move |
| --- | --- | --- |
| Glassy, phasey sparkle on sustained notes; gaps clean | Shimmer / processing residue | Gentle high-shelf cut, or a residue remover |
| Wash that continues after the note | Baked-in reverb | Remove FX in Studio, light de-reverb, or mask with your own reverb |
| Sharp hiss only on s / sh / t / ch | Sibilance | De-esser or dynamic EQ ~5–8 kHz |
| Ring at one pitch across notes | Resonance | Narrow cut or dynamic resonance suppressor |
| Snare / bass / chords in vocal gaps | Stem bleed | Bleed remover **before** other vocal processing |
| Needle-like hi-hats | Harsh hats | Narrow dynamic cut on the hat stem, not a broad mix shelf |

Listen to what a cleanup tool removes. If you hear words, breaths, or consonants in the removed signal, back off. Compare at matched loudness.

## 6. Arrange (DAW)

Faster here than re-prompting, from our generation logs:

| Problem | Fix |
| --- | --- |
| DJ intro/outro too short (model often gives 6–9 bars) | Loop drums-only bars to 16 or 32; cut on the bar line |
| Extra hook repeats Suno added | Cut on a bar/beat boundary; 5–20 ms crossfade |
| Abrupt ending | Fade, or extend with a looped outro |
| One bad bar or line | Prefer Replace Section in Suno; else comp from another take |

Tempo-map at the **measured** BPM. Trim the start to the first downbeat. Comp across 4–6 takes only when tempo, key, and vocal tone match.

## 7. Mix

Follow the DAW checklist in `SKILL.md`. Short version:

1. Gain-stage so the mix bus is not already slamming (peaks around −18 to −20 dBFS is a common starting zone).
2. High-pass what does not need sub; separate kick and bass; keep sub mono.
3. Subtractive EQ first. AI stems often share midrange — carve slots instead of boosting everything.
4. Balance before effects. Parallel compression under dry drums, not instead of them.
5. **Vocal chain order:** bleed → de-ess → metallic/nasal cuts → baked reverb → light compression (AI vocals are often already flat; 2:1–4:1, a few dB) → presence → space on sends (short dark delays).
6. Width on upper elements only. Mono-check before finishing.
7. Gentle tape/console color and light bus glue (1–2 dB). Do not crush the 2-bus with a limiter.

Reference one commercial track in the same lane, level-matched. Compare low-end weight, vocal height, 2–8 kHz harshness, chorus lift, then width — not just loudness.

## 8. Master (loudness)

Streaming turns loud masters **down**. Louder does not play louder; it only gets denser.

| Destination | Integrated | True peak | Notes |
| --- | --- | --- | --- |
| Spotify (Normal) | **−14 LUFS** | **< −1 dBTP** (< −2 if louder than −14) | Official |
| Apple Music (Sound Check) | ~**−16 LUFS** | ~−1 dBTP | Industry-reported |
| YouTube / YT Music | ~**−14 LUFS** | ~−1 dBTP | Observed convention |
| Audius | no normalization found | leave headroom | Upload lossless 48 kHz when you can |
| WaveWarZ battle | no published spec | ≤ −1 dBTP | Check current upload rules |

**One-master default:** about **−14 LUFS integrated, true peak ≤ −1 dBTP**. Club / DJ versions can run hotter (keep ≤ −2 dBTP for Spotify safety). Meter the loudest section, not only the average.

## 9. Listening checks

- Headphones, small speakers, phone; ideally a car or club system.
- Mono check.
- Level-matched reference.
- If it only works slammed into the limiter, fix the mix.

## 10. Release pack

- Final WAV and MP3, cover art, title, credits (who did what, AI tools used), lyrics.
- Commercial use depends on the plan and download terms in effect when the song was made — check Suno's current terms.
- Where it goes: WaveWarZ battle upload, streaming, socials. Nothing is published without the artist's go.

## 11. Log

- Fill the generation file's Post-production table and update `songs/INDEX.md`.

## Deeper detail

For stem credit costs, fuller EQ/compression notes, humanizing tables, and source links, see [`research/production-post-processing.md`](research/production-post-processing.md).
