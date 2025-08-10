local Object = require("libs/classic")

local CheckBox = Object:extend()

function CheckBox:new(x, y, size)
    self.x = x
    self.y = y
    self.height = size
    self.width = size
    self.checked = false
    self.onToggle = nil --callback function
end


function CheckBox:setToggle(f)
    self.onToggle = f
end

function CheckBox:draw()
    love.graphics.setColor(0,0,0)

    love.graphics.rectangle("line", self.x, self.y, self.width,
        self.height)
    if self.checked then
        love.graphics.setLineWidth(2)
        love.graphics.line(self.x + 3, self.y + 3, self.x + self.width - 3, self.y + self.height - 3)
        love.graphics.line(self.x + self.width - 3, self.y + 3,
        self.x + 3, self.y + self.height - 3)
    end
    
end

function CheckBox:mousepressed(mx, my, button)
    if button == 1 then
        local check = mx > self.x and mx < self.x + self.width
            and my > self.y and my < self.y + self.height
        if check then
            self.checked = not self.checked
            if self.onToggle then
                self.onToggle(self.checked)
            end
        end
    end
end

return CheckBox