#!/bin/sh
if [ ! -x "/Applications/Maccimo Design.app/Contents/MacOS/maccimo-design" ]; then
  echo "Maccimo Design isn't in your Applications folder. Get it at https://maccimo.com/design" >&2
  exit 1
fi
exec "/Applications/Maccimo Design.app/Contents/MacOS/maccimo-design" mcp
