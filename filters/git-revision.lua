-- filters/git-revision.lua : version et date déduites de Git, sauf si le front-matter les fixe
local function git(...)
  local ok, out = pcall(pandoc.pipe, "git", { ... }, "")
  return ok and out:gsub("%s+$", "") or nil
end

function Meta(meta)
  meta.version = meta.version or git("describe", "--tags", "--always", "--dirty")
  meta.date = meta.date or git("log", "-1", "--format=%cs")
  return meta
end
