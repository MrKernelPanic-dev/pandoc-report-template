-- filters/pagebreak.lua : traduit \newpage pour les formats autres que LaTeX
local breaks = {
  docx = pandoc.RawBlock("openxml", '<w:p><w:r><w:br w:type="page"/></w:r></w:p>'),
  html = pandoc.RawBlock("html", '<div style="break-after: page"></div>'),
  odt  = pandoc.RawBlock("opendocument", '<text:p text:style-name="Pagebreak"/>'),
}

function RawBlock(el)
  if not (el.format:match("tex") and el.text:match("^\\newpage%s*$")) then
    return nil
  end
  if FORMAT:match("latex") then return nil end
  for format, block in pairs(breaks) do
    if FORMAT:match(format) then return block end
  end
  return {}
end
