#!/usr/bin/lua
-- Day 2

-- lua setup and imports
package.path = package.path .. ";tools/?.lua"
local fileparser = require("fileparser")

-- always starts at red for the very intial program
-- then looks at the input `obbvb` takes the next char `b`
-- walks the pattern until it finds the char
-- return the count of chars it took to reach the "waypoint" the next char it wanted to find
-- repeat until the input is done
-- gather all waypoint numbers and add together for the final answer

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

-- returns current waypoint char
local function get_waypoint()

end

-- gets next char based on the current waypoint
local function next_waypoint()

end

-- main method
local function main(args)
    print("Day 2 ~~~~~~ Fulminating Farmland ~~~~~~")

    -- read text from file
    local file = "day2/inputs/example1.txt"
    local contents = fileparser.get_file_contents(file)

    local answer = 0
    -- forever repeating pattern of `roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv`
    local pattern = "roygbv"
    local total_passes = #contents
    local pass = 1
    local i = 1
    local travel_distance = 0
    local total_distance = 0

    -- position for the input
    local waypoint_index = 1
    -- current char waypoint
    local current_waypoint = contents:sub(waypoint_index,1)
    -- used just for printing to output nice
    local last_waypoint = current_waypoint

    -- always starts at 'r' follows to next waypoint and counts total travel from last
    while pass <= total_passes do
        local char = pattern:sub(i, i)

        if last_waypoint == current_waypoint then
            print("current waypoint: ", current_waypoint)
        end

        print(i, char, pass)

        if char == current_waypoint then 
            print("at waypoint")
            -- we need to count the travel distance from the last

            -- increment to next char from input
            waypoint_index = waypoint_index + 1
            print("waypoint index: ", waypoint_index)
            last_waypoint = current_waypoint
            current_waypoint = contents:sub(waypoint_index, waypoint_index)
        else
            -- need to reset after I count
            travel_distance = travel_distance + 1
        end

        -- increment the current char
        i = i + 1

        -- restart the pattern
        if i > #pattern then
            i = 1
            pass = pass + 1
        end

        -- trying to count the steps for the answer
        total_distance = total_distance + travel_distance
    end

    print()

    answer = total_distance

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