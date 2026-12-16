
-- KAI HUB GUI
local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "MainMenu"
frame.Size = UDim2.fromOffset(230, 190)
frame.Position = UDim2.new(0.5, -115, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 35, 65)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "KAI HUB"
title.TextColor3 = Color3.fromRGB(255, 45, 70)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -35, 0, 5)
close.BackgroundColor3 = Color3.fromRGB(180, 25, 45)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

Instance.new("UICorner", close).CornerRadius =
    UDim.new(1, 0)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(55, 55)
open.Position = UDim2.new(0, 20, 0.5, 0)
open.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
open.Text = "K"
open.TextColor3 = Color3.fromRGB(255, 40, 65)
open.TextSize = 28
open.Font = Enum.Font.GothamBold
open.Visible = false
open.Active = true
open.Draggable = true
open.Parent = gui

Instance.new("UICorner", open).CornerRadius =
    UDim.new(1, 0)

local openStroke = Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(255, 35, 65)
openStroke.Thickness = 2
openStroke.Parent = open

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    frame.Visible = true
    open.Visible = false
end)

-- Tombol UI
local function createButton(name, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 45)
    btn.Position = UDim2.fromOffset(10, y)
    btn.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamBold
    btn.Text = name
    btn.Parent = frame

    Instance.new("UICorner", btn).CornerRadius =
        UDim.new(0, 10)

    return btn
end

local espButton = createButton("ESP PLAYER: OFF", 50)
local aimButton = createButton("AIM NPC: OFF", 110)
