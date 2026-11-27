-- filters/comment.lua : retire les blocs ::: comment du document généré
function Div(el)
  if el.classes:includes("comment") then
    return {}
  end
end
