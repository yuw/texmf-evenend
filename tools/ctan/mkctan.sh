#!/bin/sh
# CTANに出すアーカイブを作る．
#   build/ctan/evenend.zip（展開するとevenend/．CTANに出すのはこれだけ）
#   build/ctan/evenend.tds.zip（同じファイルをTDSの形に並べたもの．空のTEXMFに入れて組むテスト用で，
#     CTANには出さない）
# READMEはこのリポジトリのREADME.mdではなく，CTAN用のctan/README.md，ctan/README-ja.mdを入れる．
# 説明書と見本のPDFは，並べたソースとsty・luaだけからLuaLaTeXで組み直して入れ，リポジトリに
# 登録してあるPDFとページ数が同じことを確かめる．lean/とtest/は入れない（リポジトリにある）．
# 使い方：sh tools/ctan/mkctan.sh
#   版番号や日付が食い違う，などの問題があれば止まる．
#   lualatexとpdfinfoはPATHから探す（例：PATH=/usr/local/texlive/2026/bin/universal-darwin:$PATH）．
# 中身はgitに登録したファイルだけから作る．配る範囲にgitに登録していないファイルがあれば止まる
# （置いたままのメモや下書きを配らないため．配るならgit addしてから作る）．
# コミットの前に試すときは，MKCTAN_UNTRACKED=1を付けると，登録していないファイルも入れる．
set -e
root=$(cd "$(dirname "$0")/../.." && pwd)
cd "$root"
out="$root/build/ctan"
stage="$out/stage"
rm -rf "$stage" "$out/evenend.zip" "$out/evenend.tds.zip"
mkdir -p "$stage/evenend" "$stage/tds" "$stage/docbuild"
pkg="$stage/evenend"
tds="$stage/tds"
texdir=tex/lualatex/evenend
docdir=doc/lualatex/evenend
samples="evenend-sample evenend-sample-column evenend-sample-switch evenend-sample-same
  evenend-sample-colsep evenend-sample-box evenend-sample-nest evenend-sample-span
  evenend-sample-options"
docs="evenend-en evenend-typography-en evenend-theory-en
  evenend-ja evenend-typography-ja evenend-theory-ja"

fail() { echo "mkctan: $*" >&2; exit 1; }

# 1. 版番号と日付（evenend.styの\ProvidesPackageが基準）
provides=$(sed -n 's/^\\ProvidesPackage{evenend}\[\([0-9/]*\) v\([0-9.]*\) .*/\1 \2/p' $texdir/evenend.sty)
date=${provides% *}; ver=${provides#* }
[ -n "$date" ] && [ -n "$ver" ] || fail "cannot read \\ProvidesPackage"
isodate=$(echo "$date" | tr / -)
jdate=$(echo "$date" | awk -F/ '{printf "%d年%d月%d日", $1, $2, $3}')
grep -q "^Version $ver, $isodate\.$" ctan/README.md || fail "ctan/README.md: version/date is not 'Version $ver, $isodate.'"
grep -q "^版$ver，$jdate．$" ctan/README-ja.md || fail "ctan/README-ja.md: version/date is not '版$ver，$jdate．'"
for d in $docs; do
  grep -q "^\\\\date{v$ver}" $docdir/$d.tex || fail "$d.tex: \\date is not 'v$ver'"
done
echo "version $ver, $isodate"

# 2. 配る対象のファイル（gitに登録したもの）
#    このリポジトリのREADME，Makefile，tools/，test/，lean/，申込書の下書きは除く
pick() {
  while read -r f; do [ -f "$f" ] && echo "$f"; done \
  | grep -v -e '^\.' -e '/\.' -e '^build/' -e '^tools/' -e '^test/' -e '^lean/' -e '^Makefile$' \
           -e '^README\.md$' -e '^ctan/upload-form\.md$' || true
}
untracked=$(git ls-files --others --exclude-standard | pick)
if [ -n "$MKCTAN_UNTRACKED" ]; then
  [ -z "$untracked" ] || echo "mkctan: including files not added to git: $(echo $untracked)" >&2
  files=$( (git ls-files --cached; git ls-files --others --exclude-standard) | sort -u | pick)
else
  [ -z "$untracked" ] || fail "files not added to git: $(echo $untracked)"
  files=$(git ls-files --cached | sort -u | pick)
fi
bad=$(echo "$files" | grep -v -E '^[A-Za-z0-9/._+-]+$' || true)
[ -z "$bad" ] || fail "bad file names: $bad"
# メールアドレスは配布物に書かない（PDFは除く）
mail=$(echo "$files" | grep -v '\.pdf$' | xargs grep -I -n -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' 2>/dev/null || true)
[ -z "$mail" ] || fail "e-mail addresses in: $mail"

# 3. 並べる（CTANの展開した形と，TDSの形）．PDFはここでは並べず，4.で組んだものを入れる
put() { # put 元 先
  mkdir -p "$(dirname "$2")"; cp "$1" "$2"
}
for f in $files; do
  case "$f" in
    $docdir/*.pdf)                     ;;
    $texdir/*)                         put "$f" "$pkg/tex/${f##*/}";  put "$f" "$tds/$f" ;;
    $docdir/*)                         put "$f" "$pkg/doc/${f##*/}";  put "$f" "$tds/$f" ;;
    ctan/README.md|ctan/README-ja.md)  put "$f" "$pkg/${f#ctan/}";    put "$f" "$tds/$docdir/${f#ctan/}" ;;
    LICENSE)                           put "$f" "$pkg/$f";            put "$f" "$tds/$docdir/$f" ;;
    *) fail "no place for $f" ;;
  esac
done

# 4. 見本と説明書のPDFを，並べたソースとsty・luaだけで組む
#    （TEXINPUTSとLUAINPUTSでこのstyとluaを先に見せる）
command -v lualatex >/dev/null && command -v pdfinfo >/dev/null || fail "lualatex/pdfinfo not found in PATH"
pages() { pdfinfo "$1" | awk '/^Pages/{print $2}'; }
cp "$pkg"/doc/*.tex "$stage/docbuild/"   # .pgは写さない（見本を組むと書き出される）
(
  cd "$stage/docbuild"
  TEXINPUTS="$pkg/tex//:"; LUAINPUTS="$pkg/tex//:"; export TEXINPUTS LUAINPUTS
  run() { lualatex -interaction=nonstopmode -halt-on-error "$1" >/dev/null 2>&1 || fail "lualatex $1"; }
  check() { # check 名前：このstyで組んだか，警告がないか，ページ数が登録済みのPDFと同じか
    grep -q "^Package: evenend $date v$ver" "$1.log" || fail "$1: not typeset with evenend v$ver"
    tr -d '\n' < "$1.log" | grep -q -F "$pkg/tex/evenend.sty" || fail "$1: evenend.sty was read from another place"
    w=$(grep -c -e 'undefined' -e 'may have changed' -e '^Overfull' -e '^Underfull' -e 'Package evenend Warning' "$1.log" || true)
    [ "$w" = 0 ] || fail "$1: $w warnings (undefined references, Overfull/Underfull or evenend)"
    [ -f "$root/$docdir/$1.pdf" ] || fail "$1.pdf is not in $docdir"
    [ "$(pages "$1.pdf")" = "$(pages "$root/$docdir/$1.pdf")" ] \
      || fail "$1: $(pages "$1.pdf") pages, but $docdir/$1.pdf has $(pages "$root/$docdir/$1.pdf")"
    put "$1.pdf" "$pkg/doc/$1.pdf"; put "$1.pdf" "$tds/$docdir/$1.pdf"
  }
  for d in $samples; do run "$d"; check "$d"; done
  cmp -s evenend-sample-options.pg "$pkg/doc/evenend-sample-options.pg" \
    || fail "evenend-sample-options.pg differs from the one in $docdir"
  for d in $docs; do
    run "$d"; run "$d"
    for i in 1 2 3; do
      grep -q 'may have changed' "$d.log" || break
      run "$d"
    done
    check "$d"
  done
)

# 5. 検査：ファイル名，改行コード，説明書のPDF
cd "$stage"
bad=$(find evenend tds | grep -v -E '^[A-Za-z0-9/._+-]+$' || true)
[ -z "$bad" ] || fail "bad file names: $bad"
crlf=$(find evenend -type f \( -name '*.tex' -o -name '*.sty' -o -name '*.lua' -o -name '*.md' \) -exec grep -l "$(printf '\r')" {} + || true)
[ -z "$crlf" ] || fail "CRLF line endings: $crlf"
for d in $docs $samples; do
  [ -f "evenend/doc/$d.pdf" ] || fail "missing doc/$d.pdf"
done
junk=$(find evenend tds -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' \) || true)
[ -z "$junk" ] || fail "auxiliary files: $junk"

# 6. パーミッション：ディレクトリは755，ファイルは644
find evenend tds -type d -exec chmod 755 {} +
find evenend tds -type f -exec chmod 644 {} +

# 7. まとめる
(cd tds && zip -q -r -X "$out/evenend.tds.zip" tex doc)
zip -q -r -X "$out/evenend.zip" evenend
cd "$root"
echo "$out/evenend.zip: $(unzip -l "$out/evenend.zip" | tail -1 | awk '{print $2}') files (for CTAN)"
echo "$out/evenend.tds.zip: $(unzip -l "$out/evenend.tds.zip" | tail -1 | awk '{print $2}') files (for tests only)"
