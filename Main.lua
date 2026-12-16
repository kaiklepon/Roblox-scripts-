
-- KAI HUB V2
-- BY KAI
-- Untuk proyek Roblox milik sendiri

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = Workspace.CurrentCamera

local espEnabled = false
local aimEnabled = false
local highlights = {}

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(240, 200)
main.Position = UDim2.new(0.5, -120, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 40)
title.BackgroundTransparency = 1
title.Text = "KAI HUB V2"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 20
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -38, 0, 5)
close.Text = "X"
close.Parent = main

local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(55, 60, 80)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Text = name .. " : OFF"
    button.Parent = main
    Instance.new("UICorner", button)
    return button
end

local espButton = createButton("ESP NPC", 50)
local aimButton = createButton("AIM NPC", 95)

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 25)
credit.Position = UDim2.fromOffset(0, 165)
credit.BackgroundTransparency = 1
credit.Text = "BY KAI"
credit.TextColor3 = Color3.fromRGB(180, 180, 190)
credit.Parent = main

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(90, 38)
openButton.Position = UDim2.fromOffset(10, 100)
openButton.Text = "OPEN KAI"
openButton.Visible = false
openButton.Parent = gui

close.MouseButton1Click:Connect(function()
    main.Visible = false
    openButton.Visible = true
end)

openButton.MouseButton1Click:Connect(function()
    main.Visible = true
    openButton.Visible = false
end)

local function isNPC(model)
    return model:IsA("Model")
        and model:FindFirstChildOfClass("Humanoid")
        and model ~= player.Character
end

local function updateESP()
    for _, object in ipairs(Workspace:GetDescendants()) do
        if object:IsA("Model") and isNPC(object) then
            if not highlights[object] then
                local h = Instance.new("Highlight")
                h.Adornee = object
                h.FillColor = Color3.fromRGB(255, 60, 60)
                h.OutlineColor = Color3.new(1, 1, 1)
                h.Parent = object
                highlights[object] = h
            end
        end
    end

    for model, h in pairs(highlights) do
        if not model.Parent then
            h:Destroy()
            highlights[model] = nil
        end
    end
end

local function clearESP()
    for model, h in pairs(highlights) do
        h:Destroy()
        highlights[model] = nil
    end
end

espButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espButton.Text = "ESP NPC : " ..
        (espEnabled and "ON" or "OFF")

    if espEnabled then
        updateESP()
    else
        clearESP()
    end
end)

aimButton.MouseButton1Click:Connect(function()
    aimEnabled = not aimEnabled
    aimButton.Text = "AIM NPC : " ..
        (aimEnabled and "ON" or "OFF")
end)

RunService.Heartbeat:Connect(function()
    if espEnabled then
        updateESP()
    end
end)

-- Aim NPC: tombol status untuk tahap pengujian.
-- Sistem pengarahan kamera perlu disesuaikan
-- dengan NPC dan mekanik game milik sendiri.
