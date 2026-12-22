#!/bin/sh
if [ ! -x "/Applications/Maccimo Notes.app/Contents/MacOS/MaccimoNotes" ]; then
  echo "Maccimo Notes isn't in your Applications folder. Get it at https://maccimo.com/notes" >&2
  exit 1
fi
exec "/Applications/Maccimo Notes.app/Contents/MacOS/MaccimoNotes" mcp
