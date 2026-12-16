#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'usage: %s [--dry-run] [--target DIR]\n' "${0##*/}"
  printf 'copy .bash_aliases into a target directory\n'
}

dry_run=0
target="${HOME}"

while (($# > 0)); do
  case "$1" in
    --dry-run)
      dry_run=1
      ;;
    --target)
      shift
      if [[ $# -eq 0 ]]; then
        usage >&2
        exit 2
      fi
      target="$1"
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

src_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src_file="${src_dir}/.bash_aliases"
dest_file="${target}/.bash_aliases"

if [[ ! -f "$src_file" ]]; then
  printf 'missing source: %s\n' "$src_file" >&2
  exit 1
fi

if [[ "$dry_run" -eq 1 ]]; then
  printf 'would install %s -> %s\n' "$src_file" "$dest_file"
  exit 0
fi

mkdir -p "$target"

if [[ -f "$dest_file" ]] && cmp -s "$src_file" "$dest_file"; then
  printf 'already current: %s\n' "$dest_file"
  exit 0
fi

cp "$src_file" "$dest_file"
printf 'installed: %s\n' "$dest_file"
printf 'source it from ~/.bashrc: . ~/.bash_aliases\n'
