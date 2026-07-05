-- [CS] Adidas Animation Pack (Auto + Respawn)
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local PACK = {
    WalkAnim   = 122150855457006,
    RunAnim    = 82598234841035,
    JumpAnim   = 75290611992385,
    FallAnim   = 98600215928904,
    SwimIdle   = 109346520324160,
    Swim       = 133308483266208,
    Animation1 = 122257458498464,
    Animation2 = 102357151005774,
    ClimbAnim  = 88763136693023,
}

local function applyAdidas(char)
    if not char then return end
    
    local animate = char:WaitForChild("Animate", 5)
    if not animate then return end
    
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
            pcall(function() track:Stop(0) end)
        end
    end

    -- Применяем анимации
    animate.walk.WalkAnim.AnimationId     = "rbxassetid://" .. PACK.WalkAnim
    animate.run.RunAnim.AnimationId       = "rbxassetid://" .. PACK.RunAnim
    animate.jump.JumpAnim.AnimationId     = "rbxassetid://" .. PACK.JumpAnim
    animate.fall.FallAnim.AnimationId     = "rbxassetid://" .. PACK.FallAnim
    animate.climb.ClimbAnim.AnimationId   = "rbxassetid://" .. PACK.ClimbAnim
    animate.swim.Swim.AnimationId         = "rbxassetid://" .. PACK.Swim
    animate.swimidle.SwimIdle.AnimationId = "rbxassetid://" .. PACK.SwimIdle
    animate.idle.Animation1.AnimationId   = "rbxassetid://" .. PACK.Animation1
    animate.idle.Animation2.AnimationId   = "rbxassetid://" .. PACK.Animation2

    -- Перезагружаем Animate
    animate.Disabled = true
    task.wait(0.1)
    animate.Disabled = false
end

-- Применяем при первой загрузке
if player.Character then
    applyAdidas(player.Character)
end

-- Применяем при респавне (после смерти)
player.CharacterAdded:Connect(function(char)
    task.wait(0.5) -- небольшая задержка, чтобы персонаж нормально загрузился
    applyAdidas(char)
end)

print("✅ Adidas Community Pack успешно загружен и будет работать после смерти")