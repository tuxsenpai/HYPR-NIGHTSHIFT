#!/usr/bin/env sh

if ! command -v playerctl >/dev/null 2>&1; then
    exit 0
fi

playerctl metadata --format '{{title}} — {{artist}}' 2>/dev/null
