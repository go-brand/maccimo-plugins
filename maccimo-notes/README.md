# Maccimo Notes

Read, write and organize your notes, tasks and bookmarks in Maccimo Notes. It works with the Maccimo Notes app on your Mac.

## What you can ask

- "Summarize my notes about the launch"
- "Add a task to call the bank tomorrow"
- "Turn this chat into a note"

## Install

1. Get [Maccimo Notes](https://maccimo.com/notes) and open it once.
2. Add this plugin.

In Claude Code:

```sh
claude plugin marketplace add go-brand/maccimo-plugins
claude plugin install maccimo-notes@maccimo
```

In Codex:

```sh
codex plugin marketplace add go-brand/maccimo-plugins
codex plugin add maccimo-notes@maccimo
```

If you already connected Maccimo Notes in its Settings, disconnect it there first, so it shows up once.

## Privacy

The plugin starts Maccimo Notes from your Applications folder and talks only to it. What it reads goes to the AI app you ask. Read the [privacy policy](https://maccimo.com/privacy) and [terms](https://maccimo.com/terms).
