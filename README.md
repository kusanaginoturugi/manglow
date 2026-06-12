# manglow

`man` ページを Markdown に変換し、`glow` で表示する小さなラッパー。

```sh
manglow printf
manglow 5 passwd
manglow -L ja psql
```

対話端末では `glow` を閉じた後に `fzf` メニューが開く。

```text
shadow(5)
crypt(3)
< Back
/ Search manuals
q Quit
```

関連ページを選ぶと次の man ページを表示する。`/ Search manuals` は
`apropos` の全ページから検索する。

## 仕組み

1. `man-db` と `groff` で man ページを HTML 化
2. `pandoc` で GitHub Flavored Markdown に変換
3. `glow` でターミナル表示
4. `fzf` で関連ページ、履歴、`apropos` 検索を操作

変換に失敗した場合は通常の `man` にフォールバックする。

`--engine man` を指定すると HTML を経由せず、`pandoc --from=man` で
roff から直接変換する。比較・実験用。`tbl` テーブルなどは崩れやすい。

## オプション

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

`manglow` のオプションは `man` のオプションより前に指定する。

```sh
manglow --style dark --width 100 -L ja psql
```

環境変数でも既定値を変更できる。

```sh
export MANGLOW_ENGINE=man
export MANGLOW_STYLE=dark
export MANGLOW_WIDTH=100
export MANGLOW_PAGER=false
export MANGLOW_BROWSE=true
```

## 依存

- `man-db`
- `pandoc-cli`
- `glow`
- `fzf`
