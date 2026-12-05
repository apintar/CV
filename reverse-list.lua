function Div(el)
  if not el.classes:includes("reverse") then
    return nil
  end

  -- Expect a single OrderedList inside the div
  if #el.content == 1 and el.content[1].t == "OrderedList" then
    local items = el.content[1].content

    if FORMAT:match("html") then
      local html_items = {}
      for _, blocks in ipairs(items) do
        local inner = pandoc.write(pandoc.Pandoc(blocks), "html")
        table.insert(html_items, "<li>" .. inner .. "</li>")
      end
      return pandoc.RawBlock("html", "<ol reversed>\n" .. table.concat(html_items, "\n") .. "\n</ol>")

    elseif FORMAT:match("latex") then
      local tex_items = {}
      for _, blocks in ipairs(items) do
        local inner = pandoc.write(pandoc.Pandoc(blocks), "latex")
        table.insert(tex_items, "\\item " .. inner)
      end
      return pandoc.RawBlock("latex", "\\begin{etaremune}\n" .. table.concat(tex_items, "\n") .. "\n\\end{etaremune}")
    end
  end
end
