-- Use the Markdown table headers as field labels for the narrow layout.
function Table(tbl)
  local headers = tbl.head.rows[1].cells
  for _, body in ipairs(tbl.bodies) do
    for _, row in ipairs(body.body) do
      for index, cell in ipairs(row.cells) do
        cell.attributes["data-field"] = pandoc.utils.stringify(headers[index].contents)
        if pandoc.utils.stringify(cell.contents) == "" then
          cell.classes:insert("empty-field")
        end
      end
    end
  end
  return tbl
end
