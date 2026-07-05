-- ServerHop1
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local PlaceId = game.PlaceId
local guiOpen = false

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XenoServerHop"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.45, 0, 0.75, 0)
MainFrame.Position = UDim2.new(0.275, 0, 0.125, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

-- Закругления и тень
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 60)
Title.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Title.Text = "🛰️ SERVER HOP • " .. game:GetService("MarketplaceService"):GetProductInfo(PlaceId).Name
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local UICornerTitle = Instance.new("UICorner")
UICornerTitle.CornerRadius = UDim.new(0, 12)
UICornerTitle.Parent = Title

local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1, -20, 1, -140)
Scrolling.Position = UDim2.new(0, 10, 0, 70)
Scrolling.BackgroundTransparency = 1
Scrolling.ScrollBarThickness = 6
Scrolling.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 255)
Scrolling.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = Scrolling

-- Кнопки
local BottomFrame = Instance.new("Frame")
BottomFrame.Size = UDim2.new(1, -20, 0, 50)
BottomFrame.Position = UDim2.new(0, 10, 1, -60)
BottomFrame.BackgroundTransparency = 1
BottomFrame.Parent = MainFrame

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Size = UDim2.new(0.48, 0, 1, 0)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 100)
RefreshBtn.Text = "🔄 Обновить список"
RefreshBtn.TextColor3 = Color3.new(1,1,1)
RefreshBtn.TextScaled = true
RefreshBtn.Font = Enum.Font.GothamSemibold
RefreshBtn.Parent = BottomFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0.48, 0, 1, 0)
CloseBtn.Position = UDim2.new(0.52, 0, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "✕ Закрыть"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamSemibold
CloseBtn.Parent = BottomFrame

-- Функция получения серверов
local function GetServers()
    local servers = {}
    local cursor = ""
    
    repeat
        local success, response = pcall(function()
            local url = "https://games.roblox.com/v1/games/" .. PlaceId .. "/servers/Public?sortOrder=Asc&limit=100" .. (cursor ~= "" and "&cursor=" .. cursor or "")
            return HttpService:JSONDecode(game:HttpGet(url))
        end)
        
        if success and response and response.data then
            for _, s in ipairs(response.data) do
                if s.playing < s.maxPlayers then
                    table.insert(servers, s)
                end
            end
            cursor = response.nextPageCursor
        else
            cursor = nil
        end
    until not cursor or #servers >= 80
    
    -- Сортируем по пингу (лучше всего)
    table.sort(servers, function(a, b)
        return (a.ping or 9999) < (b.ping or 9999)
    end)
    
    return servers
end

-- Создание красивой строки сервера
local function CreateServerEntry(server)
    local Entry = Instance.new("Frame")
    Entry.Size = UDim2.new(1, -10, 0, 72)
    Entry.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    Entry.Parent = Scrolling
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Entry
    
    -- Информация
    local Info = Instance.new("TextLabel")
    Info.Size = UDim2.new(0.72, 0, 1, 0)
    Info.BackgroundTransparency = 1
    Info.Text = ""
    Info.TextXAlignment = Enum.TextXAlignment.Left
    Info.TextColor3 = Color3.new(1,1,1)
    Info.TextScaled = true
    Info.Font = Enum.Font.Gotham
    Info.Parent = Entry
    
    local pingColor = server.ping and server.ping < 100 and Color3.fromRGB(0, 255, 100) or 
                     (server.ping and server.ping < 200 and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(255, 80, 80))
    
    Info.Text = string.format(
        "👥 %d/%d  •  📍 Ping: %dms  •  ⚡ FPS: %d\n🆔 %s...",
        server.playing, server.maxPlayers, 
        server.ping or 0, 
        server.fps or 0,
        server.id and server.id:sub(1,12) or "Unknown"
    )
    
    -- Кнопка Join
    local JoinBtn = Instance.new("TextButton")
    JoinBtn.Size = UDim2.new(0.25, 0, 0.75, 0)
    JoinBtn.Position = UDim2.new(0.72, 0, 0.125, 0)
    JoinBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    JoinBtn.Text = "Присоединиться"
    JoinBtn.TextColor3 = Color3.new(1,1,1)
    JoinBtn.TextScaled = true
    JoinBtn.Font = Enum.Font.GothamBold
    JoinBtn.Parent = Entry
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = JoinBtn
    
    JoinBtn.MouseButton1Click:Connect(function()
        if server.id then
            TeleportService:TeleportToPlaceInstance(PlaceId, server.id, LocalPlayer)
        end
    end)
    
    -- Hover эффект
    JoinBtn.MouseEnter:Connect(function()
        TweenService:Create(JoinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 160, 255)}):Play()
    end)
    JoinBtn.MouseLeave:Connect(function()
        TweenService:Create(JoinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 120, 255)}):Play()
    end)
end

local function RefreshList()
    for _, child in ipairs(Scrolling:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    
    local servers = GetServers()
    
    if #servers == 0 then
        local empty = Instance.new("TextLabel")
        empty.Size = UDim2.new(1,0,0,100)
        empty.BackgroundTransparency = 1
        empty.Text = "Серверы не найдены.\nПопробуй обновить позже."
        empty.TextColor3 = Color3.fromRGB(255, 100, 100)
        empty.TextScaled = true
        empty.Parent = Scrolling
        return
    end
    
    for _, server in ipairs(servers) do
        CreateServerEntry(server)
    end
    
    Scrolling.CanvasSize = UDim2.new(0,0,0, UIListLayout.AbsoluteContentSize.Y + 30)
end

-- Кнопки
RefreshBtn.MouseButton1Click:Connect(RefreshList)
CloseBtn.MouseButton1Click:Connect(function()
    guiOpen = false
    MainFrame.Visible = false
end)

-- Открытие по H
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.H then
        guiOpen = not guiOpen
        MainFrame.Visible = guiOpen
        if guiOpen then RefreshList() end
    end
end)

print("✅ Улучшенный Server Hop загружен! Нажми H")