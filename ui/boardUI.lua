local BoardUI = {}
BoardUI.__index = BoardUI

function BoardUI:new(x, y, board)
    local o = {}
    o.board = board or Board:new()
    o.x = x or 0
    o.y = y or 0
    o.tileSize = 50

    return setmetatable(o, BoardUI)
end

function BoardUI:draw()
    local dim = self.board:getDimensions()

    for row = 1, dim do 
        for col = 1, dim do 
            local x, y = self.x + (col-1) * self.tileSize, self.y + (row-1) * self.tileSize
            local bonus = self.board:getBonusType(row, col)
            
            if bonus == "." then
                setColor("default_square")
            elseif bonus == "d" then
                setColor("dl_square")
            elseif bonus == "t" then
                setColor("tl_square")
            elseif bonus == "D" then
                setColor("dw_square")
            elseif bonus == "T" then
                setColor("tw_square")
            else
                error("Invalid bonus!")
            end

            love.graphics.rectangle("fill", x, y, self.tileSize, self.tileSize)
            setColor("white")

        end
    end

end

return setmetatable({}, {__call = function (_, ...) return BoardUI:new(...) end})