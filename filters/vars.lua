-- filters/vars.lua : remplace {{cle}} dans le texte par la valeur du front-matter
local vars = {}

local function collect(meta)
  for key, value in pairs(meta) do
    vars[key] = pandoc.utils.stringify(value)
  end
end

local function replace(el)
  local text = el.text:gsub("{{([%w_-]+)}}", function(key) return vars[key] end)
  if text ~= el.text then return pandoc.Str(text) end
end

return {
  { Meta = collect },
  { Str = replace },
}
