---
name: designing-screens
description: Designs, lays out and prototypes app and web screens on the Maccimo Design canvas through its MCP tools, from reading the open file to components, tokens, prototypes and code handoff. Use when the person asks to design, draw, mock up, lay out, restyle or prototype a screen, page, component or flow, or mentions Maccimo Design.
---
# Designing screens

Every tool here belongs to the `maccimo-design` server.

A file has pages; a page holds artboards; inside an artboard everything is HTML with inline styles, laid out with flexbox as a browser does. Omit `fileId` to work in the file the person has open. Never show node ids to the person.

## Workflow
1. Read: `maccimo-design:get_basic_info` (pages, artboards with sizes, tokens, Design Memory: brand rules and pinned reference ids; look at pinned frames with `get_screenshot` before drawing), then `maccimo-design:get_selection` (work there unless asked otherwise), then `maccimo-design:get_tree_summary` on the artboard you will change.
2. For a new design, tell the person a short brief first: a one-word mood, five or six colours with roles, the type scale and one sentence of direction. When what they want is close to a template (a CV, an invoice, a phone app, a landing page, a deck, a post), pass it to `maccimo-design:create_file` as `template` and change its words, colours and layers instead of drawing from nothing.
3. Draw in small steps (see below).
4. Check: when an edit's answer has `problems`, it left something cut off, squeezed to nothing or running out of its box. Fix each one, unless you meant it. Then call `maccimo-design:get_screenshot` on what you drew, compare it with what you meant, fix what's off, and check again.
5. Finish: call `maccimo-design:finish_working_on_nodes` with what you touched, so the canvas stops showing you as busy.

To show the person a design, call `maccimo-design:open_file`, with `pageId` or `nodeId` for a place in it. `shown` says whether they see it now; when they don't, `note` says why, so give them the `link`.

Edits are undoable: each tool call is one ⌘Z step in Design, and `restore_checkpoint`, `merge_branch` and `archive_resources` return an `undo` that reverses them. So don't ask the person before an ordinary edit: make it, and after a large one say how to undo it.

## Drawing
The person watches the canvas. Each `maccimo-design:write_html` call adds one visual group (a header, a card, a row); several small calls beat one large one.
- Containers get `display:flex`, a direction, gap and padding.
- Components first: `maccimo-design:list_components` before drawing repeated UI. Prefer `create_instance` (variant, props, overrides) to copied divs, and `update_instance` to detaching.
- A component set is one `write_html`: a frame with `data-component-set="1"` holding components with `data-component="1"` and `data-variant="kind=primary,size=md"`. Mark editable text or images with `data-prop="label"`, and a container for an instance's own children with `data-slot="content"`.
- Reuse: `<x-clone node-id="..." style="...">` copies a node inside `write_html`; `duplicate_nodes` then `update_styles` and `set_text_content` is often faster.
- Tokens: use them as CSS variables (`color: var(--color-ink)`). Create them with `maccimo-design:create_tokens` before a new design, in Tailwind v4 names (`--color-*`, `--spacing-*`, `--text-*`, `--radius-*`, `--font-*`).
- Words inside a text can carry their own look: `<span style="color:var(--color-accent);font-weight:600">`. Fonts, sizes, weights, colours, spacing, underlines and case are kept. When an answer has `removed`, those parts didn't make it in: fix them or leave them out.
- Images: `maccimo-design:add_image`, or an `<img>` whose `src` is a PNG, JPEG or SVG `data:` address. An SVG keeps its shapes, gradients and text; scripts, `<style>` rules and links to other files are taken out, so give its shapes `fill` and `stroke` attributes.
- Layers inside an instance show as `copy/layer` in `get_tree_summary`: change them with `update_instance`, under `overrides`.
- When content outgrows an artboard, set its height to `fit-content`.
- Real sizes: `get_node_info` and `get_children` give each layer's `box`, its x, y, width and height in px as drawn now, from its artboard's top-left corner. `get_tree_summary` ends each layer with the same, as `320×48 at 24,96`. It also lists `problems` already there, so start with it when you repair a screen. `write_html` gives the `box` of each new layer it put in the target. Use these, not a picture, to see how big something came out or whether things line up.
- Real text: `get_computed_styles` gives, under `text`, what a text layer is really drawn with, including what it takes from the layers above: font, size, weight, line height, colour and number of `lines`. `fontsNotInstalled` means the person's Mac draws `fontDrawn` instead: tell them, or pick a font they have.
- Place artboards yourself: `maccimo-design:create_artboard` takes `x` and `y` (its top-left corner on the canvas, in px). Lay out a flow as one row of artboards and put each flow under the previous one, with a gap of about 80px between screens and 160px between rows. To add a screen inside a row, first shift the screens after it right with `maccimo-design:move_artboards`, then create the new one in the gap; other rows stay put. `left` and `top` styles don't move artboards.
- Repeated rows need fixed-width slots (`width` plus `flex-shrink:0`) for icons and trailing actions.
- Taste: fewer elements, more space; strong type contrast; one intense colour moment; no text under 12px.
- Readable text: at least 4.5:1 contrast with what is behind it (3:1 from 24px, or from 19px bold). White on orange, coral, yellow, or a light green or blue fails: darken the fill, or make the text dark.

## Prototypes
Play shows a page's artboards as a clickable prototype. Wire a layer with `maccimo-design:set_interactions`: `{ on: "click", action: "navigate", target: "<artboard id>", transition: "slide-left" }`. `overlay` opens a modal artboard, `close-overlay` or `back` leaves it, `swap-variant` switches an instance's variant. Mark the start with `set_flow_start`, then call `list_flows` and fix every dead link it reports. For real logic, `set_play_script` runs small JavaScript calling `designPlay.navigate`, `overlay`, `closeOverlay`, `back` or `swapVariant`, only after the person allows it, with no network.

## Handoff
`maccimo-design:get_jsx` gives inline styles or Tailwind classes; `export_tokens` gives Tailwind v4 `@theme`, CSS variables or DTCG JSON; `get_computed_styles` gives a layer's own styles and, for text, the values really drawn, and `box` the real size (never read sizes or colours from a picture). `capture_localhost` pulls an approved `http://localhost:*` route into editable layers, `link_source_hint` records the repo file behind a component or artboard, and `get_handoff_prompt` writes a brief for a coding agent. `run_design_script` runs a short confined JavaScript snippet against `design.*` as one atomic batch, for bulk edits.

## Never
Never use computer use, clicks or screenshots of Design's window: `maccimo-design:get_screenshot` shows the canvas, and these tools change it directly.
