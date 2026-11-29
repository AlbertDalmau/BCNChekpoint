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

-- ── HTML: botons de navegació a cada subsecció (v1.2.0) ──────────────────────
-- S'activa amb, al YAML del document:
--   bcn-navegacio:
--     resum: sec-resum          # àncora del resum (obligatori)
--     resum-text: "Resum anual" # opcional (text del botó, per a altres idiomes)
--     inici-text: "Inici de secció" # opcional (v1.4.0)
-- Afegeix, a la dreta de cada títol de nivell 2, dos enllaços:
--   "Inici de secció" (títol de nivell 1 on es troba) i "Resum anual".
function Pandoc(doc)
  if not quarto.doc.is_format("html") then return nil end
  local nav = doc.meta["bcn-navegacio"]
  if nav == nil or nav.resum == nil then return nil end
  local resum = pandoc.utils.stringify(nav.resum)
  local text_resum = nav["resum-text"] and pandoc.utils.stringify(nav["resum-text"]) or "Resum anual"
  local text_inici = nav["inici-text"] and pandoc.utils.stringify(nav["inici-text"]) or "Inici de secció"
  local blocs, h1 = pandoc.List(), nil
  for _, b in ipairs(doc.blocks) do
    blocs:insert(b)
    if b.t == "Header" and b.level == 1 then
      h1 = b.identifier
    elseif b.t == "Header" and b.level == 2 and h1 ~= nil and not b.classes:includes("unlisted") then
      blocs:insert(pandoc.RawBlock("html",
        '<div class="bcn-nav"><a href="#' .. h1 .. '">&#8679; ' .. text_inici .. '</a>' ..
        '<a href="#' .. resum .. '">&#8679; ' .. text_resum .. '</a></div>'))
    end
  end
  doc.blocks = blocs
  return doc
end
