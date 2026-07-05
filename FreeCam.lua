-- Free Cam (исправленная версия)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local camera = Workspace.CurrentCamera

local freecamEnabled = false
local connection = nil

local baseSpeed = 70
local sensitivity = 0.25
local rollSpeed = 80  -- градусов в секунду

local originalCFrame = nil
local originalCameraSubject = nil
local originalMouseBehavior = nil

local function getCharacter()
    local char = player.Character
    if not char then return nil end
    return char, char:FindFirstChild("HumanoidRootPart"), char:FindFirstChild("Humanoid")
end

local function toggleFreeCam()
    freecamEnabled = not freecamEnabled
    
    if freecamEnabled then
        -- Сохраняем оригинальное состояние
        originalCFrame = camera.CFrame
        originalCameraSubject = camera.CameraSubject
        originalMouseBehavior = UserInputService.MouseBehavior
        
        -- Блокируем персонажа
        local char, root, hum = getCharacter()
        if root then root.Anchored = true end
        if hum then 
            hum.PlatformStand = true 
            hum.AutoRotate = false
        end
        
        camera.CameraSubject = nil
        camera.CameraType = Enum.CameraType.Scriptable
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        
        connection = RunService.RenderStepped:Connect(function(dt)
            if not freecamEnabled then return end
            
            -- === Поворот камеры мышью ===
            local delta = UserInputService:GetMouseDelta()
            if delta.Magnitude > 0.1 then
                local rx = math.rad(-delta.Y * sensitivity)
                local ry = math.rad(-delta.X * sensitivity)
                
                camera.CFrame = camera.CFrame
                    * CFrame.Angles(rx, 0, 0)
                    * CFrame.Angles(0, ry, 0)
            end
            
            -- === Крен (Q / E) ===
            local rollInput = 0
            if UserInputService:IsKeyDown(Enum.KeyCode.E) then rollInput -= 1 end
            if UserInputService:IsKeyDown(Enum.KeyCode.Q) then rollInput += 1 end
            
            if rollInput ~= 0 then
                local roll = math.rad(rollInput * rollSpeed * dt)
                camera.CFrame = camera.CFrame * CFrame.Angles(0, 0, roll)
            end
            
            -- === Скорость ===
            local currentSpeed = baseSpeed
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                currentSpeed = baseSpeed * 3
            elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
                currentSpeed = baseSpeed * 0.15
            end
            
            -- === Движение ===
            local move = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += camera.CFrame.UpVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= camera.CFrame.UpVector end
            
            if move.Magnitude > 0.1 then
                camera.CFrame += (move.Unit * currentSpeed * dt)
            end
        end)
        
    else
        -- === Выключение ===
        if connection then
            connection:Disconnect()
            connection = nil
        end
        
        local char, root, hum = getCharacter()
        if root then root.Anchored = false end
        if hum then 
            hum.PlatformStand = false 
            hum.AutoRotate = true
        end
        
        camera.CameraType = Enum.CameraType.Custom
        if originalCameraSubject then
            camera.CameraSubject = originalCameraSubject
        end
        if originalCFrame then
            camera.CFrame = originalCFrame
        end
        if originalMouseBehavior then
            UserInputService.MouseBehavior = originalMouseBehavior
        end
    end
end

-- Обработка клавиш
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.K then
        toggleFreeCam()
        
    elseif input.KeyCode == Enum.KeyCode.T and freecamEnabled then
        local char, root = getCharacter()
        if root then
            root.CFrame = camera.CFrame
            -- Небольшая задержка перед выключением (чтобы камера не дёргалась)
            task.wait(0.05)
            toggleFreeCam()
        end
    end
end)

print("FreeCam загружен успешно!")
print("K — включить/выключить | T — телепорт + выкл | Shift — ускорение | Alt — замедление | Q/E — крен")