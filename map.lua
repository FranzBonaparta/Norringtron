local Object = require("libs.classic")
local Map = Object:extend()
local Tile = require("tile")

function Map:new(width, height)
  self.tiles = {}
  self.width = width
  self.height = height
end

function Map:setTiles()
  local width, heigth = love.graphics.getDimensions()
  local xTiles = width / 32
  local yTiles = heigth / 32
  for y = 1, yTiles do
    table.insert(self.tiles, {})
    for x = 1, xTiles do
      local tile = Tile(x, y, 32)
      table.insert(self.tiles[y], tile)
    end
  end
  --print(xTiles,yTiles)
end

function Map:getTilesInBox(startX, startY, endX, endY)
  local tiles = {}
  local tileX1 = math.floor(startX / 32) + 1
  local tileY1 = math.floor(startY / 32) + 1
  local tileX2 = math.floor((endX-1) / 32) + 1
  local tileY2 = math.floor((endY-1) / 32) + 1

  for y = tileY1, tileY2 do
    for x = tileX1, tileX2 do
      local tile = self.tiles[y] and self.tiles[y][x]
      if tile then
        table.insert(tiles, tile)
      end
    end
  end

  return tiles
end

function Map:draw()
  for _, line in ipairs(self.tiles) do
    for _, tile in ipairs(line) do
      tile:draw()
    end
  end
end

function Map:update(dt, gameMode)
  local mx, my = love.mouse.getPosition()
  if love.mouse.isDown(2) or love.mouse.isDown(1) then
    for _, line in ipairs(self.tiles) do
      for _, tile in ipairs(line) do
        if tile:mouseIsHover(mx, my) then
          if love.mouse.isDown(2) and tile:isWalkable() and gameMode=="edit" then
            tile:switchWalkable()
          elseif not tile:isWalkable() and love.mouse.isDown(1) and gameMode=="edit"  then
            tile:switchWalkable()
          end
        end
      end
    end
  end
end

return Map
