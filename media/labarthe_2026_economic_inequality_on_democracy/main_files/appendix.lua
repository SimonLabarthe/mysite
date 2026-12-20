--[[
appendix.lua: appendices numbered A, B, C..., and the abbreviations always in the appendix.

Usage (in the paper): nothing to do. Optionally, start the appendix yourself with
  # Appendix {.unnumbered}        (or "# Appendices", or a header with class .appendix)
and write each appendix as a level-1 section after it:
  # Formal demonstration {#sec-proof}       -> Appendix A
  # Robustness checks {#sec-robustness}     -> Appendix B

What it does:
  * no appendix heading in the paper: one is added at the end (after the references);
  * PDF: a new page before the appendix, then \appendix, so the sections after it are
    numbered A, B, C... (A.1, A.2 for their sub-sections);
  * if the YAML has abr-list/abbr-list, a last appendix "Abbreviations" holds the table
    (abbreviations.lua fills it). a ::: {#abbreviations} div written elsewhere is moved there;
  * the appendix is wrapped in a #appendix-count div, so the word count leaves it out.
Runs before the word count and abbreviations.lua (order in _quarto.yml).
]]

local appendix_titles = {appendix = true, appendices = true, appendixes = true}

local function is_appendix_header(b)
  if b.t ~= "Header" or b.level ~= 1 then return false end
  if b.classes:includes("appendix") then return true end
  local txt = pandoc.utils.stringify(b.content):lower():gsub("^%s+", ""):gsub("%s+$", "")
  return appendix_titles[txt] == true
end

local function is_appendix_raw(b)
  return b.t == "RawBlock" and b.format:match("latex") and b.text:match("\\appendix") ~= nil
end

local function latex(s) return pandoc.RawBlock("latex", s) end
local function is_pagebreak(b)
  return (b.t == "RawBlock" and (b.text:match("\\newpage") or b.text:match("\\clearpage") or b.text:match("\\pagebreak")))
    or (b.t == "Para" and #b.content == 1 and b.content[1].t == "RawInline" and b.content[1].text:match("\\newpage"))
end

function Pandoc(doc)
  local has_abbr = doc.meta["abbr-list"] ~= nil or doc.meta.abbreviations ~= nil
  local blocks = pandoc.List()

  -- 1. take out a user-placed #abbreviations div (and its own "Abbreviations" header)
  for _, b in ipairs(doc.blocks) do
    if b.t == "Div" and b.identifier == "abbreviations" then
      local last = blocks[#blocks]
      if last and last.t == "Header" and pandoc.utils.stringify(last.content):lower():match("^%s*abbreviations%s*$") then
        blocks:remove(#blocks)
      end
    else
      blocks:insert(b)
    end
  end

  -- an existing #appendix-count div: the user handles the appendix, only add the abbreviations
  local start
  for i, b in ipairs(blocks) do
    if b.t == "Div" and b.identifier == "appendix-count" then
      if has_abbr then
        b.content:insert(pandoc.Header(1, "Abbreviations", pandoc.Attr("sec-abbreviations")))
        b.content:insert(pandoc.Div({}, pandoc.Attr("abbreviations")))
      end
      doc.blocks = blocks
      return doc
    end
    if not start and (is_appendix_header(b) or is_appendix_raw(b)) then start = i end
  end

  local body, appendix = pandoc.List(), pandoc.List()
  if start then
    for i = 1, start - 1 do body:insert(blocks[i]) end
    for i = start, #blocks do appendix:insert(blocks[i]) end
  else
    body = blocks
  end
  if #appendix == 0 and not has_abbr then
    doc.blocks = body
    return doc
  end

  -- page breaks written just before the appendix: one is added anyway
  while #body > 0 and is_pagebreak(body[#body]) do body:remove(#body) end

  -- the appendix: [heading] \appendix sections...
  local head, rest = pandoc.List(), pandoc.List()
  for _, b in ipairs(appendix) do
    if #rest == 0 and (is_appendix_header(b) or is_appendix_raw(b) or is_pagebreak(b)) then
      if b.t == "Header" then head:insert(b) end
    else
      rest:insert(b)
    end
  end
  if #head == 0 then
    head:insert(pandoc.Header(1, "Appendix", pandoc.Attr("sec-appendix", {"unnumbered"})))
  end
  if has_abbr then
    rest:insert(pandoc.Header(1, "Abbreviations", pandoc.Attr("sec-abbreviations")))
    rest:insert(pandoc.Div({}, pandoc.Attr("abbreviations")))
  end

  local out = pandoc.List()
  out:insert(latex("\\clearpage"))
  out:extend(head)
  out:insert(latex("\\appendix"))
  out:extend(rest)
  body:insert(pandoc.Div(out, pandoc.Attr("appendix-count")))
  doc.blocks = body
  return doc
end
