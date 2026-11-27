colors = {

    background      = {0.157, 0.157, 0.157},

    -- Board colors
    default_square  = {0.192, 0.192, 0.192},
    dl_square       = {0.427, 0.678, 0.788},
    tl_square       = {0.067, 0.365, 0.573},
    dw_square       = {0.663, 0.329, 0.353},
    tw_square       = {0.420, 0.129, 0.145},

    -- Basic colors
    black           = {0, 0, 0},
    white           = {1, 1, 1},
    gray            = {0.5, 0.5, 0.5},
    red             = {1, 0, 0},
    green           = {0, 1, 0},
    blue            = {0, 0, 1},
    purple          = {0.5, 0, 0.5},
    yellow          = {1, 1, 0}

}

function setColor(color)
    assert(colors[color], "Attempted to set a color that does not exist.")
    love.graphics.setColor(unpack(colors[color]))
end

