-- Anti Knockback + Zero Knockback + Speed (работает всегда)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local antiKnockbackEnabled = true
local connection = nil

local function toggleAntiKnockback()
    antiKnockbackEnabled = not antiKnockbackEnabled

    if antiKnockbackEnabled then
        connection = RunService.Heartbeat:Connect(function()
            local char = player.Character
            if not char then return end

            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")

            if root then
                -- Убираем отлет полностью (0 knockback)
                root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                root.Velocity = Vector3.new(0, 0, 0)
            end

            -- Защита от stun
            if hum then
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)

        print("✅ Anti-Knockback + Zero Knockback ON (работает всегда)")
    else
        if connection then
            connection:Disconnect()
            connection = nil
        end
        print("❌ Anti-Knockback OFF")
    end
end

-- Автоматически включается при загрузке (без кнопки)
toggleAntiKnockback()

print("Anti-Knockback loaded | Работает всегда | Ты больше не отлетаешь")