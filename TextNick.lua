--Text Nick1
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function createNameESP(character, player)
	local head = character:WaitForChild("Head", 5)
	if not head then return end

	local old = head:FindFirstChild("NameESP")
	if old then
		old:Destroy()
	end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "NameESP"
	billboard.Adornee = head
	billboard.AlwaysOnTop = true
	billboard.Size = UDim2.new(0, 200, 0, 50)
	billboard.StudsOffset = Vector3.new(0, 2.5, 0)
	billboard.Parent = head

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.TextScaled = true
	label.Font = Enum.Font.SourceSansBold
	label.TextColor3 = Color3.fromRGB(255, 0, 0)
	label.TextStrokeTransparency = 0
	label.Text = player.Name
	label.Parent = billboard
end

local function setupPlayer(player)
	if player == LocalPlayer then
		return
	end

	local function onCharacter(character)
		task.wait(0.2)
		createNameESP(character, player)
	end

	if player.Character then
		onCharacter(player.Character)
	end

	player.CharacterAdded:Connect(onCharacter)
end

for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

Players.PlayerAdded:Connect(setupPlayer)