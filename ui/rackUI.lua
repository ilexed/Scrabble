local RackUI = {}
RackUI.__index = RackUI

function RackUI:new(x, y, rack)
    local o = {}
    o.rack = rack or Rack:new()
    o.x = x or 0
    o.y = y or 0
    o.tileSize = 50

    return setmetatable(o, self)
end

function RackUI:update(dt)
end

function RackUI:draw()
    for slot = 1, 7 do  
        setColor("green")
        love.graphics.rectangle("fill", self.x + (slot-1) * self.tileSize, self.y, self.tileSize, self.tileSize)
        setColor("black")
        love.graphics.rectangle("line", self.x + (slot-1) * self.tileSize, self.y, self.tileSize, self.tileSize)
        setColor("white")
    end
end

return setmetatable({}, {__call = function (_, ...) return RackUI:new(...) end})
