require("utils.helpers")
local Tileset = require("utils.Tileset")
local Tilemap = require("utils.Tilemap")
--require "utils.Tilemap"

function love.load()
    tileset = Tileset:new("assets/tileset.png", 3, 2, 2)
    quads = tileset.quads

    tilemap = Tilemap:new(
        {
            {1, 6, 6, 2, 1, 6, 6, 2},
            {3, 0, 0, 4, 5, 0, 0, 3},
            {3, 0, 0, 0, 0, 0, 0, 3},
            {4, 2, 0, 0, 0, 0, 1, 5},
            {1, 5, 0, 0, 0, 0, 4, 2},
            {3, 0, 0, 0, 0, 0, 0, 3},
            {3, 0, 0, 1, 2, 0, 0, 3},
            {4, 6, 6, 5, 4, 6, 6, 5}
        },
        tileset
    )

    tilewidth = tileset.tilewidth
    tileheight = tileset.tileheight
end

function love.draw()
    tilemap:draw()

    -- draw a grid     
    local segmentStep = 10

    love.graphics.setColor(1, 1, 1, 0.1)
    love.graphics.setPointSize(3)

    -- horizontal grid lines
    for y = 0, tilemap.height, tileheight do
        local points = {}
        for x = 0, tilemap.width, segmentStep do
            table.insert(points, x)
            table.insert(points, y)
        end
        love.graphics.line(points)
    end

    -- vertical grid lines
    for x = 0, tilemap.width, tilewidth do
        local points = {}
        for y = 0, tilemap.height, segmentStep do
            table.insert(points, x)
            table.insert(points, y)
        end
        love.graphics.line(points)
    end

    
end

function love.mousepressed(x, y, button)
    if button == 1 then -- left mouse button
        if x < tilemap.width and y < tilemap.height then
            local tX, tY = math.ceil(x / tilewidth), math.ceil(y / tileheight)
            print(
                "Left mouse button pressed at: " .. 
                tX .. ", " .. tY
            )
            print(
                "Tile: " .. tilemap:getTileAt(tX, tY)
            )
        end 
    end
end

