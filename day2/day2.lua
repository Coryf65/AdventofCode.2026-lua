#!/usr/bin/lua
-- Day 2

-- lua setup and imports
package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

-- main method
local function main(args)
    print("Day 2 ~~~~~~ Dusty Shed ~~~~~~")

    -- read a text file
    --local contents = fileparser.get_file_contents("day1/inputs/example.txt")
    local contents = fileparser.get_file_contents("day1/inputs/part1.txt")
    -- take contents and place into an table
    local lines = fileparser.convert_text_to_table(contents, "NEWLINE")


end

main(arg)