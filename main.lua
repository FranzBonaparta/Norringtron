local Map = require("map")
local map = {}
local fileManager = require("editor.FileManager")
local Player = require("player")
local player = {}
local TextureEditor = require("editor.textureEditor")
local textureEditor = TextureEditor()
local gameMode = "play"

local function loadMap(grid)
    for y = 1, #grid do
        for x = 1, #grid[y] do
            local bool = grid[y][x]

            map.tiles[y][x]:setWalkable(bool)
            --print( bool)
        end
    end
end
-- Function called only once at the beginning
function love.load()
    -- Initialization of resources (images, sounds, variables)
    love.filesystem.setIdentity("Norringtron")
    love.filesystem.setIdentity(love.filesystem.getIdentity(), true)
    love.graphics.setBackgroundColor(0.1, 0.1, 0.1) -- dark grey background
    local width, heigth = love.graphics.getDimensions()
    map = Map(width, heigth)
    map:setTiles()
    local mapExist = fileManager.loadGrid("save")
    if mapExist then
        loadMap(mapExist)
    end
    local tile = map.tiles[#map.tiles - 3][10]
    print("player start coord=" .. ((tile.y * 32) + 1) .. "," .. (tile.x * 32))
    player = Player((tile.x * tile.size), tile.y * tile.size)
    local closeTile = player:getTilesInBox(map)
    print(#closeTile)
end

-- Function called at each frame, it updates the logic of the game
function love.update(dt)
    -- dt = delta time = time since last frame
    -- Used for fluid movements
    if gameMode == "createTexture" then
        textureEditor:update(dt)
    else
        map:update(dt, gameMode)
        if gameMode == "play" then
            player:update(dt, map)
        end
    end
end

-- Function called after each update to draw on screen
function love.draw()
    -- Everything that needs to be displayed passes here
    love.graphics.setColor(1, 1, 1) -- blanc

    if gameMode == "createTexture" then
        textureEditor:draw()
        textureEditor:drawMiniature()
    else
        map:draw()
        player:draw(map)
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("fill", 0, 0, 250, 250)
        love.graphics.setColor(0, 0, 0)
        love.graphics.print("player coord:" .. player.x .. ";" .. player.y, 10, 20)
        love.graphics.print("player tile:" .. player.tileX .. ";" .. player.tileY, 10, 40)
    end
    love.graphics.setColor(0, 0, 0)
end

-- Function called at each touch
function love.keypressed(key, dt)
    -- Example: exit the game with Escape
    if key == "escape" then
        love.event.quit()
    end
    if key == "c" then
        fileManager.printClipboard(map.tiles)
    end
    if key == "s" then
        fileManager.saveGame(map.tiles)
    end
    if key == "l" then
        local grid = fileManager.loadGrid("save")
        loadMap(grid)
    end
    if key == "f2" then
        gameMode = gameMode == "play" and "edit" or "play"
    end
    if key == "f3" then
        gameMode = gameMode == "play" and "createTexture" or "play"
        love.graphics.setBackgroundColor(1, 1, 1)
    end
    player:keypressed(key, dt)
end

function love.mousepressed(x, y, button)
    if gameMode == "createTexture" then
        textureEditor:mousepressed(x, y, button)
    end
end
