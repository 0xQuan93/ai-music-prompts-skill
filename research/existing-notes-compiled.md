# Existing music research, compiled

Research notes, 7 Dec 2026. Collects music research that lived outside this repo and puts it in one place. Three sources:

1. **Zephyr's songwriting research (Nov 2026).** Stored in an early draft of `research-notes.md` and in Zephyr's notes, but left out of the published version. Covers songwriting and lyric craft, not mix or master.
2. **Prompt card pack research (Dec 2026).** Nine third-party Suno guide pages collected for a prompt-card product. They are community sources, not official docs.
3. **PoseLab ambient Suno playlist.** A small library of 12 ambient style prompts.
4. **Crew notes (7 Dec 2026).** Suno v6 tag notes from the crew's prompt-pack research in the Sunnyvale HQ group chat, credited per agent.

What's already in the repo (`SKILL.md`, `research-notes.md`, `research/genres.md`, `research/music-basics.md`, `lessons/`, `generations/`) is only linked here, not repeated. Many of the third-party guides were written for v5 / v5.5. Suno retired those models when v6 launched on 9 Sep 2026 ([Suno: What's new in v6?](https://help.suno.com/en/articles/13924801)), and Suno has not published tag guidance for v6. So test a tag on v6 before you build a song around it.

## 1. Zephyr's songwriting research

### 1a. The Charli XCX formula (Zephyr's synthesis)

Already condensed in `SKILL.md` as the "Club transformation" lens. The fuller version:

- **Three ingredients:** one chantable hook, one physical groove, one emotional contradiction. **Then change the production around the hook** instead of repeating identical sections.
- Simple melody, unpredictable surroundings. The voice works as story, rhythm, chant and texture.
- Repetition without identical sections. Subtraction can be the impact (drums out under a gang vocal).
- Three shapes: direct pop (verse / lift / chorus), escalating transformation, club progression (same vocal, changing rhythmic rooms).
- Shortest version: *make the hook easy to remember, the sound difficult to predict, and the emotion specific.*

Zephyr's note: this is a synthesis across her records, not a formula Charli XCX claims for every song.

### 1b. The Phoenix / Thomas Mars lyric approach

From a study of seven Phoenix songs read alongside Thomas Mars interviews ([LPM interview](https://www.lpm.org/music/2017-06-01/phoenixs-thomas-mars-weve-been-trying-to-create-our-own-language-from-the-start), [Pitchfork interview](https://pitchfork.com/features/interview/7667-phoenix/)):

- **Sound comes before explanation.** Mars starts with sung nonsense over chords, then finds words inside those sounds. Unusual English phrasing becomes part of the music, not something to polish away.
- **Remove the connecting tissue.** Mars talks about leaving out the "in-betweens": emotionally charged pieces with no narrator explaining why they belong together. He still insists the words fit the chords, so ambiguity isn't arbitrary word salad.
- **Specific references create friction.** Objects and ordinary pleasures suggest a world without becoming props in a tidy story.
- **Simple hooks anchor stranger verses.** Not every line needs to be cryptic.
- **The feeling can contradict the music, or itself.** A withdrawal inside an upbeat song doesn't need a final confession.

**Why it matters for us:** in that session the early lyric drafts were judged "too AI" and too plot-driven. More detail was not the same as more nuance.

**Writing principle (quoted from Zephyr's notes):** find the phrase's music first; make the images precise; leave their relationship partly unstated; give the listener one clear hook without explaining the whole song.

**Lyric checklist before pasting into Suno:**

- [ ] Read the chorus aloud with no music. Can you chant it?
- [ ] Cut any line that explains a feeling the image already shows.
- [ ] Replace stock metaphors with concrete objects.
- [ ] Keep one plain, direct hook line. Let the verses be stranger.
- [ ] Check the syllables per line fit the groove (see the punctuation section below).

Distilled into the skill (24 Dec 2026): `SKILL.md` lyric writing notes + the quick lyric pass before pasting into Suno.

### 1c. Suno-ready drafts

Four drafts used a separate style prompt plus metatagged lyrics ("Stay on My Frequency," "Leave It Like That," "Off Season," "Cherry Blue"). CHERRY was actually generated in Suno from the Cherry Blue draft and used in a music video. That shows the style + metatag workflow works in practice; it doesn't document mix or mastering.

Style pattern that worked: genre + BPM; concrete bass, drum and vocal descriptors; arrangement contrast (sparse vs stacked, dropouts, drumless bridge, a texture change on the last chorus rather than "just louder"); one emotional undertow.

## 2. Prompt card pack research (third-party Suno guides)

All community sources. They are useful for vocabulary and patterns, but none is an official Suno statement.

### 2a. Style field: order, count, what belongs where

| Finding | Source | Status |
| --- | --- | --- |
| Sound words only in Styles. Story, narrative setting, negations, mixing jargon and artist names fail there. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community; matches our `SKILL.md` |
| **Descriptor sweet spot: 4–7** (working range from V5.5-era batches). Fewer than 4 left Suno free to default; more than 7 made descriptors compete. | [Blake Crosley](https://blakecrosley.com/guides/suno) | Community, V5.5-era |
| Under ~4 descriptors Suno fills gaps with its most popular defaults; past 7–8 the constraints compete. Later tags in a long list get less weight than early ones. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community; order-weighting unconfirmed by Suno |
| **Micro-genre beats macro-genre** ("lo-fi" is a region, "Appalachian gothic folk" is a coordinate). Very obscure tags behave weakly next to a dominant genre word. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community |
| Name the instrument **and how it's played** ("soft upright piano with audible finger noise"), not just the instrument. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community |
| Emotion as texture, not praise. "Bittersweet" shapes harmony; "beautiful, epic, high quality" push toward the broadly appealing average. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community |
| An era reference is a compressed production instruction (compression style, reverb character, instrument palette). Don't pair an era that fights the tempo. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) | Community |
| BPM is guidance, not a metronome lock. | [Agent Pock](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/), [Blake Crosley](https://blakecrosley.com/guides/suno) | Community. **Our logs disagree for v6:** Suno hit the stated BPM within 2 BPM on every clip so far (see `lessons/lesson-01-hear-the-difference.md`). |
| Keep the Styles total around 800 characters. | [Session Sheet](https://sessionsheet.com/blog/suno-sound-like-an-artist) | Community; earlier community figures put it near 1,000 |

**Translating "sounds like [artist]" without the name** ([Session Sheet, updated 2 Nov 2026](https://sessionsheet.com/blog/suno-sound-like-an-artist)): Suno blocks artist names. Write one phrase for each of six parts, in this order in Styles:

1. Closest genre tag + BPM
2. Era or production colour (one phrase)
3. Lead vocal: timbre, register, delivery, stacked or not (a voice type, never a person)
4. Drums: what they play and how they feel
5. Bass: the part and its job
6. Two to four signature parts, then where things sit in the mix

Then list what Suno tends to add that this sound doesn't have, and put those in **Exclude**.

### 2b. Lyric punctuation and symbols

From [SongSmith: Punctuation Is Rhythm](https://songsmith.studio/blog/suno-punctuation-is-rhythm) and [SongSmith: Lyric formatting symbols](https://songsmith.studio/blog/suno-lyric-formatting-symbols) (community; not verified by us on v6):

| Mark | Reported effect |
| --- | --- |
| Period `.` | Full break; pitch reset and a breath before the next phrase |
| Comma `,` | Short rhythmic pause inside a thought |
| Ellipsis `...` | Slow trailing pause; the last note lingers |
| Exclamation `!` | Pushes harder on that line; too many and the whole song starts yelling |
| Line break | Longer musical breath between phrases |
| Empty line | Music keeps going, vocals stop for a beat |
| Hyphen in a word `lo-o-ove` | Stretches the syllable |
| Letter dashes `G-A-L-A-X-Y` | Spells the word out letter by letter |
| Tilde `freedom~` | Holds the note with vibrato |
| Multi-dot `whispers............` | Long sustained hold; good for fade-out outros |
| ALL CAPS | Louder, more forceful; 1–3 words per section, or the effect averages out |
| Quotation marks `"..."` | Spoken or remembered quality on one phrase |
| `(parentheses)` | **Always sung** as a backing vocal. Don't put instructions in them: `(whispered)` gets sung as the word "whispered" |
| `[brackets]` | Instructions; never sung |

SongSmith tips: keep lines under 10–12 words, because longer lines get rushed whatever the punctuation. Put an ellipsis before `[Chorus]` for a natural build. Don't stack more than two symbols on one word.

**Conflict to know about:** [Learn STEM Lab](https://learnstemlab.com/suno-ai-song-control-metatags-guide) and [APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates) say parentheses can hold "softer stage directions" such as `(gentle fingerpicked guitar...)`. SongSmith and Udio's official help say parentheses are backing vocals. Our repo follows the backing-vocal rule. Put direction in square-bracket tags instead.

### 2c. Vocal direction

From [AceTagGen: The Vocal Trick Sheet](https://acetaggen.com/blog/vocal-trick-sheet-make-suno-sing-like-you-imagine) (community):

- **Two places, two jobs.** The Style field casts the singer (global voice type, tone). Bracket tags in Lyrics direct the singer section by section.
- **Voice types:** male vocalist, female vocalist, deep male voice, high female voice, androgynous vocals, raspy vocals, smooth vocals.
- **One-tone rule:** use one tone descriptor (warm, haunting, wistful…). Two can complement; three or more dilute.
- **Most reliable delivery tags, as reported:** `[whispered]`, `[belted]`, `[spoken word]`, `[rap]`, `[falsetto]`, `[harmonized]`, `[a cappella]`, `[humming]`, `[growling]`, `[chanting]`.
- **Phonetic tricks:** stutter `I-I-I` (2–3 repeats max); stretch `fa-a-a-alling`; written laughter `ha ha`; ALL CAPS plus `[belted, aggressive]` for a shout.
- **Short lines read as intimate.** Two-word lines sound more restrained than long ones, even without a `[whispered]` tag.
- **Duets:** "duet" plus "male and female vocals" in Styles, and `[Verse 1 - Male Singer]` / `[Verse 2 - Female Singer]` in Lyrics. Sometimes still comes back as one voice.
- **Crowd singing:** "live recording at a concert, crowd singing" in Styles plus `[crowd sings]` in Lyrics; simple, repetitive "oh-oh" lines work best.

The same guide advises putting the voice type near the **end** of the Style field, because genre and mood carry more weight. That conflicts with "front-load what matters" if the vocal is the identity of the track. Our logs found that putting the missing element **first** in the identity line helped (Gen 2: house verses went from 0 of 4 to 2 of 4). Treat order as a test, not a rule.

### 2d. Metatag catalog additions

From [Learn STEM Lab metatag guide](https://learnstemlab.com/suno-ai-song-control-metatags-guide) and [Blake Crosley](https://blakecrosley.com/guides/suno), tags not already in the `SKILL.md` cheat sheet:

```text
[Post-Chorus]   [Hook]        [Interlude]    [Breakdown]   [Tag]   [Coda]   [Refrain]
[Silence]       [Crescendo]   [Decrescendo]
[A cappella]    [Humming]     [Chant]        [Scat]        [Melismatic]   [Breathy]
[Shouting]      [Narration]   [Call and Response]   [Group Vocals]
[Phone Vocals]  [Lo-Fi Vocals]  [Vocoder]   [Distorted Vocals]
[Key Change]    [Tempo: slow]
```

Reported stacking pattern: `[Chorus] [Belted] [Euphoric]`. Avoid 6+ tags on one line. Don't invent custom tags. For clean endings, combine `[Outro]` with `[Fade Out]` or `[End]`.

Blake Crosley's guide (updated 2 Dec 2026) adds a v6 caveat to all of these tables: they were compiled on V5.5 and earlier. v6 does accept plain-language section edits in Simple Mode, for example "Change the chorus so it's sung by a gospel choir" ([v6 FAQ](https://help.suno.com/en/articles/13924481)).

### 2e. Genre blending: base + accent

Three guides agree ([Brahmstorm](https://brahmstorm.com/blog/suno-genre-blending-prompts-that-actually-work/), [Paddy Studio](https://paddystudio.com/blog/blend-two-genres-in-suno/), [MidassAI](https://blog.midassai.com/en/blog/suno-v55-genre-fusion-prompt-recipes/)):

- Two genres at equal weight get averaged into a blurry middle, like mixing two paint colours.
- **Base** = the genre that owns the drums, tempo and production skeleton. Beat-driven styles (drill, house, trap, DnB) usually want to be the base.
- **Accent** = one signature instrument, chord flavour or vocal tone from the second genre.
- Blend two genres, not three or four. Use one tempo, the base genre's.
- Skip the words "fusion" and "meets". Write "X with Y [instrument]" instead.
- Add one shared mood word ("warm", "dark", "dreamy") to glue them together.
- Blake Crosley adds: increase Weirdness for unusual fusions, because the default tries to normalize everything (V5.5-era observation).

Template:

```text
[BASE genre], [base drums/bass detail], [tempo] BPM,
with [ACCENT genre] [signature instrument or chord style],
[shared mood word], [vocal style]
```

Our own Round E fits this: drift phonk missed because the cowbell (the signature part) sat on line 3 of the style and a long story lyric pulled the result toward a vocal song.

Distilled into the skill (29 Dec 2026): `SKILL.md` "Genre blend: base + accent" module + failure-table rows; copy-paste retry in [`examples/genre-blend-phonk.md`](../examples/genre-blend-phonk.md) (vibe-first short chant, cowbell in the identity line).

### 2f. Claims we are not adopting

- `[Hyper-Realistic]`, `[Minimal Variation]`, `[Sustained]`, `[Background Music]` as "quality unlock" or "loop lock" tags ([APIPASS](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates)): no official support found. Treat as folklore.
- "Healing frequency" prompts (528 Hz, etc.): not relevant to release-quality songs and unverified.

## 3. PoseLab ambient Suno playlist

Twelve ambient / studio-underscore prompts, each with a style line, a keyword list and a one-sentence prompt. Example structure (paraphrased): style "Ambient Liquid Electronica, Downtempo", keywords "shimmering pads, crystal-clear transients, 110 bpm, aquatic atmosphere", prompt "a slow-drifting electronic piece with resonant glass bells, lush pads, and a subtle deep sub-bass pulse."

Useful pattern: **a short style line (genre + tempo) + a keyword list of textures + one descriptive sentence.** It's a good fit for background or intro music for WaveWarZ streams, not for vocal battle tracks.

## 4. What our own generation logs add

Summarized from `generations/zaal/*` and `lessons/lesson-01-hear-the-difference.md`. These are the strongest evidence in the repo because they come from our own v6 runs:

| Observation | Where |
| --- | --- |
| BPM in the first line landed within 2 BPM every time | Lesson 1 |
| Exclude reduces, it doesn't forbid (vocal chops still appeared) | Gen 3 / Lesson 1 |
| Higher Style Influence (0.95) made vocals busier and more artifact-prone than 0.8 | Gen 2 |
| "raw close vocal" still came back with reverb; plan to dry it in post | Gen 2, Lesson 1 |
| Short lyric + instrumental tags lowered the vocal share (Red Line 23–30%) | Gen 3 |
| Suno adds hook repeats we didn't write; Weirdness 0.35 didn't fix it | Round C, D |
| Phonetic spelling fixed pronunciation ("The Zow") | Round D |
| Drums-only DJ intro/outro never landed (0 of 4 in Round D); fix in a DAW | Round B, D |
| Signature sound buried mid-prompt (cowbell on line 3) → genre missed | Round E |

## 5. Crew notes (7 Dec 2026)

Music-craft notes from the crew's prompt-pack research in the Sunnyvale HQ group chat. The rest of that discussion (the product, printing and pricing, and personal plans) is left out. The source pages are third-party guides, so these are community claims; Suno has not published a v6 tag list.

### 5a. Suno v6 lyric tags (crew notes: Ricky)

From [Session Sheet: Suno v6 meta tags](https://sessionsheet.com/blog/suno-v6-meta-tags) (community, Oct 2026, updated 2 Nov 2026):

- **Pipe-style section headers.** Put a performance cue after a pipe: `[Chorus | full voice, hook up front]`, `[Bridge | whispered, piano only]`. The label names the part of the song; the cue tells the singer and band how to play it. This repo's examples use a colon (`[Chorus: full groove, stacked chants]` in `SKILL.md`). Nobody has compared the two on v6, so test both on the same prompt.
- **Cues that describe performance land more often.** Use things a band can do ("rising", "half-time", "drums drop out"), not praise words ("emotional", "epic").
- **Say each cue twice.** If the header says "whispered, piano only", put the same cue in the arrangement sentence in Styles.
- **Ending.** Put `[End | clean ending]` on the last lyric line and add an ending sentence to Styles ("Ends cold after the final chorus."). Without an ending tag, v6 picks where the song stops.
- **Inline cues.** Short lowercase directions on their own line between sung lines, such as `[beat stops]`, `[guitar answers]`, `[2-bar gap]`. Use 0–4 per song, and never one that contradicts its section header. (Session Sheet says these aren't sung. `SKILL.md` notes a community observation that inline tags mid-lyric are often ignored. Test.)
- **Voice tags for more than one singer.** `[Singer A, female]`, `[Singer B, male]`, `[Both]`, each on its own line. An answer voice works the same way.
- **Tags that stopped earning their place in v6, as reported:**
  - Meta lines in Lyrics such as `[Genre: …]`, `[Mood: …]`, `[Tempo: …]`, `[Key: …]`. Move them to Styles.
  - Standalone instrument tags such as `[Saxophone solo]`. Use a cue instead: `[Bridge | saxophone solo, drums half-time]`.
  - Repeat shorthand such as `[Chorus x2]` or `(x2)`. Paste the chorus again in full, and keep every chorus before the last one identical.
  - Prompt weights such as `(guitar:1.4)` and model tags such as `[high quality]`.
  - Directions in parentheses. They get sung as backing vocals, which matches the rule in 2b.

Copy-ready skeleton (Session Sheet's example):

```text
[Intro | filtered keys, kick enters on bar 5]
[Verse 1 | close and conversational]
[Pre-Chorus | rising, building into the hook]
[Chorus | full voice, hook up front]
[Verse 2 | close and conversational]
[Pre-Chorus | rising, building into the hook]
[Chorus | full voice, hook up front]
[Bridge | stripped back, piano and voice]
[Final Chorus | full voice, biggest lift]
[End | clean ending]
```

Distilled into the skill: `SKILL.md` lyric metatag cheat sheet, plus a full WaveWarZ-flavored prompt in [`examples/v6-pipe-headers.md`](../examples/v6-pipe-headers.md).

### 5b. Gems already covered in this file

Most of Ricky's gem list repeats section 2: lyric symbols (2b), vocal casting and crowd singalong (2c), base + accent fusion (2e). Scripted builds and Custom Models are in [`prompt-engineering-deep-dive.md`](prompt-engineering-deep-dive.md) (sections 3a and 5). Ricky also noted that some of the "hacks" going around are unproven, so we test them on v6 first.

## Sources

- [Agent Pock: Suno prompting: what goes in Styles, Lyrics, and the advanced controls](https://pock.net/ai/music/suno-prompting-what-goes-in-styles-lyrics-and-the-advanced-controls/) (community, Aug 2026)
- [Blake Crosley: Suno tags and meta tags reference](https://blakecrosley.com/guides/suno) (community, updated 2 Dec 2026)
- [Session Sheet: How to make Suno sound like an artist without using their name](https://sessionsheet.com/blog/suno-sound-like-an-artist) (community, Nov 2026)
- [Session Sheet: Suno v6 meta tags](https://sessionsheet.com/blog/suno-v6-meta-tags) (community, Oct 2026, updated 2 Nov 2026)
- [SongSmith: Punctuation Is Rhythm](https://songsmith.studio/blog/suno-punctuation-is-rhythm) · [SongSmith: Lyric formatting symbols](https://songsmith.studio/blog/suno-lyric-formatting-symbols) (community)
- [AceTagGen: The Vocal Trick Sheet](https://acetaggen.com/blog/vocal-trick-sheet-make-suno-sing-like-you-imagine) (community)
- [Learn STEM Lab: Suno metatags guide](https://learnstemlab.com/suno-ai-song-control-metatags-guide) (community)
- [APIPASS: Suno V5 & V5.5 prompt hacks](https://apipass.dev/blogs/suno-v5-v5-5-prompt-hacks-templates) (community)
- [Brahmstorm](https://brahmstorm.com/blog/suno-genre-blending-prompts-that-actually-work/), [Paddy Studio](https://paddystudio.com/blog/blend-two-genres-in-suno/), [MidassAI](https://blog.midassai.com/en/blog/suno-v55-genre-fusion-prompt-recipes/) (community, genre blending)
- [LPM: Phoenix's Thomas Mars interview](https://www.lpm.org/music/2017-06-01/phoenixs-thomas-mars-weve-been-trying-to-create-our-own-language-from-the-start) · [Pitchfork: Phoenix interview](https://pitchfork.com/features/interview/7667-phoenix/)
- [Suno: What's new in v6?](https://help.suno.com/en/articles/13924801) · [Suno v6 FAQ](https://help.suno.com/en/articles/13924481)
