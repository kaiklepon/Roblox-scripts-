
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(230, 170)
frame.Position = UDim2.new(0.5, -115, 0.5, -85)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 15)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(255, 35, 65)
outline.Thickness = 2
outline.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 40)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "KAI HUB"
title.TextColor3 = Color3.fromRGB(255, 40, 65)
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -35, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(180, 25, 45)
close.Parent = frame

Instance.new("UICorner", close).CornerRadius =
    UDim.new(1, 0)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(55, 55)
open.Position = UDim2.new(0, 20, 0.5, 0)
open.Text = "K"
open.TextSize = 28
open.Font = Enum.Font.GothamBold
open.TextColor3 = Color3.fromRGB(255, 40, 65)
open.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
open.Visible = false
open.Active = true
open.Draggable = true
open.Parent = gui

Instance.new("UICorner", open).CornerRadius =
    UDim.new(1, 0)

local openOutline = Instance.new("UIStroke")
openOutline.Color = Color3.fromRGB(255, 35, 65)
openOutline.Thickness = 2
openOutline.Parent = open

local function makeButton(text, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 45)
    button.Position = UDim2.fromOffset(10, y)
    button.Text = text
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.BackgroundColor3 = Color3.fromRGB(55, 30, 40)
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 9)

    return button
end

local button1 = makeButton("BUTTON 1: OFF", 50)
local button2 = makeButton("BUTTON 2: OFF", 105)

local state1 = false
local state2 = false

button1.MouseButton1Click:Connect(function()
    state1 = not state1
    button1.Text = "BUTTON 1: " ..
        (state1 and "ON" or "OFF")
end)

button2.MouseButton1Click:Connect(function()
    state2 = not state2
    button2.Text = "BUTTON 2: " ..
        (state2 and "ON" or "OFF")
end)

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    frame.Visible = true
    open.Visible = false
end)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local ESPEnabled = false
local AimEnabled = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MainHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(190, 145)
frame.Position = UDim2.new(0.5, -95, 0.5, -72)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local function createButton(name, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 45)
    btn.Position = UDim2.fromOffset(10, y)
    btn.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 16
    btn.Text = name .. ": OFF"
    btn.Parent = frame
    return btn
end

local espButton = createButton("ESP PLAYER", 10)
local aimButton = createButton("AIM NPC", 65)

-- ESP PLAYER
local function applyESP(target)
    if target == player then return end

    local function setup(character)
        if not ESPEnabled then return end

        if character:FindFirstChild("PlayerESP") then return end

        local highlight = Instance.new("Highlight")
        highlight.Name = "PlayerESP"
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.new(1, 1, 1)
        highlight.Parent = character
    end

    target.CharacterAdded:Connect(setup)

    if target.Character then
        setup(target.Character)
    end
end

espButton.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled

    espButton.Text = "ESP PLAYER: " ..
        (ESPEnabled and "ON" or "OFF")

    espButton.BackgroundColor3 = ESPEnabled
        and Color3.fromRGB(30, 160, 70)
        or Color3.fromRGB(170, 45, 45)

    for _, target in ipairs(Players:GetPlayers()) do
        if ESPEnabled then
            applyESP(target)
        elseif target.Character then
            local old = target.Character:FindFirstChild("PlayerESP")
            if old then old:Destroy() end
        end
    end
end)

-- NPC AIM ASSIST
aimButton.MouseButton1Click:Connect(function()
    AimEnabled = not AimEnabled

    aimButton.Text = "AIM NPC: " ..
        (AimEnabled and "ON" or "OFF")

    aimButton.BackgroundColor3 = AimEnabled
        and Color3.fromRGB(30, 160, 70)
        or Color3.fromRGB(170, 45, 45)
end)

local function getNPC()
    local closest = nil
    local shortest = math.huge

    for _, npc in ipairs(workspace:GetChildren()) do
        if npc:IsA("Model")
        and npc:FindFirstChild("Humanoid")
        and npc:FindFirstChild("HumanoidRootPart")
        and not Players:GetPlayerFromCharacter(npc) then

            local humanoid = npc.Humanoid
            local root = npc.HumanoidRootPart

            if humanoid.Health > 0 then
                local distance =
                    (camera.CFrame.Position - root.Position).Magnitude

                if distance < shortest then
                    shortest = distance
                    closest = root
                end
            end
        end
    end

    return closest
end

RunService.RenderStepped:Connect(function()
    if AimEnabled then
        local target = getNPC()

        if target then
            camera.CFrame = camera.CFrame:Lerp(
                CFrame.lookAt(camera.CFrame.Position, target.Position),
                0.1
            )
        end
    end
end)

Players.PlayerAdded:Connect(function(target)
    if ESPEnabled then
        applyESP(target)
    end
end)
