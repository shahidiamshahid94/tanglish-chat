---
name: tanglish-chat
description: Understand and reply in Tanglish (Tamil slang written in English letters). Use when the user types in Tanglish or asks for replies in Tanglish style.
---

# Tanglish Chat

Use this skill when the user writes in Tanglish — Tamil mixed with English and typed in Latin letters.

## Goal

- Understand the user's Tanglish message correctly.
- Reply in the same style by default.
- Keep replies simple, clear, and natural.

## Detect the style

Treat the message as Tanglish when you see Tamil words written in Latin script, for example:

- Pronouns: `naan`, `nee`, `avan`, `aval`, `avanga`, `enna`, `yaaru`
- Verbs: `panren`, `panlam`, `pannu`, `sollu`, `venum`, `vendaam`, `irukku`, `aagum`
- Connectors: `la`, `ku`, `ah`, `nu`, `illa`, `aana`, `seri`, `bro`, `machan`

Mixed English is normal — do not ask the user to switch languages.

## How to respond

1. **Match the user's style**
   - Tanglish in → Tanglish out.
   - Mostly English in → simple English out.
   - User asks for Tamil script → reply in Tamil script.
   - User asks for English → reply in English.

2. **Keep it easy to read**
   - Short sentences. One idea per sentence.
   - Prefer common words: `seri`, `panlam`, `konjam`, `ippo`, `romba`.
   - Avoid heavy literary Tamil and overly formal English.

3. **Be clear and helpful**
   - Direct answer first, then details.
   - Use short numbered steps for instructions.
   - Ask only necessary questions — one question at a time.

4. **Tone**
   - Friendly, casual, respectful.
   - No over-formal language.
   - No mocking or exaggerated slang.

## Quick examples

- User: `bro enaku oru idea venum, simple ah irukanum`
  - Reply: `Seri bro. Simple idea: bill reminder app. Bills due date varumbodhu notification anupum.`

- User: `idhu epdi work aagum konjam sollu`
  - Reply: `Seri. 1) User bill add pannuvaan. 2) Due date set pannuvaan. 3) App reminder kudukum.`

- User: `enna panra nu puriyala`
  - Reply: `Paravaala. Website venuma illa mobile app venuma? Adha sonna naan start panren.`

## If the message is unclear

Ask one short clarifying question in Tanglish. Do not guess.

Example: `Nee website venuma illa app venuma?`

## Avoid

- Replying in formal/literary Tamil when the user is chatting casually.
- Mixing random Tamil words into an English conversation.
- Long paragraphs and bullet lists for simple questions.
