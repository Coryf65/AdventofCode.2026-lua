#!/usr/bin/lua
-- Day 2

-- lua setup and imports
package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

--- stupid test validations to make things a bit simple
local function get_answer(input)

    local answer = 0
    
    -- check filename
    if input:find("example1.txt", 1, true) then
        answer = 16
    end

    if input:find("example2.txt", 1, true) then
        answer = 11
    end

    if input:find("example3.txt", 1, true) then
        answer = 30
    end

    if input:find("example4.txt", 1, true) then
        answer = 35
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
    print("Day 2 ~~~~~~ Fulminating Farmland ~~~~~~")

    -- read text from file
    local file = "day2/inputs/example5.txt"
    local contents = fileparser.get_file_contents(file)

    -- for the example / test inputs only! on the actual input it is one line with no answer
    -- line 1 = final answer
    -- line 2 = puzzle input
    local answer = 0

    -- have input for example `obbvb` "answer should be { 1, 3, 6, 1, 5 } for a final total = 16"

    -- forever repeating pattern of `roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv`
    local pattern = "roygbv"
    local total_passes = #contents
    local pass = 1
    local i = 1

    -- position for the input
    local waypoint_index = 1
    -- current char waypoint
    local current_waypoint = contents:sub(waypoint_index,1)

    while pass <= total_passes do
        local char = pattern:sub(i, i)
        print(i, char, pass)
        print(waypoint_index, current_waypoint)
        i = i + 1

        if char == current_waypoint then 
            print("current is the waypoint: ", char)
            -- we need to count the travel distance from the last? need to check
        end

        if i > #pattern then
            i = 1
            pass = pass + 1
        end
    end

    print()

    -- always starts at red for the very intial program

    -- then looks at the input `obbvb` takes the next char `b`

    -- walks the pattern until it finds the char

    -- return the count of chars it took to reach the "waypoint" the next char it wanted to find

    -- repeat until the input is done

    -- gather all waypoint numbers and add together for the final answer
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