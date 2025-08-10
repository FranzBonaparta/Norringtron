local Object = require("libs.classic")
local Player = Object:extend()
local jump=love.audio.newSource("audios/399095__plasterbrain__8bit-jump.flac","static")
function Player:new(x, y)
  self.x = x
  self.y = y
  self.tileX = math.floor(self.x / 32) + 1
  self.tileY = math.floor(self.y / 32) + 1
  self.height = 56 --14
  self.width = 24 --6
  self.color = { 0, 0, 255 }
  self.targetX = self.x
  self.targetY = self.y
  self.action = ""
  self.direction = ""
  self.text = ""
end

function Player:getColors()
  local r, g, b = 0, 0, 0
  r = self.color[1] / 255
  g = self.color[2] / 255
  b = self.color[3] / 255
  return r, g, b
end

function Player:setColors(r, g, b)
  self.color[1] = r
  self.color[2] = g
  self.color[3] = b
end

function Player:jump(map)
  local finishJump = false
  local tiles = self:getTilesInBox(map)
  local maxJump = 4
  local step = 1
  for dy = 1, maxJump, step do
    for _, tile in ipairs(tiles) do
      if tile.walkable and tile:getPixelY() < self.y then
        finishJump = true
        break
      end
    end
    if finishJump or self.y <= self.targetY then
      self.action = ""
      return
    else
      self.y = self.y - step
      self.tileX = math.floor(self.x / 32) + 1
      self.tileY = math.floor(self.y / 32) + 1
    end
  end
end

function Player:fall(map)
  if self.action ~= "jump" then
    local step = 1
    local maxFall = 6
    for dy = 1, maxFall, step do
      local shouldFall = true

      local tilesBelow = self:getTilesBelow(map)
      for _, tile in ipairs(tilesBelow) do
        if tile.walkable then
          shouldFall = false
          break
        end
      end

      if not shouldFall then
        self.action = ""
        return
      else
        self.action="fall"
        self.y = self.y + step
      end
    end
  end
end

function Player:getTilesInBox(map)
  return map:getTilesInBox(self.x, self.y, self.x + self.width, self.y + self.height)
end
function Player:getTilesBelow(map)
  return map:getTilesInBox(
    self.x,
    self.y + self.height,
    self.x + self.width - 1,
    self.y + self.height + 1
  )
end

function Player:getTilesLeft(map)
  return map:getTilesInBox(
    self.x - 1,
    self.y,
    self.x - 1,
    self.y + self.height - 1
  )
end

function Player:getTilesRight(map)
  return map:getTilesInBox(
    self.x + self.width+1,
    self.y,
    self.x + self.width+1,
    self.y + self.height - 1
  )
end

function Player:getTilesAbove(map)
  return map:getTilesInBox(
    self.x,
    self.y - 1,
    self.x + self.width - 1,
    self.y - 1
  )
end

function Player:moveRight(map)
  local canMove = true
  local tilesRight = self:getTilesRight(map)
  local maxMove=4
  local step=1
     for _, tile in ipairs(tilesRight) do
      if tile.walkable then
        canMove = false
        return
      end
    end
    if canMove then
      self.x = self.x + 4
    end
end

function Player:moveLeft(map)
  local canMove = true
  local tilesLeft = self:getTilesLeft(map)
  for _, tile in ipairs(tilesLeft) do
    if tile.walkable then
      canMove = false
      return
    end
  end
  if canMove then
    self.x = self.x - 4
  end
end

function Player:draw(map)
  local r, g, b = self:getColors()
  love.graphics.setColor(r, g, b)
  love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
  love.graphics.setColor(0, 1, 0)
  local closeTiles = self:getTilesInBox(map)
  for _, tile in ipairs(closeTiles) do
    love.graphics.rectangle("line", tile:getPixelX(), tile:getPixelY(), 32, 32)
  end
  love.graphics.setColor(0, 0, 0)
end

function Player:update(dt, map)
  self:fall(map)
  if love.keyboard.isDown("right") then
    self.direction = "right"
    self:moveRight(map)
  elseif love.keyboard.isDown("left") then
    self.direction = "left"
    self:moveLeft(map)
  end
  if self.action == "jump" then
    self:jump(map)
  end
end

function Player:keypressed(key, dt)
  if key == "space" and self.action ~="jump" and self.action ~="fall" then
    self.targetY = self.y - 64
    self.action = "jump"
    if not jump:isPlaying() then
      jump:play()
    end
  end
end

return Player
