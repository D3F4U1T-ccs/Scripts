--AntiFog1
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local fullBrightEnabled = true

local function applyFullBright()
    Lighting.FogEnd = 100000
    Lighting.FogStart = 100000
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.GlobalShadows = false
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    Lighting.ShadowSoftness = 0
end

RunService.RenderStepped:Connect(function()
    if fullBrightEnabled then
        applyFullBright()
    end
end)


Lighting.Changed:Connect(function()
    if fullBrightEnabled then
        applyFullBright()
    end
end)

print("Anti-Fog + Full Bright Works")