#!/usr/bin/env bash
set -euo pipefail

warn_label='warn:'
error_label='error:'
if [[ -t 2 && ${TERM:-dumb} != dumb && -z ${NO_COLOR:-} ]]; then
  warn_label=$'\e[33mwarn:\e[0m'
  error_label=$'\e[31merror:\e[0m'
fi

msg()  { printf '%s\n' "$*" >&2; }
warn() { printf '%s %s\n' "$warn_label" "$*" >&2; }
die()  { printf '%s %s\n' "$error_label" "$*" >&2; exit 1; }

# Put the script's commands here.
