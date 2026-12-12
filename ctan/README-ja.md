# evenend

多段組の最終ページで，各段の下端を揃えるLuaLaTeX用のパッケージである．

版20261209.1，2026年12月9日．
作者：木枝祐介（Yuwsuke Kieda）

英語のREADMEは`README.md`にある．

## 概要

LaTeXの段組のモード（`\twocolumn`）では，最終ページは段ごとに埋められるので，最後の段は本文が終わった所で終わる．
このパッケージは，そのページの材料を分け直して，各段が同じ高さで終わるようにする．
flushendと同じ目的のものだが，次の点も扱う．

- 3段以上の段組（`columns=3`など）．
- 段内フロート（最右段に載ったものも含む）と段抜きフロート（上端と，stfloatsによる下端）．
- 脚注．
  既定では，multicolと同じく脚注を版面の全幅で組み，すべてのページで版面の下端に置く．
  `footnote=column`では各段の下端に置き，揃えるページでは参照位置が移った段へ脚注も移す．
- ページの途中での段数の切り換え（`\evenendcolumns{3}`）．
  切り換えの前の段組も下端を揃える．
  段間と段間罫は段組ごとに指定できる．
- 3段組の2段ぶんのように，一部の段にまたがるフロート（`spanfigure`，`spantable`）．
- multicol互換の`multicols`環境（multicolを読み込んでいないときに用意する）と`evenendmulticols`環境．
  どちらもtcolorboxや`minipage`などの箱の中でも使え，2重まで入れ子にできる．
- フロートの前後で，本文の行を行送りの位置に保つ（`floatgrid`）．

行数によっては最右段だけが短くなる（2段で31行なら16行と15行）．
それ以外の段は下端が揃う．

## 使い方

```latex
\documentclass[twocolumn]{jlreq}
\usepackage[footnote=column]{evenend}
```

読み込むだけで，文書末のページと`\onecolumn`の直前のページが揃う．
クラスオプション`twocolumn`を付けなくても，読み込むと段組のモードに入る．

| オプション | 値 | 既定 | 意味 |
|---|---|---|---|
| `columns` | 整数 | 2 | 段数（読み込み時のみ） |
| `footnote` | page／column | page | 脚注を版面の全幅で版面の下端に置くか，各段の下端に置くか |
| `onecolumn` | true／false | true | `\onecolumn`の直前のページも揃える |
| `enable` | true／false | true | 文書末のページを揃える |
| `blockskip` | 寸法 | `2\baselineskip` | 段数の切り換えの前後の行のベースライン間 |
| `blockgap` | 寸法 | 空 | 段組の間のアキ（multicolの`\multicolsep`と同じ測り方）．空でなければ`blockskip`の代わりに使う |
| `blockmin` | 寸法 | `5\baselineskip` | 切り換えの後に残った高さがこれより小さければ改ページする |
| `spanfootnote` | above／bottom | above | `footnote=column`で，下の段をまたぐフロートの上に脚注を置くか，下に置くか |
| `headingskip` | column／block | column | 段組が見出しで始まるときの見出しの上アキの扱い |
| `floatgrid` | true／false | true | フロートの前後の本文の行を行送りの位置に合わせる |
| `gridreport` | summary／page／none | summary | `floatgrid`が効かないページの報告のしかた |
| `debug` | true／false | false | 段ごとの高さと判断の記録をログに書く |

`columns`以外のキーは，文書中でも`\evenendsetup{...}`で変えられる．

命令と環境：`\evenend`，`\raggedend`，`\evenendclearpage`，`\evenendsetup`，`\evenendcolumns`，`\columnbreak`，`\flushcolumns`，`\raggedcolumns`，`\evenendifpageempty`，`\evenendnewpage`，`spanfigure`，`spantable`，`multicols`，`multicols*`，`evenendmulticols`．

## 動作要件

- LuaLaTeX（LaTeX 2024-11-01以降）．
  TeX Live 2025と2026で動作を確かめている．
- 横組のみ．
  jlreq，LuaTeX-jaのクラス（ltjsclasses），articleで動作を確かめている．
- ほかのパッケージは要らない．
  `\@outputdblcol`を再定義するパッケージ（flushend，balanceなど）とは併用できない．
  stfloats，tcolorbox，hyperref，gyoudoriは併用できる．

## 説明書

説明書は英語版（`-en`）と日本語版（`-ja`）がある．
3つの文書は，それ自体がevenendで組んだ見本になっている．

- `doc/evenend-en.pdf`，`doc/evenend-ja.pdf`：マニュアル（使い方，オプション，命令，仕組み，制限事項）．
- `doc/evenend-typography-en.pdf`，`doc/evenend-typography-ja.pdf`：組版の体裁（紙面の構成として何を揃え，何を優先するか）．
- `doc/evenend-theory-en.pdf`，`doc/evenend-theory-ja.pdf`：定式化（問題の定義，手順，証明）．
- `doc/evenend-sample*.tex`とそのPDF：マニュアルにページを貼り込む見本．
  `evenend-sample-options.pg`は，`evenend-sample-options.tex`を組むと書き出され，マニュアルが読む．

文書を組むには，先に見本を組み（マニュアルが見本のページを貼り込む），それから各文書をLuaLaTeXで2回から3回組む．
jlreq，LuaTeX-ja，TikZ，tcolorbox，fancyvrb，hyperrefが要る．

テストと，定式化の一部を確かめるLean 4のファイルは，リポジトリにある：
https://github.com/yuw/texmf-evenend

## インストール

| ファイル | 置き場所 |
|---|---|
| `tex/evenend.sty`，`tex/evenend.lua` | `tex/lualatex/evenend/` |
| `doc/*`，`README.md`，`README-ja.md`，`LICENSE` | `doc/lualatex/evenend/` |

## ライセンス

MITライセンス（`LICENSE`）．
