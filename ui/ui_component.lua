local UI_component = {}
UI_component.__index = UI_component

function UI_component.new()
    local o = {}
    o.x = 0
    o.y = 0
    o.w = 0
    o.h = 0
    
    return setmetatable(o, UI_component)
end