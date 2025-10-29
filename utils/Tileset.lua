local Tileset = {}
Tileset.__index = Tileset

-- constructor: accepts a file path to a Tileset image
function Tileset:new(path, cols, rows, padding)
    local instance = {}
    setmetatable(instance, Tileset)

    instance.image = love.graphics.newImage(path)

    instance.image_width = instance.image:getWidth()
    instance.image_height = instance.image:getHeight()

    instance.tilewidth =  (instance.image_width / cols) - padding
    instance.tileheight = (instance.image_height / rows) - padding

    instance.cols = cols
    instance.rows = rows
    instance.padding = padding

    instance.quads = instance:getQuads()

    return instance
end

function Tileset:getQuads()
    local i_width = self.image_width
    local i_height = self.image_height

    local tilewidth = self.tilewidth
    local tileheight = self.tileheight

    local quads = {}

    for i=0, math.floor(i_height / tileheight) - 1 do
        for j=0, math.floor(i_width / tilewidth) - 1 do
            table.insert(
                quads,
                love.graphics.newQuad(
                    1 + j * (tilewidth + self.padding),
                    1 + i * (tileheight + self.padding),
                    tilewidth, tileheight,
                    i_width, i_height
                )
            )
        end
    end

    return quads
end

return Tileset
