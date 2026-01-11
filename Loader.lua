-- UiLibrary.lua
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

local Library = {}
Library.__index = Library

-- ========== WINDOW ==========
function Library:CreateWindow(title)
	local gui = Instance.new("ScreenGui")
	gui.Name = "UILibrary"
	gui.ResetOnSpawn = false
	gui.Parent = PlayerGui

	local main = Instance.new("Frame")
	main.Size = UDim2.fromOffset(420, 280)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.BackgroundColor3 = Color3.fromRGB(30,30,30)
	main.Parent = gui
	Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Text = title
	titleLabel.Size = UDim2.new(1, -20, 0, 36)
	titleLabel.Position = UDim2.fromOffset(10, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.TextColor3 = Color3.fromRGB(240,240,240)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 14
	titleLabel.TextXAlignment = Left
	titleLabel.Parent = main

	local container = Instance.new("Frame")
	container.Position = UDim2.fromOffset(0, 40)
	container.Size = UDim2.new(1, 0, 1, -40)
	container.BackgroundTransparency = 1
	container.Parent = main

	local list = Instance.new("UIListLayout", container)
	list.Padding = UDim.new(0, 8)

	local Window = {}

	-- ========== BUTTON ==========
	function Window:AddButton(text, callback)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -20, 0, 32)
		btn.Position = UDim2.fromOffset(10, 0)
		btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
		btn.Text = text
		btn.Font = Enum.Font.Gotham
		btn.TextSize = 12
		btn.TextColor3 = Color3.fromRGB(255,255,255)
		btn.Parent = container
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

		btn.MouseButton1Click:Connect(function()
			if callback then callback() end
		end)
	end

	-- ========== TOGGLE ==========
	function Window:AddToggle(text, default, callback)
		local state = default or false

		local holder = Instance.new("TextButton")
		holder.Size = UDim2.new(1, -20, 0, 32)
		holder.Position = UDim2.fromOffset(10, 0)
		holder.BackgroundColor3 = Color3.fromRGB(40,40,40)
		holder.Text = ""
		holder.Parent = container
		Instance.new("UICorner", holder).CornerRadius = UDim.new(0,8)

		local label = Instance.new("TextLabel")
		label.Text = text
		label.Size = UDim2.new(1, -50, 1, 0)
		label.Position = UDim2.fromOffset(10, 0)
		label.BackgroundTransparency = 1
		label.TextColor3 = Color3.fromRGB(255,255,255)
		label.Font = Enum.Font.Gotham
		label.TextSize = 12
		label.TextXAlignment = Left
		label.Parent = holder

		local indicator = Instance.new("Frame")
		indicator.Size = UDim2.fromOffset(16,16)
		indicator.Position = UDim2.fromScale(1,0.5)
		indicator.AnchorPoint = Vector2.new(1,0.5)
		indicator.BackgroundColor3 = state and Color3.fromRGB(0,170,255) or Color3.fromRGB(70,70,70)
		indicator.Parent = holder
		Instance.new("UICorner", indicator).CornerRadius = UDim.new(0,4)

		holder.MouseButton1Click:Connect(function()
			state = not state
			indicator.BackgroundColor3 =
				state and Color3.fromRGB(0,170,255) or Color3.fromRGB(70,70,70)
			if callback then callback(state) end
		end)
	end

	return Window
end

return Library
