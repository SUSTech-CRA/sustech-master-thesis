checksuppfiles = {"*.tex", "*.bib"}
testfiledir = "testfiles/10-biblatex"

includetests = {"*"}
excludetests = {}

-- Allow citation labels to settle after Biber generates the bibliography.
checkruns = 3
forcecheckruns = true

function runtest_tasks(name, run)
  if run == 1 then
    return "biber --quiet " .. name
  else
    return ""
  end
end
