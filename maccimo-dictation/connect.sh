#!/bin/sh
if [ ! -x "/Applications/Maccimo Dictation.app/Contents/MacOS/maccimo" ]; then
  echo "Maccimo Dictation isn't in your Applications folder. Get it at https://maccimo.com/dictation" >&2
  exit 1
fi
exec "/Applications/Maccimo Dictation.app/Contents/MacOS/maccimo" mcp
