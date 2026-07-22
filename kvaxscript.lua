local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

-- По дефолту ставим 1.00 (оригинальный экран)
getgenv().Resolution = getgenv().Resolution or { [".gg/scripters"] = 1.00 }

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ResolutionMenuGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 220, 0, 110)
MainFrame.Position = UDim2.new(0.5, -110, 0.4, -55)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 130, 0, 30)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "By tgk: KvaxRoblox"
TitleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

-- Кнопка быстрого ресета (R)
local ResetButton = Instance.new("TextButton")
ResetButton.Size = UDim2.new(0, 30, 0, 30)
ResetButton.Position = UDim2.new(1, -65, 0, 0)
ResetButton.BackgroundTransparency = 1
ResetButton.Text = "R"
ResetButton.TextColor3 = Color3.fromRGB(0, 120, 255)
ResetButton.Font = Enum.Font.SourceSansBold
ResetButton.TextSize = 16
ResetButton.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 30, 0, 30)
ToggleButton.Position = UDim2.new(1, -35, 0, 0)
ToggleButton.BackgroundTransparency = 1
ToggleButton.Text = "—"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 16
ToggleButton.Parent = MainFrame

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local ValueLabel = Instance.new("TextLabel")
ValueLabel.Size = UDim2.new(1, 0, 0, 20)
ValueLabel.Position = UDim2.new(0, 0, 0, 5)
ValueLabel.BackgroundTransparency = 1
ValueLabel.Text = "Resolution: " .. string.format("%.2f", getgenv().Resolution[".gg/scripters"])
ValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
ValueLabel.Font = Enum.Font.SourceSans
ValueLabel.TextSize = 14
ValueLabel.Parent = ContentFrame

local SliderBar = Instance.new("TextButton")
SliderBar.Name = "SliderBar"
SliderBar.Size = UDim2.new(0, 180, 0, 24)
SliderBar.Position = UDim2.new(0.5, -90, 0, 30)
SliderBar.BackgroundTransparency = 1
SliderBar.Text = ""
SliderBar.Parent = ContentFrame

local SliderVisualLine = Instance.new("Frame")
SliderVisualLine.Size = UDim2.new(1, 0, 0, 8)
SliderVisualLine.Position = UDim2.new(0, 0, 0.5, -4)
SliderVisualLine.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SliderVisualLine.BorderSizePixel = 0
SliderVisualLine.Parent = SliderBar

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(0, 4)
BarCorner.Parent = SliderVisualLine

local SliderFill = Instance.new("Frame")
SliderFill.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderVisualLine

local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(0, 4)
FillCorner.Parent = SliderFill

local SliderButton = Instance.new("Frame")
SliderButton.Size = UDim2.new(0, 16, 0, 16)
SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton.BorderSizePixel = 0
SliderButton.Parent = SliderVisualLine

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(1, 0)
ButtonCorner.Parent = SliderButton

-- Диапазон ползунка строго от 0.30 до 1.00
local minRes = 0.30
local maxRes = 1.00
local dragging = false

local function updateSlider(inputPositionX)
    local percentage = math.clamp((inputPositionX - SliderVisualLine.AbsolutePosition.X) / SliderVisualLine.AbsoluteSize.X, 0, 1)
    local actualRes = minRes + (percentage * (maxRes - minRes))
    actualRes = math.round(actualRes * 100) / 100
    
    getgenv().Resolution[".gg/scripters"] = actualRes
    ValueLabel.Text = "Resolution: " .. string.format("%.2f", actualRes)
    
    local visualRatio = (actualRes - minRes) / (maxRes - minRes)
    SliderButton.Position = UDim2.new(visualRatio, -8, 0.5, -8)
    SliderFill.Size = UDim2.new(visualRatio, 0, 1, 0)
end

-- Функция для принудительного сброса на 1.00
local function resetToDefault()
    getgenv().Resolution[".gg/scripters"] = 1.00
    ValueLabel.Text = "Resolution: 1.00"
    SliderButton.Position = UDim2.new(1, -8, 0.5, -8)
    SliderFill.Size = UDim2.new(1, 0, 1, 0)
end

local startRatio = (getgenv().Resolution[".gg/scripters"] - minRes) / (maxRes - minRes)
SliderButton.Position = UDim2.new(startRatio, -8, 0.5, -8)
SliderFill.Size = UDim2.new(startRatio, 0, 1, 0)

-- Логика нажатия на кнопку сброса
ResetButton.MouseButton1Click:Connect(resetToDefault)

SliderBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        updateSlider(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateSlider(input.Position.X)
    end
end)

ToggleButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        ContentFrame.Visible = false
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 30), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
        ToggleButton.Text = "+"
    else
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 110), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
        task.wait(0.1)
        ContentFrame.Visible = true
        ToggleButton.Text = "—"
    end
end)

-- Чистый рендер только под растяг (Y) без сбросов
if getgenv().gg_scripters_active == nil then
    getgenv().gg_scripters_active = true
    
    RunService.RenderStepped:Connect(function()
        local res = getgenv().Resolution[".gg/scripters"]
        Camera = workspace.CurrentCamera
        
        if Camera and res ~= 1.00 then
            local lookCFrame = CFrame.lookAt(Camera.CFrame.Position, Camera.CFrame.Position + Camera.CFrame.LookVector)
            Camera.CFrame = lookCFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, res, 0, 0, 0, 1)
        end
    end)
end
getgenv().gg_scripters = "Aori0001"
