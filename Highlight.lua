--Highlight1
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function addHighlight(character)
	if not character then return end

	local old = character:FindFirstChild("PlayerHighlight")
	if old then
		old:Destroy()
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "PlayerHighlight"
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.FillColor = Color3.fromRGB(255, 0, 0)
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.Parent = character
end

local function setupPlayer(player)
	if player == LocalPlayer then
		return
	end

	local function onCharacter(character)
		task.wait(0.2)
		addHighlight(character)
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