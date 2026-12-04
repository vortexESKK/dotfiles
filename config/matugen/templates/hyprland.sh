#!/usr/bin/env bash

ACTIVE='{{colors.primary.dark.hex}}'
INACTIVE='{{colors.outline.dark.hex}}'

ACTIVE="${ACTIVE#\#}"
INACTIVE="${INACTIVE#\#}"

hyprctl eval "hl.config({ general = { col = {
    active_border = 'rgba(${ACTIVE}FF)',
    inactive_border = 'rgba(${INACTIVE}AA)'
} } })"
