local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local NoclipGui = Instance.new("ScreenGui")
NoclipGui.Parent = CoreGui
NoclipGui.Name = "Noclip"

-- ===== NÚT MỞ UI =====
local OpenButton = Instance.new("TextButton")
OpenButton.Parent = NoclipGui
OpenButton.Size = UDim2.new(0,100,0,40)
OpenButton.Position = UDim2.new(0,20,0.5,-20)
OpenButton.BackgroundColor3 = Color3.fromRGB(80,80,80)
OpenButton.TextColor3 = Color3.new(1,1,1)
OpenButton.BorderSizePixel = 0
OpenButton.Text = "Open script"

-- ===== FRAME CHÍNH =====
local Main = Instance.new("Frame")
Main.Parent = NoclipGui
Main.Size = UDim2.new(0,200,0,140)
Main.Position = UDim2.new(0.5,-100,0.5,-70)
Main.BackgroundColor3 = Color3.fromRGB(45,45,45)
Main.Visible = false
Main.Active = true
Main.Draggable = true
Main.BorderSizePixel = 0

-- Bo góc
local corner = Instance.new("UICorner", Main)
corner.CornerRadius = UDim.new(0,12)

-- ===== TITLE =====
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundColor3 = Color3.fromRGB(65,65,65)
Title.Text = "Noclip"
Title.TextColor3 = Color3.new(1,1,1)
Title.BorderSizePixel = 0
Instance.new("UICorner", Title).CornerRadius = UDim.new(0,12)

-- ===== TOGGLE BUTTON =====
local Toggle = Instance.new("TextButton")
Toggle.Parent = Main
Toggle.Size = UDim2.new(0,160,0,40)
Toggle.Position = UDim2.new(0.5,-80,0.5,-10)
Toggle.BackgroundColor3 = Color3.fromRGB(90,90,90)
Toggle.Text = "OFF"
Toggle.TextColor3 = Color3.new(1,1,1)
Toggle.BorderSizePixel = 0
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0,10)

-- ===== CLOSE BUTTON =====
local Close = Instance.new("TextButton")
Close.Parent = Main
Close.Size = UDim2.new(0,30,0,30)
Close.Position = UDim2.new(1,-35,0,5)
Close.BackgroundColor3 = Color3.fromRGB(100,100,100)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.BorderSizePixel = 0
Instance.new("UICorner", Close).CornerRadius = UDim.new(0,8)
-- ===== CREDIT TEXT =====
local Credit = Instance.new("TextLabel")
Credit.Parent = Main
Credit.Size = UDim2.new(1,0,0,20)
Credit.Position = UDim2.new(0,0,1,-20)
Credit.BackgroundTransparency = 1
Credit.Text = "Made by ducskibidi"
Credit.TextColor3 = Color3.fromRGB(180,180,180)
Credit.TextSize = 14
Credit.Font = Enum.Font.SourceSans
-- ===== LOGIC =====
local noclip = false

OpenButton.MouseButton1Click:Connect(function()
	Main.Visible = not Main.Visible
end)

Close.MouseButton1Click:Connect(function()
	Main.Visible = false
end)

Toggle.MouseButton1Click:Connect(function()
	noclip = not noclip
	
	if noclip then
		Toggle.Text = "ON"
		Toggle.BackgroundColor3 = Color3.fromRGB(120,120,120)
	else
		Toggle.Text = "OFF"
		Toggle.BackgroundColor3 = Color3.fromRGB(90,90,90)
	end
end)

RunService.Heartbeat:Connect(function()
	if noclip then
		for _, player in pairs(Players:GetPlayers()) do
			if player.Character then
				for _, part in pairs(player.Character:GetDescendants()) do
					if part:IsA("BasePart") then
						part.CanCollide = false
					end
				end
			end
		end
	end
end)
