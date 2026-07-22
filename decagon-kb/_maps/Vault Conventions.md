---
tags:
  - kind/moc
---
# Vault Conventions

The rules that keep this vault consistent. See [[Home]] for the index.

## Folders (by processing stage, never by topic)
| Folder | Holds | `kind` tag |
|---|---|---|
| `0-Fleeting/` | Quick captures, unprocessed | `kind/fleeting` |
| `1-Literature/` | Notes on sources + raw sources | `kind/literature` |
| `2-Permanent/` | Atomic ideas in my own words | `kind/permanent` |
| `3-Working/` | Deliverables & templates | `kind/working` |
| `_maps/` | Index / structure notes | `kind/moc` |
| `_attachments/` | Binaries (`.pdf`, `.html`) | — |

Topic organization lives in `[[links]]`, tags, and MOCs — **not** in folders.

## File naming
- **Title Case, spaces, human-readable.** The filename *is* the note title and the wikilink target. E.g. `Multi-Model Cascade.md`, `Conversation Design Doc (CDD).md`.
- No slugs/kebab-case (`concept--x.md`), no dates in names.
- Disambiguate with a title prefix (`CX Metrics`, `CX Maturity Curve`), not a filename tag.
- Keep basenames **unique** across the vault so links resolve unambiguously.

## Links
- Connect notes with `[[Wiki Links]]` — **never** `#tags` for connections.
- Piped alias for readable prose: `[[Escalation|escalating]]`.
- Embed a binary with `!` + extension: `![[Conversational Design Training Session.pdf]]`.
- Every permanent note ends with two link sections:
  - **See in:** → the source/literature notes it came from
  - **Related:** → sibling permanent notes

## Tags (YAML frontmatter, two axes)
Every note gets **one `kind/`** + **one or more `domain/`**:

```yaml
---
aliases:            # optional — alternate link targets
  - Agent Operating Procedure
tags:
  - kind/permanent
  - domain/platform
source: file.pdf    # optional — only on companion notes for a binary
---
```

**`kind/`** (note type): `permanent` · `literature` · `working` · `fleeting` · `moc`

**`domain/`** (controlled vocabulary — don't invent ad-hoc topics; link instead):
- `domain/platform` — Decagon platform mechanics (AOP, tools, Duet, guardrails…)
- `domain/cx` — customer-experience fundamentals (metrics, maturity, infrastructure)
- `domain/voice` — voice/speech technology (latency, STT/TTS, cascade)
- `domain/conversation-design` — conversation-design craft (CDD, principles)
- `domain/strategy` — positioning, competition, market strategy

> [!tip] Adding a new note
> 1. Put it in the folder matching its stage. 2. Tag it `kind/<folder>` + the right `domain/`(s). 3. Link it into the network (and add to [[Home]] if it's a new concept). Need a topic that isn't a domain? Use a `[[link]]`, or propose a new `domain/` here first.
