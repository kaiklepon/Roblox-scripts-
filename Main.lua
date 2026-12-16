
-- KAI HUB V2
-- LocalScript: StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer

local ESP = false
local Noclip = false
local InfiniteJump = false
local Fullbright = false

local highlights = {}

local oldLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient
}

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(250, 280)
main.Position = UDim2.new(0.5, -125, 0.5, -140)
main.BackgroundColor3 = Color3.fromRGB(25,25,35)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(40,40,60)
title.Text = "KAI HUB V2"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 20
title.Parent = main

local function makeButton(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,40)
    b.Position = UDim2.fromOffset(10,y)
    b.BackgroundColor3 = Color3.fromRGB(55,55,80)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 15
    b.Text = name .. " : OFF"
    b.Parent = main

    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)

    local state = false
    b.MouseButton1Click:Connect(function()
        state = not state
        b.Text = name .. (state and " : ON" or " : OFF")
        callback(state)
    end)
end

-- ESP PLAYER
local function removeESP(plr)
    if highlights[plr] then
        highlights[plr]:Destroy()
        highlights[plr] = nil
    end
end

local function addESP(plr)
    if plr == player or not ESP then return end
    removeESP(plr)

    local char = plr.Character
    if char then
        local h = Instance.new("Highlight")
        h.Name = "KAI_ESP"
        h.FillColor = Color3.fromRGB(0,170,255)
        h.OutlineColor = Color3.new(1,1,1)
        h.Parent = char
        highlights[plr] = h
    end
end

local function updateESP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            addESP(plr)
        end
    end
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        if ESP then addESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(removeESP)

makeButton("ESP Player", 50, function(v)
    ESP = v
    if v then
        updateESP()
    else
        for plr in pairs(highlights) do
            removeESP(plr)
        end
    end
end)

-- NOCLIP
makeButton("Noclip", 95, function(v)
    Noclip = v
end)

RunService.Stepped:Connect(function()
    if Noclip then
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- INFINITE JUMP
makeButton("Infinite Jump", 140, function(v)
    InfiniteJump = v
end)

UIS.JumpRequest:Connect(function()
    if InfiniteJump then
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- FULLBRIGHT
makeButton("Fullbright", 185, function(v)
    Fullbright = v

    if v then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.new(1,1,1)
        Lighting.OutdoorAmbient = Color3.new(1,1,1)
    else
        for k, value in pairs(oldLighting) do
            Lighting[k] = value
        end
    end
end)

-- TOMBOL TUTUP DAN IKON K
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,30)
close.Position = UDim2.new(1,-40,0,5)
close.Text = "X"
close.Parent = main

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(55,55)
open.Position = UDim2.new(0,20,0.5,-27)
open.Text = "K"
open.TextSize = 25
open.BackgroundColor3 = Color3.fromRGB(30,100,220)
open.TextColor3 = Color3.new(1,1,1)
open.Visible = false
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(1,0)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

-- DRAG MENU DAN IKON
local function drag(obj)
    local dragging, start, original

    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            start = input.Position
            original = obj.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - start
            obj.Position = UDim2.new(
                original.X.Scale, original.X.Offset + delta.X,
                original.Y.Scale, original.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

drag(main)
drag(open)
