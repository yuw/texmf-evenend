# evenend

A LuaLaTeX package that balances the columns on the last page of multi-column
text, so that the bottoms of the columns are even.

Version 20261209.1, 2026-12-09.
Author: Yuwsuke Kieda

A Japanese README is in `README-ja.md`.

## Description

In the multi-column mode of LaTeX (`\twocolumn`), the last page is filled
column by column, so the last column ends wherever the text ends. This package
re-divides the material of that page so that the columns end at the same
height. It has the same purpose as flushend, and in addition handles the
following.

- Three or more columns (`columns=3` and so on).
- Column floats (also those in the last column) and floats spanning all
  columns (at the top, and at the bottom with stfloats).
- Footnotes. By default footnotes are set in the full width of the text area
  at the bottom of every page, as multicol does. With `footnote=column` they
  are set at the bottom of each column, and on a balanced page a footnote
  moves with its reference to the column where the reference goes.
- Changing the number of columns in the middle of a page
  (`\evenendcolumns{3}`), with the columns before the change balanced. The
  column separation and the column rule can be given for each part.
- Floats spanning some of the columns, such as two columns of three
  (`spanfigure`, `spantable`).
- A `multicols` environment compatible with multicol (provided when multicol
  is not loaded) and `evenendmulticols`; both also work inside boxes such as
  tcolorbox and `minipage`, and can be nested once.
- Keeping the lines of the main text on the line pitch around floats
  (`floatgrid`).

With some numbers of lines only the last column is shorter (31 lines in two
columns give 16 and 15); the other columns are even.

## Usage

```latex
\documentclass[twocolumn]{jlreq}
\usepackage[footnote=column]{evenend}
```

Loading the package is enough: the page at the end of the document and the
page before `\onecolumn` are balanced. The package enters the multi-column
mode even when the class option `twocolumn` is not given.

| Package option | Value | Default | Meaning |
|---|---|---|---|
| `columns` | integer | 2 | number of columns (at load time only) |
| `footnote` | page/column | page | footnotes in the full width at the bottom of the page, or at the bottom of each column |
| `onecolumn` | true/false | true | balance the page before `\onecolumn` |
| `enable` | true/false | true | balance the page at the end of the document |
| `blockskip` | length | `2\baselineskip` | baseline distance across a change of the number of columns |
| `blockgap` | length | empty | space between the parts, measured as `\multicolsep` of multicol; used instead of `blockskip` when given |
| `blockmin` | length | `5\baselineskip` | start a new page when less than this height is left after a change |
| `spanfootnote` | above/bottom | above | with `footnote=column`, footnotes above or below a float spanning columns at the bottom |
| `headingskip` | column/block | column | treatment of the space above a heading that begins a part |
| `floatgrid` | true/false | true | keep the lines before and after floats on the line pitch |
| `gridreport` | summary/page/none | summary | how to report the pages where `floatgrid` does not apply |
| `debug` | true/false | false | write the heights of the columns and the decisions to the log |

The keys other than `columns` can also be set in the document with
`\evenendsetup{...}`.

Commands and environments: `\evenend`, `\raggedend`, `\evenendclearpage`,
`\evenendsetup`, `\evenendcolumns`, `\columnbreak`, `\flushcolumns`,
`\raggedcolumns`, `\evenendifpageempty`, `\evenendnewpage`; `spanfigure`,
`spantable`, `multicols`, `multicols*`, `evenendmulticols`.

## Requirements

- LuaLaTeX with LaTeX 2024-11-01 or later. Tested with TeX Live 2025 and 2026.
- Horizontal writing only. Tested with jlreq, the LuaTeX-ja classes
  (ltjsclasses) and article.
- No other package is required. It cannot be used together with packages that
  redefine `\@outputdblcol` (flushend, balance and the like). It works with
  stfloats, tcolorbox, hyperref and gyoudori.

## Documentation

The documentation is in English and in Japanese (`-en` and `-ja`). The three
documents are themselves typeset with evenend and serve as examples.

- `doc/evenend-en.pdf`, `doc/evenend-ja.pdf`: the manual (usage, options,
  commands, how it works, limitations).
- `doc/evenend-typography-en.pdf`, `doc/evenend-typography-ja.pdf`: the
  typographic view (what is aligned and what takes priority in the page
  layout).
- `doc/evenend-theory-en.pdf`, `doc/evenend-theory-ja.pdf`: the formalization
  (the definition of the problem, the procedure and the proofs).
- `doc/evenend-sample*.tex` and their PDFs: the samples whose pages are shown
  in the manual. `evenend-sample-options.pg` is written when
  `evenend-sample-options.tex` is typeset and is read by the manual.

To typeset the documents, typeset the samples first (the manual includes their
pages), then each document two or three times with LuaLaTeX. They need jlreq,
LuaTeX-ja, TikZ, tcolorbox, fancyvrb and hyperref.

The tests and the Lean 4 files that check a part of the formalization are in
the repository: https://github.com/yuw/texmf-evenend

## Installation

| Files | Location |
|---|---|
| `tex/evenend.sty`, `tex/evenend.lua` | `tex/lualatex/evenend/` |
| `doc/*`, `README.md`, `README-ja.md`, `LICENSE` | `doc/lualatex/evenend/` |

## License

MIT License (`LICENSE`).
