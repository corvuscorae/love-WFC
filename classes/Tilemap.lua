
local Tilemap = {}
Tilemap.__index = Tilemap

-- constructor: accepts a 2D array of indeces (map) and a tileset image
function Tilemap:new(map, tileset)
    local instance = {}
    setmetatable(instance, Tilemap)

    instance.map = deepCopy(map)
    instance.tileset = tileset

    local tilewidth = tileset.tilewidth
    local tileheight = tileset.tileheight

    instance.height = #instance.map * tileheight
    instance.width = #instance.map[1] * tilewidth

    return instance
end

function Tilemap:draw()
    love.graphics.setColor(1, 1, 1, 1)
    for i,row in ipairs(self.map) do
        for j,tile in ipairs(row) do
            if tile ~= 0 then
                --Draw the image with the correct quad
                love.graphics.draw(
                    self.tileset.image, 
                    self.tileset.quads[tile], 
                    (j-1) * self.tileset.tilewidth, 
                    (i-1) * self.tileset.tileheight)
            end 
        end
    end
end

function Tilemap:getTileAt(x, y)
    return self.map[y][x]
end

return Tilemap
