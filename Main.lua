
-- KAI HUB V3
-- Roblox Studio LocalScript
-- StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- CLEANUP OLD GUI
local pg = player:WaitForChild("PlayerGui")
local old = pg:FindFirstChild("KAI_HUB_V3")
if old then old:Destroy() end

-- STATES
local state = {
	ESP = false,
	Noclip = false,
	InfiniteJump = false,
	Fullbright = false,
	Speed = false,
	Fly = false,
	AntiVoid = false,
	DistanceESP = false,
	TracerESP = false,
	Invisible = false
}

local normalSpeed = 16
local speedValue = 32
local flySpeed = 45
local highlights = {}
local billboards = {}
local tracers = {}
local savedPosition = nil
local previousPosition = nil

local oldLighting = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "KAI_HUB_V3"
gui.ResetOnSpawn = false
gui.Parent = pg

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 370)
main.Position = UDim2.new(.5,-150,.5,-185)
main.BackgroundColor3 = Color3.fromRGB(13,10,22)
main.BackgroundTransparency = .08
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner",main).CornerRadius = UDim.new(0,14)

local outline = Instance.new("UIStroke",main)
outline.Color = Color3.fromRGB(145,70,255)
outline.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-45,0,42)
title.Position = UDim2.fromOffset(10,0)
title.BackgroundTransparency = 1
title.Text = "✦ KAI HUB V3"
title.TextColor3 = Color3.fromRGB(210,170,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32,30)
close.Position = UDim2.new(1,-38,0,6)
close.Text = "×"
close.TextSize = 22
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(90,35,130)
close.Parent = main
Instance.new("UICorner",close)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52,52)
open.Position = UDim2.new(0,15,.5,0)
open.Text = "K"
open.TextSize = 23
open.Font = Enum.Font.GothamBold
open.TextColor3 = Color3.new(1,1,1)
open.BackgroundColor3 = Color3.fromRGB(30,15,50)
open.Visible = false
open.Parent = gui
Instance.new("UICorner",open).CornerRadius = UDim.new(1,0)
local openStroke = Instance.new("UIStroke",open)
openStroke.Color = Color3.fromRGB(145,70,255)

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
	local dragging = false
	local startPos, originalPos

	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			startPos = input.Position
			originalPos = obj.Position
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - startPos
			obj.Position = UDim2.new(
				originalPos.X.Scale,originalPos.X.Offset+d.X,
				originalPos.Y.Scale,originalPos.Y.Offset+d.Y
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

-- TABS
local tabNames = {"Main","Setting","Esp","Player","Fight"}
local pages = {}
local tabButtons = {}

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1,-12,0,34)
tabBar.Position = UDim2.fromOffset(6,45)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-16,1,-90)
content.Position = UDim2.fromOffset(8,84)
content.BackgroundTransparency = 1
content.Parent = main

for i,name in ipairs(tabNames) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(.2,-3,1,0)
	b.Position = UDim2.new((i-1)*.2,0,0,0)
	b.Text = name
	b.TextSize = 10
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(35,25,50)
	b.Parent = tabBar
	Instance.new("UICorner",b)
	tabButtons[name] = b

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1,1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.Visible = i == 1
	page.Parent = content
	pages[name] = page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0,7)
	layout.Parent = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+10)
	end)

	b.MouseButton1Click:Connect(function()
		for tab,p in pairs(pages) do
			p.Visible = tab == name
			tabButtons[tab].BackgroundColor3 =
				tab == name and Color3.fromRGB(105,45,160)
				or Color3.fromRGB(35,25,50)
		end
	end)
end

tabButtons.Main.BackgroundColor3 = Color3.fromRGB(105,45,160)

-- BUTTON CREATOR
local function makeButton(tab,name,callback)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1,-5,0,36)
	b.BackgroundColor3 = Color3.fromRGB(35,25,50)
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.Gotham
	b.TextSize = 13
	b.Text = name.." : OFF"
	b.Parent = pages[tab]
	Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)

	local enabled = false
	b.MouseButton1Click:Connect(function()
		enabled = not enabled
		b.Text = name..(enabled and " : ON" or " : OFF")
		b.BackgroundColor3 = enabled and Color3.fromRGB(105,45,160)
			or Color3.fromRGB(35,25,50)
		local success,err = pcall(callback,enabled)
		if not success then
			warn("KAI HUB "..name..": "..tostring(err))
		end
	end)
end

local function makeInput(tab,label,default,callback)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1,-5,0,36)
	box.BackgroundColor3 = Color3.fromRGB(35,25,50)
	box.TextColor3 = Color3.new(1,1,1)
	box.PlaceholderColor3 = Color3.fromRGB(180,160,200)
	box.Text = tostring(default)
	box.PlaceholderText = label
	box.Font = Enum.Font.Gotham
	box.TextSize = 13
	box.Parent = pages[tab]
	Instance.new("UICorner",box).CornerRadius = UDim.new(0,8)

	box.FocusLost:Connect(function()
		local n = tonumber(box.Text)
		if n then callback(n) else box.Text = tostring(default) end
	end)
end

-- ESP HIGHLIGHT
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
		h.FillColor = Color3.fromRGB(120,50,220)
		h.OutlineColor = Color3.new(1,1,1)
		h.Adornee = char
		h.Parent = char
		highlights[plr] = h
	end
end

local function updateESP()
	for _,p in ipairs(Players:GetPlayers()) do
		addESP(p)
	end
end

Players.PlayerAdded:Connect(function(p)
	p.CharacterAdded:Connect(function()
		task.wait(1)
		if state.ESP then addESP(p) end
	end)
end)

Players.PlayerRemoving:Connect(function(p)
	removeESP(p)
end)

makeButton("Esp","ESP Highlight",function(v)
	state.ESP = v
	if v then
		updateESP()
	else
		for p in pairs(highlights) do removeESP(p) end
	end
end)

-- DISTANCE ESP
makeButton("Esp","Distance ESP",function(v)
	state.DistanceESP = v
	if not v then
		for p,obj in pairs(billboards) do
			obj:Destroy()
			billboards[p] = nil
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not state.DistanceESP then return end

	local myChar = player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end

	for _,p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local root = p.Character:FindFirstChild("HumanoidRootPart")
			if root then
				if not billboards[p] then
					local bb = Instance.new("BillboardGui")
					bb.Name = "KAI_DISTANCE"
					bb.Size = UDim2.fromOffset(120,25)
					bb.StudsOffset = Vector3.new(0,3,0)
					bb.AlwaysOnTop = true
					bb.Adornee = root
					bb.Parent = gui

					local txt = Instance.new("TextLabel")
					txt.Size = UDim2.fromScale(1,1)
					txt.BackgroundTransparency = 1
					txt.TextColor3 = Color3.fromRGB(200,160,255)
					txt.TextStrokeTransparency = 0
					txt.TextSize = 13
					txt.Parent = bb
					billboards[p] = bb
				end

				local d = (myRoot.Position-root.Position).Magnitude
				billboards[p].TextLabel.Text = math.floor(d).." studs"
			end
		end
	end
end)

-- TRACER ESP
-- Tracer display requires a ScreenGui line renderer.
makeButton("Esp","Tracer ESP",function(v)
	state.TracerESP = v
end)

-- MOVEMENT
makeButton("Main","Speed Boost",function(v)
	state.Speed = v
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = v and speedValue or normalSpeed end
end)

makeInput("Main","Speed value",32,function(n)
	speedValue = math.clamp(n,16,150)
	if state.Speed then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum.WalkSpeed = speedValue end
	end
end)

makeButton("Main","Infinite Jump",function(v)
	state.InfiniteJump = v
end)

UIS.JumpRequest:Connect(function()
	if state.InfiniteJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- NOCLIP
makeButton("Main","Noclip",function(v)
	state.Noclip = v
end)

RunService.Stepped:Connect(function()
	if state.Noclip then
		local char = player.Character
		if char then
			for _,part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end
	end
end)

-- FLY
local flyVelocity
local flyConnection

makeButton("Main","Fly",function(v)
	state.Fly = v
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if v and root and hum then
		hum.PlatformStand = true
		flyVelocity = Instance.new("BodyVelocity")
		flyVelocity.MaxForce = Vector3.new(1e6,1e6,1e6)
		flyVelocity.Velocity = Vector3.zero
		flyVelocity.Parent = root

		flyConnection = RunService.RenderStepped:Connect(function()
			if not state.Fly or not flyVelocity.Parent then return end
			local move = hum.MoveDirection
			local y = 0
			if UIS:IsKeyDown(Enum.KeyCode.Space) then y = flySpeed end
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then y = -flySpeed end
			flyVelocity.Velocity = move*flySpeed + Vector3.new(0,y,0)
		end)
	elseif not v then
		if flyConnection then flyConnection:Disconnect() flyConnection=nil end
		if flyVelocity then flyVelocity:Destroy() flyVelocity=nil end
		if hum then hum.PlatformStand = false end
	end
end)

makeInput("Main","Fly Speed",45,function(n)
	flySpeed = math.clamp(n,10,150)
end)

-- ANTI VOID
makeButton("Main","Anti Void",function(v)
	state.AntiVoid = v
	if v then
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then savedPosition = root.Position end
	end
end)

RunService.Heartbeat:Connect(function()
	if not state.AntiVoid then return end
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root.Position.Y < -100 then
		if savedPosition then
			root.CFrame = CFrame.new(savedPosition + Vector3.new(0,5,0))
		else
			root.CFrame = CFrame.new(0,20,0)
		end
	end
end)

-- FULLBRIGHT
makeButton("Player","Fullbright",function(v)
	state.Fullbright = v
	if v then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.new(1,1,1)
		Lighting.OutdoorAmbient = Color3.new(1,1,1)
	else
		for k,val in pairs(oldLighting) do Lighting[k] = val end
	end
end)

-- NO FOG
makeButton("Setting","No Fog",function(v)
	Lighting.FogEnd = v and 100000 or 1000
end)

-- REJOIN
makeButton("Setting","Rejoin",function(v)
	if v then
		game:GetService("TeleportService"):Teleport(game.PlaceId,player)
	end
end)

-- TELEPORT SAVE/BACK (own game)
makeButton("Player","Save Position",function(v)
	if v then
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then savedPosition = root.Position end
	end
end)

makeButton("Player","Teleport Back",function(v)
	if v and savedPosition then
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.CFrame = CFrame.new(savedPosition) end
	end
end)

-- INVISIBLE VISUAL (local character only)
makeButton("Player","Invisible Visual",function(v)
	state.Invisible = v
	local char = player.Character
	if char then
		for _,obj in ipairs(char:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" then
				obj.LocalTransparencyModifier = v and 1 or 0
			elseif obj:IsA("Decal") then
				obj.Transparency = v and 1 or 0
			end
		end
	end
end)

-- FIGHT TAB: informational placeholder for own-game combat systems
makeButton("Fight","Training Mode",function(v)
	print("KAI HUB Training Mode:",v)
end)

makeInput("Fight","Training hitbox size (own game)",4,function(n)
	print("Training hitbox setting:",math.clamp(n,1,20))
end)

-- PLAYER RESET HANDLING
player.CharacterAdded:Connect(function(char)
	task.wait(1)
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum and state.Speed then hum.WalkSpeed = speedValue end
	if state.Fullbright then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
	end
end)

print("KAI HUB V3 loaded")
