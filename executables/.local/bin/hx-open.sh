#!/bin/sh
IFS= read -r path || [ -n "$path" ] || exit 1
echo $path
exec xdg-open "$path"
