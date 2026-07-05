--ESP|Highlight 2
--by Memosa_

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function addHighlight(character)
    if not character then return end
    if character:FindFirstChild("PlayerHighlight") then return end
    
   local humanoid = character:WaitForChild("Humanoid", 3)
    if not humanoid then return end
    
    local rootPart = character:WaitForChild("HumanoidRootPart", 2)
    if not rootPart then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "PlayerHighlight"
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.Parent = character  -- обязательно на Character
end

local function setupPlayer(player)
    if player == LocalPlayer then return end

    if player.Character then
        task.spawn(function()
            addHighlight(player.Character)
        end)
    end
    
    player.CharacterAdded:Connect(function(character)
        task.wait(0.3) -- чуть больше, чтобы модель полностью прогрузилась
        addHighlight(character)
    end)
end

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

Players.PlayerAdded:Connect(setupPlayer)

task.spawn(function()
    while true do
        task.wait(0.8)
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local char = player.Character
                if not char:FindFirstChild("PlayerHighlight") then
                    addHighlight(char)
                end
            end
        end
    end
end)

-- I was too lazy to encrypt this script.
-- Steal it, improve it, break it... I don't mind. :)