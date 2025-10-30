-- loops over input images and finds constraints
local input_maps = require("wfc.input.input_maps")
local cardinals = {
    {"N", 0, -1},    -- north
    {"E", 1, 0},     -- east
    {"S", 0, 1},     -- south
    {"W", -1, 0}     -- west
}

function scan_inputs()
    local constraints = {};

    for m,v in ipairs(input_maps) do     
        local map = input_maps[m]     
        for i,v in ipairs(map) do   
            local row = map[i]  
            for j,v in ipairs(row) do         
                local tile = map[i][j]

                if tile <= 0 then goto continue end -- empty tile

                local key = tostring(tile)
                local neighbors = getNeighbors(i, j, map)
                -- check if there's already a constraints[key]
                -- if so, loop through all directions and only add unique neighbors from that direction
                if constraints[key] then
                    constraints[key] = tableMergeUnique(constraints[key], neighbors) -- TODO LEFT OFF HERE!
                else    -- if not, just do a deepCopy of the neightbors obj
                    constraints[key] = tableCopy(neighbors) -- TODO LEFT OFF HERE!
                end

                ::continue::
            end
        end
    end

    printConstraints(constraints)

end

-- look at tiles surrounding the tile at x, y in this map
function getNeighbors(x, y, map)
    local neighbors = {}

    for i,v in ipairs(cardinals) do   
        local dir = cardinals[i]  
        local dir_key = dir[1]
        local dx, dy = x + dir[3], y + dir[2]

        if  dx > 0 and dx <= #map[1] and  
            dy > 0 and dy <= #map    then    -- in bounds
            -- do something
            local neighbor_tile = map[dx][dy]
            if not neighbors[dir_key] then 
                neighbors[dir_key] = {}
            end
               
            --neighbors[dir_key] = neighbors[dir_key] .. neighbor_tile .. " "
            table.insert(neighbors[dir_key], neighbor_tile)
        end
    end

    --if #neighbors > 0 then print(neighbors) end
    return neighbors
end

function printConstraints(t)
    print("constraints: ")

    for k, val in pairs(t) do
        local v_str = ""
        if type(val) == "table" then
            v_str = "{ "
            for dir_key, tiles in pairs(val) do
                v_str = v_str .. dir_key .. "=["
                for i, tile in ipairs(tiles) do
                    v_str = v_str .. tostring(tile)
                    if i < #tiles then
                        v_str = v_str .. ", "
                    end
                end
                v_str = v_str .. "] "
            end
            v_str = v_str .. "}"
        else
            v_str = tostring(val)
        end
        print(k .. ": " .. v_str)
    end
end

return scan_inputs()