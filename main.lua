require("utils.helpers")
local Tileset = require("classes.Tileset")
local Tilemap = require("classes.Tilemap")
local input_maps = require("wfc.input.input_maps")
local constraints = require("wfc.constraints")

function love.load()
    tileset = Tileset:new("assets/tileset.png", 5, 9, 1)
    quads = tileset.quads

    tilemap = Tilemap:new(
        input_maps[1],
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

