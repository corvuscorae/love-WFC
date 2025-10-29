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