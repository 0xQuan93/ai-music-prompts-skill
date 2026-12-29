# Prompt engineering deep dive (Suno v6, Udio)

Research notes, 7 Dec 2026. Goes deeper than the "Prompt structure" section of [`SKILL.md`](../SKILL.md): how to build a style prompt, how descriptors are ordered and weighted, metatags, lyric formatting, the controls around the prompt, artist-name filtering, an iteration workflow, and failure modes. Each claim is labeled:

- **Official**: Suno or Udio help center, blog or release notes.
- **Community**: third-party guides or blogs. Useful, but not confirmed by the platform.
- **Our logs**: our own v6 generations in [`generations/`](../generations/).

Pre-v6 guides are flagged. Suno retired every model before v6 on 9 Sep 2026 ([What's new in v6?](https://help.suno.com/en/articles/13924801)), and Suno has not published tag guidance for v6, so test tags on v6 before relying on them.

## 1. Where each instruction goes

Suno Custom mode splits your input into separate places. Put each instruction in the place built for it; anything buried in prose competes with the rest of that field ([Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/), community).

| Place | What goes there | What fails there |
| --- | --- | --- |
| **Styles** | Genre and subgenre, tempo, instruments and how they're played, production era, vocal type, mood as sound, arrangement contrast | Story or plot, negations ("no drums"), mixing jargon, artist names |
| **Lyrics** | The words to be sung, section tags, short cues for one section | Global sound direction |
| **Exclude** (Advanced Options) | Instruments, styles, vocal types to keep out ([Suno Exclude help](https://help.suno.com/en/articles/3161921), official) | Anything you want included |
| **Sliders** (Weirdness, Style Influence, Variety) | How literally and how conventionally Suno follows the Styles field | Any content |

For instrumentals, use the **Instrumental toggle**. It's a setting, where "no vocals" in text is only a suggestion ([Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/); [Blake Crosley](https://blakecrosley.com/guides/suno)). For vocal gender, Suno documents a **Vocal Gender** setting (Male / Female) under Advanced Options; refine it with Style terms like "gritty male vocal" ([Blake Crosley](https://blakecrosley.com/guides/suno), citing Suno help).

## 2. Style prompt anatomy

### 2a. Order

`SKILL.md` front-loads identity. A more detailed order from [Session Sheet](https://sessionsheet.com/blog/suno-sound-like-an-artist) (community, Nov 2026):

```text
[genre tag], [BPM].
[era / production colour — one phrase].
[lead vocal: timbre, register, delivery, stacked or not — a voice type, never a person].
[drums: what they play, how they feel].
[bass: the part and its job].
[2–4 signature parts; where things sit in the mix].
[arrangement contrast and one emotional undertow].
```

**Does order matter?** Community guides say earlier terms carry more weight ([Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/), [Blake Crosley](https://blakecrosley.com/guides/suno)). Suno doesn't document this. Our logs support it for the genre identity: in Gen 2, moving house to the front of the identity line raised house verses from 0 of 4 to 2 of 4. In Round E, the drift phonk cowbell sat on line 3 and the genre missed on both takes. Practical rule: **whatever was missing last time goes first this time.**

### 2b. Count and weight

- **4–7 descriptors** is a commonly reported sweet spot. Fewer than 4 lets Suno default to the most popular version of the genre; past 7–8, descriptors compete and the result gets muddy ([Blake Crosley](https://blakecrosley.com/guides/suno), V5.5-era; [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/)). Another community figure suggests about 8–15 (see `research-notes.md`). Treat 5–8 concrete descriptors as the working range.
- Repeating a concept ("emotional, deeply emotional, melancholic sadness") uses up slots without adding constraint.
- Keep the Styles total around 800 characters ([Session Sheet](https://sessionsheet.com/blog/suno-sound-like-an-artist), community). Earlier community figures put the limit near 1,000. Check the current UI.
- **Micro-genre beats macro-genre.** A narrow tag gives a smaller, more distinctive cluster to draw from. But if a weak, obscure tag sits next to a dominant one, the dominant one usually wins unless you reinforce the weak side with instruments and era, or push the dominant genre into Exclude ([Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/)).
- **Describe the instrument and how it's played:** "soft upright piano with audible finger noise" rather than "piano". Playing techniques (fingerstyle, muted, bowed, palm-muted, brushed) carry more information than the instrument name alone.
- **Era is a compressed production instruction:** "late 1990s recording character" does the work of several adjectives. Don't pair an era that fights the tempo.
- **Emotion as texture, not praise.** "Bittersweet", "warm" and "tense" shape harmony and tone. "Beautiful", "epic", "emotional" and "high quality" push toward the broadly appealing average.

### 2c. Before and after (community example, rewritten)

| Weak | Stronger |
| --- | --- |
| `rock, energetic` | `Garage rock, 145 BPM, raw and aggressive, distorted bass, room-mic drums, shouted male vocals, lo-fi production` |
| `a beautiful, dreamy, emotional, cinematic lo-fi hip hop track` | `Lo-fi hip hop, 84 BPM, melancholic and focused, dusty Rhodes piano, soft boom-bap drums, vinyl texture` |
| `country hip-hop fusion` | `Dark trap, 140 BPM, heavy 808s, with nylon-string guitar runs between bars, cajon on two and four` |

Based on [Blake Crosley](https://blakecrosley.com/guides/suno), [APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates) and [Brahmstorm](https://brahmstorm.com/blog/suno-genre-blending-prompts-that-actually-work/).

### 2d. Genre blending: base + accent

Two genres at equal weight get averaged. Pick a **base** that owns the drums, tempo and production, and an **accent** that contributes one signature instrument or chord colour. Blend two genres, not three; use one tempo; add one shared mood word; avoid the words "fusion" and "meets" ([Brahmstorm](https://brahmstorm.com/blog/suno-genre-blending-prompts-that-actually-work/), [Paddy Studio](https://paddystudio.com/blog/blend-two-genres-in-suno/), [MidassAI](https://blog.midassai.com/en/blog/suno-v55-genre-fusion-prompt-recipes/), all community). More in [`existing-notes-compiled.md`](existing-notes-compiled.md#2e-genre-blending-base--accent).

## 3. Metatags and structure

### 3a. Rules

- Tags go in **Lyrics**, each alone on its own line, directly before the section it controls. They're case-insensitive ([Learn STEM Lab](https://learnstemlab.com/suno-ai-song-control-metatags-guide), community; matches `SKILL.md`).
- Suno's web **Lyrics Editor** (July 2026) lets you add structure labels like Verse and Outro through the interface. That's the same job bracket tags do ([Blake Crosley](https://blakecrosley.com/guides/suno)).
- Keep tag names consistent. If you use `[Build]` once, don't switch to `[Build-Up]` later ([APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates)).
- **Give each section one job** (community). An overloaded tag like `[Chorus: full energy, minimal instruments, quiet and powerful, huge festival drop, intimate vocals]` contradicts itself.
- **Script the escalation.** Suno tends to repeat sections uniformly. Say what each repeat *adds* ([APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates)):

```text
[Verse 1: base arrangement, dry close vocal]
[Chorus: adds stacked chants]
[Verse 2: adds counter-melody on synth]
[Chorus: adds stacked chants + wider pads]
[Bridge: drops to bass and vocal]
[Final Chorus: adds distorted drums, biggest version]
```

- **Boundary cues** for sections that bleed into each other: `[Chorus: hard cut from verse]`, `[Bridge: drums drop for one bar before entry]` (community).
- Tags are **biases, not switches**. Our logs: `[Instrumental Break: ... no vocals]` lowered the vocal share but didn't remove vocals. Udio's help also says tags are hints and the model makes the call (reported by [Paul Breit](https://blog.paulbreit.com/udio/), citing Udio help).

### 3b. Tag reference (extensions to `SKILL.md`)

`SKILL.md` already lists the core structure and delivery tags. Extra tags reported by community catalogs:

| Group | Tags |
| --- | --- |
| Structure | `[Post-Chorus]`, `[Hook]`, `[Interlude]`, `[Breakdown]`, `[Refrain]`, `[Tag]`, `[Coda]` |
| Dynamics | `[Silence]`, `[Crescendo]`, `[Decrescendo]` |
| Vocal | `[A cappella]`, `[Humming]`, `[Chant]`, `[Call and Response]`, `[Group Vocals]`, `[Melismatic]`, `[Breathy]`, `[Shouting]`, `[Narration]`, `[Scat]` |
| Vocal effects | `[Phone Vocals]`, `[Lo-Fi Vocals]`, `[Vocoder]`, `[Distorted Vocals]` |

`[Silence]` gives complete silence. Only use it when you want a true gap. **Parentheses are backing vocals and are always sung.** Don't put directions in them ([SongSmith](https://songsmith.studio/blog/suno-lyric-formatting-symbols); Udio official).

## 4. Lyric formatting tricks

From [SongSmith punctuation](https://songsmith.studio/blog/suno-punctuation-is-rhythm), [SongSmith symbols](https://songsmith.studio/blog/suno-lyric-formatting-symbols) and [AceTagGen](https://acetaggen.com/blog/vocal-trick-sheet-make-suno-sing-like-you-imagine) (community, not verified by us on v6):

| Want | Write |
| --- | --- |
| A held, vibrating note | `freedom~` |
| A stretched syllable | `fa-a-a-alling` |
| A long fade-out hold | `whispers............` then `[Fade Out]` |
| A stutter | `I-I-I can't believe` (2–3 repeats) |
| Emphasis on one word | `We rise TOGETHER` (1–3 caps words per section) |
| A spoken aside inside a sung line | `He said "you were never here"` |
| A backing answer | `patch it live (patch it live)` |
| Space before a big chorus | an ellipsis at the end of the previous line, or an empty line before `[Chorus]` |
| Rushed delivery | break long lines; keep lines under 10–12 words |

**Pronunciation:** respell phonetically, hyphenate syllables, spell acronyms out. Udio documents this (official, [Prompt Like a Master](https://help.udio.com/en/articles/10716541-prompt-like-a-master)). Our logs: "The ZAO" was sung "ZAY-oh" and "Desire" until we spelled it "The Zow", which landed 3 of 4 in Round D.

**Lyric craft:** Quan's house default is vibe-first (mouthfeel over plot). Phoenix / Thomas Mars craft (sound before explanation, concrete images, leave the connecting tissue out, one plain hook) is the fix when drafts go plotty — see [`existing-notes-compiled.md`](existing-notes-compiled.md#1b-the-phoenix--thomas-mars-lyric-approach) and `SKILL.md`.

## 5. Controls around the prompt

| Control | What it does | Source | How we use it |
| --- | --- | --- | --- |
| **Weirdness** (Safe → Chaos) | How conventional the musical choices are; 50% is the expected result | [Suno sliders help](https://help.suno.com/en/articles/6141377) (official) | Our logs: 0.35 didn't fix repetition or artifacts. Keep 0.5 unless exploring |
| **Style Influence** (Loose → Strong) | How closely the output follows Styles | Suno sliders help (official) | Our logs: 0.95 made vocals busier and more artifact-prone than 0.8. **0.8 is our default** |
| **Variety** (v6) | Rewrites your style prompt to add variation; set to 0 to keep your Style text as written | [v6 FAQ](https://help.suno.com/en/articles/13924481) (official) | 0 for deliberate prompts |
| **Audio Influence** | How strongly uploaded audio anchors the generation; appears with audio uploads | [Blake Crosley](https://blakecrosley.com/guides/suno) | For covers and audio-seeded songs |
| **Max Mode** | Spends more compute per generation; listed for songs over ~2 min, close covers, style transfer, vocal/style consistency | [v6 FAQ](https://help.suno.com/en/articles/13924481) (official) | Costs extra credits; we haven't used it |
| **Exclude** | Keeps instruments, genres, elements out | [Suno Exclude](https://help.suno.com/en/articles/3161921) (official) | Write bare terms ("vocal chops"), not "no vocal chops". Reduces, doesn't forbid |
| **Personas** | Save the vocal + style essence of a Suno song for reuse | [Suno Personas](https://help.suno.com/en/articles/3484161) (official) | For a consistent artist sound across rounds |
| **Voices** | Your own recorded or uploaded singing voice (verified) | [Suno Voices FAQ](https://help.suno.com/en/articles/11362433) (official) | Only your own voice |
| **Custom Models** | Tune v6 on at least 6 of your own tracks; up to 3 models | [Blake Crosley](https://blakecrosley.com/guides/suno), citing Suno | Keep training tracks in one lane |

Change one slider at a time. Moving two at once tells you nothing about which caused the difference.

### Fixing a take instead of regenerating

- **Replace Section** (Pro/Premier): select a region, edit its lyrics or prompt, recreate it. You get two versions, and Suno then builds a new full song with that section updated ([Suno help](https://help.suno.com/en/articles/3271873), official).
- **Plain-language edits** (v6): "Change the chorus so it's sung by a gospel choir", "Change the lyric from 'love' to 'light'" ([v6 FAQ](https://help.suno.com/en/articles/13924481), official).
- **Extend** for more length; **Cover** to restyle while keeping the melody; **Remaster** for a mix/character pass (see `SKILL.md`).
- **MIDI input** (Nov 2026): drop a `.mid` file on Create and describe the instrumentation, e.g. "Transform this MIDI into a string quartet. Use the notes and chord progressions exactly as they appear" ([Blake Crosley](https://blakecrosley.com/guides/suno), citing Suno). A route from a DAW sketch into Suno.
- **Suno Bridge** (beta, Nov 2026): generate parts into an Ableton Live 12 session on Mac ([Blake Crosley](https://blakecrosley.com/guides/suno), citing Suno).

### Stems (paid)

[Suno: How do I get stems?](https://help.suno.com/en/articles/13925185) (official, Sep 2026):

| Mode | Output | Cost | Plan |
| --- | --- | --- | --- |
| Auto Split | Up to 12 stems | 50 credits | Pro, Premier |
| Split from Mix | One instrument or vocal + everything else | 10 credits per stem | Pro, Premier |
| Advanced Split | Pick from ~100 instruments | 10 credits per stem | Premier |

Suno says its new stem separation **regenerates** each stem rather than carving up the mix, which it describes as cleaner and free of spill ([Suno blog, Jun 2026](https://suno.com/blog/stem-separation-updates)). Treat that as the vendor's claim. Always check that the stems sum back to the original (see [`production-post-processing.md`](production-post-processing.md)).

## 6. BPM and key

- **BPM:** community sources call a BPM number approximate guidance ([Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/)). Our v6 logs: the stated BPM landed within 2 BPM every time, so for us it's the most reliable control. Still measure the result before tempo-mapping in a DAW.
- **Key:** naming a key ("C minor", "minor-key") is a community pattern ([APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates)). Suno doesn't document key control. Our logs noted that almost every track came back minor. If key matters for DJ mixing, check it after generation (Camelot) and fix with pitch tools in the DAW, not by re-prompting.

## 7. Artist names and the generic "AI sound"

- **Artist names are blocked.** Typing one either gets rejected or is ignored, and the model falls back to its idea of the genre ([Session Sheet](https://sessionsheet.com/blog/suno-sound-like-an-artist), [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/), community). Our logs: one Round B call was rejected by Suno's copyright filter (not charged).
- **Translate the reference** into the six parts in section 2a: genre + BPM, era, vocal type, drums, bass, signature parts and mix, then Exclude.
- **Describe a voice type, not a person** ("soft, breathy alto"). This repo's rule: no voice cloning of living artists.
- **Avoiding the generic sound at the prompt stage:**
  - Use praise words sparingly ("masterpiece", "radio ready"). They pull toward the average.
  - Ask for **imperfection cues**: "slight breath between phrases", "subtle pitch drift on sustained notes", "room tone", "imperfect take, emotional delivery" ([Melodex](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/), community). Our logs found the model adds its own space and processing to exposed vocals, so these may not come through dry.
  - Ask for **contrast**: subtractive sections, dropouts, a texture change on the last chorus.
  - Use **Personas / Custom Models** for a consistent signature across songs (community; see section 5).
- The rest of the "sounds AI" problem is fixed **after** generation. See [`production-post-processing.md`](production-post-processing.md).

## 8. Iteration workflow

Adapted from the `SKILL.md` working loop and [Blake Crosley](https://blakecrosley.com/guides/suno):

1. **Brief in one sentence:** genre, tempo, purpose (battle, DJ set, stream intro), one emotional tension.
2. **Write Styles** in the section 2a order, 5–8 descriptors. Put the signature sound first.
3. **Write Exclude:** a handful of bare terms for what the model keeps adding.
4. **Write Lyrics** with section tags, hook first, short lines, escalation scripted per chorus, phonetic spellings for names.
5. **Settings:** v6, Variety 0, Style Influence ~0.8, Weirdness 0.5.
6. **Generate** one call (2 clips). Listen on headphones and a phone.
7. **Diagnose** with the failure table below. Change **one variable**.
8. **Repair** a near-miss with Replace Section, a plain-language edit, Extend, or a Cover, rather than regenerating the whole song.
9. **Export** WAV and stems, then finish in the DAW.
10. **Log** inputs, settings, takes and lessons in `generations/`.

## 9. Failure modes and fixes

| Symptom | Likely cause | Fix | Evidence |
| --- | --- | --- | --- |
| Generic "genre wallpaper" | Fewer than ~4 real descriptors, or loose Style Influence | Add instrument, drum, bass and era detail; raise Style Influence toward 0.8 | Community |
| Wrong genre dominates | Genre listed second, or a broad tag next to a niche one | Put the wanted genre first; reinforce with its signature instrument; Exclude the dominant genre | Community; our Round E |
| Unwanted element keeps appearing | "no X" written in Styles, or Exclude only reduces | Move it to Exclude as a bare term; if it persists, cut it in post | Official Exclude; our logs |
| Vocals on an instrumental | Relied on text instead of the toggle | Instrumental toggle + Exclude vocals | Community |
| Too many vocals / vocal chops | Model fills space; long lyric | Short lyric, instrumental tags, Exclude vocal processing, cut chops in the DAW | Our logs |
| Extra hook repeats | Model stretches hooks | Write the hook fewer times; cut repeats in post. Weirdness 0.35 didn't help | Our logs (Round C, D) |
| Reverb on "raw close vocal" | Model adds space to exposed vocals | Dry the vocal in post (Remove FX in Studio, or de-reverb) | Our logs; [Suno Remove FX](https://help.suno.com/en/articles/13671105) (official) |
| Short DJ intro/outro | Model ends or starts on vocals | Fix in a DAW by looping drums-only bars to 16/32 | Our logs (Round B, D) |
| Mispronounced name | Spelling read literally | Phonetic respelling; regenerate the section | Udio official; our Round D |
| Song ends abruptly / runs on | No end cue | `[Outro]` + `[End]` | Community |
| Style changed from what you typed | Variety above 0, or v6-wild selected | Variety 0; use v6 for tight briefs | [v6 FAQ](https://help.suno.com/en/articles/13924481); [Blake Crosley](https://blakecrosley.com/guides/suno) |
| Generation rejected | Artist name or filtered word | Remove the name; describe the sound; test word by word | Our Round B; community |
| Busy, artifact-prone vocals | Style Influence too high | Lower to ~0.8 | Our logs (Gen 2) |

## 10. Udio

**Official prompting** ([Prompt Like a Master](https://help.udio.com/en/articles/10716541-prompt-like-a-master)): one Prompt field with topic + tags; repeat a word to emphasize it; era and scene prompts; **Style Reduction** as the negative channel; **Manual Mode** for exact tags; structure tags and `[Scream]`, `[Guitar Solo]` in custom lyrics; parentheses for backing vocals.

**Extend and Remix** (official help): [Extend](https://help.udio.com/en/articles/10732568-extend-your-song) adds sections before or after a track (up to 10 sections). [Remix](https://help.udio.com/en/articles/10694179-remixing-your-music) has a **Variance** slider: low keeps the structure with small tweaks, high can change the song completely. For tracks 32 seconds or longer you can remix just a 32-second section.

**Downloads are disabled.** Since Udio's UMG partnership (29 Oct 2025), downloading audio, video and stems is disabled ([Udio help](https://help.udio.com/en/articles/12683565-changes-associated-with-the-universal-music-group-umg-partnership), official). A third-party review checked Udio's terms in Sep–Nov 2026 and reports they restrict use to personal, non-commercial purposes ([Paul Breit](https://blog.paulbreit.com/udio/), [Peak-Studios](https://www.peak-studios.de/en/suno-stems-mixen/)). **For release-bound WaveWarZ tracks, Suno is the practical choice** until Udio's download and terms situation changes. Check the current terms before relying on Udio for anything public.

## 11. Copy-paste templates

### A. WaveWarZ battle track (club hybrid)

**Styles**

```text
Jersey club x house, 138 BPM.
Late-2010s Newark club production, dry and punchy.
Confident sung-chant male lead, close and dry, clear words, crowd answers on the hook.
Bouncing triplet kick pattern on the drops, steady four-on-the-floor in the verses, syncopated hats.
Rubbery sub bass locked to the kick, tight mono low end.
One siren synth riff as the signature, bright detuned stab.
Drums cut one bar before each drop; final drop wider and heavier. Competitive, nocturnal.
```

**Exclude:** `vocal chops, pitch-shifted vocals, long hall reverb, repetitive chant loops, ballad, trap 808 glides`

**Lyrics**

```text
[Intro: drums only, 16 bars, kick and hats]

[Verse 1: four-on-the-floor, dry close vocal]
...

[Pre-Chorus: drums cut, rising claps]
[Drop: triplet kick bounce, siren riff]
[Chorus: single clear voice, crowd answers once]
...
(answer)

[Verse 2]
[Bridge: no drums, bass and vocal]
[Build: triplet kicks rising]
[Final Chorus: wider, heavier]
[Outro: drums only, 16 bars]
[End]
```

Expect to build the 16-bar DJ intro and outro in the DAW; our logs show Suno gives 6–9 bars.

### B. Sound reference without a name

For when someone says "make it sound like [an artist]". Fill in the six parts and drop the name:

```text
[genre], [BPM]. [era + recording colour].
[voice type + delivery]. [drums + feel]. [bass + job].
[signature part 1], [signature part 2]. [mix placement].
```

### C. Genre blend

```text
[BASE: drums + tempo], [BASE drum/bass detail], [BPM],
with [ACCENT] [one signature instrument or chord style],
[one shared mood word], [vocal style]
```

## 12. Pre-generation checklist

- [ ] Styles has sound words only: no story, no "no X", no artist names.
- [ ] 5–8 concrete descriptors; the signature sound is near the front.
- [ ] One base genre; at most one accent.
- [ ] Exclude lists a few bare terms for what the model keeps adding.
- [ ] Lyrics: section tags on their own lines, one job per section, escalation scripted.
- [ ] Hook written once or twice, not four times.
- [ ] Names spelled phonetically.
- [ ] Parentheses used only for backing vocals.
- [ ] Variety 0; Style Influence ~0.8; Weirdness 0.5.
- [ ] One variable changes from the last round; the change is logged.

## Sources

**Official**

- [Suno: What's new in v6?](https://help.suno.com/en/articles/13924801)
- [Suno v6 FAQ](https://help.suno.com/en/articles/13924481)
- [Suno: Exclude](https://help.suno.com/en/articles/3161921)
- [Suno: Creative sliders](https://help.suno.com/en/articles/6141377)
- [Suno: Replace Section](https://help.suno.com/en/articles/3271873)
- [Suno: How do I get stems?](https://help.suno.com/en/articles/13925185) · [Suno blog: Stem Separation improvements](https://suno.com/blog/stem-separation-updates)
- [Suno: Remove FX (Get Dry) in Studio](https://help.suno.com/en/articles/13671105)
- [Udio: Prompt Like a Master](https://help.udio.com/en/articles/10716541-prompt-like-a-master) · [Udio: Extend](https://help.udio.com/en/articles/10732568-extend-your-song) · [Udio: Remix](https://help.udio.com/en/articles/10694179-remixing-your-music) · [Udio: UMG partnership changes](https://help.udio.com/en/articles/12683565-changes-associated-with-the-universal-music-group-umg-partnership)

**Community**

- [Agent Pock: Suno prompting and advanced controls](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/)
- [Blake Crosley: Suno tags and meta tags reference](https://blakecrosley.com/guides/suno)
- [Session Sheet: Sound like an artist without using their name](https://sessionsheet.com/blog/suno-sound-like-an-artist)
- [SongSmith: Punctuation is rhythm](https://songsmith.studio/blog/suno-punctuation-is-rhythm) · [SongSmith: Lyric formatting symbols](https://songsmith.studio/blog/suno-lyric-formatting-symbols)
- [AceTagGen: Vocal trick sheet](https://acetaggen.com/blog/vocal-trick-sheet-make-suno-sing-like-you-imagine)
- [Learn STEM Lab: Metatags guide](https://learnstemlab.com/suno-ai-song-control-metatags-guide)
- [APIPASS: Prompt hacks](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates)
- [Brahmstorm](https://brahmstorm.com/blog/suno-genre-blending-prompts-that-actually-work/) · [Paddy Studio](https://paddystudio.com/blog/blend-two-genres-in-suno/) · [MidassAI](https://blog.midassai.com/en/blog/suno-v55-genre-fusion-prompt-recipes/) (genre blending)
- [Melodex: How to make AI music sound less robotic](https://melodex.app/blog/how-to-make-ai-music-sound-less-robotic/)
- [Paul Breit: Udio in 2026](https://blog.paulbreit.com/udio/) · [Peak-Studios: Mixing Suno stems](https://www.peak-studios.de/en/suno-stems-mixen/)
