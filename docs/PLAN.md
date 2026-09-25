# Plan

## Goal

Render man pages as readable Markdown in the terminal with glow, and ship it
on the AUR as `manglow`.

## Current scope

- Keep `manglow` a single POSIX `sh` script.
- Convert man pages through `man --html` + pandoc (default) or the direct
  roff engine.
- Browse related pages and search manuals with fzf.
- Pick a glow style that matches the terminal background automatically.

## Follow-up

- Consider a Solarized-tuned glow style JSON if the stock `light` style still
  looks too faint.
