local function Pet(name) 
    return {
        name = name or "Charlie",

        speak = function (self)
            print("Meow")
        end,

        feed = function(self)
            print(self.name .." eating")
            self:speak()
        end
    }
end

local cat = Pet()
local dog = Pet("Jack")

cat:speak()
dog:feed()