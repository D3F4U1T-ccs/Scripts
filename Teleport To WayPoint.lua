--Teleport to Waypoint1

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Создаём ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WaypointGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Главный Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 220, 0, 140)
mainFrame.Position = UDim2.new(0.5, -110, 0.5, -70)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true  -- Делаем draggable
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "Waypoint System"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Кнопка Waypoint
local btnWaypoint = Instance.new("TextButton")
btnWaypoint.Name = "BtnWaypoint"
btnWaypoint.Size = UDim2.new(0.9, 0, 0, 35)
btnWaypoint.Position = UDim2.new(0.05, 0, 0.4, 0)
btnWaypoint.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
btnWaypoint.Text = "📍 Set Waypoint"
btnWaypoint.TextColor3 = Color3.fromRGB(255, 255, 255)
btnWaypoint.TextScaled = true
btnWaypoint.Font = Enum.Font.GothamSemibold
btnWaypoint.Parent = mainFrame

local cornerW = Instance.new("UICorner")
cornerW.CornerRadius = UDim.new(0, 6)
cornerW.Parent = btnWaypoint

-- Кнопка Teleport
local btnTeleport = Instance.new("TextButton")
btnTeleport.Name = "BtnTeleport"
btnTeleport.Size = UDim2.new(0.9, 0, 0, 35)
btnTeleport.Position = UDim2.new(0.05, 0, 0.68, 0)
btnTeleport.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
btnTeleport.Text = "⚡ Teleport to Waypoint"
btnTeleport.TextColor3 = Color3.fromRGB(255, 255, 255)
btnTeleport.TextScaled = true
btnTeleport.Font = Enum.Font.GothamSemibold
btnTeleport.Parent = mainFrame

local cornerT = Instance.new("UICorner")
cornerT.CornerRadius = UDim.new(0, 6)
cornerT.Parent = btnTeleport

-- Переменные
local waypointPart = nil
local currentWaypointCFrame = nil

-- Функция создания/обновления waypoint part (локально)
local function createOrUpdateWaypoint(cframe)
	currentWaypointCFrame = cframe
	
	if waypointPart and waypointPart.Parent then
		waypointPart.CFrame = cframe
	else
		waypointPart = Instance.new("Part")
		waypointPart.Name = "LocalWaypoint"
		waypointPart.Size = Vector3.new(4, 1, 4)
		waypointPart.Color = Color3.fromRGB(255, 100, 0)
		waypointPart.Material = Enum.Material.Neon
		waypointPart.Anchored = true
		waypointPart.CanCollide = false
		waypointPart.Transparency = 0.3
		waypointPart.Parent = workspace
		
		-- Добавляем подсветку
		local highlight = Instance.new("Highlight")
		highlight.FillColor = Color3.fromRGB(255, 140, 0)
		highlight.OutlineColor = Color3.fromRGB(255, 200, 0)
		highlight.FillTransparency = 0.5
		highlight.OutlineTransparency = 0
		highlight.Parent = waypointPart
	end
end

-- Кнопка Set Waypoint
btnWaypoint.MouseButton1Click:Connect(function()
	local character = player.Character
	if not character then return end
	
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	
	createOrUpdateWaypoint(root.CFrame)
	
	-- Визуальный фидбек
	btnWaypoint.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
	wait(0.15)
	btnWaypoint.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
end)

-- Кнопка Teleport
btnTeleport.MouseButton1Click:Connect(function()
	if not currentWaypointCFrame then return end
	
	local character = player.Character
	if not character then return end
	
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	
	-- Плавный телепорт
	root.CFrame = currentWaypointCFrame + Vector3.new(0, 5, 0) -- чуть выше, чтобы не застрять
end)

-- Toggle GUI по клавише L
local guiVisible = true

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.L then
		guiVisible = not guiVisible
		screenGui.Enabled = guiVisible
	end
end)

-- Изначально показываем GUI
screenGui.Enabled = true

print("Waypoint Script loaded! Нажми L чтобы скрыть/показать меню.")