-- =============================================
-- FLY SCRIPT v2 — Toggle J + Скорость +/- 
-- Стабильный, с попыткой обхода античитов
-- =============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

local flyEnabled = false
local flySpeed = 50
local connection = nil

local bodyVelocity = nil
local bodyGyro = nil

-- ================= НАСТРОЙКИ =================
local Config = {
    MaxSpeed = 200,
    MinSpeed = 10,
    DefaultSpeed = 50,
    Smoothness = 0.15,           -- чем меньше — тем резче управление
    ShowDebug = true,
}
-- =============================================

local function debugLog(msg)
    if Config.ShowDebug then
        print("[FLY] " .. msg)
    end
end

local function startFly()
    if flyEnabled then return end
    flyEnabled = true
    
    -- Убираем гравитацию и стандартное управление
    humanoid.PlatformStand = true
    
    -- Создаём BodyVelocity и BodyGyro
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Name = "FlyVelocity"
    bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.Parent = root
    
    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.Name = "FlyGyro"
    bodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    bodyGyro.P = 3000
    bodyGyro.Parent = root
    
    print("✅ FLY ВКЛЮЧЁН | Скорость: " .. flySpeed)
    
    connection = RunService.Heartbeat:Connect(function()
        if not flyEnabled then return end
        if not root or not root.Parent then return end
        
        local camera = workspace.CurrentCamera
        local moveDirection = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDirection = moveDirection + camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDirection = moveDirection - camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDirection = moveDirection - camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDirection = moveDirection + camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection = moveDirection + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDirection = moveDirection - Vector3.new(0, 1, 0) end
        
        if moveDirection.Magnitude > 0 then
            moveDirection = moveDirection.Unit
        end
        
        bodyVelocity.Velocity = moveDirection * flySpeed
        bodyGyro.CFrame = camera.CFrame
    end)
end

local function stopFly()
    if not flyEnabled then return end
    flyEnabled = false
    
    if connection then
        connection:Disconnect()
        connection = nil
    end
    
    if bodyVelocity then bodyVelocity:Destroy() end
    if bodyGyro then bodyGyro:Destroy() end
    
    humanoid.PlatformStand = false
    
    print("❌ FLY ОТКЛЮЧЁН")
end

local function changeSpeed(delta)
    flySpeed = math.clamp(flySpeed + delta, Config.MinSpeed, Config.MaxSpeed)
    print("⚡ Скорость полёта: " .. flySpeed)
end

-- ================= КЛАВИШИ =================
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.J then
        if flyEnabled then
            stopFly()
        else
            startFly()
        end
    end
    
    if input.KeyCode == Enum.KeyCode.Equals or input.KeyCode == Enum.KeyCode.Plus then
        changeSpeed(10)
    end
    if input.KeyCode == Enum.KeyCode.Minus then
        changeSpeed(-10)
    end
end)

-- Автообновление при респавне
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    root = newChar:WaitForChild("HumanoidRootPart")
    humanoid = newChar:WaitForChild("Humanoid")
    
    if flyEnabled then
        task.wait(0.5)
        stopFly()
        startFly()
    end
end)

print("🔧 Fly Script загружен!")
print("J — Вкл/Выкл полёт")
print("+ / - — Изменить скорость")