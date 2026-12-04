#!/usr/bin/lua

-- Day 1

package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

print("Day 1 ~~~~~~ Dusty Shed ~~~~~~")

-- read a text file
local contents = fileparser.get_file_contents("day1/inputs/example.txt")
-- take contents and place into an table
local lines = fileparser.convert_text_to_table(contents, "NEWLINE")

print("\ncounting ...")

local total_counts = {}

-- counting the occurences
for _, value in pairs(lines) do
    total_counts[value] = (total_counts[value] or 0) + 1
end

-- debug output for me
for number, r in pairs(total_counts) do
    print(number .. ": " .. r)
end

print("\nsorting...")
local sorted = {}

-- needs to be in a sortable list for the table.sort to work?
for number, v in pairs(total_counts) do
    table.insert(sorted, { number = number, count = v })
end

-- sorting using a custom sort
table.sort(sorted, function(a, b)
    if a.count == b.count then
        return a.number < b.number
    end
    return a.count > b.count
end)

-- debug output for me
for _, entry in ipairs(sorted) do
    print(entry.number .. ": " .. entry.count)
end

-- take the 3 most common numbers

-- multiply them all together = answer
