#!/bin/bash
set -eu

if [ "$#" -lt 1 ]; then
  echo "Использование: $0 путь/к/файлу.apk [путь/к/файлу2.ipa ...]"
  exit 1
fi

for f in "$@"; do
  if [ ! -f "$f" ]; then
    echo "Файл не найден: $f" >&2
    continue
  fi
  hash=$(shasum -a 256 "$f" | awk '{print $1}')
  name=$(basename "$f")
  echo "Файл:       $name"
  echo "SHA-256:    $hash"
  echo "VirusTotal: https://www.virustotal.com/gui/file/$hash"
  echo "---"
done
