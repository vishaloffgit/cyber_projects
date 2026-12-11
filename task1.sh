#!/usr/bin/env bash
set -eu

read -r -p 'Password length (minimum 12): ' length

if [[ ! $length =~ ^[0-9]+$ ]] || (( length < 12 )); then
  printf 'Please enter a whole number of at least 12.\n' >&2
  exit 1
fi

if ! command -v shuf >/dev/null 2>&1; then
  printf 'This script needs the shuf command (GNU coreutils).\n' >&2
  exit 1
fi

if [[ ! -r /dev/urandom ]]; then
  printf 'Secure random source /dev/urandom is unavailable.\n' >&2
  exit 1
fi

letters='A-Za-z'
digits='0-9'
symbols='!@#$%^&*()_+=?.,-'
all_chars="${letters}${digits}${symbols}"

pick_one() {
  LC_ALL=C tr -dc "$1" </dev/urandom | head -c 1
}

remaining=$((length - 3))
extra=$(LC_ALL=C tr -dc "$all_chars" </dev/urandom | head -c "$remaining")
password="$(pick_one "$letters")$(pick_one "$digits")$(pick_one "$symbols")${extra}"

printf '%s' "$password" | LC_ALL=C fold -w1 | shuf | tr -d '\n'
printf '\n
