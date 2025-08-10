local FileManager = {}

function FileManager.saveGame( --[[name, palette,]] tiles)
  local name = "save"
  local path = name .. ".lua"
  local fileData = "return {\n"

  -- Sauvegarde de la grille
  fileData = fileData .. "  grid = {\n"
  for _, line in ipairs(tiles) do
    fileData = fileData .. "    { "
    for _, tile in ipairs(line) do
      local walkable = 0
      if tile.isWalkable then
        walkable = tile:isWalkable()
        fileData = fileData .. tostring(walkable)..","
      end
    end
    fileData = fileData:sub(1,-2) .. "},\n"
  end
  fileData = fileData:sub(1,-3) .. "  }"
  fileData = fileData .. "  }"
  --love.filesystem.createDirectory("games")   -- Crée le dossier si nécessaire
  love.filesystem.write(path, fileData)
  print("Sauvegarde sauvée dans : " .. path)
  --print(love.filesystem.getSaveDirectory( ))
end
function FileManager.loadGrid(name)
    --local chunk = love.filesystem.load("sprites/" .. name .. ".lua")
    local chunk = love.filesystem.load(name..".lua")
    local data = chunk()
    return data.grid
end
function FileManager.printClipboard(tiles)
  local saveString = "{"

  for _, line in ipairs(tiles) do
    saveString = saveString .. "{"
    for _, tile in ipairs(line) do
      local walkable = 0
      if tile.isWalkable then
        walkable = tile:isWalkable()
        saveString = saveString .. tostring(walkable == true and 1 or 0) .. ","
      end
    end
    saveString = saveString:sub(1, -2) .. "},"
  end
  saveString = saveString:sub(1, -2)   -- We remove the last comma
  saveString = saveString .. "}"
  print(saveString)
  love.system.setClipboardText(saveString)   -- Copy to clipboard
  print("Map copiée !")
end

return FileManager
