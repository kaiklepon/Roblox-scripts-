
-- KAII HUB | BLACK HOLE EDITION
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "KaiiHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 85, 220)
local dark = Color3.fromRGB(13, 12, 19)
local panelColor = Color3.fromRGB(27, 24, 35)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(570, 390)
main.Position = UDim2.new(0.5, -285, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local stroke = Instance.new("UIStroke", main)
stroke.Color = purple
stroke.Transparency = 0.45

-- HEADER
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -100, 0, 50)
header.Position = UDim2.fromOffset(18, 0)
header.BackgroundTransparency = 1
header.Text = "✦  KAII HUB"
header.TextColor3 = Color3.new(1,1,1)
header.TextSize = 22
header.Font = Enum.Font.GothamBold
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 35)
close.Position = UDim2.new(1, -48, 0, 7)
close.Text = "×"
close.TextSize = 25
close.TextColor3 = purple
close.BackgroundColor3 = panelColor
close.Parent = main
Instance.new("UICorner", close)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(38, 35)
minimize.Position = UDim2.new(1, -92, 0, 7)
minimize.Text = "−"
minimize.TextSize = 24
minimize.TextColor3 = purple
minimize.BackgroundColor3 = panelColor
minimize.Parent = main
Instance.new("UICorner", minimize)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 145, 1, -65)
sidebar.Position = UDim2.fromOffset(10, 55)
sidebar.BackgroundColor3 = panelColor
sidebar.Parent = main
Instance.new("UICorner", sidebar)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -170, 1, -65)
content.Position = UDim2.fromOffset(160, 55)
content.BackgroundColor3 = panelColor
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = purple
content.CanvasSize = UDim2.new(0,0,0,0)
content.Parent = main
Instance.new("UICorner", content)

local tabs = {
 Main = {
  "Speed", "Infinite Jump", "Fly", "Noclip"
 },
 Setting = {
  "No Fog", "No Effect", "Anti AFK",
  "Rejoin", "Show Ping and FPS", "Anti Lag"
 },
 ESP = {
  "Box ESP", "Name ESP",
  "Distance ESP", "Tracer ESP"
 },
 Player = {
  "Invisible", "Fullbright",
  "Unlock Camera", "Shift Lock"
 },
 Fight = {
  "Hitbox", "Hitbox Size",
  "Aim Bot", "Select Player to Aim",
  "Skip Teammates"
 }
}

local selectedTab = "Main"
local states = {}

local function clearContent()
 for _,v in ipairs(content:GetChildren()) do
  if v:IsA("GuiObject") then v:Destroy() end
 end
end

local function showTab(tab)
 selectedTab = tab
 clearContent()

 local y = 10

 for _,name in ipairs(tabs[tab]) do
  local row = Instance.new("Frame")
  row.Size = UDim2.new(1, -16, 0, 45)
  row.Position = UDim2.fromOffset(8, y)
  row.BackgroundColor3 = dark
  row.Parent = content
  Instance.new("UICorner", row)

  local label = Instance.new("TextLabel")
  label.Size = UDim2.new(1, -90, 1, 0)
  label.Position = UDim2.fromOffset(12, 0)
  label.BackgroundTransparency = 1
  label.Text = name
  label.TextColor3 = Color3.new(1,1,1)
  label.TextSize = 14
  label.Font = Enum.Font.GothamMedium
  label.TextXAlignment = Enum.TextXAlignment.Left
  label.Parent = row

  local toggle = Instance.new("TextButton")
  toggle.Size = UDim2.fromOffset(54, 27)
  toggle.Position = UDim2.new(1, -65, 0.5, -13)
  toggle.Text = states[name] and "ON" or "OFF"
  toggle.TextSize = 11
  toggle.TextColor3 = Color3.new(1,1,1)
  toggle.BackgroundColor3 =
   states[name] and purple or Color3.fromRGB(65,65,75)
  toggle.Parent = row
  Instance.new("UICorner", toggle).CornerRadius =
   UDim.new(1,0)

  toggle.MouseButton1Click:Connect(function()
   states[name] = not states[name]
   toggle.Text = states[name] and "ON" or "OFF"
   toggle.BackgroundColor3 =
    states[name] and purple or Color3.fromRGB(65,65,75)
  end)

  y += 53
 end

 content.CanvasSize = UDim2.fromOffset(0,y + 5)
end

local y = 12

for tab in pairs(tabs) do
 local button = Instance.new("TextButton")
 button.Size = UDim2.new(1, -12, 0, 42)
 button.Position = UDim2.fromOffset(6,y)
 button.Text = tab
 button.TextColor3 = Color3.new(1,1,1)
 button.TextSize = 14
 button.Font = Enum.Font.GothamMedium
 button.BackgroundColor3 = dark
 button.Parent = sidebar
 Instance.new("UICorner",button)

 button.MouseButton1Click:Connect(function()
  showTab(tab)
 end)

 y += 49
end

-- DRAG MENU
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
 if input.UserInputType == Enum.UserInputType.MouseButton1
 or input.UserInputType == Enum.UserInputType.Touch then
  dragging = true
  dragStart = input.Position
  startPos = main.Position
 end
end)

UIS.InputChanged:Connect(function(input)
 if dragging and
 (input.UserInputType == Enum.UserInputType.MouseMovement
 or input.UserInputType == Enum.UserInputType.Touch) then
  local delta = input.Position - dragStart
  main.Position = UDim2.new(
   startPos.X.Scale,
   startPos.X.Offset + delta.X,
   startPos.Y.Scale,
   startPos.Y.Offset + delta.Y
  )
 end
end)

UIS.InputEnded:Connect(function(input)
 if input.UserInputType == Enum.UserInputType.MouseButton1
 or input.UserInputType == Enum.UserInputType.Touch then
  dragging = false
 end
end)

minimize.MouseButton1Click:Connect(function()
 sidebar.Visible = not sidebar.Visible
 content.Visible = not content.Visible
 main.Size = sidebar.Visible
  and UDim2.fromOffset(570,390)
  or UDim2.fromOffset(570,50)
end)

close.MouseButton1Click:Connect(function()
 gui.Enabled = false
end)

showTab("Main")

print("KAII HUB loaded!")
