
-- KAI HUB V2
-- GUI + ESP NPC
-- Untuk Roblox Studio LocalScript

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local espEnabled = false
local highlights = {}

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Tombol bulat
local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(55, 55)
openButton.Position = UDim2.new(0, 20, 0.5, 0)
openButton.Text = "KAI"
openButton.TextColor3 = Color3.new(1,1,1)
openButton.BackgroundColor3 = Color3.fromRGB(110, 50, 190)
openButton.Parent = gui

Instance.new("UICorner", openButton).CornerRadius =
    UDim.new(1, 0)

-- Menu utama
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(230, 170)
frame.Position = UDim2.new(0.5, -115, 0.5, -85)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Visible = false
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "KAI HUB V2"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextSize = 20
title.Parent = frame

local espButton = Instance.new("TextButton")
espButton.Size = UDim2.new(0.85, 0, 0, 40)
espButton.Position = UDim2.new(0.075, 0, 0, 55)
espButton.Text = "ESP NPC : OFF"
espButton.BackgroundColor3 = Color3.fromRGB(80, 40, 40)
espButton.TextColor3 = Color3.new(1,1,1)
espButton.Parent = frame

Instance.new("UICorner", espButton)

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0.85, 0, 0, 35)
closeButton.Position = UDim2.new(0.075, 0, 0, 110)
closeButton.Text = "CLOSE MENU"
closeButton.Parent = frame

Instance.new("UICorner", closeButton)

local function updateESP()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model")
            and obj:FindFirstChildOfClass("Humanoid")
            and not Players:GetPlayerFromCharacter(obj) then

            local highlight = highlights[obj]

            if espEnabled then
                if not highlight then
                    highlight = Instance.new("Highlight")
                    highlight.FillColor = Color3.fromRGB(150, 60, 255)
                    highlight.OutlineColor = Color3.new(1,1,1)
                    highlight.Parent = obj
                    highlights[obj] = highlight
                end
            elseif highlight then
                highlight:Destroy()
                highlights[obj] = nil
            end
        end
    end
end

espButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espButton.Text = "ESP NPC : " ..
        (espEnabled and "ON" or "OFF")
    espButton.BackgroundColor3 = espEnabled
        and Color3.fromRGB(40, 120, 70)
        or Color3.fromRGB(80, 40, 40)
    updateESP()
end)

openButton.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)

closeButton.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

workspace.DescendantAdded:Connect(function(obj)
    if espEnabled then
        task.defer(updateESP)
    end
end)
