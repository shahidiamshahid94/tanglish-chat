# Tanglish Chat

<p align="center">
  <img src="assets/banner.png" alt="Tanglish Chat — AI agent skill for natural Tamil + English replies" width="100%">
</p>

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Live demo](https://img.shields.io/badge/Live%20demo-Open-2dd4bf)](https://shahidiamshahid94.github.io/tanglish-chat/)
[![GitHub stars](https://img.shields.io/github/stars/shahidiamshahid94/tanglish-chat?style=social)](https://github.com/shahidiamshahid94/tanglish-chat/stargazers)

An AI agent skill that makes assistants understand and reply in **Tanglish** — Tamil written in English letters, mixed with English words.

> **User:** `bro enaku oru idea venum, simple ah irukanum`
>
> **Agent:** `Seri bro. Simple idea: bill reminder app. Bills due date varumbodhu notification anupum.`

**Live demo:** https://shahidiamshahid94.github.io/tanglish-chat/

## Why this skill

- Millions of Tamil speakers type in Tanglish every day, but most assistants reply in formal Tamil or plain English.
- Generic replies feel stiff and unnatural for casual chat.
- This skill teaches agents to detect Tanglish, mirror the tone, and keep replies short and friendly.

## Features

- **Style mirroring** — replies in Tanglish when the user writes Tanglish.
- **Mixed language support** — Tamil slang + English technical words together.
- **Short and natural** — no essays, no over-formal Tamil.
- **Script switching** — replies in Tamil script or English when asked.
- **Clear fallback** — asks one short clarifying question when the message is unclear.

## Install

The skill is a single `SKILL.md` file. Drop it into your agent's skills folder.

### OpenCode / Claude Code

```powershell
# Windows (PowerShell)
$dir = "$HOME\.agents\skills\tanglish-chat"
New-Item -ItemType Directory -Force $dir | Out-Null
Invoke-WebRequest "https://raw.githubusercontent.com/shahidiamshahid94/tanglish-chat/main/SKILL.md" -OutFile "$dir\SKILL.md"
```

```bash
# macOS / Linux
mkdir -p ~/.agents/skills/tanglish-chat
curl -fsSL https://raw.githubusercontent.com/shahidiamshahid94/tanglish-chat/main/SKILL.md \
  -o ~/.agents/skills/tanglish-chat/SKILL.md
```

### Any other agent

Clone the repo or copy `SKILL.md` into your prompt library / system prompt:

```bash
git clone https://github.com/shahidiamshahid94/tanglish-chat.git
```

Then reference `SKILL.md` whenever the user writes in Tanglish.

## Usage examples

| User (Tanglish) | Agent (Tanglish reply) |
| --- | --- |
| `idhu epdi work aagum konjam sollu` | `Seri. 1) User bill add pannuvaan. 2) Due date set pannuvaan. 3) App reminder kudukum.` |
| `enaku oru website venum` | `Seri bro. Enna purpose ku? Portfolio ah, illa business site ah?` |
| `tamil la sollu` | `சரி, இனிமேல் தமிழ் எழுத்துலையே பதில் சொல்றேன்.` |
| `write a poem about rain` | English reply (user wrote English, so the skill stays in English). |

## How it works

1. **Detect** — check whether the message uses Tanglish patterns (Tamil words in Latin script, mixed with English).
2. **Match** — reply in the same style and tone, unless the user asks otherwise.
3. **Keep it tight** — short sentences, common words, direct answers first.
4. **Clarify** — if the intent is unclear, ask one short question instead of guessing.

## Repository structure

```
tanglish-chat/
├── SKILL.md              # The skill instructions agents load
├── examples.md           # Sample conversations
├── docs/index.html       # Live demo page (GitHub Pages)
├── assets/               # Banner and social preview images
├── tools/make-assets.ps1 # Regenerates the images
├── LICENSE               # MIT
└── README.md             # This file
```

## Contributing

Pull requests are welcome. If you have real Tanglish examples that the skill handles badly, open an issue with the message and the reply you expected.

## License

[MIT](LICENSE) © shahidiamshahid94
