function love.load()
    require "util"
    local Board = require "engine.core.board"
    local Rack = require "engine.core.rack"

    local BoardUI = require "ui.boardUI"
    local RackUI = require "ui.rackUI"
    local TileUI= require "ui.tileUI"
    

    b = BoardUI((sw-50*15)/2, (sh-50*15)/2, Board:new())
    r = RackUI((sw-50*7)/2, sh - 100, Rack:new())
    t = TileUI()

    r.rack:set({"A", "B", "C"})

end

function love.update(dt)
    
end

function love.draw()
    b:draw()
    r:draw()
    t:draw()
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end



