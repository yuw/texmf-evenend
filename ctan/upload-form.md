# CTANの申込書の下書き

CTANのアップロードの申込書（https://ctan.org/upload）に書く内容の下書き．
申込書の欄はすべて英語で書く（「Announcement」と「Administrative notes」も英語）．
このファイルはCTANの配布物には入れない（`tools/ctan/mkctan.sh`が除く）．

evenendはCTANに未登録である（2026-12-08に`https://ctan.org/pkg/evenend`がないことを確かめた）．
新しいパッケージとして出す（申込書で「new」を選ぶ）．
連絡先（メールアドレス）は公開しないので，このファイルにも配布物にも書かず，申込書の「Your email」の欄にだけ入力する．

## Package information

| 欄 | 内容 |
|---|---|
| Name of your contribution | `evenend` |
| Version | 20261209.0（`evenend.sty`の`\ProvidesPackage`の`v20261209.0`，READMEの版と同じ．`tools/ctan/mkctan.sh`が一致を確かめる） |
| Maintainer | Yuwsuke Kieda |
| Your email | （申込書にだけ入力する．CTANは公開しない） |
| Summary | Balance the columns on the last page of multi-column text (LuaLaTeX) |
| Suggested CTAN directory | `/macros/luatex/latex/evenend`（LuaLaTeX専用のパッケージの置き場所．日本語組版に限らないので`/macros/jptex/`ではない） |
| License type | MIT License |
| Topics（申込書にはないが，Descriptionの参考） | `multicol`，`luatex`，`layout`，`float`，`footnote`，`japanese-doc`（説明書は英語版と日本語版） |

### Description

```text
The package balances the columns on the last page of text set in the
multi-column mode of LaTeX (\twocolumn), so that the columns end at the same
height. It has the same purpose as flushend, and also handles three or more
columns, column floats and floats spanning all columns, and footnotes (set in
the full width at the bottom of the page as multicol does, or at the bottom of
each column, where a footnote moves with its reference).

The number of columns can be changed in the middle of a page, with the columns
before the change balanced. Floats can span some of the columns. A multicols
environment compatible with multicol is provided, which also works inside
boxes such as tcolorbox and minipage. The lines of the main text are kept on
the line pitch around floats.

Requires LuaLaTeX (LaTeX 2024-11-01 or later). Horizontal writing only; tested
with jlreq, the LuaTeX-ja classes and article. The documentation is in
English and Japanese.
```

### Announcement

```text
evenend is a new LuaLaTeX package that balances the columns on the last page
of multi-column text. Besides two columns it handles three or more columns,
floats, footnotes at the bottom of the page or of each column, changes of the
number of columns within a page, floats spanning some of the columns, and a
multicols environment compatible with multicol. The documentation is in
Japanese.
```

### Administrative notes

空欄にする．この欄は，カタログの項目に別の文書を載せてほしいなど，CTANの担当者に頼みたいことがあるときにだけ書く
（gyoudoriの申込で配布物の構成やライセンスの説明を書いたところ，この欄はそのためのものではないと指摘された）．

## Communication channel URLs

いずれも任意．

| 欄 | 内容 |
|---|---|
| Home page | （空欄） |
| Bug tracker | https://github.com/yuw/texmf-evenend/issues |
| Repository | https://github.com/yuw/texmf-evenend |

## 出す前に確かめること

1. 変更をコミットする（`tools/ctan/mkctan.sh`は，gitに登録したファイルだけからアーカイブを作る）．
2. 版番号・日付・作者名がsty，CTAN用のREADME，説明書でそろっていることを確かめる（`tools/ctan/mkctan.sh`が確かめる）．
3. `tools/ctan/mkctan.sh`でアーカイブ`build/ctan/evenend.zip`を作る（見本と説明書のPDFはソースから組み直して入れ，
   登録済みのPDFとページ数が同じこと，警告がないことを確かめる）．
4. アーカイブを展開して中身を見る．`build/ctan/evenend.tds.zip`（配布物には入れない，テスト用のTDSの形のもの）を
   空のTEXMFツリーに展開し，TeX Live 2025と2026のLuaLaTeXで組めるか確かめる．
5. 説明書は英語版（`-en`）と日本語版（`-ja`）がある．日本語版を直したら，英語版も合わせて直す．
