-- BCN Checkpoint: adapta components propis a Typst (PDF) i Word (docx)

local function is_typst() return quarto.doc.is_format("typst") end
local function is_docx() return quarto.doc.is_format("docx") end

local function typst_caixa(el, args)
  local blocks = pandoc.List({ pandoc.RawBlock("typst", "#bcn-caixa" .. args .. "[") })
  blocks:extend(el.content)
  blocks:insert(pandoc.RawBlock("typst", "]"))
  return blocks
end

function Span(el)
  if not is_docx() then return nil end
  if el.classes:includes("bcn-xifra") then el.attributes["custom-style"] = "BCN Xifra"; return el end
  if el.classes:includes("bcn-etiqueta") then el.attributes["custom-style"] = "BCN Etiqueta"; return el end
end

function Div(el)
  local c = el.classes
  if is_typst() then
    if c:includes("bcn-caixa") then return typst_caixa(el, "") end
    if c:includes("bcn-caixa-cel") then return typst_caixa(el, "(color: bcn-blau-cel, fons: bcn-cel-clar)") end
    return nil
  end
  if is_docx() then
    if c:includes("bcn-caixa") then el.attributes["custom-style"] = "BCN Caixa"; return el end
    if c:includes("bcn-caixa-cel") then el.attributes["custom-style"] = "BCN Caixa Cel"; return el end
    if c:includes("bcn-font") then el.attributes["custom-style"] = "BCN Font"; return el end
    if c:includes("bcn-kpis") then
      -- targetes de xifres clau -> taula d'una fila
      local cells = {}
      for _, b in ipairs(el.content) do
        if b.t == "Div" and b.classes:includes("bcn-kpi") then
          local inl = pandoc.List()
          pandoc.walk_block(b, { Span = function(s)
            if s.classes:includes("bcn-xifra") then
              if #inl > 0 then inl:insert(pandoc.LineBreak()) end
              inl:insert(pandoc.Span(s.content, { ["custom-style"] = "BCN Xifra" }))
            elseif s.classes:includes("bcn-etiqueta") then
              inl:insert(pandoc.LineBreak())
              inl:insert(pandoc.Span(s.content, { ["custom-style"] = "BCN Etiqueta" }))
            end
          end })
          table.insert(cells, { pandoc.Plain(inl) })
        end
      end
      if #cells == 0 then return nil end
      local colspecs, row = {}, {}
      for i, blocks in ipairs(cells) do
        colspecs[i] = { pandoc.AlignLeft, 1 / #cells }
        row[i] = pandoc.Cell(blocks)
      end
      local body = { attr = pandoc.Attr(), body = { pandoc.Row(row) }, head = {}, row_head_columns = 0 }
      return pandoc.Table(pandoc.Caption(), colspecs, pandoc.TableHead(), { body }, pandoc.TableFoot())
    end
  end
end
