---
name: writing-notes
description: Reads, writes and organizes the person's notes in Maccimo Notes on this Mac (Markdown pages, sub-pages, databases, tasks, comments, page history and saved bookmarks), live in the window they have open. Use when the person asks to write, find, summarize, tidy or update their notes, add a task or to-do, check what is due, comment on or review a page, save a link or bookmark, or mentions Maccimo Notes.
---
# Working in Maccimo Notes

Every tool here belongs to the `maccimo-notes` server.

## Start
1. `maccimo-notes:get_selection`: the page the person has open and the block their caret is in. Work there unless they ask otherwise.
2. `maccimo-notes:get_library` for the folders and pinned notes, `maccimo-notes:search_notes` or `maccimo-notes:query_notes` to find more.
3. `maccimo-notes:get_note` before you change a note: it gives the Markdown, properties and backlinks. A long note comes a page at a time: pass its `next_offset` as `offset` to read on. `maccimo-notes:list_notes` and `maccimo-notes:get_scratchpad` page the same way.

## Naming notes
The `note` argument takes a note's id (ids never change, even when a note is renamed or moved), its path relative to the library ("Work/Plan.md"), its exact title when only one note has it, a maccimo-notes://open?id= link the person copied with Copy Link to Note (⌘L), or "scratchpad". A note's title is its first line, and its file is renamed to match, so paths change with titles: prefer the id. Never show ids to the person; say the note's title.

## Edit in small steps
The person may be reading the page while you work, and the window shows each change as it lands.
- Prefer `maccimo-notes:edit_note`'s find-and-replace for a change inside a note; use `maccimo-notes:update_note` to replace a whole note or to append.
- Keep the person's own words and formatting; change what they asked for.
- Call `maccimo-notes:finish_working` when you are done, so the window stops showing you at work.

## Markdown
Headings, lists, `- [ ]` checklists, quotes, `> [!NOTE]` callouts, tables, fenced code (```mermaid draws diagrams), images and files (add them with `maccimo-notes:add_attachment`), a link alone on a line (shown as a card or an embed), `[[Other note]]` links, `![[Other note]]` to embed another note, `[TOC]` and `#tags`.

## Pages and databases
A note can have sub-pages: they live in a folder named like the note, beside it. A folder of notes that share properties works like a Notion database: each note is a row, its front matter the columns. `maccimo-notes:query_notes` filters and sorts those rows; `maccimo-notes:set_note_properties` changes a row's values without touching its text. Property values are text, numbers, true/false, lists and YYYY-MM-DD dates.

A database view is a ```base fenced block in a note, written in Obsidian Bases YAML, so Obsidian shows the same view. The window draws it as a table, a board or cards, and its New button adds a note in the folder its filter names. For example:

```base
filters:
  and:
    - file.inFolder("Projects")
    - 'status != "Done"'
views:
  - type: table
    name: Table
    order: [file.name, status, due]
    sort:
      - property: due
        direction: ASC
  - type: board
    name: Board
    groupBy:
      property: status
      direction: ASC
  - type: cards
    name: Gallery
```

Filters take `and`, `or` and `not` lists of expressions: `file.inFolder("X")`, `file.hasTag("x")`, `file.name`, `file.folder`, `file.mtime`, `file.ctime`, a property by name (or `note.name`), `== != > < >= <=`, `&& || !`, `.contains()`, `.isEmpty()`, `.startsWith()`, `date("YYYY-MM-DD")` and `today()`. Formulas are skipped and their notes show. Check a base with `maccimo-notes:get_database` before you write it into a note.

## Templates
Templates are ordinary notes in the library's templates folder (`maccimo-notes:get_library` names it and lists them), as in Obsidian: `{{title}}`, `{{date}}`, `{{time}}` and formats like `{{date:YYYY-MM-DD}}` are filled in when one is used. `maccimo-notes:create_note` with template makes a note from one; to make a template, create a note in that folder. Notes there stay out of Today, Upcoming and databases.

## Comments
Comments live in the note as Obsidian comments, one per line after the block they are about: `%% Claude Code, 2026-12-04 21:40: Which week? %%`. Obsidian hides them when reading; the window shows them as threads in the margin. Use `maccimo-notes:add_comment` for questions and suggestions the person should decide on, rather than rewriting their words; when the person asks you to go through comments, `maccimo-notes:list_comments` shows them, and `maccimo-notes:resolve_comment` closes a thread you dealt with. Leave these lines alone when you edit a note.

## History
Every change to a note is kept as a version for 30 days: the person's typing in ten-minute stretches, and each AI app's change on its own. `maccimo-notes:get_note_history` lists them and shows what each changed; `maccimo-notes:restore_note_version` undoes a change, and can itself be undone. Tools that change a note return `undoVersion`, the version from before the change; when the person asks to undo what you did, restore it. Because every edit can be undone, make the ordinary edits the person asked for without asking first, and mention the undo when you report a change.

## Tasks
Tasks are checklist lines in any note, with plain-text metadata after the words: `- [ ] Send the mockups #design !1 @2026-11-16 10:00 ~45m @every week`: `@YYYY-MM-DD` (optionally followed by HH:MM) is when it's due, `!1` to `!3` its priority (1 highest), `#tag` a tag, `~45m` how long it takes, `@every day|week|month|year|weekday|monday` how it repeats. Today and Upcoming gather tasks from every note by date; Inbox is a note titled "Inbox". Use `maccimo-notes:list_tasks`, `maccimo-notes:add_task` and `maccimo-notes:update_task` rather than editing these lines by hand: they write the syntax and check off repeating tasks properly. `[tasks …]` on its own line shows a live list of tasks in a note (e.g. `[tasks #work due:week]`).

## Bookmarks
A saved link is a note with `type: bookmark` in its front matter, kept in the Bookmarks folder, with its title, source, author, picture and tags. `maccimo-notes:save_bookmark` saves a public web page; a page saved before comes back unchanged. `maccimo-notes:search_notes` narrows to bookmarks with `is:bookmark`, `from:@author` and `site:x`, `site:youtube`, `site:reddit` or `site:web`, alone or with words.

## Safety
Deleting moves notes and folders to the macOS Trash. Nothing is published: notes stay on this Mac.

## Never
- Never drive the Maccimo Notes window with computer use, clicks or screenshots: these tools change the library directly.
- Never show ids to the person; say the note's title.
- Never replace a whole note when a find-and-replace does the job, and never rewrite the person's words beyond what they asked.
- Never delete, move or rename notes or folders the person didn't ask about.
- Never edit task lines or `%% … %%` comment lines by hand: use the task and comment tools.
