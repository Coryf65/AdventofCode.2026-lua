-- Day 1

package.path = package.path .. ";../tools/?.lua"
local fp = require("fileparser")

print("Day 1 -> Dusty Shed")
print()

-- read a text file
local contents = fp.get_file_contents("inputs/example.txt")
--print(contents)

-- take contents and place into an table
local lines = fp.convert_text_to_table(contents, "NEWLINE")

-- iterate and count occurences
for index, line in ipairs(lines) do
    print(index, line)
end

-- take the 3 most common numbers

-- multiply them all together = answer

