-- filters/callout.lua : encadrés ::: note, ::: tip et ::: warning, dans chaque format
local titles = { note = "Note", tip = "Astuce", warning = "Attention" }
local colors = { note = "accent", tip = "teal", warning = "red!70!black" }

function Div(el)
  local kind = el.classes[1]
  if not titles[kind] then return nil end
  local title = el.attributes.title or titles[kind]
  el.attributes.title = nil

  if FORMAT:match("latex") then
    return {
      pandoc.RawBlock("latex", string.format(
        "\\begin{tcolorbox}[colframe=%s,colback=%s!5,title={%s}]",
        colors[kind], colors[kind], title)),
      el,
      pandoc.RawBlock("latex", "\\end{tcolorbox}"),
    }
  elseif FORMAT:match("html") then
    el.classes:insert("callout")
    el.content:insert(1, pandoc.Para({ pandoc.Strong(title) }))
    return el
  elseif FORMAT:match("docx") then
    el.attributes["custom-style"] = "Encadré"
    el.content:insert(1, pandoc.Para({ pandoc.Strong(title) }))
    return el
  end
end
