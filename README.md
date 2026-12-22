# Maccimo for Claude and Codex

One plugin for each [Maccimo](https://maccimo.com) app. Add the ones you use.

| App | Plugin |
| --- | --- |
| Maccimo Dictation | [`maccimo-dictation`](./maccimo-dictation) |
| Maccimo Record | [`maccimo-record`](./maccimo-record) |
| Maccimo Notes | [`maccimo-notes`](./maccimo-notes) |
| Maccimo Meetings | [`maccimo-meetings`](./maccimo-meetings) |
| Maccimo Clean | [`maccimo-clean`](./maccimo-clean) |
| Maccimo Design | [`maccimo-design`](./maccimo-design) |

## Install

Get the app at [maccimo.com](https://maccimo.com) and open it once. These commands add Maccimo Notes; use the plugin's name from the table for another app.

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
