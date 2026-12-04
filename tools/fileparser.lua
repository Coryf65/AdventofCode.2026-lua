-- file reading tool
-- This will read text files and return values to be used in other lua scripts

local file_parser = {}
local open = io.open

function file_parser.test()
    return "good"
end

local Separator = {
    COMMA = ',',
    NEWLINE = '\r\n',
    SPACE = '+'
}

-- Reads the contents from a text file exactly as it is
-- Returns: nil for file not found or the files contents as a string
function file_parser.get_file_contents(filepath)

    local file = open(filepath, "rb")
    -- null file check
    if not file then return nil end

    local contents = file:read "*a"
    file:close()
    return contents
end

-- Reads text and converts by the separator and returns a table
function file_parser.convert_text_to_table(text, separator)
    local result = {}
    local delim
    local pattern

    if separator == "COMMA" then
        delim = Separator.COMMA
    elseif separator == "NEWLINE" then
        delim = Separator.NEWLINE
    elseif separator == "SPACE" then
        delim = Separator.SPACE
    else
        error("`".. separator .. "` Is an Invalid separator. use `COMMA` or `NEWLINE` or `SPACE`")
    end

    pattern = "[^" .. delim .. "]+"

    for item in string.gmatch(text, pattern) do
        table.insert(result, item)
    end

    return result
end


-- lua module setup
return file_parser