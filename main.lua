local userId = "165036bb-f914-46e6-af79-5242b4c06454"
local secretKey = "JBSPmSayoIbazSIgCPpmxULzHhJioX0MTH05j7qOH8rHLMUTVFhh"

local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Player = game.Players.LocalPlayer
local Lighting = game:GetService("Lighting")

-- Налаштування
_G.AntiAFK = true
local startTime = os.time()

-- UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BSS_Elite_V4"
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Main.Position = UDim2.new(0.5, -150, 0.3, 0)
Main.Size = UDim2.new(0, 300, 0, 400)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- ВЕРХНЯ ПАНЕЛЬ
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 35)
Top.BackgroundTransparency = 1
Top.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.Text = "BSS TOOLS | ELITE V4"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.BackgroundTransparency = 1
Title.Parent = Top

local Close = Instance.new("TextButton")
Close.Text = "X"
Close.Size = UDim2.new(0, 24, 0, 24)
Close.Position = UDim2.new(1, -30, 0, 6)
Close.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Parent = Top
Instance.new("UICorner", Close)

-- СТАТУС ТА ТАЙМЕР
local StatusBox = Instance.new("Frame")
StatusBox.Size = UDim2.new(1, -24, 0, 35)
StatusBox.Position = UDim2.new(0, 12, 0, 40)
StatusBox.BackgroundColor3 = Color3.fromRGB(0, 220, 120)
StatusBox.Parent = Main
Instance.new("UICorner", StatusBox)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0.5, 0)
StatusLabel.Text = "STATUS: ACTIVE"
StatusLabel.TextColor3 = Color3.new(0,0,0)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 10
StatusLabel.BackgroundTransparency = 1
StatusLabel.Parent = StatusBox

local TimerLabel = Instance.new("TextLabel")
TimerLabel.Size = UDim2.new(1, 0, 0.5, 0)
TimerLabel.Position = UDim2.new(0, 0, 0.5, 0)
TimerLabel.Text = "TIME ON SERVER: 00:00:00"
TimerLabel.TextColor3 = Color3.fromRGB(30, 30, 30)
TimerLabel.Font = Enum.Font.GothamBold
TimerLabel.TextSize = 9
TimerLabel.BackgroundTransparency = 1
TimerLabel.Parent = StatusBox

-- ВКЛАДКИ
local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1, -24, 0, 30)
Tabs.Position = UDim2.new(0, 12, 0, 82)
Tabs.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Tabs.Parent = Main
Instance.new("UICorner", Tabs)

local ServersBtn = Instance.new("TextButton")
ServersBtn.Size = UDim2.new(0.5, 0, 1, 0)
ServersBtn.BackgroundColor3 = Color3.fromRGB(0, 220, 120)
ServersBtn.Text = "Servers"
ServersBtn.TextColor3 = Color3.new(0,0,0)
ServersBtn.Font = Enum.Font.GothamBold
ServersBtn.Parent = Tabs
Instance.new("UICorner", ServersBtn)

local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Position = UDim2.new(0.5, 0, 0, 0)
SettingsBtn.Size = UDim2.new(0.5, 0, 1, 0)
SettingsBtn.BackgroundTransparency = 1
SettingsBtn.Text = "Settings"
SettingsBtn.TextColor3 = Color3.new(1,1,1)
SettingsBtn.Font = Enum.Font.GothamBold
SettingsBtn.Parent = Tabs

-- СТОРІНКИ
local ServersPage = Instance.new("ScrollingFrame")
ServersPage.Size = UDim2.new(1, -24, 1, -125)
ServersPage.Position = UDim2.new(0, 12, 0, 120)
ServersPage.BackgroundTransparency = 1
ServersPage.ScrollBarThickness = 0
ServersPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
ServersPage.Parent = Main

local SettingsPage = Instance.new("Frame")
SettingsPage.Size = UDim2.new(1, -24, 1, -125)
SettingsPage.Position = UDim2.new(0, 12, 0, 120)
SettingsPage.BackgroundTransparency = 1
SettingsPage.Visible = false
SettingsPage.Parent = Main

local UIListSet = Instance.new("UIListLayout")
UIListSet.Parent = SettingsPage
UIListSet.Padding = UDim.new(0, 6)

-- ФУНКЦІЇ SETTINGS
local function createBtn(text, color, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 32)
    b.BackgroundColor3 = color
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = SettingsPage
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() callback(b) end)
end

-- FPS Booster (Очищення лагів)
createBtn("FPS Booster (Low Graphics)", Color3.fromRGB(100, 60, 180), function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Texture") or v:IsA("Decal") then v.Texture = ""
        elseif v:IsA("MeshPart") then v.MeshId = ""
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
    end
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    settings().Rendering.QualityLevel = 1
    print("Lags cleared!")
end)

createBtn("Server Hop", Color3.fromRGB(40, 80, 200), function()
    local x = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100"))
    for _, v in pairs(x.data) do
        if v.playing < v.maxPlayers and v.id ~= game.JobId then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, v.id, Player)
            break
        end
    end
end)

createBtn("Anti-AFK: ON", Color3.fromRGB(0, 150, 80), function(self)
    _G.AntiAFK = not _G.AntiAFK
    self.Text = "Anti-AFK: " .. (_G.AntiAFK and "ON" or "OFF")
    self.BackgroundColor3 = _G.AntiAFK and Color3.fromRGB(0, 150, 80) or Color3.fromRGB(150, 50, 50)
end)

-- ОНОВЛЕННЯ ТАЙМЕРА
task.spawn(function()
    while task.wait(1) do
        local diff = os.time() - startTime
        local hours = math.floor(diff / 3600)
        local mins = math.floor((diff % 3600) / 60)
        local secs = diff % 60
        TimerLabel.Text = string.format("TIME ON SERVER: %02d:%02d:%02d", hours, mins, secs)
    end
end)

-- Логіка перемикання вкладок
SettingsBtn.MouseButton1Click:Connect(function()
    ServersPage.Visible = false SettingsPage.Visible = true
    SettingsBtn.BackgroundTransparency = 0 SettingsBtn.BackgroundColor3 = Color3.fromRGB(0, 220, 120) SettingsBtn.TextColor3 = Color3.new(0,0,0)
    ServersBtn.BackgroundTransparency = 1 ServersBtn.TextColor3 = Color3.new(1,1,1)
end)

ServersBtn.MouseButton1Click:Connect(function()
    ServersPage.Visible = true SettingsPage.Visible = false
    ServersBtn.BackgroundTransparency = 0 ServersBtn.BackgroundColor3 = Color3.fromRGB(0, 220, 120) ServersBtn.TextColor3 = Color3.new(0,0,0)
    SettingsBtn.BackgroundTransparency = 1 SettingsBtn.TextColor3 = Color3.new(1,1,1)
end)

Close.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
