local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CleanMonitoring"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- FPS
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 110, 0, 28)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: 120"
fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
fpsLabel.TextStrokeTransparency = 0.4
fpsLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 15
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsLabel.Parent = screenGui

-- Ping
local pingLabel = Instance.new("TextLabel")
pingLabel.Size = UDim2.new(0, 120, 0, 28)
pingLabel.BackgroundTransparency = 1
pingLabel.Text = "Ping: 101ms"
pingLabel.TextColor3 = Color3.fromRGB(80, 180, 255)
pingLabel.TextStrokeTransparency = 0.4
pingLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
pingLabel.Font = Enum.Font.GothamBold
pingLabel.TextSize = 15
pingLabel.TextXAlignment = Enum.TextXAlignment.Right
pingLabel.Parent = screenGui

-- FPS Counter
local fps = 0
local lastTick = tick()
RunService.RenderStepped:Connect(function()
	fps += 1
	if tick() - lastTick >= 1 then
		fpsLabel.Text = "FPS: " .. fps
		fps = 0
		lastTick = tick()
	end
end)

-- Ping
spawn(function()
	while wait(1.25) do
		local ping = math.floor(player:GetNetworkPing() * 1000)
		pingLabel.Text = "Ping: " .. ping .. "ms"
	end
end)

-- ==================== ПОЗИЦИИ ====================
local positions = {
	-- 1. Правый верх (по умолчанию) — чуть подвинул, чтобы было красиво
	{
		fps = UDim2.new(1, -125, 0, 8),
		ping = UDim2.new(1, -130, 0, 32)
	},
	
	-- 2. Левый верх (жёлтый прямоугольник слева)
	{
		fps = UDim2.new(0, 15, 0, 8),
		ping = UDim2.new(0, 15, 0, 32)
	},
	
	-- 3. Верхний центр (два жёлтых прямоугольника сверху по центру)
	{
		fps = UDim2.new(0.5, -55, 0, 8),
		ping = UDim2.new(0.5, -60, 0, 32)
	}
}

local currentIndex = 1

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.RightBracket then
		currentIndex += 1
		if currentIndex > #positions then currentIndex = 1 end
		
		fpsLabel.Position = positions[currentIndex].fps
		pingLabel.Position = positions[currentIndex].ping
	end
end)

print("✅ Monitoring исправлен | ] — сменить позицию")