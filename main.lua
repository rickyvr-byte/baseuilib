--// Runtime GUI Library
--// SimpleLib

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local SimpleLib = {}

--// Create ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "SimpleLib"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

--// Main Window
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 500, 0, 350)
main.Position = UDim2.new(0.5, -250, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = main

--// Topbar
local topbar = Instance.new("Frame")
topbar.Size = UDim2.new(1,0,0,35)
topbar.BackgroundColor3 = Color3.fromRGB(35,35,35)
topbar.BorderSizePixel = 0
topbar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0,10)
topCorner.Parent = topbar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "SimpleLib"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = topbar

--// Container
local container = Instance.new("Frame")
container.Size = UDim2.new(1,-20,1,-50)
container.Position = UDim2.new(0,10,0,40)
container.BackgroundTransparency = 1
container.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,8)
layout.Parent = container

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

--// Button
function SimpleLib:Button(text, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,0,35)
	btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 14
	btn.Text = text
	btn.Parent = container

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0,8)
	c.Parent = btn

	btn.MouseButton1Click:Connect(function()
		pcall(callback)
	end)
end

--// Toggle
function SimpleLib:Toggle(text, default, callback)
	local enabled = default or false

	local toggle = Instance.new("TextButton")
	toggle.Size = UDim2.new(1,0,0,35)
	toggle.BackgroundColor3 = Color3.fromRGB(40,40,40)
	toggle.TextColor3 = Color3.new(1,1,1)
	toggle.Font = Enum.Font.Gotham
	toggle.TextSize = 14
	toggle.Parent = container

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0,8)
	c.Parent = toggle

	local function update()
		toggle.Text = text .. ": " .. (enabled and "ON" or "OFF")
	end

	update()

	toggle.MouseButton1Click:Connect(function()
		enabled = not enabled
		update()

		pcall(callback, enabled)
	end)
end

--// Label
function SimpleLib:Label(text)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1,0,0,30)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Color3.new(1,1,1)
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.Parent = container
end

return SimpleLib
