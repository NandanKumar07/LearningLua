-- -- working with files

-- -- 1. creating a file
-- local file  = io.open("hey.lua", "w") -- open in write mode
-- file:write("Hello, How have you been")
-- file:close()

-- -- 3. reading from a file
-- local file = io.open("hey.lua", "r") --open in read mode
-- local fileData = file:read("*all")
-- local readLine = file:read("*line")
-- file:close()

-- print(fileData)
-- print(readLine)

local file = io.open("hey.lua", "r")

if file ~= nil then
    print(file:read("*line"))
    print(file:read("*line"))
    print(file:read("*line"))
    file:close()
else 
    print("Could not open the file")
end

local file = io.open("hello.txt", "a+") -- append + read mode

if file ~= nil then
    file:write("Appended Text\n") -- write with newline
    file:write("Hello world\n")

    file:seek("set")   -- reset cursor to start (important!)
    print(file:read("*line"))  -- read first line
    print(file:read("*line"))  -- read second line
    print(file:read("*line"))  -- read third line
    file:close()
else 
    print("Could not open the file")
end