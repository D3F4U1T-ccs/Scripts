-- Aimbot для Roblox (Xeno)
-- Aimbot: B — вкл/выкл | Зажать LeftShift — целиться в голову
-- Работает через стены

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local enabled = false
local fovRadius = 150          -- Радиус зоны прицеливания (в пикселях)
local aimPart = "Head"         -- Цель — голова

-- Drawing для круга
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 2
fovCircle.Color = Color3.fromRGB(255, 255, 255)
fovCircle.Transparency = 0.8
fovCircle.NumSides = 64
fovCircle.Filled = false
fovCircle.Radius = fovRadius
fovCircle.Visible = false

local function updateFOVPosition()
    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
end

local function getClosestPlayerInFOV()
    local closestPlayer = nil
    local shortestDistance = fovRadius + 1
    local mousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local humanoid = player.Character:FindFirstChild("Humanoid")
            local head = player.Character:FindFirstChild(aimPart)
            
            if humanoid and humanoid.Health > 0 and head then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    
                    if distance < shortestDistance then
                        shortestDistance = distance
                        closestPlayer = head
                    end
                end
            end
        end
    end
    return closestPlayer
end

local aiming = false

local function aimAt(target)
    if not target then return end
    local cameraPos = Camera.CFrame.Position
    local targetPos = target.Position
    
    Camera.CFrame = CFrame.lookAt(cameraPos, targetPos)
end

local function onRenderStep()
    updateFOVPosition()
    
    if not enabled then return end
    
    local target = getClosestPlayerInFOV()
    
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and target then
        aiming = true
        aimAt(target)
    else
        aiming = false
    end
end

local function toggleAimbot()
    enabled = not enabled
    fovCircle.Visible = enabled
    
    if enabled then
        print("✅ Aimbot ВКЛЮЧЁН (B)")
    else
        print("❌ Aimbot ВЫКЛЮЧЕН (B)")
    end
end

-- Горячие клавиши
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.B then
        toggleAimbot()
    end
end)

-- Основной цикл
RunService.RenderStepped:Connect(onRenderStep)

print("Aimbot + FOV загружен!")
print("Нажми B — включить/выключить")
print("Зажми LeftShift — целиться в голову в пределах белого круга")