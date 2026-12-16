
--[[
    KAII HUB V1
    BLACK HOLE EDITION
    Roblox Studio
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "KaiiBlackHole"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(153, 93, 230)
local dark = Color3.fromRGB(12, 11, 18)
local panel = Color3.fromRGB(26, 23, 34)

local window = Instance.new("Frame")
window.Size = UDim2.fromOffset(550, 400)
window.Position = UDim2.new(.5,-275,.5,-200)
window.BackgroundColor3 = dark
window.BorderSizePixel = 0
window.Parent = gui

Instance.new("UICorner",window).CornerRadius =
    UDim.new(0,14)

local outline = Instance.new("UIStroke",window)
outline.Color = purple
outline.Transparency = .4

-- HEADER

local header = Instance.new("TextButton")
header.Size = UDim2.new(1,-100,0,48)
header.BackgroundTransparency = 1
header.Text = "◉  KAII HUB  |  BLACK HOLE"
header.TextColor3 = Color3.new(1,1,1)
header.TextSize = 18
header.Font = Enum.Font.GothamBold
header.Parent = window

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,32)
close.Position = UDim2.new(1,-42,0,8)
close.Text = "×"
close.TextSize = 23
close.TextColor3 = purple
close.BackgroundColor3 = panel
close.Parent = window
Instance.new("UICorner",close)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35,32)
minimize.Position = UDim2.new(1,-83,0,8)
minimize.Text = "−"
minimize.TextColor3 = purple
minimize.BackgroundColor3 = panel
minimize.Parent = window
Instance.new("UICorner",minimize)

-- SIDEBAR

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10,55)
sidebar.Size = UDim2.new(0,125,1,-65)
sidebar.BackgroundColor3 = panel
sidebar.Parent = window
Instance.new("UICorner",sidebar)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0,7)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0,10)
sidePadding.Parent = sidebar

-- CONTENT

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(145,55)
content.Size = UDim2.new(1,-155,1,-65)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = purple
content.Parent = window
Instance.new("UICorner",content)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,8)
layout.Parent = content

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0,10)
padding.PaddingLeft = UDim.new(0,10)
padding.PaddingRight = UDim.new(0,10)
padding.Parent = content

local tabs = {
    Main = {
        "Speed",
        "Infinite Jump",
        "Fly",
        "Noclip"
    },

    Setting = {
        "No Fog",
        "No Effect",
        "Anti AFK",
        "Rejoin",
        "Show Ping and FPS",
        "Anti Lag"
    },

    Esp = {
        "Box ESP",
        "Name ESP",
        "Distance ESP",
        "Tracer ESP"
    },

    Player = {
        "Invisible",
        "Fullbright",
        "Unlock Camera",
        "Shift Lock"
    },

    Fight = {
        "Hitbox",
        "Hitbox Size",
        "Aim Bot",
        "Select Player to Aim",
        "Skip Teammates"
    }
}

local states = {}
local activeConnections = {}
local currentTab = "Main"

local function clearContent()
    for _,v in ipairs(content:GetChildren()) do
        if v:IsA("GuiObject")
        and v ~= layout then
            v:Destroy()
        end
    end
end

local function makeToggle(name)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1,-5,0,43)
    row.BackgroundColor3 = dark
    row.Parent = content
    Instance.new("UICorner",row)

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(12,0)
    label.Size = UDim2.new(1,-100,1,0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1,1,1)
    label.TextSize = 13
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(55,26)
    button.Position = UDim2.new(1,-65,.5,-13)
    button.BackgroundColor3 =
        states[name] and purple or Color3.fromRGB(65,60,75)
    button.Text = states[name] and "ON" or "OFF"
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 11
    button.Parent = row
    Instance.new("UICorner",button).CornerRadius =
        UDim.new(1,0)

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        button.Text = states[name] and "ON" or "OFF"
        button.BackgroundColor3 =
            states[name] and purple
            or Color3.fromRGB(65,60,75)

        -- Built-in visual setting example
        if name == "No Fog" then
            Lighting.FogEnd = states[name] and 100000 or 1000
        elseif name == "Fullbright" then
            Lighting.Brightness =
                states[name] and 3 or 1
        end
    end)
end

local function makeSlider(name,min,max,default)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1,-5,0,65)
    row.BackgroundColor3 = dark
    row.Parent = content
    Instance.new("UICorner",row)

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(12,3)
    label.Size = UDim2.new(1,-24,0,25)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1,1,1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = name .. ": " .. default
    label.Parent = row

    local slider = Instance.new("TextButton")
    slider.Position = UDim2.fromOffset(12,36)
    slider.Size = UDim2.new(1,-24,0,17)
    slider.BackgroundColor3 = purple
    slider.Text = ""
    slider.Parent = row
    Instance.new("UICorner",slider)

    local value = default

    slider.MouseButton1Click:Connect(function()
        value = value + 1
        if value > max then value = min end
        label.Text = name .. ": " .. value
    end)
end

local function showTab(tab)
    currentTab = tab
    clearContent()

    for _,name in ipairs(tabs[tab]) do
        if tab == "Main" and name == "Speed" then
            makeSlider(name,16,100,16)
        elseif tab == "Fight" and name == "Hitbox Size" then
            makeSlider(name,1,20,5)
        else
            makeToggle(name)
        end
    end

    content.CanvasSize =
        UDim2.fromOffset(0,#tabs[tab]*55+20)
end

-- TAB ORDER

local tabOrder = {
    "Main",
    "Setting",
    "Esp",
    "Player",
    "Fight"
}

for _,tab in ipairs(tabOrder) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-12,0,43)
    button.BackgroundColor3 = dark
    button.Text = tab
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = sidebar
    Instance.new("UICorner",button)

    button.MouseButton1Click:Connect(function()
        showTab(tab)
    end)
end

-- DRAG SUPPORT: MOUSE + TOUCH

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = window.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and
    (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then

        local delta = input.Position - dragStart

        window.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MINIMIZE

minimize.MouseButton1Click:Connect(function()
    sidebar.Visible = not sidebar.Visible
    content.Visible = not content.Visible
    window.Size = sidebar.Visible
        and UDim2.fromOffset(550,400)
        or UDim2.fromOffset(550,48)
end)

close.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

-- REOPEN BUTTON

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(65,40)
reopen.Position = UDim2.new(0,15,.5,0)
reopen.Text = "KAII"
reopen.TextColor3 = Color3.new(1,1,1)
reopen.BackgroundColor3 = purple
reopen.Parent = gui
Instance.new("UICorner",reopen)

reopen.MouseButton1Click:Connect(function()
    gui.Enabled = true
    window.Visible = true
    sidebar.Visible = true
    content.Visible = true
    window.Size = UDim2.fromOffset(550,400)
end)

showTab("Main")

print("KAII HUB BLACK HOLE LOADED")
