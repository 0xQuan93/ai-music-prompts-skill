# Production and post-processing for AI-generated tracks

Research notes, 7 Dec 2026. What to do **after** generation so a Suno export sounds like a finished record, not a demo. The operational checklist lives in [`POST-GEN.md`](../POST-GEN.md) (distilled 24 Dec 2026). This file keeps the deeper detail behind that checklist and the "Post-generation mix/master checklist" in [`SKILL.md`](../SKILL.md): stems, artifacts, vocals, stereo, loudness per platform, reference matching, layering and humanizing.

Labels: **Official** (platform docs), **Community** (third-party guides, mix blogs, forums), **Our logs** (our generations). The numbers below are **starting points, not rules**. Trust your ears and a level-matched reference.

## 0. The order that works

```text
export WAV / stems → check stems sum to the mix → repair artifacts → arrange (intro/outro, repeats)
→ balance → EQ and compression per stem → vocal chain → space (reverb/delay) → stereo and mono check
→ glue → reference match → master to target → listening checks on real systems → log it
```

Clean before you shape. Mastering makes artifacts more obvious: a limiter can push metallic fizz forward ([HideMySong](https://hidemysong.com/blog/generative-ai-vocals-humanize-synthetic-singing-before-upload), community).

## 1. Export and stems

- **WAV, not MP3.** Converting an MP3 to WAV doesn't restore what the MP3 discarded. Suno's help says WAV downloads are for Pro and Premier on the website, and mobile downloads default to MP3 ([Intrect](https://intrect.io/blog/remove-shimmer-ai-vocals/), citing Suno help).
- **Suno stem modes** ([Suno: How do I get stems?](https://help.suno.com/en/articles/13925185), official):

| Mode | Output | Cost | Plan |
| --- | --- | --- | --- |
| Auto Split | Up to 12 stems | 50 credits | Pro, Premier |
| Split from Mix | One instrument or vocal + the rest | 10 credits per stem | Pro, Premier |
| Advanced Split | Pick from ~100 instruments | 10 credits per stem | Premier |

- **Only split as much as you need.** A 2-stem split (vocals + instrumental) is the cleanest when you only need to balance the vocal against the beat. Every extra split can cost quality, and you should never split an already-split stem again ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/), community).
- **Suno says it regenerates stems rather than carving them out** ([Suno blog](https://suno.com/blog/stem-separation-updates), vendor claim). A forum user reported Suno's stems didn't pass a null test against the mix ([Blake Crosley](https://blakecrosley.com/guides/suno), citing a forum). So **always check**: line the stems up at the same start and compare their sum with the original song. If the sum sounds thin, hollow or phasey, there's a phase or completeness problem to fix before mixing ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/), [Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).
- **Repair or regenerate?** A stem with slight remnants can be edited. A stem that falls apart (wavy, glitchy, barely recognizable) is usually faster to regenerate or replace than to repair ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- **Udio:** downloads of audio, video and stems are disabled ([Udio help](https://help.udio.com/en/articles/12683565-changes-associated-with-the-universal-music-group-umg-partnership), official).

## 2. Arrangement fixes in the DAW

Things our generations kept missing that are faster to fix in a DAW than to re-prompt:

| Problem (our logs) | DAW fix |
| --- | --- |
| DJ intro/outro too short (6–9 bars instead of 16) | Loop the drums-only bars at the start and end to 16 or 32 bars, cutting on the bar line (see Round B post-production) |
| Extra hook repeats Suno added | Cut the repeated phrase on a bar or beat boundary; crossfade 5–20 ms to avoid clicks |
| Abrupt ending | Add a fade, or extend with a looped outro |
| A bad bar or line | Replace Section in Suno first ([Suno help](https://help.suno.com/en/articles/3271873)); otherwise comp from another take |

**Comping across takes:** generate 4–6 variations of the same prompt and assemble the best verse, chorus and bridge from different takes, the way a producer comps a singer's takes ([Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/), community). Check that tempo, key and vocal tone match across takes before comping.

**Tempo-map** at the measured BPM and trim the start to the first downbeat (see `POST-GEN.md`).

## 3. Diagnose the artifact before choosing a tool

"The highs hurt" isn't a diagnosis. Loop a phrase with a held vowel, a consonant and a gap, and listen ([Intrect](https://intrect.io/blog/remove-shimmer-ai-vocals/), [SunoFix](https://sunofix.app/fix-harsh-highs-ai-music/), community):

| What you hear | Test | Likely problem | First tool |
| --- | --- | --- | --- |
| Glassy, phasey sparkle on sustained notes | Starts and stops with the voice; gaps clean | Shimmer (processing residue) | Residue / artifact remover, or a gentle 1–2 dB high-shelf cut |
| Wash that continues after the note | Decays into the gap | Reverb baked in | Remove FX (Suno Studio), de-reverb, or mask with your own reverb |
| Sharp, hissy bursts only on s / sh / t / ch | Vowels are fine | Sibilance | De-esser or one dynamic EQ band, ~5–8 kHz |
| Ring at one pitch | Same frequency pokes out across notes | Resonance | Dynamic resonance suppressor or narrow EQ cut |
| Snare, bass or chords in the gaps of a vocal stem | Arrangement audible where the vocal should be alone | Bleed from separation | Bleed remover, before anything else |
| Piercing hi-hats | Short ticks feel needle-like | Harsh hats | Narrow dynamic cut on the hat stem, not a broad shelf on the mix |

**Listen to what a cleanup tool removes.** If you hear words, breaths or consonants in the removed signal, back off. Compare at matched loudness, because the louder version usually wins a quick A/B ([Intrect](https://intrect.io/blog/remove-shimmer-ai-vocals/)).

## 4. EQ and compression on AI stems

### Low end

- High-pass anything that doesn't need sub. Dubspot suggests around 30–40 Hz on everything except kick and bass ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)). On vocals, roll off below about 80–100 Hz.
- Kick and bass shouldn't share the same low-end slot. Give one the sub foundation and cut the other narrowly there, depending on the genre. Trust your ears for the exact frequency ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- Keep kick and bass centered (mono) ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).

### Mids

- Mud usually sits in the lower mids, a few hundred Hz. Sweep a narrow boosted band to find the worst spot, then cut it subtly. Make small cuts on several tracks rather than one brutal cut ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- AI material often has many instruments sharing the same midrange. Give each element its own slot instead of boosting everything ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).

### Highs

- Many AI stems sound muffled and harsh at once: harsh artificial sibilance, but no real air. Don't boost the top across the board, because that amplifies the artifacts. Gently reduce the harsh band, then add back a little air at the very top with a good EQ or a subtle exciter ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- Be suspicious of broad high-shelf cuts used by reflex. If the useful air disappears before the sting does, the problem isn't simply too much high end ([SunoFix](https://sunofix.app/fix-harsh-highs-ai-music/)).
- Metallic ringing: a narrow notch at the ringing frequency ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).

### Compression

- **AI vocals are often already flat.** Don't over-compress. Dubspot suggests a moderate 2:1 to 4:1 ratio with 2–4 dB of gain reduction on the loudest words ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).
- **Drums:** a faster attack and release tightens the groove. If the drums feel soft, a transient shaper brings back the attack of the kick and snare. Go easy, or it sounds clicky ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026), [Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- **Bass:** gentle compression keeps the low end steady.
- **Gain staging:** AI mixes often come out very loud. Pull stems down so the mix bus has headroom before processing ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)). `SKILL.md` gives a common analog-modeled starting zone of peaks around −18 to −20 dBFS.

## 5. Vocal chain for AI vocals

Order matters. Repair first, then shape ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)):

1. **Bleed** (if separated): remove it first.
2. **Sibilance:** split-band de-esser around 5–8 kHz. Reduce just enough to lose the harshness without a lisp ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026), [SunoFix](https://sunofix.app/fix-harsh-highs-ai-music/)).
3. **Metallic or nasal tone:** find the one or two spots that sound tinny or nasal and cut gently ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
4. **Baked-in reverb:** the hardest problem. Options:
   - **Suno Studio Remove FX (Get Dry)**: right-click the clip header → Remove FX. The dry version lands as a new take lane to audition and commit ([Suno help](https://help.suno.com/en/articles/13671105), official).
   - A subtle de-reverb in the DAW, used sparingly so it doesn't go dull.
   - Mask it with your own reverb that suits the song ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
   - Our logs: every Gen 2 bridge came back with reverb despite "raw close vocal". Plan for this step.
5. **Compression** for consistency (section 4).
6. **Presence:** a slight presence boost so the lead sits in front.
7. **Space on sends:** a short room (about 0.5–1.0 s) plus a longer plate or hall as a send; short dark delays. A very short delay (15–35 ms) panned slightly off-center can add width without an obvious echo ([Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/), community). Pensado's "dark delays on sends" in `SKILL.md` still applies.

## 6. Saturation and glue

- Gentle tape or console saturation adds harmonic warmth that clean AI exports can lack ([Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/), community). Keep it subtle; saturation can also exaggerate artifacts.
- Light mix-bus compression, 1–2 dB of gain reduction, helps separated stems behave like one recording ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).
- CLA's caution in `SKILL.md`: be careful crushing the drum bus or 2-bus with a limiter.

## 7. Stereo width and mono

- AI sums often sound either narrow and centered or unstable ([Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)).
- Keep the low end mono. Build width with the upper elements: synths, guitars, backing vocals, chops.
- **Mono check before finishing.** If the bass or vocal drops out or thins in mono, suspect phase: time-align stems, nudge a stem slightly, flip polarity, or narrow width ([Dubspot](https://blog.dubspot.com/mixing-ai-generated-stems-2026)).

## 8. Reference-track matching

- Pick one commercial reference in the same lane. Level-match it to your mix before comparing; otherwise the louder one sounds "better" ([Intrect](https://intrect.io/blog/remove-shimmer-ai-vocals/) on matched-loudness A/B).
- Compare, in this order: low-end weight (kick vs bass), vocal height and dryness, harshness in the 2–8 kHz range, chorus lift, stereo width, then loudness.
- Use a spectrum analyzer or reference plugin if you have one, but decide by ear. Nothing is judged in solo (CLA, in `SKILL.md`).

## 9. Sound-design layering and humanizing

Humanizing here means making the **performance** feel intentional and alive. It isn't about hiding how a track was made or getting past any detector.

**Prompt level** (community, [Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/)): "slight breath between phrases", "subtle pitch drift on sustained notes", "room tone", "imperfect take, emotional delivery". Results vary; our logs show the model often adds its own processing.

**DAW level** (community, Melodex):

| Move | Reported amount | Note |
| --- | --- | --- |
| Shift vocal phrase starts off the grid | 5–15 ms, earlier for excited phrases, later for emotional ones | Vary between phrases; don't randomize every syllable |
| Don't quantize AI vocals | n/a | Quantizing removes the small timing variation the model produced |
| Drum swing | 5–10% (hip-hop/R&B more, electronic/rock less) | Only if the groove suits it |
| Velocity variation (MIDI) | Louder on downbeats, softer on syncopations | For MIDI parts you add |
| Layer a real performance underneath | 12–18 dB below the AI track | Your own voice or instrument, matched in key and tempo, with matching reverb |
| Formant shift | 1–3% | Subtle; changes tone without changing pitch |
| Short room reverb | ~0.5–1.0 s | Puts parts in a shared space |

The millisecond and dB figures are one community guide's suggestions, not measured standards. Use them as a starting range.

**Add-libs and vocal chops:** our logs show Suno adds chopped and pitched vocals we didn't ask for. If they fit, keep them as ear candy, panned wide. If they clutter, mute them on the vocal stem.

**Layering for signature sound:** add one real or separately generated element the AI track lacks (a log drum, a cowbell lead, a live percussion loop). Round E missed drift phonk because there was no cowbell, and adding one in the DAW would be the direct fix.

## 10. Mastering and loudness targets per platform

Streaming services turn loud masters **down**. A louder master doesn't play back louder; it just has less dynamics (`research-notes.md`; [Spotify for Artists](https://support.spotify.com/us/artists/article/loudness-normalization/)).

| Destination | Integrated loudness | True peak | Status |
| --- | --- | --- | --- |
| **Spotify** | **−14 LUFS** (Normal, default). Listener options: Loud −11, Quiet −19 | Below **−1 dBTP**; below **−2 dBTP** if the master is louder than −14 LUFS | **Official** ([Spotify for Artists](https://support.spotify.com/us/artists/article/loudness-normalization/)) |
| **Apple Music** (Sound Check) | About **−16 LUFS** | −1 dBTP commonly cited | Industry-reported; Apple publishes no LUFS figure on the pages checked ([nolanlabs, Nov 2026](https://nolanlabs.io/blog/loudness-targets-by-platform), [forasoft, Nov 2026](https://www.forasoft.com/learn/audio-for-video/articles-audio/lufs-targets-per-platform-2026)) |
| **YouTube / YouTube Music** | About **−14 LUFS** | −1 dBTP commonly cited | Observed convention; YouTube publishes no number ([nolanlabs](https://nolanlabs.io/blog/loudness-targets-by-platform), [WaveDivision](https://www.wavedivision.audio/blog/streaming-platform-loudness-targets)) |
| **Audius** | No normalization found | Leave headroom for transcoding | Community (Reddit r/audius, Audius-affiliated [Audio Prime](https://audioprime.substack.com/p/maximizing-audio-quality-for-your)). Your uploaded level is what listeners hear |
| **WaveWarZ battle upload** | No published spec found | Keep true peak ≤ −1 dBTP | Unknown; check the upload rules |

**Details worth knowing:**

- Spotify's **Loud** mode uses a limiter (around −1 dB) when boosting quiet tracks. A master with no headroom can get squashed there ([forasoft](https://www.forasoft.com/learn/audio-for-video/articles-audio/lufs-targets-per-platform-2026), citing Spotify help).
- Spotify only boosts quiet tracks as far as 1 dB of headroom allows ([nolanlabs](https://nolanlabs.io/blog/loudness-targets-by-platform)).
- **Audius** streams at 320 kbps MP3, 48 kHz. Upload lossless WAV/FLAC at 48 kHz to avoid resampling and re-encoding losses. Audio Prime suggests a final limiter ceiling between −0.3 and −0.8 dB for the Audius transcode ([Audio Prime, 2022](https://audioprime.substack.com/p/maximizing-audio-quality-for-your)). That's older guidance. With Spotify's −1 dBTP rule, a **−1 dBTP ceiling is the safer single choice** for one master that goes everywhere.

**One-master recommendation:** about **−14 LUFS integrated, true peak ≤ −1 dBTP**. Apple will turn it down slightly (~2 LU). Audius plays it as is. If a genre expects louder (club, phonk, DnB), you can push hotter, but keep true peak ≤ −2 dBTP for Spotify and accept that streaming turns it down. Club playback isn't normalized, so a DJ version can be louder.

**Metering:** use an integrated LUFS meter and a true-peak meter on the final bounce. Check the loudest section, not just the average.

## 11. Listening checks

- Headphones, small speakers, a phone speaker, and ideally a car or club system.
- Mono check.
- Level-matched reference.
- First-8-seconds test: play the opening to someone who hasn't heard it ([Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/)).
- If it only works slammed into the limiter, fix the mix (`SKILL.md`).

## 12. Release checklist

- [ ] WAV export (not MP3) and stems, named `<song>-gen<N>-<clip>-<stem>.wav`.
- [ ] Stems sum checked against the original.
- [ ] Artifacts diagnosed and repaired; cleanup checked by listening to the removed signal.
- [ ] Arrangement fixed: DJ intro/outro length, repeats, ending.
- [ ] Low end: kick/bass separated, sub mono.
- [ ] Vocal: de-essed, metallic spots cut, baked reverb handled.
- [ ] Stereo width with mono check.
- [ ] Reference matched at equal loudness.
- [ ] Master: ~−14 LUFS integrated, ≤ −1 dBTP (≤ −2 dBTP if hotter).
- [ ] Listened on headphones, phone, small speakers.
- [ ] Logged in the generation file's Post-production table and `songs/INDEX.md`.
- [ ] Rights: commercial use depends on the plan and download terms in effect when the song was made. See the licensing notes in [Blake Crosley](https://blakecrosley.com/guides/suno) and Suno's terms. Nothing is published without the artist's go.

## Sources

**Official**

- [Suno: How do I get stems?](https://help.suno.com/en/articles/13925185) · [Suno blog: Stem Separation improvements](https://suno.com/blog/stem-separation-updates) · [Suno: Advanced Stem Separation](https://help.suno.com/en/articles/12702337)
- [Suno: Remove FX (Get Dry) in Studio](https://help.suno.com/en/articles/13671105)
- [Suno: Replace Section](https://help.suno.com/en/articles/3271873)
- [Udio: UMG partnership changes (downloads disabled)](https://help.udio.com/en/articles/12683565-changes-associated-with-the-universal-music-group-umg-partnership)
- [Spotify for Artists: Loudness normalization](https://support.spotify.com/us/artists/article/loudness-normalization/)

**Community / third-party**

- [Dubspot: How to mix AI-generated stems (Jun 2026)](https://blog.dubspot.com/mixing-ai-generated-stems-2026)
- [Peak-Studios: Mixing Suno stems](https://www.peak-studios.de/en/suno-stems-mixen/)
- [Intrect: How to remove Suno shimmer (Oct 2026)](https://intrect.io/blog/remove-shimmer-ai-vocals/) (vendor blog)
- [SunoFix: Fix harsh highs in AI music](https://sunofix.app/fix-harsh-highs-ai-music/)
- [Melodex: How to make AI music sound less robotic (Jun 2026)](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/)
- [HideMySong: Humanize synthetic singing before upload (Aug 2026)](https://hidemysong.com/blog/generative-ai-vocals-humanize-synthetic-singing-before-upload) (only the cleanup-order and performance points are used here)
- [nolanlabs: Loudness targets by platform (Nov 2026)](https://nolanlabs.io/blog/loudness-targets-by-platform)
- [forasoft: LUFS targets per platform 2026](https://www.forasoft.com/learn/audio-for-video/articles-audio/lufs-targets-per-platform-2026)
- [WaveDivision: Streaming loudness targets 2026](https://www.wavedivision.audio/blog/streaming-platform-loudness-targets)
- [Audio Prime: Maximizing audio quality on Audius (2022)](https://audioprime.substack.com/p/maximizing-audio-quality-for-your)
- [Blake Crosley: Suno guide](https://blakecrosley.com/guides/suno)
