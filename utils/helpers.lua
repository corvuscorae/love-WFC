function deepCopy(table)
    local result = {}

    for i,v in ipairs(table) do
        if type(v) == "table" then
            result[i] = deepCopy(v)
        else
            result[i] = v
        end
    end

    return result
end

function tableCopy(orig, seen)
    if type(orig) ~= 'table' then
        return orig
    end

    if seen and seen[orig] then
        return seen[orig]
    end

    local copy = {}
    seen = seen or {}
    seen[orig] = copy

    for k, v in pairs(orig) do
        copy[tableCopy(k, seen)] = tableCopy(v, seen)
    end

    setmetatable(copy, getmetatable(orig)) 
    return copy
end

function tableMerge(t1, t2)
    local result = {}
    
    for k, v in pairs(t1) do
        table.insert(result, v)
    end
    for k, v in pairs(t2) do
        table.insert(result, v)
    end

    return result
end

function tableMergeUnique(t1, t2)
    local result = tableCopy(t1)
    
    for key, value in pairs(t2) do
        if type(value) == "table" and type(result[key]) == "table" then
            for _, item in ipairs(value) do
                local found = false
                for _, existing in ipairs(result[key]) do
                    if existing == item then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(result[key], item)
                end
            end
        elseif not result[key] then
            if type(value) == "table" then
                result[key] = tableCopy(value)
            else
                result[key] = value
            end
        end
    end
    
    return result
end