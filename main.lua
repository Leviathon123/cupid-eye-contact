
-- EYE CONTACT
-- A tiny creepy eye-tracking game

local eyes = {}
local blinkTimer = 0
local blinkDuration = 0
local blink = false
local scareTimer = 0
local scare = false
local timeAlive = 0

function love.load()
    love.window.setTitle("EYE CONTACT")
    love.window.setMode(600, 450)

    eyes = {
        {x = 220, y = 205, pupilX = 220, pupilY = 205},
        {x = 380, y = 205, pupilX = 380, pupilY = 205}
    }

    blinkTimer = 3
end

function love.update(dt)
    timeAlive = timeAlive + dt

    local mx, my = love.mouse.getPosition()

    -- Smooth eye tracking
    for _, eye in ipairs(eyes) do
        local dx = mx - eye.x
        local dy = my - eye.y
        local distance = math.sqrt(dx*dx + dy*dy)

        local maxDistance = 27

        if distance > maxDistance then
            dx = dx / distance * maxDistance
            dy = dy / distance * maxDistance
        end

        eye.pupilX = eye.pupilX + (eye.x + dx - eye.pupilX) * dt * 8
        eye.pupilY = eye.pupilY + (eye.y + dy - eye.pupilY) * dt * 8
    end

    -- Random blinking
    blinkTimer = blinkTimer - dt

    if blinkTimer <= 0 and not blink then
        blink = true
        blinkDuration = 0.18
    end

    if blink then
        blinkDuration = blinkDuration - dt

        if blinkDuration <= 0 then
            blink = false
            blinkTimer = love.math.random(2, 6)
        end
    end

    -- Random scare events
    scareTimer = scareTimer - dt

    if scareTimer <= 0 then
        scare = not scare
        scareTimer = love.math.random(5, 12)
    end
end

function drawEye(eye, blinkAmount)
    love.graphics.setColor(1, 1, 1)

    local height = 50 * (1 - blinkAmount)

    if height > 1 then
        love.graphics.ellipse("fill", eye.x, eye.y, 50, height)

        love.graphics.setColor(0.02, 0.02, 0.08)
        love.graphics.circle("fill", eye.pupilX, eye.pupilY, 18)

        love.graphics.setColor(1, 1, 1)
        love.graphics.circle("fill", eye.pupilX - 5, eye.pupilY - 6, 5)
    else
        love.graphics.setColor(0.4, 0.4, 0.4)
        love.graphics.line(eye.x - 45, eye.y, eye.x + 45, eye.y)
    end
end

function love.draw()
    -- Background
    love.graphics.clear(0.015, 0.015, 0.035)

    -- Background grid
    love.graphics.setColor(0.08, 0.08, 0.13)

    for x = 0, 600, 30 do
        love.graphics.line(x, 0, x, 450)
    end

    for y = 0, 450, 30 do
        love.graphics.line(0, y, 600, y)
    end

    -- Red warning effect
    if scare then
        love.graphics.setColor(0.3, 0, 0, 0.12)
        love.graphics.rectangle("fill", 0, 0, 600, 450)
    end

    -- Eye shadows
    for _, eye in ipairs(eyes) do
        love.graphics.setColor(0.2, 0, 0.02)
        love.graphics.circle("fill", eye.x, eye.y, 58)
    end

    -- Eyes
    for _, eye in ipairs(eyes) do
        drawEye(eye, blink and 1 or 0)
    end

    -- UI
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("EYE CONTACT", 20, 20)

    love.graphics.setColor(0.7, 0.7, 0.7)
    love.graphics.print("SUBJECT STATUS: WATCHING", 20, 420)

    if scare then
        love.graphics.setColor(1, 0.1, 0.1)
        love.graphics.print("IT KNOWS YOU ARE HERE.", 215, 340)
    end
end
