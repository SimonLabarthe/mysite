--[[
landscape.lua: wide tables or figures on landscape pages, without a half-empty page before them.

Usage (in the paper):
  ::: {.landscape}
  ... a wide table or figure ...
  :::
  ::: {.landscape extend="2cm"}     a long table may go up to 2cm into the top margin (default 3cm)
  :::

What it does (PDF):
  * the content goes on landscape pages (package pdflscape: the page is turned in PDF viewers);
  * \afterpage: the current page is first filled with the text that follows the div,
    and the landscape pages come right after it (no blank half page before them);
  * a long table (longtable) wider than the text may go up to `extend` into the margin
    without the page number (the top of the portrait page, seen on the right once turned).
    the margins themselves are not changed: changing them (\newgeometry) inside
    \afterpage breaks the height of the next portrait page.
In Word and HTML the content stays where it is, upright.
]]

function Div(div)
  if not div.classes:includes("landscape") then return nil end
  if not (FORMAT:match("latex") or FORMAT:match("beamer")) then return div.content end
  local extend = div.attributes["extend"] or "3cm"
  local open  = string.format(
    "\\afterpage{\\clearpage\\begin{landscape}" ..
    "\\setlength{\\LTleft}{0pt plus 1fill}\\setlength{\\LTright}{0pt plus 1fill minus %s}",
    extend)
  local close = "\\end{landscape}}"
  local out = pandoc.List({pandoc.RawBlock("latex", open)})
  out:extend(div.content)
  out:insert(pandoc.RawBlock("latex", close))
  return out
end
