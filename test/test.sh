#!/usr/bin/env bash
set -ex

cd "$(dirname "${BASH_SOURCE[0]}")/.."
mkdir -p public-test

# 在子 shell 中注册恢复操作，编译失败时也还原示例文件。
preview() (
  recipe=$1
  target=$2
  name=$3
  lang=$4
  source=sustechthesis-example
  if [[ $target == report ]]; then
    source+=-report
  fi

  trap 'python3 test/test-files.py --recipe "$recipe" --undo' EXIT
  python3 test/test-files.py --recipe "$recipe" --lang "$lang"
  make "$target"
  cp "$source.pdf" "public-test/$source-$name.pdf"
)

# 切换 BibTeX 和 Biber 时，旧的 latexmk 依赖记录可能重新生成不兼容的 .bbl。
reset_bibliography() {
  rm -f sustechthesis-example.{aux,bbl,bcf,fdb_latexmk,run.xml}
}

reset_bibliography
preview 1 thesis cn cn
preview 2 thesis en en
reset_bibliography
preview 3 thesis biber cn

for report in 4:progress 5:proposal 6:practice; do
  for lang in cn en; do
    preview "${report%%:*}" report "${report#*:}-$lang" "$lang"
  done
done
