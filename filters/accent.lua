-- filters/accent.lua : transmet la couleur accent du front-matter à la feuille de style HTML
function Meta(meta)
  if not FORMAT:match("html") or not meta.accent then return nil end

  local css = string.format("<style>:root { --accent: #%s; }</style>",
    pandoc.utils.stringify(meta.accent))
  local includes = meta["header-includes"]
  if includes == nil then
    includes = pandoc.MetaList({})
  elseif pandoc.utils.type(includes) ~= "List" then
    includes = pandoc.MetaList({ includes })
  end
  includes:insert(pandoc.MetaBlocks({ pandoc.RawBlock("html", css) }))
  meta["header-includes"] = includes
  return meta
end
