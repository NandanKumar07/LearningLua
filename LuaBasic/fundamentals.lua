print("I am LUA")

-- comment

--[[
    multi
    line
    comment
]]

print("Hello Lua", "I am cool") -- concatenated with tab 
print("Helo Lua" .. "I am Cool") -- normal concatenation

-- variable and data types
--[[ 1. nil -> empty or does not exist
2. number 1 2 -99 9.87
3. string "asdas" "nandan"
4. boolean true false 
5. tables equivalent to array in c++ or list in python
]]

-- variable
-- 1. local variable it is function or a file scoped 
local x = 5.4322
print(x + 8);

-- Global variable -> we can use Global variable outside the file
-- it is nice practice to initialize global variable with _G.GlobalVar so we know it is a global variable.
GlobalVar = 10
print(GlobalVar)

-- assigning multiple variable with different data types in one line
local one, two, three = "one", 2, false

local name = "Steve"
print("Hello my name is " .. name)

-- strings
local str = 'str'
local str1 = "str1"
local strLiterals = [[
HII
I 
AM 
LEARNING
LUA
]]
print(str, str1, strLiterals)

-- length of the string
print(#str);

-- number into a string
local num = 20
local numInString = tostring(num)

print(type(num), type(numInString))

-- escape characters like \n, \t, \v(may not work in windows) -> vertical tab, \"\,
print("Hello\nWorld\tI am\valmost 19\\20 \"years\'") 

-- lower() and --upper()
print(string.lower(str))
print(string.upper(str1))
print(string.len(str1))
print(#str1)

-- Mathematical operators
print(5 + 5)
print(5 - 15)
print(5*5)
print(19/5)
print(5^2)
print(17%3)

-- math libary function
print(math.pi)
print(math.min(10, 5, 100, 89))
print(math.max(10, 5, 100, 89))
print(math.ceil(20.9))
print(math.ceil(20.1))
print(math.floor(20.9))
print(math.floor(20.1))
print(math.random())

-- for more random we can pass it seed
math.randomseed(os.time())

print(math.random(10))
print(math.random(10, 15))

-- if statements
if true then 
    print("this was true")
end

if x > 5 then
    print("x is more than 5")
elseif x < 5 then
    print("x is less than 5")
else 
    print(x)
end

-- comparable operators
--[[
    and
    or
    not
    >
    <
    >=
    <=
    ~=
    ==
]]

if x < 5 and x >= 2 then 
    print("x is less than 5")
end

if not false or false then 
    print("x is between 4 and 2")
end

-- Loops - for loop, while loop, repeat loop -> it behaves like do while loop

for i = 1, 10, 2 do
    print(i)
end

local z = 5
while z > 0 do 
    print(z)
    z = z - 1
end

z = 10
repeat
    z = z - 1
    print("mike")
until z > 5

-- taking input from the user
-- print("what is your name?")
-- local ans = io.read()

-- print("Name:", ans)

-- -- taking input in same line in which system asked
-- io.write("Enter your friend's name: ")
-- local friendName = io.read()
-- print(friendName)

-- Tables
local tbl = {
    1, 2, 4, "hello", true, 0.432, {"ok", "cool"} 
}

print(tbl) -- it will give table address

-- it will support 1-based indexing
for i = 1, #tbl do
    print(tbl[i])
end 

local nums2 = {1, 3, 5, 7, 9}
-- insert
table.insert(nums2, 2)
table.insert(nums2, 2, 19) -- 19 gonna be placed at 2nd position

-- remove
table.remove(nums2, 2)
for i = 1, #nums2 do
    print(nums2[i])
end 

-- multi-dimensional table
print("multi dimensional table")
local nums = {
    {1, 2, 3},
    {4, 5, 6}
}

for i = 1, #nums do
    for j = 1, #nums[i] do 
        print(nums[i][j])
    end
end

local nums = {1, 2, 3}
print(table.concat(nums, "--"))

-- Functions
local function sayHello()
    print("Hello");
end

sayHello();

-- with parameters
local function sayHii(name)
    local name = name or "Jack"
    print("Hii " .. name)
end

sayHii("nandan")
sayHii()

-- sum function
local function sum(num2, num3) 
    num2 = num2 or 0
    num3 = num3 or 0
    print(num2 + num3)
end 

sum(4, 5)
sum(4)