#!/usr/bin/lua
-- Day 1

-- lua setup and imports
package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")


---Counts of each number from a given list of text
---@param data string[] # a sequential list of numbers
---@return table<string,integer> # a frequency map of the numbers found
local function count_occurences(data)

    local result = {}
    -- counting the occurences
    for _, value in pairs(data) do
        result[value] = (result[value] or 0) + 1
    end
    return result
end

---Sorts a table by the value eg: count
---@param total_counts any
---@return table # a sorted table from highest count to lowest count
local function sort_table(total_counts)
    local result = {}

    -- needs to be in a sortable list for the table.sort to work?
    for number, occurs in pairs(total_counts) do
        table.insert(result, { number = tonumber(number), count = occurs })
    end

    -- sorting using a custom sort
    table.sort(result, function(a, b)
        if a.count == b.count then
            return a.number < b.number
        end
        return a.count > b.count
    end)

    return result
end


-- main method
local function main(args)
    print("Day 1 ~~~~~~ Dusty Shed ~~~~~~")

    -- read a text file
    --local contents = fileparser.get_file_contents("day1/inputs/example.txt")
    local contents = fileparser.get_file_contents("day1/inputs/part1.txt")
    -- take contents and place into an table
    local lines = fileparser.convert_text_to_table(contents, "NEWLINE")

    print("\ncounting ...")
    local total_counts = count_occurences(lines)

    -- debug output for me
    for number, occurce in pairs(total_counts) do
        print(number .. ": " .. occurce)
    end

    print("\nsorting...")
    local sorted = sort_table(total_counts)

    local top_three = {}

    -- debug output for me
    for index, entry in ipairs(sorted) do
        if index < 4 then
            -- take the 3 most common numbers
            table.insert(top_three, entry.number)
        end
        print(entry.number .. " : " .. entry.count)
    end

    print("\ntop three: ")

    local answer = 1

    -- multiply them all together = answer
    for i = 1, #top_three do
        print(top_three[i])
        answer = answer * top_three[i]
    end

    print()
    print("~~~~~~ answer ~~~~~~")
    if answer == 186276 then
        print("✓", answer)
    else
        --print("❌", answer, "❌")
        print(answer)
    end
    print("~~~~~~~~~~~~~~~~~~~~")
end

-- execute main method
main(arg)