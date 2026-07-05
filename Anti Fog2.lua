--AntiFog2
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local fullBrightEnabled = true

local function applyFullBright()
    -- Основной FullBright
    Lighting.FogEnd = 100000
    Lighting.FogStart = 100000
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.GlobalShadows = false
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    Lighting.ShadowSoftness = 0
    Lighting.EnvironmentDiffuseScale = 1
    Lighting.EnvironmentSpecularScale = 1
    
    -- Сброс Sky на дефолтный
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if sky then
        sky:Destroy()  -- Удаляем текущий кастомный Sky
    end
    
    -- Создаём стандартный Roblox Sky (дефолтный)
    local defaultSky = Instance.new("Sky")
    defaultSky.SkyboxBk = "rbxassetid://600830446"
    defaultSky.SkyboxDn = "rbxassetid://600831635"
    defaultSky.SkyboxFt = "rbxassetid://600832720"
    defaultSky.SkyboxLf = "rbxassetid://600833862"
    defaultSky.SkyboxRt = "rbxassetid://600835177"
    defaultSky.SkyboxUp = "rbxassetid://600836177"
    defaultSky.StarCount = 3000
    defaultSky.Parent = Lighting
end

-- Основной цикл
RunService.RenderStepped:Connect(function()
    if fullBrightEnabled then
        applyFullBright()
    end
end)

-- Дополнительная защита
Lighting.Changed:Connect(function(property)
    if fullBrightEnabled then
        applyFullBright()
    end
end)

-- Применяем сразу
applyFullBright()

print("✅ FullBright + Default Sky загружен")