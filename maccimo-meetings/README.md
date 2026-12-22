# Maccimo Meetings

Ask what was said, decided or agreed in the meetings Maccimo Meetings recorded. It works with the Maccimo Meetings app on your Mac.

## What you can ask

- "What did we decide in the last meeting?"
- "List my action items from this week's calls"
- "Who talked about pricing?"

## Install

1. Get [Maccimo Meetings](https://maccimo.com/meetings) and open it once.
2. Add this plugin.

In Claude Code:

```sh
claude plugin marketplace add go-brand/maccimo-plugins
claude plugin install maccimo-meetings@maccimo
```

In Codex:

```sh
codex plugin marketplace add go-brand/maccimo-plugins
codex plugin add maccimo-meetings@maccimo
```

If you already connected Maccimo Meetings in its Settings, disconnect it there first, so it shows up once.

## Privacy

The plugin starts Maccimo Meetings from your Applications folder and talks only to it. What it reads goes to the AI app you ask. Read the [privacy policy](https://maccimo.com/privacy) and [terms](https://maccimo.com/terms).
