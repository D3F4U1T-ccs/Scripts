--Anti Knock Back
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local antiKnockbackEnabled = false
local connection = nil

local function toggleAntiKnockback()
    antiKnockbackEnabled = not antiKnockbackEnabled
    
    if antiKnockbackEnabled then
        connection = RunService.Heartbeat:Connect(function()
            local char = player.Character
            if not char then return end
            
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                root.Velocity = Vector3.new(0, 0, 0)
            end
        end)
        
        print("Anti-Knockback ON")
    else
        if connection then
            connection:Disconnect()
            connection = nil
        end
        print("Anti-Knockback OFF")
    end
end

-- Переключение на клавишу B (можно поменять)
game:GetService("UserInputService").InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.B then
        toggleAntiKnockback()
    end
end)

print("Anti-Knockback loaded | Нажми B для включения/выключения")