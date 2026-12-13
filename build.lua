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
unpackopts = [["\def\graduateonly{}\input"]]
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

-- Each historical image overrides only the cases that differ from latest.
-- Use a private copy per config so a check never changes tracked references.
local year = (os.getenv("SUSTECH_TEXLIVE") or ""):match("^TL(%d%d%d%d)%-historic$")
  or (status.banner or ""):match("TeX Live (%d%d%d%d)")

function checkinit_hook()
  if cp("fonts", maindir, testdir) ~= 0 then return 1 end
  if not year then return 0 end
  local overrides = "testfiles/baselines/TL" .. year
  if not direxists(overrides) then return 0 end

  local cases = testdir .. "/cases"
  if mkdir(cases) ~= 0 or cp("*.tex", testfiledir, cases) ~= 0
      or cp("*.tlg", testfiledir, cases) ~= 0 then return 1 end
  for _, ref in ipairs(filelist(testfiledir, "*.tlg")) do
    if fileexists(overrides .. "/" .. ref) then
      if cp(ref, overrides, cases) ~= 0 then return 1 end
    end
  end
  print("Using " .. overrides .. " with default references for other cases")
  testfiledir = cases
  return 0
end
