repeat task.wait() until game:IsLoaded()

local gui = script.Parent
gui.IgnoreGuiInset = true -- fullscreen without top bar gap

-- Fullscreen black background
local black = Instance.new("Frame")
black.AnchorPoint = Vector2.new(0.5, 0.5)
black.Position = UDim2.new(0.5, 0, 0.5, 0)
black.Size = UDim2.new(1, 0, 1, 0)
black.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
black.BorderSizePixel = 0
black.Parent = gui

-- Centered bold text
local txt = Instance.new("TextLabel")
txt.AnchorPoint = Vector2.new(0.5, 0.5)
txt.Position = UDim2.new(0.5, 0, 0.42, 0)
txt.Size = UDim2.new(0.8, 0, 0.1, 0)
txt.BackgroundTransparency = 1
txt.TextColor3 = Color3.fromRGB(255, 255, 255)
txt.TextScaled = true
txt.Font = Enum.Font.GothamBold
txt.Parent = black

-- Percent text
local percentTxt = Instance.new("TextLabel")
percentTxt.AnchorPoint = Vector2.new(0.5, 0)
percentTxt.Position = UDim2.new(0.5, 0, 0.52, 0)
percentTxt.Size = UDim2.new(0.3, 0, 0.05, 0)
percentTxt.BackgroundTransparency = 1
percentTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
percentTxt.TextScaled = true
percentTxt.Font = Enum.Font.GothamBold
percentTxt.Text = "0%"
percentTxt.Parent = black

-- Loading bar background
local barBack = Instance.new("Frame")
barBack.AnchorPoint = Vector2.new(0.5, 0)
barBack.Position = UDim2.new(0.5, 0, 0.58, 0)
barBack.Size = UDim2.new(0.6, 0, 0.03, 0)
barBack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
barBack.BorderSizePixel = 0
		barBack.Parent = black

-- GREEN loading bar fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- GREEN
barFill.BorderSizePixel = 0
barFill.Parent = barBack

-- Loading animation
local baseText = "ADOPT ME SCRIPT☠️"
local dotCount = 0

for i = 1, 300 do -- 5 minutes
	dotCount = (dotCount % 3) + 1
	txt.Text = baseText .. string.rep(".", dotCount)

	local progress = i / 300
	local percent = math.floor(progress * 100)

	percentTxt.Text = percent .. "%"
	barFill.Size = UDim2.new(progress, 0, 1, 0)

	task.wait(0.5)
end

black:Destroy()
