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
for number, occurs in pairs(total_counts) do
    table.insert(sorted, { number = tonumber(number), count = occurs })
end

-- sorting using a custom sort
table.sort(sorted, function(a, b)
    if a.count == b.count then
        return a.number < b.number
    end
    return a.count > b.count
end)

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

local answer = 0

-- multiply them all together = answer
for i = 1, #top_three do
    print(top_three[i])
    answer = answer + top_three[i]
end

print("\n~~~~~~ answer ~~~~~~")
print(answer)
print("~~~~~~~~~~~~~~~~~~~~")