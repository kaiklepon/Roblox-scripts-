
-- KAI HUB V2 - BLACK HOLE EDITION
-- LocalScript: StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local purple = Color3.fromRGB(145, 70, 255)
local dark = Color3.fromRGB(12, 12, 18)
local panel = Color3.fromRGB(25, 22, 35)

local state = {
	ESP = false,
	Noclip = false,
	InfiniteJump = false,
	Fullbright = false,
	Fly = false,
	NoFog = false,
	NoEffect = false,
	AntiLag = false,
	Invisible = false,
}

local oldLighting = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	FogEnd = Lighting.FogEnd,
}

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 390)
main.Position = UDim2.new(0.5, -150, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local outline = Instance.new("UIStroke", main)
outline.Color = purple
outline.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.BackgroundColor3 = panel
title.Text = "  KAI HUB V2  •  BLACK HOLE"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.BackgroundColor3 = purple
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = main
Instance.new("UICorner", close)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52, 52)
open.Position = UDim2.new(0, 18, 0.5, -26)
open.Text = "K"
open.TextSize = 23
open.Font = Enum.Font.GothamBold
open.BackgroundColor3 = dark
open.TextColor3 = Color3.new(1, 1, 1)
open.Visible = false
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", open).Color = purple

close.MouseButton1Click:Connect(function()
	main.Visible = false
	open.Visible = true
end)

open.MouseButton1Click:Connect(function()
	main.Visible = true
	open.Visible = false
end)

-- DRAG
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

-- TAB BAR
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -12, 0, 34)
tabBar.Position = UDim2.fromOffset(6, 45)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -12, 1, -88)
content.Position = UDim2.fromOffset(6, 82)
content.BackgroundTransparency = 1
content.Parent = main

local tabs = {"Main", "Setting", "Esp", "Player", "Fight"}
local pages = {}

for i, name in ipairs(tabs) do
	local tab = Instance.new("TextButton")
	tab.Size = UDim2.new(0.2, -3, 1, 0)
	tab.Position = UDim2.new((i-1)*0.2, 0, 0, 0)
	tab.Text = name
	tab.TextSize = 10
	tab.BackgroundColor3 = i == 1 and purple or panel
	tab.TextColor3 = Color3.new(1, 1, 1)
	tab.Parent = tabBar
	Instance.new("UICorner", tab)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1, 1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.Visible = i == 1
	page.Parent = content
	pages[name] = page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.Parent = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
	end)

	tab.MouseButton1Click:Connect(function()
		for tabName, p in pairs(pages) do
			p.Visible = tabName == name
		end
		for _, button in ipairs(tabBar:GetChildren()) do
			if button:IsA("TextButton") then
				button.BackgroundColor3 =
					button.Text == name and purple or panel
			end
		end
	end)
end

-- BUTTON SYSTEM
local function makeButton(tabName, label, callback)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -8, 0, 36)
	b.BackgroundColor3 = panel
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextSize = 13
	b.Font = Enum.Font.Gotham
	b.Text = label .. " : OFF"
	b.Parent = pages[tabName]
	Instance.new("UICorner", b)

	local enabled = false

	b.MouseButton1Click:Connect(function()
		enabled = not enabled
		b.Text = label .. (enabled and " : ON" or " : OFF")
		b.BackgroundColor3 = enabled and purple or panel
		callback(enabled)
	end)

	return b
end

local function makeInput(tabName, label, defaultValue, callback)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -8, 0, 36)
	box.BackgroundColor3 = panel
	box.TextColor3 = Color3.new(1, 1, 1)
	box.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
	box.Text = tostring(defaultValue)
	box.PlaceholderText = label
	box.ClearTextOnFocus = false
	box.Font = Enum.Font.Gotham
	box.TextSize = 13
	box.Parent = pages[tabName]
	Instance.new("UICorner", box)

	box.FocusLost:Connect(function()
		local number = tonumber(box.Text)
		if number then
			callback(number)
		else
			box.Text = tostring(defaultValue)
		end
	end)
end

-- ESP HIGHLIGHT
local highlights = {}

local function removeESP(plr)
	if highlights[plr] then
		highlights[plr]:Destroy()
		highlights[plr] = nil
	end
end

local function addESP(plr)
	if plr == player or not state.ESP then return end
	removeESP(plr)

	local char = plr.Character
	if char then
		local h = Instance.new("Highlight")
		h.Name = "KAI_ESP"
		h.FillColor = purple
		h.OutlineColor = Color3.new(1, 1, 1)
		h.Adornee = char
		h.Parent = char
		highlights[plr] = h
	end
end

local function updateESP()
	for _, plr in ipairs(Players:GetPlayers()) do
		addESP(plr)
	end
end

Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(1)
		if state.ESP then addESP(plr) end
	end)
end)

Players.PlayerRemoving:Connect(removeESP)

-- MAIN
makeButton("Main", "Infinite Jump", function(v)
	state.InfiniteJump = v
end)

makeButton("Main", "Noclip", function(v)
	state.Noclip = v
end)

makeButton("Main", "Fly", function(v)
	state.Fly = v
end)

makeInput("Main", "Speed", 16, function(value)
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = math.clamp(value, 0, 100) end
end)

-- SETTING
makeButton("Setting", "No Fog", function(v)
	state.NoFog = v
	Lighting.FogEnd = v and 100000 or oldLighting.FogEnd
end)

makeButton("Setting", "No Effect", function(v)
	state.NoEffect = v
end)

makeButton("Setting", "Anti AFK", function(v)
	-- Atur sistem AFK melalui mekanik game sendiri.
end)

makeButton("Setting", "Rejoin", function(v)
	if v then
		game:GetService("TeleportService"):Teleport(game.PlaceId, player)
	end
end)

makeButton("Setting", "Show Ping / FPS", function(v)
	-- Tampilan statistik dapat dibuat pada label terpisah.
end)

makeButton("Setting", "Anti Lag", function(v)
	state.AntiLag = v
end)

-- ESP
makeButton("Esp", "ESP Highlight", function(v)
	state.ESP = v
	if v then
		updateESP()
	else
		for plr in pairs(highlights) do
			removeESP(plr)
		end
	end
end)

-- PLAYER
makeButton("Player", "Fullbright", function(v)
	state.Fullbright = v
	if v then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
	else
		for k, value in pairs(oldLighting) do
			Lighting[k] = value
		end
	end
end)

makeButton("Player", "Unlock Camera", function(v)
	player.CameraMode = v and Enum.CameraMode.Classic or Enum.CameraMode.LockFirstPerson
end)

makeButton("Player", "Shift Lock", function(v)
	player.DevEnableMouseLock = v
end)

makeButton("Player", "Invisible", function(v)
	state.Invisible = v
	-- Invisibility yang benar untuk game sendiri perlu diatur server.
end)

-- FIGHT: TRAINING PLACEHOLDER
makeButton("Fight", "Training Mode", function(v)
	-- Aktifkan sistem latihan dummy di game milik sendiri.
end)

makeInput("Fight", "Training Size", 5, function(value)
	-- Nilai ukuran latihan untuk dummy game sendiri.
end)

-- INFINITE JUMP
UIS.JumpRequest:Connect(function()
	if state.InfiniteJump then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

-- NOCLIP
RunService.Stepped:Connect(function()
	if state.Noclip then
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

print("KAI HUB V2 loaded")
