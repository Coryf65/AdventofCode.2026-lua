-- Day 1

package.path = package.path .. ";../tools/?.lua"
local fileparser = require("fileparser")

print("Day 1 -> Dusty Shed")
print()

-- read a text file
local contents = fileparser.get_file_contents("inputs/example.txt")
--print(contents)

-- take contents and place into an table
local lines = fileparser.convert_text_to_table(contents, "NEWLINE")

local counts = {}

print("counting...")

-- iterate and count occurences
for _, line in ipairs(lines) do
    print(line)
    counts[line] = (counts[line] or 0) + 1
end

print("totals...")

-- TODO: need to sort the table by checking if > the current then inserting into a new table
local sorted = {}

-- take the 3 most common numbers
for name, value in pairs(counts) do
    print(name, value)
end

-- multiply them all together = answer

