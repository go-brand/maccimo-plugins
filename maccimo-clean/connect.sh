#!/bin/sh
if [ ! -x "/Applications/Maccimo Clean.app/Contents/MacOS/MaccimoClean" ]; then
  echo "Maccimo Clean isn't in your Applications folder. Get it at https://maccimo.com/clean" >&2
  exit 1
fi
exec "/Applications/Maccimo Clean.app/Contents/MacOS/MaccimoClean" mcp
