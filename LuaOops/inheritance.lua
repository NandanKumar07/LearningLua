Animal = {}
Animal.__index = Animal

function Animal:new(name)
    local obj = {name = name}
    setmetatable(obj, self)
    return obj
end

function Animal:speak()
    print(self.name .. " makes a sound")
end

Dog = setmetatable({}, Animal)
Dog.__index = Dog

function Dog:new(name)
    local obj = Animal.new(self, name)
    setmetatable(obj, self)
    return obj
end

function Dog:speak()
    print(self.name .. " barks")
end

local d = Dog:new("Tommy")
d:speak()   -- Tommy barks
