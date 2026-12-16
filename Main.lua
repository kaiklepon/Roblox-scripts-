
-- KAI HUB V2 | BLACK HOLE
-- LocalScript
-- StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local purple = Color3.fromRGB(145, 70, 255)
local dark = Color3.fromRGB(12, 12, 18)
local panel = Color3.fromRGB(28, 25, 38)

local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 410)
main.Position = UDim2.new(0.5, -155, 0.5, -205)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local border = Instance.new("UIStroke", main)
border.Color = purple
border.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.BackgroundColor3 = panel
title.Text = "  KAI HUB V2 | BLACK HOLE"
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.BackgroundColor3 = purple
close.TextColor3 = Color3.new(1,1,1)
close.Parent = main
Instance.new("UICorner", close)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52, 52)
open.Position = UDim2.new(0, 15, 0.5, -26)
open.Text = "K"
open.TextSize = 23
open.Font = Enum.Font.GothamBold
open.BackgroundColor3 = dark
open.TextColor3 = Color3.new(1,1,1)
open.Visible = false
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(1,0)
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

-- TAB SYSTEM
local tabNames = {"Main","Setting","Esp","Player","Fight"}
local pages = {}
local tabButtons = {}

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1,-12,0,34)
bar.Position = UDim2.fromOffset(6,44)
bar.BackgroundTransparency = 1
bar.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-12,1,-86)
content.Position = UDim2.fromOffset(6,82)
content.BackgroundTransparency = 1
content.Parent = main

for i,name in ipairs(tabNames) do
	local tab = Instance.new("TextButton")
	tab.Size = UDim2.new(.2,-3,1,0)
	tab.Position = UDim2.new((i-1)*.2,0,0,0)
	tab.Text = name
	tab.TextSize = 10
	tab.TextColor3 = Color3.new(1,1,1)
	tab.BackgroundColor3 = i == 1 and purple or panel
	tab.Parent = bar
	Instance.new("UICorner",tab)
	tabButtons[name] = tab

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1,1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.Visible = i == 1
	page.Parent = content
	pages[name] = page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0,6)
	layout.Parent = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+10)
	end)

	tab.MouseButton1Click:Connect(function()
		for tabName,p in pairs(pages) do
			p.Visible = tabName == name
			tabButtons[tabName].BackgroundColor3 =
				tabName == name and purple or panel
		end
	end)
end

-- BUTTON
local function makeButton(tabName,label,callback)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1,-8,0,36)
	button.BackgroundColor3 = panel
	button.TextColor3 = Color3.new(1,1,1)
	button.TextSize = 13
	button.Font = Enum.Font.Gotham
	button.Text = label.." : OFF"
	button.Parent = pages[tabName]
	Instance.new("UICorner",button)

	local value = false
	button.MouseButton1Click:Connect(function()
		value = not value
		button.Text = label..(value and " : ON" or " : OFF")
		button.BackgroundColor3 = value and purple or panel
		callback(value)
	end)
	return button
end

local function makeInput(tabName,label,default,callback)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1,-8,0,36)
	box.BackgroundColor3 = panel
	box.TextColor3 = Color3.new(1,1,1)
	box.TextSize = 13
	box.Font = Enum.Font.Gotham
	box.Text = tostring(default)
	box.PlaceholderText = label
	box.ClearTextOnFocus = false
	box.Parent = pages[tabName]
	Instance.new("UICorner",box)

	box.FocusLost:Connect(function()
		local n = tonumber(box.Text)
		if n then callback(n) else box.Text = tostring(default) end
	end)
end

-- ORIGINAL LIGHTING
local old = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	FogEnd = Lighting.FogEnd
}

-- MAIN
makeInput("Main","Speed",16,function(n)
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = math.clamp(n,0,100) end
end)

local infiniteJump = false
makeButton("Main","Infinite Jump",function(v)
	infiniteJump = v
end)

UIS.JumpRequest:Connect(function()
	if infiniteJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

local noclip = false
makeButton("Main","Noclip",function(v)
	noclip = v
end)

RunService.Stepped:Connect(function()
	if noclip then
		local char = player.Character
		if char then
			for _,part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide = false end
			end
		end
	end
end)

-- SETTING
makeButton("Setting","No Fog",function(v)
	Lighting.FogEnd = v and 100000 or old.FogEnd
end)

makeButton("Setting","Full Visual Reset",function(v)
	if not v then
		for k,value in pairs(old) do Lighting[k] = value end
	end
end)

makeButton("Setting","Rejoin",function(v)
	if v then
		game:GetService("TeleportService"):Teleport(game.PlaceId,player)
	end
end)

-- PING / FPS DISPLAY
local statsLabel = Instance.new("TextLabel")
statsLabel.Size = UDim2.fromOffset(125,42)
statsLabel.Position = UDim2.new(1,-132,0,5)
statsLabel.BackgroundColor3 = panel
statsLabel.TextColor3 = Color3.fromRGB(210,170,255)
statsLabel.TextSize = 12
statsLabel.Font = Enum.Font.GothamBold
statsLabel.Text = "Ping: --\nFPS: --"
statsLabel.Visible = false
statsLabel.Parent = main
Instance.new("UICorner",statsLabel)

local frameCount = 0
local elapsed = 0
local fps = 0

RunService.RenderStepped:Connect(function(dt)
	frameCount += 1
	elapsed += dt
	if elapsed >= 1 then
		fps = math.floor(frameCount/elapsed)
		frameCount = 0
		elapsed = 0
		local ping = math.floor(player:GetNetworkPing()*1000)
		statsLabel.Text = "Ping: "..ping.." ms\nFPS: "..fps
	end
end)

makeButton("Setting","Show Ping / FPS",function(v)
	statsLabel.Visible = v
end)

-- PLAYER
makeButton("Player","Fullbright",function(v)
	if v then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.new(1,1,1)
		Lighting.OutdoorAmbient = Color3.new(1,1,1)
	else
		for k,value in pairs(old) do Lighting[k] = value end
	end
end)

makeButton("Player","Unlock Camera",function(v)
	player.CameraMode = v and Enum.CameraMode.Classic or Enum.CameraMode.LockFirstPerson
end)

makeButton("Player","Shift Lock",function(v)
	player.DevEnableMouseLock = v
end)

-- ESP / FIGHT
-- Gunakan sistem dummy dan NPC milik game sendiri.
makeButton("Esp","Box",function(v) end)
makeButton("Esp","Name",function(v) end)
makeButton("Esp","Distance",function(v) end)
makeButton("Esp","Tracer",function(v) end)

makeButton("Player","Invisible",function(v) end)
makeButton("Setting","No Effect",function(v) end)
makeButton("Setting","Anti AFK",function(v) end)
makeButton("Setting","Anti Lag",function(v) end)
makeButton("Main","Fly",function(v) end)

makeButton("Fight","Training Hitbox",function(v) end)
makeInput("Fight","Hitbox Size",5,function(n) end)
makeButton("Fight","Aim Training Dummy",function(v) end)
makeButton("Fight","Select Training Target",function(v) end)
makeButton("Fight","Skip Teammates",function(v) end)

print("KAI HUB V2 loaded")
