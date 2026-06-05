#!/usr/bin/env sh
set -eu

require_signoff=0

if [ "${1:-}" = "--require-signoff" ]; then
  require_signoff=1
  shift
fi

if [ "$#" -ne 1 ]; then
  printf 'usage: %s [--require-signoff] <commit-message-file>\n' "$0" >&2
  exit 2
fi

message_file=$1

if [ ! -f "$message_file" ]; then
  printf 'commit message file does not exist: %s\n' "$message_file" >&2
  exit 2
fi

awk '
  length($0) > 78 {
    printf "%d: %d: %s\n", NR, length($0), $0
    bad = 1
  }
  END { exit bad }
' "$message_file"

if [ "$require_signoff" -eq 1 ] && ! grep -Eq '^Signed-off-by: .+ <.+>$' "$message_file"; then
  printf 'commit message is missing a Signed-off-by footer\n' >&2
  exit 1
fi
