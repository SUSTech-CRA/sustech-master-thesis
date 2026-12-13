#!/usr/bin/env texlua

module = "sustechthesis"

supportdir     = "./testfiles/support"
checksuppfiles = {"*.tex", "*.bib"}

installfiles = {"*.cls", "dtx-style.sty", "*.bst"}
sourcefiles  = {"*.dtx", "*.ins", "*.bst"}

checkengines = {"xetex"}
stdengine    = "xetex"

checkconfigs = {
  "build",
  "testfiles/config-title-page",
  "testfiles/config-crossref",
  "testfiles/config-bibtex",
  "testfiles/config-biblatex",
}

-- 需要多次编译或外部工具的用例由各自的 config 负责
excludetests = {
  "06-*",
  "07-*",
  "09-*",
}

unpackexe  = "xetex"
typesetexe = "xelatex"
typesetruns = 4 -- Stabilize index hyperlinks after makeindex.
typesetopts = "-shell-escape -file-line-error -halt-on-error -interaction=nonstopmode"
docfiles = {"CHANGELOG.md"}
bibtexexe = "bibtex"
bibtexopts = ""
biberopts = "--quiet"

function docinit_hook()
  return cp("dtx-style.sty", unpackdir, typesetdir)
end

cleanfiles = {} -- Preserve root PDFs and release archives.

checkopts   = "-file-line-error -halt-on-error -interaction=nonstopmode"

-- 用例源文件沿用 .tex 后缀，而非 l3build 默认的 .lvt
lvtext = ".tex"
maxprintline = 79

-- 测试使用仓库自带的 fonts/，避免不同系统的字体差异影响日志比对
function checkinit_hook()
  return cp("fonts", maindir, testdir)
end
