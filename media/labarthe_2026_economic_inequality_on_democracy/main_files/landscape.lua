--[[
landscape.lua: wide tables or figures on landscape pages, without a half-empty page before them.

Usage (in the paper):
  ::: {.landscape margin="1.5cm"}
  ... a wide table or figure ...
  :::

What it does (PDF):
  * the content goes on landscape pages (package pdflscape: the page is turned in PDF viewers);
  * \afterpage: the current page is first filled with the text that follows the div,
    and the landscape pages come right after it (no blank half page before them);
  * margin (optional, default 2cm): margins of the landscape pages only.
In Word and HTML the content stays where it is, upright.
]]

function Div(div)
  if not div.classes:includes("landscape") then return nil end
  if not (FORMAT:match("latex") or FORMAT:match("beamer")) then return div.content end
  local margin = div.attributes["margin"] or "2cm"
  local open  = string.format("\\afterpage{\\clearpage\\newgeometry{margin=%s}\\begin{landscape}", margin)
  local close = "\\end{landscape}\\restoregeometry}"
  local out = pandoc.List({pandoc.RawBlock("latex", open)})
  out:extend(div.content)
  out:insert(pandoc.RawBlock("latex", close))
  return out
end
