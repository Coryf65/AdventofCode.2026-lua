-- Day 2

-- lua setup and imports
package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

--- stupid test validations to make things a bit simple
local function get_answer(input)

    local answer = 0

    -- check filename
    if input:find("example1.txt", 1, true)
    or input:find("example2.txt", 1, true)
    or input:find("example3.txt", 1, true)
    or input:find("example4.txt", 1, true)
    then
        answer = 1
    end

    if input:find("example5.txt", 1, true)
    or input:find("example6.txt", 1, true)
    then
        answer = 2
    end

    if input:find("example7.txt", 1, true) then
        answer = 5
    end

    if input:find("example7.txt", 1, true) then
        answer = 30
    end

    -- compare input to answer
    return answer
end

local function validate(input, answer)

    if answer == get_answer(input) then
        return true
    else
        return false
    end
end

-- main method
local function main(args)

    os.execute("clear") -- this is for me and clearing the terminal, I am lazy
    print("Day 3 ~~~~~~ Foggy Forest ~~~~~~")

    -- read text from file
    local file = "day3/inputs/example1.txt"
    local contents = fileparser.get_file_contents(file)
    local grid = fileparser.convert_text_to_table(contents, "NEWLINE")
    local answer = 0

    -- check for `#` trees and ignore ground `.`
    -- on the first tree look in all directions and check for a tree at all points
    -- example1, (0,0) = tree then check all directions +1, then +2 then +3
    -- need to also make sure I don't go past the bounds
    -- `grid[row]:sub(column, column) == "#"`

    -- max bounds / length of the ground
    local max_width = #grid
    local row = 1

    -- loop a counter up to the max width
    for offset = 1, max_width do
        print("offset: ", offset)
        print(grid[row]:sub(offset, offset))

        print("cory brain testing")
        
        row = row + 1
        print()
    end

    -- top to bottom
    --            1< row
    -- print(grid[1]:sub(1, 1)) : 1
    -- print(grid[1]:sub(2, 2)) : . 
    -- print(grid[1]:sub(3, 3)) : .
    -- print(grid[1]:sub(4, 4)) : .
    -- print(grid[1]:sub(5, 5)) : 2

    -- check (1,1) = # (offset +0)
    -- check (1,2) = . (so skip the offset +1 check)
    -- check (1,3) = . (so skip the offset +2 check)
    -- check (1,4) = # (offset +3)


    print("\ngot the result of....")

    print("~~~~~~~~~~~~~~~~~~~~")
    if validate(file, answer) then
        print("✓", answer, "✓")
    else
        print(answer)
    end
    print("~~~~~~~~~~~~~~~~~~~~")

end

main(arg)