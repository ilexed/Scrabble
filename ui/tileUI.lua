local TileUI = {}
TileUI.__index = TileUI

function TileUI:new(x, y, letter)
    local o = {}
    o.x = x or 0
    o.y = y or 0
    o.tileSize = 50
    o.letter = letter or "A"

    return setmetatable(o, self)
end


function TileUI:update(dt)
end

function TileUI:draw()
    setColor("purple")
    love.graphics.rectangle("fill", self.x, self.y, self.tileSize, self.tileSize)
    setColor("yellow")
    love.graphics.print(self.letter, self.x, self.y)
    setColor("white")
end


return setmetatable({}, {__call = function (_, ...) return TileUI:new(...) end})