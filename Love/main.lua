_G.love = require("love")
lurker = require "lurker"

function love.load()
    -- _G.number = 0
    love.graphics.setBackgroundColor(0.5, 0.5, 1)
end

function love.update(dt)
    -- number = number + 1
    lurker.update()
end

function love.draw()
    -- love.graphics.setColor(2,0,233)
    -- love.graphics.rectangle("fill", 50, 100, 50, 100)
    
    love.graphics.setColor(0,0,3)
    love.graphics.rectangle("line", 600, 200, 50, 100)

    love.graphics.setColor(2, 0, 233)
    love.graphics.arc("line", 200, 250, 60, 0, 5)


end