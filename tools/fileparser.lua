-- file reading tool
-- This will read text files and return values to be used in other lua scripts

local fileparser = {}
local open = io.open

function fileparser.test()
    return "good"
end

-- Reads the contents from a text file exactly as it is
-- Returns: nil for file not found or the files contents as a string
function fileparser.readtext(filepath)

    local file = open(filepath, "rb")
    -- null file check
    if not file then return nil end

    local contents = file:read "*a"
    file:close()
    return contents
end

-- lua module setup
return fileparser