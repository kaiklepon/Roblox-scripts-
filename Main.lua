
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
