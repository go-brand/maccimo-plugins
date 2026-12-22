# Maccimo Record

Record your Mac's screen, one app window or part of it, and take screenshots with Maccimo Record. It works with the Maccimo Record app on your Mac.

## What you can ask

- "Record this app while you test it"
- "Take a screenshot of the Safari window"
- "Record a short demo of this bug"

## Install

1. Get [Maccimo Record](https://maccimo.com/record) and open it once.
2. Add this plugin.

In Claude Code:

```sh
claude plugin marketplace add go-brand/maccimo-plugins
claude plugin install maccimo-record@maccimo
```

In Codex:

```sh
codex plugin marketplace add go-brand/maccimo-plugins
codex plugin add maccimo-record@maccimo
```

If you already connected Maccimo Record in its Settings, disconnect it there first, so it shows up once.

## Privacy

The plugin starts Maccimo Record from your Applications folder and talks only to it. What it reads goes to the AI app you ask. Read the [privacy policy](https://maccimo.com/privacy) and [terms](https://maccimo.com/terms).
