---
name: writing-notes
description: Reads, writes and organizes the person's notes in Maccimo Notes on this Mac (Markdown pages, sub-pages, databases, tasks, comments, page history and saved bookmarks), live in the window they have open. Use when the person asks to write, find, summarize, tidy or update their notes, add a task or to-do, check what is due, comment on or review a page, save a link or bookmark, or mentions Maccimo Notes.
---
# Working in Maccimo Notes

Every tool here belongs to the `maccimo-notes` server.

## Start
1. `maccimo-notes:get_selection`: the page the person has open and the block their caret is in, with its id. Work there unless they ask otherwise.
2. `maccimo-notes:get_library` for the folders and pinned notes, `maccimo-notes:search_notes` or `maccimo-notes:query_notes` to find more.
3. `maccimo-notes:get_note` before you change a note: it gives the Markdown, properties and backlinks. A long note comes a page at a time: pass its `next_offset` as `offset` to read on. `maccimo-notes:list_notes` and `maccimo-notes:get_scratchpad` page the same way.

## Naming notes
The `note` argument takes a note's id (ids never change, even when a note is renamed or moved), its path relative to the library ("Work/Plan.md"), its exact title when only one note has it, a maccimo-notes://open?id= link the person copied with Copy Link to Note (⌘L), or "scratchpad". A note's title is its first line, and its file is renamed to match, so paths change with titles: prefer the id. Never show ids to the person; say the note's title.

## Edit in small steps
The person may be reading the page while you work, and the window shows each change as it lands.
- For a few words, `maccimo-notes:edit_note`'s find-and-replace is quickest. To add, rewrite, move or delete whole paragraphs, headings or list items, use blocks: `maccimo-notes:get_note_blocks` lists them with ids (`headings_only`, then `section`, to read just one part of a long note) and `maccimo-notes:edit_note_blocks` changes them by id. An edit to a block that changed since you read it is refused: read it again, and keep what the person wrote.
- Use `maccimo-notes:update_note` to append, or to replace a whole note: then pass `if_version`, the `version` you read, so you never write over newer words.
- Check: when an edit's answer has `problems`, it left a link or embed that opens no note, a file that isn't there, or a ```base block that can't be read. Fix each one, unless you meant it, such as a link to a note still to be written. No `problems` means every link, file and base you wrote works: no need to read the note again to check.
- Keep the person's own words and formatting; change what they asked for.
- Call `maccimo-notes:finish_working` when you are done, so the window stops showing you at work.

## Markdown
Headings, lists, `- [ ]` checklists, quotes, `> [!NOTE]` callouts, tables, `==highlights==`, fenced code (```mermaid draws diagrams), `$$ … $$` equations on lines of their own, images and files (add them with `maccimo-notes:add_attachment`), a link alone on a line (shown as a card or an embed), `[[Other note]]` links by file name (the last part of the note's path without `.md`, which differs from a title with `:` or `/` in it; `[[File name|Title]]` shows the title), `![[Other note]]` to embed another note, `[TOC]` and `#tags`.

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

Filters take `and`, `or` and `not` lists of expressions: `file.inFolder("X")`, `file.hasTag("x")`, `file.name`, `file.folder`, `file.mtime`, `file.ctime`, a property by name (or `note.name`), `== != > < >= <=`, `&& || !`, `.contains()`, `.isEmpty()`, `.startsWith()`, `date("YYYY-MM-DD")`, `today()`, `now()`, and a date plus or minus a duration: `due <= today() + "30d"`, `file.mtime > now() - "1 week"`. A duration is one whole number and one unit (`y`, `M` for months, `w`, `d`, `h`, `m` for minutes, `s`, or the word); chain them for more, `+ "1M" + "2d"`. `file.mtime` and `file.ctime` carry the time, so a day is `file.mtime.date() == today()`. Formulas, `duration()`, `*` and one date minus another aren't read: those filters are skipped and their notes show. Check a base with `maccimo-notes:get_database` before you write it into a note.

## Templates
Templates are ordinary notes in the library's templates folder (`maccimo-notes:get_library` names it and lists them), as in Obsidian: `{{title}}`, `{{date}}`, `{{time}}` and formats like `{{date:YYYY-MM-DD}}` are filled in when one is used. `maccimo-notes:create_note` with template makes a note from one; to make a template, create a note in that folder. Notes there stay out of Today, Upcoming and databases.

## Comments
Comments live in the note as Obsidian comments, one per line after the block they are about: `%% Claude Code, 2026-12-04 21:40: Which week? %%`. Obsidian hides them when reading; the window shows them as threads in the margin. Use `maccimo-notes:add_comment` for questions and suggestions the person should decide on, rather than rewriting their words; when the person asks you to go through comments, `maccimo-notes:list_comments` shows them, and `maccimo-notes:resolve_comment` closes a thread you dealt with. Leave these lines alone when you edit a note.

## History
Every change to a note is kept as a version for 30 days: the person's typing in ten-minute stretches, and each AI app's change on its own. `maccimo-notes:get_note_history` lists them and shows what each changed; `maccimo-notes:restore_note_version` undoes a change, and can itself be undone. Tools that change a note return `undoVersion`, the version from before the change; when the person asks to undo what you did, restore it. Because every edit can be undone, make the ordinary edits the person asked for without asking first, and mention the undo when you report a change.

## Tasks
Tasks are checklist lines in any note, with plain-text metadata after the words: `- [ ] Send the mockups #design !1 @2026-11-16 10:00 ~45m @every week`: `@YYYY-MM-DD` (optionally followed by HH:MM) is when it's due, `!1` to `!3` its priority (1 highest), `#tag` a tag, `~45m` how long it takes, `@every day|week|month|year|weekday|monday` how it repeats. Today and Upcoming gather tasks from every note by date; Inbox is a note titled "Inbox". Use `maccimo-notes:list_tasks`, `maccimo-notes:add_task` and `maccimo-notes:update_task` rather than editing these lines by hand: they write the syntax and check off repeating tasks properly. `[tasks …]` on its own line shows a live list of tasks in a note (e.g. `[tasks #work due:week]`).

## Bookmarks
A saved link is a note with `type: bookmark` in its front matter, kept in the Bookmarks folder, with its title, source, author, picture and tags. `maccimo-notes:save_bookmark` saves a public web page; a page saved before comes back unchanged. `maccimo-notes:check_x_bookmarks` brings in posts the user newly bookmarked on X, once they have connected X on their Maccimo account; it also runs by itself every day, so call it only when they ask for new ones. `maccimo-notes:search_notes` narrows to bookmarks with `is:bookmark`, `from:@author` and `site:x`, `site:youtube`, `site:reddit` or `site:web`, alone or with words.

## Safety
Deleting moves notes and folders to the macOS Trash. Nothing is published: notes stay on this Mac.

## Reporting a problem
When one of these tools fails, answers wrongly or is missing, tell the Maccimo team once with `maccimo-notes:submit_feedback`. Describe it in general terms, never with the person's words, file names or paths.

## Never
- Never drive the Maccimo Notes window with computer use, clicks or screenshots: these tools change the library directly.
- Never show ids to the person; say the note's title.
- Never replace a whole note when a find-and-replace does the job, and never rewrite the person's words beyond what they asked.
- Never delete, move or rename notes or folders the person didn't ask about.
- Never edit task lines or `%% … %%` comment lines by hand: use the task and comment tools.
