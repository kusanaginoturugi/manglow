# manglow

A small wrapper that renders a `man` page as Markdown and displays it with `glow`.

```sh
manglow printf
manglow 5 passwd
manglow -L ja psql
```

In an interactive terminal, an `fzf` menu opens after you close `glow`.

```text
shadow(5)
crypt(3)
< Back
/ Search manuals
q Quit
```

Selecting a related page shows the next man page. `/ Search manuals` searches
every page via `apropos`. Press `Ctrl-J` to label each row with a number and
jump straight to it.

## How it works

1. Render the man page to HTML with `man-db` and `groff`
2. Convert it to GitHub Flavored Markdown with `pandoc`
3. Display it in the terminal with `glow`
4. Browse related pages, history, and `apropos` search with `fzf`

If conversion fails, it falls back to plain `man`.

With `--engine man`, manglow skips HTML and converts roff directly with
`pandoc --from=man`. This is meant for comparison and experiments; `tbl`
tables and the like tend to break.

## Options

```text
--engine ENGINE
--style STYLE
--width COLUMNS
--no-pager
--browse
--no-browse
--related
--markdown
-h, --help
-V, --version
```

manglow options must come before man options.

With `--style auto` (the default), manglow asks the terminal for its
background color (OSC 11) and passes `light` or `dark` to glow. If the
terminal does not answer, it falls back to `COLORFGBG`, then to glow's own
detection.

```sh
manglow --style dark --width 100 -L ja psql
```

Defaults can also be set with environment variables.

```sh
export MANGLOW_ENGINE=man
export MANGLOW_STYLE=dark
export MANGLOW_WIDTH=100
export MANGLOW_PAGER=false
export MANGLOW_BROWSE=true
```

## Dependencies

- `man-db`
- `pandoc-cli`
- `glow`
- `fzf`
