-- filters/include.lua : un bloc ```include liste les fichiers à insérer
function CodeBlock(el)
  if not el.classes:includes("include") then return nil end

  local blocks = pandoc.Blocks({})
  for path in el.text:gmatch("[^\n]+") do
    local fh = assert(io.open(path, "r"))
    local doc = pandoc.read(fh:read("a"), "markdown", PANDOC_READER_OPTIONS)
    fh:close()
    blocks:extend(doc.blocks)
  end
  return blocks
end
