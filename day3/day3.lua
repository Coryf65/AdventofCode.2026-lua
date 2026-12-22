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
    local file = "day2/inputs/part1.txt"
    local contents = fileparser.get_file_contents(file)

    local answer = 0
    print()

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