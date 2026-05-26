local Object = require("libs.classic")
local TextureEditor = Object:extend()
local Tile = require("tile")
local Palette = require("editor/palette")
local CheckBox = require("editor/checkBox")
function TextureEditor:new()
  self.tiles = {}
  for y = 1, 16 do
    table.insert(self.tiles, {})
    for x = 1, 16 do
      local tile = Tile(x, y, 32)
      table.insert(self.tiles[y], tile)
    end
  end

  self.uiElements = {
    { element = Palette(600, 32),       name = "palette" },
    { element = CheckBox(540, 350, 10), name = "collectible" },
    { element = CheckBox(540, 370, 10), name = "destructible" },
    { element = CheckBox(540, 390, 10), name = "walkable" }
  }
  self.palette = self.uiElements[1].element
end

function TextureEditor:draw()
  for _, line in ipairs(self.tiles) do
    for _, tile in ipairs(line) do
      tile:draw()
    end
  end
  for x, el in ipairs(self.uiElements) do
    el.element:draw()
    if x > 1 then
      love.graphics.print(el.name, el.element.x + 20, el.element.y - 2)
    end
  end
end

function TextureEditor:drawMiniature()
  local MINI_X, MINI_Y, MINI_PX = 640, 440, 2
  love.graphics.push()
  love.graphics.translate(MINI_X, MINI_Y)
  for y, line in ipairs(self.tiles) do
    for x, tile in ipairs(line) do
      local c = tile.color
      love.graphics.setColor(c[1] / 255, c[2] / 255, c[3] / 255)
      love.graphics.rectangle("fill", (x - 1) * MINI_PX, (y - 1) * MINI_PX, MINI_PX, MINI_PX)
    end
  end
  love.graphics.pop()
end

function TextureEditor:update(dt)
  self.palette:update(dt)
  --change draw's grid tiles color
  local mx, my = love.mouse.getPosition()
  for _, line in ipairs(self.tiles) do
    for _, tile in ipairs(line) do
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
  for _, el in ipairs(self.uiElements) do
    if el.element.mousepressed then
      el.element:mousepressed(mx, my, button)
    end
  end
end

return TextureEditor
