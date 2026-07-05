--Tracer1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- ================== НАСТРОЙКИ ==================
local rayLength = 50          -- 1. Длина луча
local rayThickness = 0.18     -- 2. Толщина луча
local rayColor = Color3.fromRGB(255, 50, 50)   -- 3. Цвет луча (красный)
local rayTransparency = 0.25  -- 4. Прозрачность (0 = полностью видно, 1 = не видно)
-- ===============================================

local tracers = {}
local enabled = true

local function createTracer(plr)
    if tracers[plr] then 
        tracers[plr].beam:Destroy()
        tracers[plr].att0:Destroy()
        tracers[plr].att1:Destroy()
    end
    
    local beam = Instance.new("Beam")
    beam.Name = "Tracer"
    beam.Color = ColorSequence.new(rayColor)
    beam.Transparency = NumberSequence.new(rayTransparency)
    beam.Width0 = rayThickness
    beam.Width1 = rayThickness
    beam.Parent = Workspace.Terrain
    
    local att0 = Instance.new("Attachment", Workspace.Terrain)
    local att1 = Instance.new("Attachment", Workspace.Terrain)
    
    beam.Attachment0 = att0
    beam.Attachment1 = att1
    
    tracers[plr] = {beam = beam, att0 = att0, att1 = att1}
end

local function updateTracers()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                if not tracers[plr] then
                    createTracer(plr)
                end
                
                local tracer = tracers[plr]
                local direction = head.CFrame.LookVector * rayLength
                
                tracer.att0.Position = head.Position
                tracer.att1.Position = head.Position + direction
            end
        end
    end
end

-- Очистка при выходе игрока
Players.PlayerRemoving:Connect(function(plr)
    if tracers[plr] then
        tracers[plr].beam:Destroy()
        tracers[plr].att0:Destroy()
        tracers[plr].att1:Destroy()
        tracers[plr] = nil
    end
end)

RunService.Heartbeat:Connect(function()
    if enabled then
        updateTracers()
    end
end)

print("Tracers загружен | Настройки в начале скрипта")