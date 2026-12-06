#!/bin/bash
# Author: Prateek Singh Negi
# Helper: builds Linux/commands_output.txt (run from the repo root)
OUT=Linux/commands_output.txt
: > "$OUT"
for CMD in "ls -la ~" "ps aux | head -10" "df -h" "free -h"; do
  echo "===== \$ $CMD =====" >> "$OUT"
  bash -c "$CMD" >> "$OUT" 2>&1
  echo >> "$OUT"
done
echo "Saved to $OUT"
