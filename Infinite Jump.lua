--infinite Jump1
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local infiniteJump = true

local function setupInfiniteJump()
    local character = player.Character
    if not character then return end
    
    local humanoid = character:WaitForChild("Humanoid")
    
    humanoid.JumpPower = 50
    
    humanoid:GetPropertyChangedSignal("Jump"):Connect(function()
        if humanoid.Jump and infiniteJump then
            local root = character:FindFirstChild("HumanoidRootPart")
            if root then
                root.Velocity = Vector3.new(root.Velocity.X, humanoid.JumpPower, root.Velocity.Z)
            end
        end
    end)
end

UserInputService.JumpRequest:Connect(function()
    if infiniteJump then
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            local root = character:FindFirstChild("HumanoidRootPart")
            if humanoid and root then
                root.Velocity = Vector3.new(root.Velocity.X, humanoid.JumpPower, root.Velocity.Z)
            end
        end
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(0.5)
    setupInfiniteJump()
end)

if player.Character then
    setupInfiniteJump()
end

print("Infinite Jump loaded | Работает стабильно")