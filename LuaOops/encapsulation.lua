function createCounter()
    local count = 0   -- private variable
    return {
        increment = function() count = count + 1 end,
        get = function() return count end
    }
end

local c = createCounter()
c.increment()
print(c.get())  -- 1
-- can't directly access `count`
