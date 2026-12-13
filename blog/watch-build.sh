#!/bin/bash

inotifywait -q -m -e close_write `find . -iname "*.md"` | while read -r filename event; do
    make all
done
