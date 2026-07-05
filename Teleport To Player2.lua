--Teleport to player2
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ================== НАСТРОЙКИ ==================
local openKey = Enum.KeyCode.T
-- ===============================================

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 0, 420)
frame.Position = UDim2.new(0.5, -170, 0.5, -210)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Visible = false
frame.Parent = screenGui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "Teleport To Player"
title.TextColor3 = Color3.fromRGB(0, 255, 200)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local scrolling = Instance.new("ScrollingFrame")
scrolling.Size = UDim2.new(1, -20, 1, -70)
scrolling.Position = UDim2.new(0, 10, 0, 60)
scrolling.BackgroundTransparency = 1
scrolling.ScrollBarThickness = 6
scrolling.Parent = frame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.Parent = scrolling

-- Надёжный телепорт (меньше шансов на краш и триггер античита)
local function teleportTo(targetRoot)
    local character = player.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root or not targetRoot then return end
    
    local targetCFrame = targetRoot.CFrame + Vector3.new(0, 5, 0)
    
    -- Мягкий телепорт
    for i = 1, 8 do
        root.CFrame = targetCFrame
        root.Velocity = Vector3.zero
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        task.wait(0.03)
    end
    
    -- Финальная фиксация
    root.CFrame = targetCFrame
    task.wait(0.1)
    root.CFrame = targetCFrame
end

local function createButton(plr)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 60)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = ""
    btn.Parent = scrolling
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local avatar = Instance.new("ImageLabel")
    avatar.Size = UDim2.new(0, 50, 0, 50)
    avatar.Position = UDim2.new(1, -58, 0.5, -25)
    avatar.BackgroundTransparency = 1
    avatar.Image = Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
    avatar.Parent = btn
    Instance.new("UICorner", avatar).CornerRadius = UDim.new(0, 8)
    
    local displayName = Instance.new("TextLabel")
    displayName.Size = UDim2.new(1, -75, 0.55, 0)
    displayName.Position = UDim2.new(0, 10, 0, 8)
    displayName.BackgroundTransparency = 1
    displayName.Text = plr.DisplayName
    displayName.TextColor3 = Color3.fromRGB(255, 255, 255)
    displayName.TextScaled = true
    displayName.Font = Enum.Font.GothamSemibold
    displayName.TextXAlignment = Enum.TextXAlignment.Left
    displayName.Parent = btn
    
    local username = Instance.new("TextLabel")
    username.Size = UDim2.new(1, -75, 0.45, 0)
    username.Position = UDim2.new(0, 10, 0.55, 0)
    username.BackgroundTransparency = 1
    username.Text = "@" .. plr.Name
    username.TextColor3 = Color3.fromRGB(170, 170, 170)
    username.TextScaled = true
    username.Font = Enum.Font.Gotham
    username.TextXAlignment = Enum.TextXAlignment.Left
    username.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        local targetChar = plr.Character
        if targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
            teleportTo(targetChar.HumanoidRootPart)
        end
        frame.Visible = false
    end)
end

local function updateList()
    for _, child in pairs(scrolling:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player then
            createButton(plr)
        end
    end
    scrolling.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y)
end

Players.PlayerAdded:Connect(updateList)
Players.PlayerRemoving:Connect(updateList)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == openKey then
        frame.Visible = not frame.Visible
        if frame.Visible then updateList() end
    end
end)

print("Teleport To Player loaded | Нажми T")