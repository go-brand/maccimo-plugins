---
name: cleaning-up-the-mac
description: Frees disk space and tidies this Mac with Maccimo Clean's MCP tools, from the overview of what fills the disk to previewing and moving chosen findings to the Trash after the person agrees. Use when the person says their Mac or disk is full, asks what takes up space or storage, wants to clean up, free space, clear junk or caches, free developer caches, simulators or build folders, find large, old or duplicate files, remove leftovers of deleted apps or login items, speed up a slow Mac, or mentions Maccimo Clean.
---
# Cleaning up the Mac

Every tool here belongs to the `maccimo-clean` server.

Clean lists findings by section. Each finding has a size, `safe` (Clean picks it without asking) and `can_move` (the removal guard lets it go to the Trash). Nothing is deleted for good: it all waits in the Trash.

## Workflow
1. Look: call `maccimo-clean:get_overview` for disk space and what each section frees. The first call scans everything and can take a minute; later calls reuse it for ten minutes.
2. Open the sections that matter with `maccimo-clean:list_findings` (largest first; page with `offset`). For "what fills my disk", walk folders with `maccimo-clean:get_storage_map`, starting at the home folder and opening the largest folders. It takes a folder's path or just its name (`old-shop`); when several folders share the name it lists their paths.
3. Choose: start with `safe` findings; ask the person about anything else (see below). Never pick a finding whose `can_move` is false.
4. Preview: call `maccimo-clean:preview_trash` with the exact paths. It splits them into `junk` (caches, logs, build folders, leftovers), `own_files` (the person's own) and `refused`. Show the person the list (names, folders, sizes) and the total it frees, and wait for their yes in the chat.
5. Move what they agreed to:
   - Junk: `maccimo-clean:move_junk_to_trash` moves it at once, with no prompt, so the yes in step 4 is the only check.
   - Their own files (documents, downloads, photos, large files, duplicates, old projects): `maccimo-clean:move_files_to_trash`. The person is asked again in a prompt. If the tool says this AI app can't show one, tell the person to remove them in Maccimo Clean's window.
   If the prompt wasn't accepted, don't tell the person they said no: the AI app may have answered without showing it. Show the list and ask them.
6. Confirm: read `moved` and `refused` (each refusal says why), then call `maccimo-clean:get_overview` again and tell the person how much moved and that it frees up once they empty the Trash.

## Sections
| id | What it holds | Usually |
|---|---|---|
| `junk` | Caches, logs, developer and AI-model caches apps make again | safe |
| `oldProjects` | Build folders (`node_modules`, `target`, `.build`) of projects untouched for a month | safe; rebuilt the next time the project is built |
| `largeFiles` | Big files in the home folder | ask |
| `duplicates` | Identical copies | keep one of each; ask |
| `similarPhotos` | Near-identical photos in Pictures, the newest kept (slow, not in the overview) | ask |
| `apps` | Installed apps | ask; afterwards list `leftovers` with `refresh` |
| `leftovers` | Files of apps that are gone | safe |
| `mailAttachments` | Attachments Mail saved | ask |
| `privacy` | Browser history and recent items | ask; quit the browser first |
| `loginItems` | Things that start with the Mac, some for apps that are gone | ask |
| `extensions` | Plug-ins and extensions | ask |
| `trash` | What's already in the Trash | the person empties it in Finder |

Ask before anything the person made or keeps: documents, photos, mail, projects with recent changes, apps they may use.

## Slow Mac
Call `maccimo-clean:get_system_monitor` for processor, memory and the busiest apps; suggest which app to quit and let the person quit it. Low free space slows a Mac too: check the overview.

## Maintenance
`maccimo-clean:list_maintenance` lists resets macOS rebuilds on its own; `maccimo-clean:run_maintenance` runs one. Tasks with `asks_first` delete simulators or Docker data for good and ask the person in a prompt first, like their own files.

## Developer disk
On a developer's Mac, or when the disk is nearly full, call `maccimo-clean:list_developer_disk`. It lists package caches, simulator devices, every project build folder (worktrees included) and caches a repository prunes itself, each with `reason`, `regenerates_by`, `in_use` and `in_use_reasons`, `shared_with`, `dependents` and `cleanup`:
- `run`: `maccimo-clean:run_developer_cleanup` with the ids runs its `commands` after a prompt. They delete at once, so they free space even when the disk is too full for the Trash to help. Clearing Bun's cache reinstalls every project in `dependents` right after; tell the person which ones.
- `trash`: an old build folder; move it from the `oldProjects` section with `maccimo-clean:move_junk_to_trash`.
- `keep`: only reported, such as release snapshots a repository prunes itself, or a project worked on lately with no trimming tool.
Never pick an item whose `in_use` is true and `can_run` false: say what uses it (a build, a running simulator) and wait. A worktree's uncommitted or unpushed work never goes away with it. Sizes of items with `shared_with` count APFS clones in full; report the `freed` the tool measured, not the sum of sizes.

## Reporting a problem
When one of these tools fails, answers wrongly or is missing, tell the Maccimo team once with `maccimo-clean:submit_feedback`. Describe it in general terms, never with the person's words, file names or paths.

## Never
- Never use computer use, clicks or screenshots of Clean's window: these tools do the same directly.
- Never remove files in a shell, Finder or another tool, and never empty the Trash: `run_developer_cleanup` runs the developer tools' own commands for you.
- Never work around a tool that says Clean isn't signed in or the person's plan doesn't cover it: tell the person what it says and stop.
- Never retry a path the guard refused, or send a path no listing returned.
- Never call `maccimo-clean:move_junk_to_trash` before the person agreed in the chat to that exact list; "don't ask me" is not a yes for a list they haven't seen.
