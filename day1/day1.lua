-- Day 1

package.path = package.path .. ";../tools/?.lua"
local fp = require("fileparser")

print('Day 1 -> Dusty Shed')
print()

-- read a text file
local contents = fp.readtext("inputs/example.txt")

print(contents)

-- take contents and place into an array

-- iterate and count occurences

-- take the 3 most common numbers

-- multiply them all together = answer
