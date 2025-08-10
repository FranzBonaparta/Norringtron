local Object = require("libs/classic")
local TextureEditor = Object:extend()
local Tile = require("tile")
local Palette = require("editor/palette")
local CheckBox = require("editor/checkBox")
function TextureEditor:new()
  self.tiles = {}
  self.palette = Palette(600, 32)
  for y = 1, 16 do
    table.insert(self.tiles, {})
    for x = 1, 16 do
      local tile = Tile(x, y, 32)
      table.insert(self.tiles[y], tile)
    end
  end
  self.collectible = CheckBox(300, 550, 32)
  self.destructible = CheckBox(300, 590, 32)
  self.walkable = CheckBox(300, 630, 32)
end

local function getRGB(colors)
  return colors[1] / 255, colors[2] / 255, colors[3] / 255
end

function TextureEditor:draw()
  love.graphics.setBackgroundColor(1, 1, 1)
  for y, line in ipairs(self.tiles) do
    for x, tile in ipairs(line) do
      tile:draw()
    end
  end
  local objects = { self.palette, self.collectible, self.destructible, self.walkable }
  for _, object in pairs(objects) do
    object:draw()
  end
end

function TextureEditor:drawMiniature()
  local minX, minY = 320 - 1, 220 - 1
  local firstTile = self.tiles[1][1]

  for y, line in ipairs(self.tiles) do
    for x, tile in ipairs(line) do
      local r,g,b = getRGB(tile.color)
      love.graphics.setColor(r,g,b)
      love.graphics.rectangle("fill", (tile.x + minX) * 2, (tile.y + minY) * 2, 2, 2)
    end
  end
  love.graphics.setColor(1, 0, 0)
  love.graphics.rectangle("line", (firstTile.x + minX) * 2, (firstTile.y + minY) * 2, #self.tiles * 2, #self.tiles * 2)
end

function TextureEditor:update(dt)
  self.palette:update(dt)
  --change draw's grid tiles color
  local mx, my = love.mouse.getPosition()
  for y, line in ipairs(self.tiles) do
    for x, tile in ipairs(line) do
      if tile:mouseIsHover(mx, my) then
        if love.mouse.isDown(1) then
          tile:setColors(self.palette.colorSelected)
          return
        elseif love.mouse.isDown(2) then
          tile:setColors({ 255, 255, 255 })
          return
        end
      end
    end
  end
end

function TextureEditor:mousepressed(mx, my, button)
  local objects = { self.palette, self.collectible, self.destructible, self.walkable }
  for _, object in pairs(objects) do
    object:mousepressed(mx, my, button)
  end
end

return TextureEditor
