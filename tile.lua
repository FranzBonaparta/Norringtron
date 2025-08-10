local Object=require("libs/classic")
local Tile=Object:extend()

function Tile:new(x,y,size,width,height)
  self.x=x
  self.y=y
  self.size=size
  self.width=width or size
  self.height=height or size
  self.borderColor={255,0,0}
  self.color={255,255,255}
  self.walkable=false
  self.borderEnabled=true
end
function Tile:getPixelX()
  return (self.x-1)*32
end
function Tile:getPixelY()
  return (self.y-1)*32
end

function Tile:getBorderColor()
  local r,g,b
  r=self.borderColor[1]/255
  g=self.borderColor[2]/255
  b=self.borderColor[3]/255
  return r,g,b
end

function Tile:getColors()
  local r,g,b
  r=self.color[1]/255
  g=self.color[2]/255
  b=self.color[3]/255
  return r,g,b
end
function Tile:setBorderColor(r,g,b)
  self.borderColor[1]=r
  self.borderColor[2]=g
  self.borderColor[3]=b
end

function Tile:setColors(colorArray)
  self.color = { colorArray[1], colorArray[2], colorArray[3] }
end
function Tile:switchWalkable()
  self.walkable=not self.walkable
  local color=self.walkable==true and 0 or 255
  self.color={color,color,color}
end

function Tile:isWalkable()
  return self.walkable
end
function Tile:setWalkable(bool)
  if bool==true or false then
    self.walkable=bool
    local color=bool==true and 0 or 255
    self.color={color,color,color}
    --print("["..self.y..","..self.x.."]".."walkable changed to "..tostring(bool))
  end

end
function Tile:draw()
  local r, g, b = self.color[1] / 255, self.color[2] / 255, self.color[3] / 255

  love.graphics.setColor(r,g,b)
  love.graphics.rectangle("fill",(self.x-1)*self.size,(self.y-1)*self.size,self.width,self.height)
  if self.borderEnabled then
  r,g,b=self:getBorderColor()
  love.graphics.setColor(r,g,b)
  love.graphics.rectangle("line",(self.x-1)*self.size,(self.y-1)*self.size,self.width,self.height)
  end
  love.graphics.setColor(0,0,0)
end
function Tile:mouseIsHover(mx,my)
  local isHover=false
   if mx >= (self.x-1)*self.size and mx <= (self.x-1)*self.size + self.size and
        my >= (self.y-1)*self.size and my <= (self.y-1)*self.size + self.size then
        isHover = true
    end
  return isHover
end
return Tile