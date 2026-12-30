# AI music prompts skill

An agent skill for writing prompts for [Suno](https://suno.com) (v6 family; retired v4/v5 notes included) and [Udio](https://udio.com), with producer and mix-engineer “lenses” folded into style language: Rick Rubin (reduction), Pharrell / The Neptunes (sparse bounce), and elite mix/master approaches from people like Serban Ghenea, Chris Lord-Alge, Andrew Scheps, Dave Pensado, Manny Marroquin, Bob Katz, and Bernie Grundman.

**by 0xQuan (Quantum X) · WaveWarZ**

- X: [@_0xQuan](https://x.com/_0xQuan)
- [poselab.studio](https://poselab.studio)

## Who it's for

Producers, songwriters, and anyone using an AI music generator who wants prompts that describe a *record* — groove, vocal character, arrangement contrast, and production feel — instead of a pile of “hit song, radio ready” adjectives. Also useful after generation, when you pull a WAV or stems into a DAW and need a short mix/master checklist for streaming.

## How to use it

**As a skill (Claude, Cursor, and similar agent skill folders):**

1. Copy this repo (or just the folder that contains `SKILL.md`).
2. Drop it into your agent’s skills directory. Typical locations:
   - Claude Code: `.claude/skills/ai-music-prompts/` (project) or `~/.claude/skills/ai-music-prompts/` (user)
   - Cursor / other SKILL.md-compatible agents: the project or user skills folder your tool documents
3. The agent should pick it up when you ask for a Suno or Udio prompt, a producer-style lens, or a finishing checklist. You can also invoke it by name.

**As a system prompt (any LLM):**

Open `SKILL.md` and paste the body into the system prompt (or as the first message) before you ask for a track. Keep `research-notes.md` handy if you want source citations.

Then ask for a style block, lyrics with metatags, an Exclude / Style Reduction list, or a DAW finish pass.

## Quick example

**Style of Music**

```text
Minimal futuristic funk-hop, 98 BPM. Skeleton beat, pockets of dead silence.
Tight quantized kick and snare, swung hats, short pitched-up snare, sustained kick.
Sparse syncopated clav stabs, one odd spray-paint hiss and a tiny sci-fi blip.
Dry, almost no reverb, punchy and close. Playful masculine hook, rhythmic verses.
Leave space; mute the stabs under the vocal.
```

**Exclude / Style Reduction:** trap 808 glides, crowded sample loops, long hall reverb, orchestral layers

More complete examples — including a WaveWarZ battle-style track, a dark atmospheric trap prompt, a Suno v6 pipe-header / dual-voice skeleton, and a base+accent phonk blend with vibe-first lyrics — live in `SKILL.md`, `examples/dark-trap.md`, `examples/v6-pipe-headers.md`, and `examples/genre-blend-phonk.md`.

## Suno v6 notes (as of September 2026)

- New generations run on the **v6 family**: **v6** (precise/polished, Pro/Premier), **v6-wild** (more varied, Pro/Premier), **v6-mini** (faster, all plans). Prior models are retired; library tracks still play, remaster, and cover, but new iterations use v6.
- Generations can run up to **8 minutes**; use **Extend** for more. **Max Mode** costs extra credits and helps with longer songs, tight covers, and vocal/style consistency.
- Set the **Variety** slider to **0** if you need the style text followed closely (Variety rewrites style prompts to add variation).
- Put sound in **Style of Music** and lyrics plus `[Verse]` / `[Chorus]` (etc.) metatags in **Lyrics**. Use **Exclude** for instruments or colors you do not want. Raise **Style Influence** when the style block is deliberate.
- **Cover** restyles a song you created while keeping the melody. **Remaster** is a subtler mix/character pass, not a lyric rewrite. Pull **stems / WAV** into a DAW for release levels — prompting a LUFS number into the generator does not replace mastering.

Platform features change. Prefer official help pages linked in `research-notes.md` over recycled “god prompt” blogs. Claims that are only community-reported are labeled as such in the skill.

## What’s in this repo

- `SKILL.md` — the skill (when to use, prompt template, producer lenses, mix vocabulary, metatag cheat sheet, example prompts, DAW checklist)
- `research-notes.md` — sources and a verified-vs-folklore table
- `examples/dark-trap.md` — a complete dark atmospheric trap prompt (colon-style section tags)
- `examples/v6-pipe-headers.md` — Suno v6 pipe-style headers, ending tag, and two voice tags (community pattern; copy-paste ready)
- `examples/genre-blend-phonk.md` — base + accent genre blend with Quan's vibe-first (mouthfeel over plot) WaveWarZ lyrics; Round E phonk retry pattern
- `scripts/validate.sh` — zero-dependency check for required files, SKILL frontmatter, example structure, generation folders, and relative markdown links
- `generations/` - a log of real tracks made with the skill: exact inputs, settings, takes, and lessons (starting with Zaal's Generation 1)
- `songs/INDEX.md` - song index and Suno credit ledger: how every song was made, what it cost, what was done after
- `research/genres.md` - genre guide: tempo, rhythm, signature sounds and Suno starters for techno, trance, dubstep, UK garage, DnB, amapiano, baile funk, phonk and more
- `research/music-basics.md` - the building blocks of a track, house and Jersey club basics, and how each maps to Suno prompt words
- `lessons/` - learn production by comparing our own generations, with timestamps
- `research/existing-notes-compiled.md` - older music research collected from outside the repo: Zephyr's songwriting notes (Phoenix lyric approach), the prompt card pack's Suno guides (style order, lyric symbols, vocal direction, genre blending), and a summary of what our generation logs taught us
- `research/prompt-engineering-deep-dive.md` - deeper Suno v6 / Udio prompting: where each instruction goes, style order and weight, metatags, lyric formatting, sliders and editing tools, artist-name filtering, iteration workflow, failure modes, copy-paste templates
- `research/production-post-processing.md` - finishing an AI export: stems, arrangement fixes, artifact diagnosis, EQ and compression, vocal chain, stereo, reference matching, humanizing, loudness targets per platform (Spotify, Apple Music, YouTube, Audius)
- `POST-GEN.md` - practical post-generation checklist: pick, export, stem check, artifact diagnosis, mix, per-platform loudness, release pack (distilled from the production research)
- `LICENSE` — MIT

## Validate locally

```bash
./scripts/validate.sh
```

Same script runs in GitHub Actions on push and pull request to `main`. No npm/pip installs — bash only.

## License

MIT © 2026 0xQuan
