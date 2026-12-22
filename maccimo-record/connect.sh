#!/bin/sh
if [ ! -x "/Applications/Maccimo Record.app/Contents/MacOS/MaccimoRecord" ]; then
  echo "Maccimo Record isn't in your Applications folder. Get it at https://maccimo.com/record" >&2
  exit 1
fi
exec "/Applications/Maccimo Record.app/Contents/MacOS/MaccimoRecord" mcp
