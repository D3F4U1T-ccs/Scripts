--Spceed2
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local speedValue = 60
local MIN_SPEED = 1
local MAX_SPEED = 100

local humanoid, rootPart
local dragging = false
local connection = nil

-- ====================== GUI ======================
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = LocalPlayer.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 95)
frame.Position = UDim2.new(0, 20, 0, 120)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -20, 0, 28)
title.Position = UDim2.new(0, 10, 0, 8)
title.BackgroundTransparency = 1
title.Text = "Speed: "..speedValue
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextSize = 19
title.Font = Enum.Font.SourceSansBold

local bar = Instance.new("Frame", frame)
bar.Size = UDim2.new(1, -20, 0, 14)
bar.Position = UDim2.new(0, 10, 0, 48)
bar.BackgroundColor3 = Color3.fromRGB(50,50,50)
bar.BorderSizePixel = 0
Instance.new("UICorner", bar).CornerRadius = UDim.new(1,0)

local fill = Instance.new("Frame", bar)
fill.Size = UDim2.new(0.59, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
fill.BorderSizePixel = 0
Instance.new("UICorner", fill).CornerRadius = UDim.new(1,0)

local knob = Instance.new("Frame", bar)
knob.Size = UDim2.new(0,20,0,20)
knob.AnchorPoint = Vector2.new(0.5,0.5)
knob.Position = UDim2.new(0.59,0,0.5,0)
knob.BackgroundColor3 = Color3.fromRGB(255,255,255)
knob.BorderSizePixel = 0
Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

-- ====================== SPEED ======================
local function updateSpeed()
    if not rootPart or not humanoid then return end
    
    -- Самый скрытный метод на данный момент
    local moveDir = humanoid.MoveDirection
    if moveDir.Magnitude > 0.1 then
        local targetVelocity = moveDir * speedValue * 3.8
        rootPart.AssemblyLinearVelocity = Vector3.new(targetVelocity.X, rootPart.AssemblyLinearVelocity.Y, targetVelocity.Z)
    else
        rootPart.AssemblyLinearVelocity = Vector3.new(0, rootPart.AssemblyLinearVelocity.Y, 0)
    end
end

local function bindCharacter(char)
    humanoid = char:WaitForChild("Humanoid", 4)
    rootPart = char:WaitForChild("HumanoidRootPart", 4)
    
    if humanoid then
        humanoid.WalkSpeed = 16
        humanoid.JumpPower = 50
    end
end

-- ====================== SLIDER ======================
local function updateSlider(x)
    local left = bar.AbsolutePosition.X
    local width = bar.AbsoluteSize.X
    local alpha = math.clamp((x - left) / width, 0, 1)
    speedValue = math.floor(MIN_SPEED + (MAX_SPEED - MIN_SPEED) * alpha)
    
    fill.Size = UDim2.new(alpha, 0, 1, 0)
    knob.Position = UDim2.new(alpha, 0, 0.5, 0)
    title.Text = "Speed: " .. speedValue
end

-- Drag logic
knob.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end end)
bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; updateSlider(i.Position.X) end end)

UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        updateSlider(i.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- ====================== INIT ======================
if LocalPlayer.Character then bindCharacter(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(bindCharacter)

-- Основной цикл (очень тихий)
connection = RunService.Heartbeat:Connect(updateSpeed)

-- Защита
task.spawn(function()
    while task.wait(0.25) do
        if humanoid then
            humanoid.WalkSpeed = 16
        end
    end
end)

print("Stealth Speed loaded")