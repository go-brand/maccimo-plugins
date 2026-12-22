# Maccimo Dictation

Find what you dictated, see your stats, and edit your Dictionary and Snippets in Maccimo Dictation. It works with the Maccimo Dictation app on your Mac.

## What you can ask

- "What did I dictate this morning?"
- "Add these product names to my Dictionary"
- "How much did I dictate this week?"

## Install

1. Get [Maccimo Dictation](https://maccimo.com/dictation) and open it once.
2. Add this plugin.

In Claude Code:

```sh
claude plugin marketplace add go-brand/maccimo-plugins
claude plugin install maccimo-dictation@maccimo
```

In Codex:

```sh
codex plugin marketplace add go-brand/maccimo-plugins
codex plugin add maccimo-dictation@maccimo
```

If you already connected Maccimo Dictation in its Settings, disconnect it there first, so it shows up once.

## Privacy

The plugin starts Maccimo Dictation from your Applications folder and talks only to it. What it reads goes to the AI app you ask. Read the [privacy policy](https://maccimo.com/privacy) and [terms](https://maccimo.com/terms).
