---
name: write-a-shellscript
description: write or refactor a shellscript elegantly.
---

# Write a shell script

The default path should be fast, and readable.

Failures should progress.

Write the main path so a reader can follow one item from input to result. Keep each transformation near the data it changes, and make it easy to see which failures stop, skip, or continue.

For a new Bash script, start from [the Bash template](template.sh).
Keep only the helpers the script uses. Use `msg` for progress, `warn` when
work can continue, and `die` when it must stop. Write results to stdout so
callers can pipe or capture them.
