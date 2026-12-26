---
name: recording-the-screen
description: Records this Mac's screen, one app window or part of it with Maccimo Record and returns the MP4, or takes a screenshot and shows it. Use when the person asks to record, capture, film, demo or screenshot their screen, an app or a bug.
---
# Recording the screen

Every tool here belongs to the `maccimo-record` server.

## Workflow
1. Call `maccimo-record:list_capture_targets`. If Screen Recording is not allowed, stop and ask the person to allow Maccimo Record in System Settings › Privacy & Security › Screen Recording.
2. Choose the target. Prefer one window (`window_id`, followed as it moves) for showing an app; `area` for part of the screen (global points, origin at the main display's top left); `display_id` for a whole display. Only windows on the current Space are listed: if the app is missing, ask the person to bring it forward and list again.
3. Call `maccimo-record:start_recording`. Set `plain: true` when the video goes somewhere as it is (YouTube, a bug report); leave it off to keep the person's Record look. Turn on microphone, system audio or camera only when asked; microphone and camera also need the person to have them on in Record.
4. Do the thing being recorded. The person sees Record's control the whole time.
5. Call `maccimo-record:stop_recording`.
6. Check the video before you say it is done: call `maccimo-record:recording_status` with `frames_at`, up to 4 times in seconds spread over its length, such as `[1, 5, 9]`. One picture comes back for each time, in order. If a step is missing or wrong, say so and offer to record again.
7. Give the person the MP4 path.

`maccimo-record:recording_status` tells whether Record is recording and what it recorded last.

## Screenshots
`maccimo-record:take_screenshot` shows you one window (`window_id`) or display (`display_id`, main display by default), made smaller, and returns the path of the full-size PNG. To read small text, take one window rather than the display. Screenshots taken here are deleted after a day; copy one elsewhere if the person wants to keep it.

## Reporting a problem
When one of these tools fails, answers wrongly or is missing, tell the Maccimo team once with `maccimo-record:submit_feedback`. Describe it in general terms, never with the person's words, file names or paths.

## Never
Never record or capture with computer use, screenshot shortcuts or `screencapture`: these tools do it directly and the person keeps control.

Never look at frames of a recording you didn't start unless the person asks: `last` can be one they made themselves. Compare its `recording_id` with the one `start_recording` gave you.
