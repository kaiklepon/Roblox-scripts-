
-- KAI HUB V2
-- BY KAI
-- GUI untuk proyek Roblox sendiri

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(230, 190)
main.Position = UDim2.new(0.5, -115, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 35)
title.BackgroundTransparency = 1
title.Text = "KAI HUB V2"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 19
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -38, 0, 2)
close.Text = "-"
close.Parent = main

local function makeButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 35)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(50, 55, 75)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name .. " : OFF"
    button.Parent = main
    Instance.new("UICorner", button)
    return button
end

local esp = makeButton("ESP NPC", 50)
local aim = makeButton("AIM NPC", 95)

local function toggle(button, name)
    local enabled = false
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name .. " : " .. (enabled and "ON" or "OFF")
    end)
end

toggle(esp, "ESP NPC")
toggle(aim, "AIM NPC")

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 25)
credit.Position = UDim2.fromOffset(0, 155)
credit.BackgroundTransparency = 1
credit.Text = "BY KAI"
credit.TextColor3 = Color3.fromRGB(180, 180, 190)
credit.Parent = main

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(80, 35)
open.Position = UDim2.fromOffset(10, 100)
open.Text = "OPEN KAI"
open.Visible = false
open.Parent = gui

close.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)
