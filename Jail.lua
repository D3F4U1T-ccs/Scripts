-- // Subscribe = Jail v5 — Manual на F + без кулдауна
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local jailFolder = nil
local canJail = true
local autoEnabled = false
local autoConnection = nil
local manualKey = Enum.KeyCode.F  -- По умолчанию F

-- Настройки
local MIN_COOLDOWN = 5
local MAX_COOLDOWN = 10
local MIN_JAIL_TIME = 1.5
local MAX_JAIL_TIME = 3
local CAGE_SIZE = Vector3.new(9, 9.5, 9)

local function createJail()
    pcall(function()
        if jailFolder then jailFolder:Destroy() end
        
        jailFolder = Instance.new("Folder")
        jailFolder.Name = "SubscribeJail"
        jailFolder.Parent = player.Character
        
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local pos = root.Position + Vector3.new(0, 0.5, 0)
        
        -- Пол
        local floor = Instance.new("Part")
        floor.Size = Vector3.new(CAGE_SIZE.X, 0.5, CAGE_SIZE.Z)
        floor.Position = pos - Vector3.new(0, 4.75, 0)
        floor.Anchored = true
        floor.CanCollide = true
        floor.Transparency = 0.25
        floor.Color = Color3.fromRGB(35, 35, 45)
        floor.Material = Enum.Material.Metal
        floor.Parent = jailFolder
        
        -- Потолок
        local ceiling = floor:Clone()
        ceiling.Position = pos + Vector3.new(0, 4.75, 0)
        ceiling.Parent = jailFolder
        
        -- Прутья
        local barThickness = 0.35
        local spacing = 1.05
        
        for z = -CAGE_SIZE.Z/2 + 0.5, CAGE_SIZE.Z/2 - 0.5, spacing do
            for _, side in ipairs({-1, 1}) do
                local bar = Instance.new("Part")
                bar.Size = Vector3.new(barThickness, CAGE_SIZE.Y - 1, barThickness)
                bar.Position = pos + Vector3.new(side * (CAGE_SIZE.X/2), 0, z)
                bar.Anchored = true
                bar.CanCollide = true
                bar.Transparency = 0.12
                bar.Color = Color3.fromRGB(65, 65, 80)
                bar.Material = Enum.Material.Metal
                bar.Parent = jailFolder
            end
        end
        
        for x = -CAGE_SIZE.X/2 + 0.5, CAGE_SIZE.X/2 - 0.5, spacing do
            for _, side in ipairs({-1, 1}) do
                local bar = Instance.new("Part")
                bar.Size = Vector3.new(barThickness, CAGE_SIZE.Y - 1, barThickness)
                bar.Position = pos + Vector3.new(x, 0, side * (CAGE_SIZE.Z/2))
                bar.Anchored = true
                bar.CanCollide = true
                bar.Transparency = 0.12
                bar.Color = Color3.fromRGB(65, 65, 80)
                bar.Material = Enum.Material.Metal
                bar.Parent = jailFolder
            end
        end
    end)
end

local function removeJail()
    pcall(function()
        if jailFolder then
            jailFolder:Destroy()
            jailFolder = nil
        end
    end)
end

local function triggerJail(isManual)
    if not canJail then return end
    pcall(function()
        local char = player.Character
        if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <= 0 then return end
        
        canJail = false
        createJail()
        
        local duration = math.random(MIN_JAIL_TIME*10, MAX_JAIL_TIME*10)/10
        wait(duration)
        
        removeJail()
        
        -- Только для Auto — кулдаун
        if not isManual then
            wait(math.random(MIN_COOLDOWN*10, MAX_COOLDOWN*10)/10)
        end
        canJail = true
    end)
end

-- ==================== GUI ====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "JailControl"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 180)
frame.Position = UDim2.new(0, 15, 0, 15)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
title.Text = "Subscribe = Jail"
title.TextColor3 = Color3.fromRGB(255, 80, 80)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Auto Toggle
local autoToggle = Instance.new("TextButton")
autoToggle.Size = UDim2.new(0.9, 0, 0, 45)
autoToggle.Position = UDim2.new(0.05, 0, 0, 45)
autoToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
autoToggle.Text = "Auto Jail: OFF"
autoToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
autoToggle.TextScaled = true
autoToggle.Font = Enum.Font.GothamSemibold
autoToggle.Parent = frame

-- Key input
local keyLabel = Instance.new("TextLabel")
keyLabel.Size = UDim2.new(0.9, 0, 0, 25)
keyLabel.Position = UDim2.new(0.05, 0, 0, 100)
keyLabel.BackgroundTransparency = 1
keyLabel.Text = "Manual Key: F"
keyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
keyLabel.TextScaled = true
keyLabel.Font = Enum.Font.Gotham
keyLabel.Parent = frame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.9, 0, 0, 30)
keyBox.Position = UDim2.new(0.05, 0, 0, 125)
keyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
keyBox.Text = "F"
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.TextScaled = true
keyBox.Font = Enum.Font.GothamBold
keyBox.Parent = frame

-- Manual Button (запасная)
local manualBtn = Instance.new("TextButton")
manualBtn.Size = UDim2.new(0.9, 0, 0, 35)
manualBtn.Position = UDim2.new(0.05, 0, 0, 160)
manualBtn.BackgroundColor3 = Color3.fromRGB(90, 40, 40)
manualBtn.Text = "Manual Jail (клик)"
manualBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
manualBtn.TextScaled = true
manualBtn.Font = Enum.Font.Gotham
manualBtn.Parent = frame

-- Логика Auto
autoToggle.MouseButton1Click:Connect(function()
    autoEnabled = not autoEnabled
    if autoEnabled then
        autoToggle.Text = "Auto Jail: ON"
        autoToggle.BackgroundColor3 = Color3.fromRGB(50, 100, 50)
        autoConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if autoEnabled and canJail then
                triggerJail(false)
            end
        end)
    else
        autoToggle.Text = "Auto Jail: OFF"
        autoToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        if autoConnection then 
            autoConnection:Disconnect() 
            autoConnection = nil 
        end
    end
end)

-- Изменение клавиши
keyBox.FocusLost:Connect(function()
    local keyText = keyBox.Text:upper():sub(1,1)
    if keyText and #keyText == 1 then
        manualKey = Enum.KeyCode[keyText]
        keyLabel.Text = "Manual Key: " .. keyText
    end
end)

-- Горячая клавиша (исправлено — работает даже при зажатых WASD)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == manualKey then
        triggerJail(true)  -- isManual = true (без cooldown)
    end
end)

manualBtn.MouseButton1Click:Connect(function()
    triggerJail(true)
end)

print("✅ Jail v5 загружен!")
print("   Manual — клавиша F (можно изменить)")
print("   Auto — отдельный toggle")