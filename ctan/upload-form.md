# CTANの申込書の下書き

CTANのアップロードの申込書（https://ctan.org/upload）に書く内容の下書き．
申込書の欄はすべて英語で書く（「Announcement」と「Administrative notes」も英語）．
欄の名前と順は，2026-12-12の申込書に合わせてある．
このファイルはCTANの配布物には入れない（`tools/ctan/mkctan.sh`が除く）．

evenendはCTANに未登録である（2026-12-12に`https://ctan.org/pkg/evenend`がないことを確かめた）．
新しいパッケージとして出す（申込書の頭で「New package」を選ぶ）．
連絡先（メールアドレス）は公開しないので，このファイルにも配布物にも書かず，申込書の「Your email」の欄にだけ入力する．

## パッケージの情報

| 欄 | 内容 |
|---|---|
| Name of your contribution | `evenend` |
| Version | `20261209.1` |
| Maintainer | `Yuwsuke Kieda` |
| Your name | `Yuwsuke Kieda` |
| Your email | （申込書にだけ入力する．CTANは公開しない） |
| Summary | `Balance the columns on the last page of multi-column text (LuaLaTeX)` |
| Description | 下の「Description」 |
| Suggested CTAN directory | `/macros/luatex/latex/evenend` |
| Announcement | 下の「Announcement」 |
| Administrative notes | 空欄 |
| License type | `MIT License` |
| Archive file | `build/ctan/evenend.zip` |

- Versionは，`evenend.sty`の`\ProvidesPackage`の`v20261209.1`，CTAN用のREADMEの版と同じにする．
  styとREADMEの一致は`tools/ctan/mkctan.sh`が確かめるが，この下書きは確かめないので，手で合わせる．
- Suggested CTAN directoryは，LuaLaTeX専用のパッケージの置き場所にする．
  日本語組版に限らないので`/macros/jptex/`ではない．
  `/macros/luatex/latex/`があることは2026-12-12に確かめた．
- Administrative notesは，カタログの項目に別の文書を載せてほしいなど，CTANの担当者に頼みたいことがあるときにだけ書く．
  gyoudoriの申込で配布物の構成やライセンスの説明を書いたところ，この欄はそのためのものではないと指摘された．
- 申込書にトピックの欄はない（CTANの担当者が付ける）．
  参考：`multicol`，`luatex`，`layout`，`float`，`footnote`．

### Description

```text
evenend balances the columns on the last page of text set in the multi-column mode of LaTeX (\twocolumn), so that the bottoms of the columns are even. It has the same purpose as flushend, but it also handles three or more columns, column floats and full-width floats, and footnotes. Footnotes are set in the full width of the text area at the bottom of the page, as multicol does, or at the bottom of each column, where a footnote moves with its reference.

The number of columns can be changed in the middle of a page, and the columns before the change are balanced as well. Floats can span some of the columns. A multicols environment compatible with multicol is provided; it also works inside boxes such as tcolorbox and minipage. The lines of the main text are kept on the line grid before and after floats.

The package requires LuaLaTeX (LaTeX 2024-11-01 or later) and supports horizontal writing only. It is tested with jlreq, the LuaTeX-ja classes and article. The documentation is in English and Japanese.
```

### Announcement

```text
evenend is a new LuaLaTeX package that balances the columns on the last page of multi-column text. Besides two columns it handles three or more columns, column floats and full-width floats, footnotes at the bottom of the page or of each column, changes of the number of columns within a page, floats spanning some of the columns, and a multicols environment compatible with multicol. The documentation is in English and Japanese.
```

## 連絡先のURL

いずれも任意．

| 欄 | 内容 |
|---|---|
| Home page | 空欄 |
| Bug tracker | `https://github.com/yuw/texmf-evenend/issues` |
| Support | 空欄 |
| Announcements | 空欄 |
| Repository | `https://github.com/yuw/texmf-evenend` |
| Developers | 空欄 |

## 出す前に確かめること

1. 変更をコミットする（`tools/ctan/mkctan.sh`は，gitに登録したファイルだけからアーカイブを作る）．
2. `tools/ctan/mkctan.sh`でアーカイブ`build/ctan/evenend.zip`を作る．
   版番号・日付がsty，CTAN用のREADME，説明書でそろっていることを，この道具が確かめる．
   見本と説明書のPDFはソースから組み直して入れ，登録済みのPDFとページ数が同じこと，警告がないことも確かめる．
3. アーカイブを展開して中身を見る．
   `build/ctan/evenend.tds.zip`（配布物には入れない，テスト用のTDSの形のもの）を空のTEXMFツリーに展開し，TeX Live 2025と2026のLuaLaTeXで組めるか確かめる．
4. 説明書は英語版（`-en`）と日本語版（`-ja`）がある．
   日本語版を直したら，英語版も合わせて直す．
5. 版を上げたら，この下書きのVersionも合わせる．
