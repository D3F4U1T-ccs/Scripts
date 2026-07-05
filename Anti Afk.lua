-- Anti-AFK для Roblox (Xeno Executor)
-- Вкл/Выкл: клавиша N
-- Каждые 60 секунд: небольшой шаг вперёд
-- Следующие 60 секунд: шаг назад
-- Логи в консоль

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local enabled = false
local connection = nil
local lastMoveTime = 0
local moveInterval = 60  -- секунды

local function getRootPart()
    local char = LocalPlayer.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

local function moveCharacter(direction)
    local root = getRootPart()
    if not root then return end
    
    local moveDistance = 0.8  -- небольшой шаг (можно подкрутить)
    local moveVector = root.CFrame.LookVector * (moveDistance * direction)
    
    -- Плавное перемещение через CFrame (работает надёжно)
    root.CFrame = root.CFrame + moveVector
end

local function antiAFKLoop()
    while enabled do
        local currentTime = tick()
        
        if currentTime - lastMoveTime >= moveInterval then
            local cycle = math.floor((currentTime / moveInterval) % 2)
            
            if cycle == 0 then
                -- Шаг вперёд
                moveCharacter(1)
                print("Anti-AFK: шаг ВПЕРЁД")
            else
                -- Шаг назад
                moveCharacter(-1)
                print("Anti-AFK: шаг НАЗАД")
            end
            
            lastMoveTime = currentTime
        end
        
        wait(0.5)  -- небольшая задержка в цикле, чтобы не жрать CPU
    end
end

local function toggleAntiAFK()
    enabled = not enabled
    
    if enabled then
        print("✅ Anti-AFK ВКЛЮЧИЛСЯ")
        lastMoveTime = tick()
        if not connection then
            connection = coroutine.wrap(antiAFKLoop)()
        end
    else
        print("❌ Anti-AFK ВЫКЛЮЧИЛСЯ")
    end
end

-- Обработка нажатия клавиши N
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.N then
        toggleAntiAFK()
    end
end)

-- На случай респавна персонажа
LocalPlayer.CharacterAdded:Connect(function()
    wait(1)  -- даём время на загрузку
    print("Anti-AFK: персонаж перезагружен")
end)

print("Anti-AFK скрипт загружен! Нажми N для включения/выключения.")