function love.conf(t)
    -- t.identity = "data/saves"
    -- t.version = "2.2.0"
    -- t.console = true
    -- t.externalstorage = false
    -- t.gammacorrect = true  -- this is used for setting good color ration
    t.audio.mic = true
    t.window.title = "Cool Ball Game"
    t.window.icon = "icon/game_icon.png"
    t.window.width = 800
    t.window.height = 800
    t.window.resizable = true
    t.window.minheight = 200
    t.window.minwidth = 200
    -- t.window.borderless = true
    -- t.window.fullscreen = true
    t.vsync = 1 --enable vsync
    t.window.display = 1 -- t.window.display sets which monitor (display) the window should appear on when you have multiple monitors.

    -- x and y coordinates is the position of game window on the monitor screen
    -- t.window.x = 200
    -- t.window.y = 200
end

-- t.vsync in LÖVE (Love2D) controls vertical synchronization (VSync) for your game window.

-- Here’s what it does:

-- Definition: VSync synchronizes your game’s frame rate with the refresh rate of the monitor (usually 60Hz, 75Hz, 120Hz, etc.).

-- Effect:

-- If t.vsync = 1, your game will "lock" to the monitor refresh rate, preventing screen tearing (when parts of multiple frames show at once).

-- If t.vsync = 0, the game will run as fast as your computer can render it, which can cause tearing but give higher FPS (useful for benchmarks or specific cases).

-- If t.vsync = -1 (in some newer Love2D versions), it lets the system decide the best behavior automatically.