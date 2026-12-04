#!/usr/bin/lua

-- Day 1

package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

print("Day 1 ~~~~~~ Dusty Shed ~~~~~~")
print()

-- read a text file
local contents = fileparser.get_file_contents("day1/inputs/example.txt")
--print(contents)

-- take contents and place into an table
local lines = fileparser.convert_text_to_table(contents, "NEWLINE")




print("counting...")
local counts = {}

print("cory")
for number, value in pairs(lines) do
    print(number, value)
    -- table.insert(counts, { key = number, value = (counts[value] or 0) + 1 })
end


-- iterate and count occurences
--  key ,  value
for number, value in pairs(lines) do
    print(number, value)
    table.insert(counts, { key = number, value = (counts[value] or 0) + 1 })
end

-- TODO: need to sort the table by checking if > the current then inserting into a new table

-- sorting

print("\nname - value of counts")
for _, item in pairs(counts) do
    print(item.key, item.value)
end

print("\nsorting...")
table.sort(counts, function(a, b)
    return tonumber(a.value) < tonumber(b.value)
end)

print("\nname - value of counts")
for _, item in ipairs(counts) do
    print(item.key, item.value)
end

-- iterate and count occurences
for name, value in pairs(counts) do
    print(name, value)
end

-- take the 3 most common numbers


-- multiply them all together = answer

