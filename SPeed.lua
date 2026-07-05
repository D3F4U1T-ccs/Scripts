--Spceed1
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local MIN_SPEED = 1
local MAX_SPEED = 100
local CHECK_INTERVAL = 0.05

local speedValue = 60
local character, humanoid

local gui = Instance.new("ScreenGui")
gui.Name = "SpeedSliderGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 90)
frame.Position = UDim2.new(0, 20, 0, 120)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 24)
title.Position = UDim2.new(0, 10, 0, 8)
title.BackgroundTransparency = 1
title.Text = "Speed: 60"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextSize = 18
title.Font = Enum.Font.SourceSansBold
title.Parent = frame

local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(1, -20, 0, 10)
barBack.Position = UDim2.new(0, 10, 0, 45)
barBack.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
barBack.BorderSizePixel = 0
barBack.Parent = frame

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = barBack

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new((speedValue - MIN_SPEED) / (MAX_SPEED - MIN_SPEED), 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
barFill.BorderSizePixel = 0
barFill.Parent = barBack

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = barFill

local knob = Instance.new("Frame")
knob.Size = UDim2.new(0, 16, 0, 16)
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Position = UDim2.new((speedValue - MIN_SPEED) / (MAX_SPEED - MIN_SPEED), 0, 0.5, 0)
knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob.BorderSizePixel = 0
knob.Parent = barBack

local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = knob

local function applySpeed()
	if humanoid and humanoid.Parent then
		if humanoid.WalkSpeed ~= speedValue then
			humanoid.WalkSpeed = speedValue
		end
	end
end

local function updateSliderFromX(x)
	local left = barBack.AbsolutePosition.X
	local width = barBack.AbsoluteSize.X
	local alpha = math.clamp((x - left) / width, 0, 1)

	speedValue = math.floor(MIN_SPEED + (MAX_SPEED - MIN_SPEED) * alpha + 0.5)

	barFill.Size = UDim2.new(alpha, 0, 1, 0)
	knob.Position = UDim2.new(alpha, 0, 0.5, 0)
	title.Text = "Speed: " .. speedValue

	applySpeed()
end

local dragging = false

knob.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		updateSliderFromX(input.Position.X)
	end
end)

barBack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		updateSliderFromX(input.Position.X)
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		updateSliderFromX(input.Position.X)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

local function bindCharacter(char)
	character = char
	humanoid = character:WaitForChild("Humanoid")

	humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
		if humanoid and humanoid.Parent and humanoid.WalkSpeed ~= speedValue then
			humanoid.WalkSpeed = speedValue
		end
	end)

	task.spawn(function()
		while character.Parent do
			applySpeed()
			task.wait(CHECK_INTERVAL)
		end
	end)

	applySpeed()
end

if player.Character then
	bindCharacter(player.Character)
end

player.CharacterAdded:Connect(bindCharacter)

task.spawn(function()
	while true do
		applySpeed()
		task.wait(CHECK_INTERVAL)
	end
end)