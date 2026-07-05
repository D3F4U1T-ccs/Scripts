--God Mode 1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local godMode = true

local function protectCharacter(char)
    if not char then return end
    
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    humanoid.MaxHealth = 100
    humanoid.Health = 100
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

    humanoid.HealthChanged:Connect(function(health)
        if health < 100 and godMode then
            humanoid.Health = 100
        end
    end)
end

RunService.Heartbeat:Connect(function()
    if not godMode then return end
    
    local character = player.Character
    if character then
        protectCharacter(character)
    end
end)

player.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    protectCharacter(char)
end)

if player.Character then
    protectCharacter(player.Character)
end

print("GoD ModE РаБоТаеТ")