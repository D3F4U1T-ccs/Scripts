-- NoClip Toggle with G key (English G / Russian П)
-- Stable version: no UI, toggles cleanly, minimal lag

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local noclipEnabled = false
local connection = nil

-- Store original CanCollide states to restore properly when disabling
local originalStates = {}

local function setNoclip(enabled)
    noclipEnabled = enabled
    
    local character = player.Character
    if not character then return end
    
    if enabled then
        print("✅ NoClip ВКЛЮЧЁН")
        
        -- Backup original states and disable collision
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if originalStates[part] == nil then
                    originalStates[part] = part.CanCollide
                end
                part.CanCollide = false
            end
        end
    else
        print("❌ NoClip ОТКЛЮЧЁН")
        
        -- Restore original collision states
        for part, state in pairs(originalStates) do
            if part and part.Parent then
                part.CanCollide = state
            end
        end
        originalStates = {}
    end
end

-- Main noclip loop (runs only when enabled)
connection = RunService.Stepped:Connect(function()
    if not noclipEnabled then return end
    
    local character = player.Character
    if not character then return end
    
    for _, part in pairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            part.CanCollide = false
        end
    end
end)

-- Keybind (G / П)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.G then
        setNoclip(not noclipEnabled)
    end
end)

-- Auto-cleanup on character death/respawn
player.CharacterAdded:Connect(function()
    wait(0.5) -- small delay to let character load
    if noclipEnabled then
        originalStates = {} -- reset backup
        -- re-apply noclip
        local character = player.Character
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    originalStates[part] = part.CanCollide
                    part.CanCollide = false
                end
            end
        end
    end
end)

print("🔧 NoClip загружен! Нажми G (П) для включения/выключения")