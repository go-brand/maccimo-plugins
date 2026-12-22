---
name: recording-the-screen
description: Records this Mac's screen, one app window or part of it with Maccimo Record and returns the MP4, or saves a screenshot. Use when the person asks to record, capture, film, demo or screenshot their screen, an app or a bug.
---
# Recording the screen

Every tool here belongs to the `maccimo-record` server.

## Workflow
1. Call `maccimo-record:list_capture_targets`. If Screen Recording is not allowed, stop and ask the person to allow Maccimo Record in System Settings › Privacy & Security › Screen Recording.
2. Choose the target. Prefer one window (`window_id`, followed as it moves) for showing an app; `area` for part of the screen (global points, origin at the main display's top left); `display_id` for a whole display. Only windows on the current Space are listed: if the app is missing, ask the person to bring it forward and list again.
3. Call `maccimo-record:start_recording`. Set `plain: true` when the video goes somewhere as it is (YouTube, a bug report); leave it off to keep the person's Record look. Turn on microphone, system audio or camera only when asked; microphone and camera also need the person to have them on in Record.
4. Do the thing being recorded. The person sees Record's control the whole time.
5. Call `maccimo-record:stop_recording` and give the person the MP4 path it returns.

`maccimo-record:recording_status` tells whether Record is recording and what it recorded last.

## Screenshots
`maccimo-record:take_screenshot` saves a PNG of one window (`window_id`) or display (`display_id`, main display by default) and returns its path. Screenshots taken here are deleted after a day; copy one elsewhere if the person wants to keep it.

## Never
Never record or capture with computer use, screenshot shortcuts or `screencapture`: these tools do it directly and the person keeps control.
