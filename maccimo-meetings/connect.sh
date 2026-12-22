#!/bin/sh
if [ ! -x "/Applications/Maccimo Meetings.app/Contents/MacOS/maccimo-meetings" ]; then
  echo "Maccimo Meetings isn't in your Applications folder. Get it at https://maccimo.com/meetings" >&2
  exit 1
fi
exec "/Applications/Maccimo Meetings.app/Contents/MacOS/maccimo-meetings" mcp
