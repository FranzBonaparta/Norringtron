local Object=require("libs/classic")
local TypeTile=Object:extend()

function TypeTile:new(name)
  self.name=name
  self.walkable=true
  self.destructible=false
  self.collectible=false
end

return TypeTile