--// Runtime GUI Library
--// Side Tabs Update

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local Lib = {}

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SideTabLib"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

--// Main
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 650, 0, 420)
main.Position = UDim2.new(0.5, -325, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

--// Topbar
local topbar = Instance.new("Frame")
topbar.Size = UDim2.new(1,0,0,40)
topbar.BackgroundColor3 = Color3.fromRGB(30,30,30)
topbar.BorderSizePixel = 0
topbar.Parent = main

Instance.new("UICorner", topbar).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "SideTabLib"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)
title.Parent = topbar

--// Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0,70,1,-40)
sidebar.Position = UDim2.new(0,0,0,40)
sidebar.BackgroundColor3 = Color3.fromRGB(24,24,24)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0,8)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0,10)
sidePadding.Parent = sidebar

--// Content Holder
local pages = Instance.new("Frame")
pages.Size = UDim2.new(1,-80,1,-50)
pages.Position = UDim2.new(0,75,0,45)
pages.BackgroundTransparency = 1
pages.Parent = main

--// Dragging
do
	local dragging = false
	local dragStart
	local startPos

	topbar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = main.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - dragStart

			main.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local Tabs = {}

--// Create Tab
function Lib:CreateTab(name, icon)
	local tabButton = Instance.new("ImageButton")
	tabButton.Size = UDim2.new(0,50,0,50)
	tabButton.BackgroundColor3 = Color3.fromRGB(35,35,35)
	tabButton.Image = icon or ""
	tabButton.Parent = sidebar

	Instance.new("UICorner", tabButton).CornerRadius = UDim.new(0,10)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1,0,1,0)
	page.CanvasSize = UDim2.new(0,0,0,0)
	page.ScrollBarThickness = 4
	page.BackgroundTransparency = 1
	page.Visible = false
	page.Parent = pages

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0,8)
	layout.Parent = page

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0,5)
	padding.PaddingLeft = UDim.new(0,5)
	padding.PaddingRight = UDim.new(0,5)
	padding.Parent = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
	end)

	--// Switch Tabs
	tabButton.MouseButton1Click:Connect(function()
		for _,v in pairs(Tabs) do
			v.Page.Visible = false
			v.Button.BackgroundColor3 = Color3.fromRGB(35,35,35)
		end

		page.Visible = true
		tabButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
	end)

	table.insert(Tabs, {
		Page = page,
		Button = tabButton
	})

	--// Auto select first tab
	if #Tabs == 1 then
		page.Visible = true
		tabButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
	end

	local Tab = {}

	--// Button
	function Tab:Button(text, callback)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1,-10,0,35)
		btn.BackgroundColor3 = Color3.fromRGB(35,35,35)
		btn.Text = text
		btn.Font = Enum.Font.Gotham
		btn.TextSize = 14
		btn.TextColor3 = Color3.new(1,1,1)
		btn.Parent = page

		Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

		btn.MouseButton1Click:Connect(function()
			pcall(callback)
		end)
	end

	--// Toggle
	function Tab:Toggle(text, default, callback)
		local state = default or false

		local toggle = Instance.new("TextButton")
		toggle.Size = UDim2.new(1,-10,0,35)
		toggle.BackgroundColor3 = Color3.fromRGB(35,35,35)
		toggle.Font = Enum.Font.Gotham
		toggle.TextSize = 14
		toggle.TextColor3 = Color3.new(1,1,1)
		toggle.Parent = page

		Instance.new("UICorner", toggle).CornerRadius = UDim.new(0,8)

		local function refresh()
			toggle.Text = text .. " : " .. (state and "ON" or "OFF")
		end

		refresh()

		toggle.MouseButton1Click:Connect(function()
			state = not state
			refresh()

			pcall(callback, state)
		end)
	end

	--// Label
	function Tab:Label(text)
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1,-10,0,30)
		label.BackgroundTransparency = 1
		label.Text = text
		label.Font = Enum.Font.Gotham
		label.TextSize = 14
		label.TextColor3 = Color3.new(1,1,1)
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = page
	end

	return Tab
end

return Lib
