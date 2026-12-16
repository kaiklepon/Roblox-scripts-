
-- KAI HUB V2
-- LocalScript: StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "KAIHUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 70, 255)
local dark = Color3.fromRGB(18, 18, 24)
local active = Color3.fromRGB(85, 45, 130)

local enabled = {
	ESP = false,
	Noclip = false,
	InfiniteJump = false,
	Fullbright = false,
}

local highlights = {}
local oldLight = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient
}

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(285, 330)
main.Position = UDim2.new(0.5, -142, 0.5, -165)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = purple
stroke.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 38)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "KAI HUB V2"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 28)
close.Position = UDim2.new(1, -35, 0, 5)
close.Text = "×"
close.TextSize = 22
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = active
close.Parent = main
Instance.new("UICorner", close)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(48, 48)
open.Position = UDim2.new(0, 15, 0.5, 0)
open.Text = "K"
open.TextColor3 = Color3.new(1,1,1)
open.Font = Enum.Font.GothamBold
open.TextSize = 20
open.BackgroundColor3 = dark
open.Visible = false
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(1,0)
local os = Instance.new("UIStroke", open)
os.Color = purple

close.MouseButton1Click:Connect(function()
	main.Visible = false
	open.Visible = true
end)

open.MouseButton1Click:Connect(function()
	main.Visible = true
	open.Visible = false
end)

-- Drag menu
local function drag(obj)
	local dragging, start, origin
	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			start = input.Position
			origin = obj.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - start
			obj.Position = UDim2.new(
				origin.X.Scale, origin.X.Offset + delta.X,
				origin.Y.Scale, origin.Y.Offset + delta.Y
			)
		end
	end)
end

drag(main)
drag(open)

-- Tabs
local tabs = {"Main", "Setting", "Esp", "Player", "Fight"}
local pages = {}
local tabButtons = {}

local tabBar = Instance.new("Frame")
tabBar.Position = UDim2.fromOffset(8, 42)
tabBar.Size = UDim2.new(1, -16, 0, 32)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(8, 80)
content.Size = UDim2.new(1, -16, 1, -88)
content.BackgroundTransparency = 1
content.Parent = main

for i, name in ipairs(tabs) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.2, -3, 1, 0)
	b.Position = UDim2.new((i-1)*0.2, 0, 0, 0)
	b.Text = name
	b.TextSize = 10
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = dark
	b.Parent = tabBar
	Instance.new("UICorner", b)
	tabButtons[name] = b

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1,1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.CanvasSize = UDim2.new(0,0,0,0)
	page.Visible = (i == 1)
	page.Parent = content
	pages[name] = page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0,6)
	layout.Parent = page
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 8)
	end)

	b.MouseButton1Click:Connect(function()
		for tab, p in pairs(pages) do
			p.Visible = (tab == name)
			tabButtons[tab].BackgroundColor3 =
				(tab == name) and active or dark
		end
	end)
end

for name, b in pairs(tabButtons) do
	b.BackgroundColor3 = (name == "Main") and active or dark
end

local function makeButton(tab, label, callback)
	local page = pages[tab]
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -4, 0, 34)
	b.BackgroundColor3 = dark
	b.TextColor3 = Color3.new(1,1,1)
	b.TextSize = 13
	b.Font = Enum.Font.Gotham
	b.Text = label .. " : OFF"
	b.Parent = page
	Instance.new("UICorner", b)
	local state = false
	b.MouseButton1Click:Connect(function()
		state = not state
		b.Text = label .. (state and " : ON" or " : OFF")
		b.BackgroundColor3 = state and active or dark
		callback(state)
	end)
end

-- ESP Highlight
local function addESP(target)
	if target == player or highlights[target] then return end
	local function characterAdded(char)
		if not enabled.ESP then return end
		local h = Instance.new("Highlight")
		h.Name = "KAI_ESP"
		h.FillColor = purple
		h.OutlineColor = Color3.new(1,1,1)
		h.Adornee = char
		h.Parent = char
		highlights[target] = h
	end
	if target.Character then characterAdded(target.Character) end
	target.CharacterAdded:Connect(characterAdded)
end

local function setESP(state)
	enabled.ESP = state
	if state then
		for _, p in ipairs(Players:GetPlayers()) do addESP(p) end
	else
		for _, h in pairs(highlights) do
			if h then h:Destroy() end
		end
		table.clear(highlights)
	end
end

Players.PlayerAdded:Connect(function(p)
	if enabled.ESP then addESP(p) end
end)

Players.PlayerRemoving:Connect(function(p)
	if highlights[p] then highlights[p]:Destroy() end
	highlights[p] = nil
end)

-- Main
makeButton("Main", "Infinite Jump", function(state)
	enabled.InfiniteJump = state
end)

makeButton("Main", "Noclip", function(state)
	enabled.Noclip = state
end)

makeButton("Main", "ESP Highlight", setESP)

makeButton("Main", "Fullbright", function(state)
	enabled.Fullbright = state
	if state then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.new(1,1,1)
		Lighting.OutdoorAmbient = Color3.new(1,1,1)
	else
		for k,v in pairs(oldLight) do Lighting[k] = v end
	end
end)

-- Player movement
UIS.JumpRequest:Connect(function()
	if enabled.InfiniteJump then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

RunService.Stepped:Connect(function()
	if enabled.Noclip then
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

-- Setting: tombol yang aman dan tersedia
makeButton("Setting", "No Fog", function(state)
	if state then
		Lighting.FogEnd = 100000
	else
		Lighting.FogEnd = 1000
	end
end)

makeButton("Setting", "Anti AFK", function(state)
	-- Untuk game sendiri, atur sistem AFK melalui mekanik game.
end)

makeButton("Setting", "Rejoin", function(state)
	if state then
		game:GetService("TeleportService"):Teleport(game.PlaceId, player)
	end
end)

makeButton("Player", "Unlock Camera", function(state)
	if state then
		player.CameraMode = Enum.CameraMode.Classic
	end
end)

makeButton("Player", "Shift Lock", function(state)
	player.DevEnableMouseLock = state
end)

makeButton("Setting", "Anti Lag", function(state)
	-- Pengaturan performa perlu disesuaikan dengan game sendiri.
end)

makeButton("Setting", "Show Ping / FPS", function(state)
	-- Belum dihubungkan ke tampilan statistik.
end)

makeButton("Setting", "No Effect", function(state)
	-- Efek visual game perlu diatur sesuai objek game sendiri.
end)

makeButton("Main", "Fly", function(state)
	-- Fly perlu sistem gerak khusus untuk game milik sendiri.
end)

makeButton("Main", "Speed", function(state)
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = state and 32 or 16 end
end)

makeButton("Player", "Invisible", function(state)
	-- Invisibility perlu diimplementasikan di server untuk game sendiri.
end)

makeButton("Esp", "Box / Name / Distance / Tracer", function(state)
	-- ESP tambahan perlu komponen BillboardGui/ScreenGui tersendiri.
end)

makeButton("Fight", "Training Tools", function(state)
	-- Tempatkan mekanik latihan game sendiri di sini.
end)
