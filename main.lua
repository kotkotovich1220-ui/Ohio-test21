main.lua
--[[
    Optimized Silent Aim + ESP Script for Ohio (Xeno Executor)
    With UI window and individual toggles for each feature
]]

-- Check if game is loaded
if not game:IsLoaded() then game.Loaded:Wait() end

-- Create UI Library (lightweight, no external dependencies)
local Library = {}
local UIS = game:GetService("UserInputService")

-- Main Window
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OhioScriptUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "Ohio Script v2.0"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = TitleBar

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 14
CloseButton.Parent = TitleBar

-- Content Container
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 5
ContentFrame.Parent = MainFrame

-- Toggle Creation Function
function Library:CreateToggle(parent, text, default, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, -20, 0, 40)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = parent
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Size = UDim2.new(0.7, 0, 1, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = text
    ToggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleLabel.Font = Enum.Font.SourceSans
    ToggleLabel.TextSize = 14
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Position = UDim2.new(0, 10, 0, 0)
    ToggleLabel.Parent = ToggleFrame
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 50, 0, 30)
    ToggleButton.Position = UDim2.new(1, -60, 0.5, -15)
    ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(100, 100, 100)
    ToggleButton.Text = default and "ON" or "OFF"
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.Font = Enum.Font.SourceSansBold
    ToggleButton.TextSize = 12
    ToggleButton.Parent = ToggleFrame
    
    local enabled = default
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        ToggleButton.BackgroundColor3 = enabled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(100, 100, 100)
        ToggleButton.Text = enabled and "ON" or "OFF"
        callback(enabled)
    end)
    
    return ToggleFrame, function() return enabled end
end

-- Slider Creation Function
function Library:CreateSlider(parent, text, min, max, default, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(1, -20, 0, 50)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = parent
    
    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Size = UDim2.new(1, -10, 0, 20)
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Text = text .. ": " .. default
    SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    SliderLabel.Font = Enum.Font.SourceSans
    SliderLabel.TextSize = 13
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    SliderLabel.Parent = SliderFrame
    
    local SliderBar = Instance.new("Frame")
    SliderBar.Size = UDim2.new(1, -20, 0, 5)
    SliderBar.Position = UDim2.new(0, 10, 0, 35)
    SliderBar.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    SliderBar.BorderSizePixel = 0
    SliderBar.Parent = SliderFrame
    
    local SliderFill = Instance.new("Frame")
    SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    SliderFill.BorderSizePixel = 0
    SliderFill.Parent = SliderBar
    
    local SliderButton = Instance.new("TextButton")
    SliderButton.Size = UDim2.new(0, 20, 0, 20)
    SliderButton.Position = UDim2.new((default - min) / (max - min), -10, 0.5, -10)
    SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderButton.Text = ""
    SliderButton.Parent = SliderBar
    
    local dragging = false
    local value = default
    
    SliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local relativeX = math.clamp((input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
            value = min + (max - min) * relativeX
            value = math.floor(value * 10) / 10
            SliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
            SliderButton.Position = UDim2.new(relativeX, -10, 0.5, -10)
            SliderLabel.Text = text .. ": " .. value
            callback(value)
        end
    end)
    
    return SliderFrame
end

-- Dropdown Creation Function
function Library:CreateDropdown(parent, text, options, default, callback)
    local DropdownFrame = Instance.new("Frame")
    DropdownFrame.Size = UDim2.new(1, -20, 0, 40)
    DropdownFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    DropdownFrame.BorderSizePixel = 0
    DropdownFrame.Parent = parent
    
    local DropdownLabel = Instance.new("TextLabel")
    DropdownLabel.Size = UDim2.new(0.5, 0, 1, 0)
    DropdownLabel.BackgroundTransparency = 1
    DropdownLabel.Text = text
    DropdownLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropdownLabel.Font = Enum.Font.SourceSans
    DropdownLabel.TextSize = 13
    DropdownLabel.TextXAlignment = Enum.TextXAlignment.Left
    DropdownLabel.Position = UDim2.new(0, 10, 0, 0)
    DropdownLabel.Parent = DropdownFrame
    
    local DropdownButton = Instance.new("TextButton")
    DropdownButton.Size = UDim2.new(0.4, 0, 0, 30)
    DropdownButton.Position = UDim2.new(0.5, 0, 0.5, -15)
    DropdownButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    DropdownButton.Text = default
    DropdownButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropdownButton.Font = Enum.Font.SourceSans
    DropdownButton.TextSize = 12
    DropdownButton.Parent = DropdownFrame
    
    local selected = default
    
    DropdownButton.MouseButton1Click:Connect(function()
        local currentIndex = table.find(options, selected)
        currentIndex = (currentIndex or 0) % #options + 1
        selected = options[currentIndex]
        DropdownButton.Text = selected
        callback(selected)
    end)
    
    return DropdownFrame
end

-- ==========================================
-- SCRIPT SETTINGS
-- ==========================================
local Settings = {
    SilentAim = {
        Enabled = true,
        MaxDistance = 300,
        HitPart = "Head",
        Prediction = 0.15,
        TeamCheck = true,
        FOVSize = 180,
        ShowFOV = false
    },
    ESP = {
        Enabled = true,
        TeamCheck = true,
        ShowHealth = true,
        ShowDistance = true,
        ShowBoxes = false
    }
}

-- ==========================================
-- SILENT AIM LOGIC
-- ==========================================
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1
FOVCircle.Radius = Settings.SilentAim.FOVSize
FOVCircle.Color = Color3.fromRGB(255, 255, 255)
FOVCircle.Transparency = 0.5
FOVCircle.Visible = false

local function GetClosestTarget()
    if not Settings.SilentAim.Enabled then return nil end
    
    local LocalPlayer = game.Players.LocalPlayer
    local LocalCharacter = LocalPlayer.Character
    if not LocalCharacter then return nil end
    
    local LocalRoot = LocalCharacter:FindFirstChild("HumanoidRootPart")
    if not LocalRoot then return nil end
    
    local Closest = nil
    local ClosestDistance = Settings.SilentAim.MaxDistance
    
    for _, Player in ipairs(game.Players:GetPlayers()) do
        if Player ~= LocalPlayer then
            local Character = Player.Character
            if Character then
                if Settings.SilentAim.TeamCheck and LocalPlayer.Team and Player.Team == LocalPlayer.Team then
                    continue
                end
                
                local RootPart = Character:FindFirstChild("HumanoidRootPart")
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                
                if RootPart and Humanoid and Humanoid.Health > 0 then
                    local Distance = (RootPart.Position - LocalRoot.Position).Magnitude
                    
                    if Settings.SilentAim.ShowFOV and FOVCircle then
                        local ScreenPos, OnScreen = game.Workspace.CurrentCamera:WorldToScreenPoint(RootPart.Position)
                        if OnScreen then
                            local Center = Vector2.new(game.Workspace.CurrentCamera.ViewportSize.X / 2, game.Workspace.CurrentCamera.ViewportSize.Y / 2)
                            local ScreenDistance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - Center).Magnitude
                            if ScreenDistance > Settings.SilentAim.FOVSize then
                                continue
                            end
                        end
                    end
                    
                    if Distance < ClosestDistance then
                        Closest = Character
                        ClosestDistance = Distance
                    end
                end
            end
        end
    end
    
    return Closest
end

-- Hook for Silent Aim
local OldIndex = nil
OldIndex = hookmetamethod(game, "__index", function(self, Key)
    if not checkcaller() and Settings.SilentAim.Enabled then
        if Key == "Position" and typeof(self) == "Vector3" then
            local Target = GetClosestTarget()
            if Target then
                local TargetPart = Target:FindFirstChild(Settings.SilentAim.HitPart)
                if TargetPart then
                    local Velocity = TargetPart.Velocity or Vector3.new()
                    return TargetPart.Position + (Velocity * Settings.SilentAim.Prediction)
                end
            end
        end
    end
    return OldIndex(self, Key)
end)

-- ==========================================
-- ESP LOGIC
-- ==========================================
local ESPConnections = {}

local function CreateESP(Player)
    if not Player or not Player.Character then return end
    
    local Character = Player.Character
    local RootPart = Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    
    if not RootPart or not Humanoid then return end
    
    -- Remove old ESP if exists
    local OldESP = Character:FindFirstChild("ESP_GUI")
    if OldESP then OldESP:Destroy() end
    
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "ESP_GUI"
    BillboardGui.Size = UDim2.new(0, 200, 0, 50)
    BillboardGui.Adornee = RootPart
    BillboardGui.AlwaysOnTop = true
    BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
    BillboardGui.MaxDistance = 500
    BillboardGui.Enabled = Settings.ESP.Enabled
    
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.SourceSansBold
    TextLabel.TextStrokeTransparency = 0.5
    TextLabel.Parent = BillboardGui
    
    BillboardGui.Parent = Character
    
    local Connection
    Connection = game:GetService("RunService").RenderStepped:Connect(function()
        if not Player.Parent or not Player.Character or not RootPart.Parent then
            if BillboardGui then BillboardGui:Destroy() end
            Connection:Disconnect()
            return
        end
        
        if not Settings.ESP.Enabled then
            BillboardGui.Enabled = false
            return
        end
        
        BillboardGui.Enabled = true
        
        local IsEnemy = true
        if Settings.ESP.TeamCheck then
            local LocalPlayer = game.Players.LocalPlayer
            if LocalPlayer and LocalPlayer.Team then
                if Player.Team == LocalPlayer.Team then
                    IsEnemy = false
                end
            end
        end
        
        TextLabel.TextColor3 = IsEnemy and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
        
        local Info = Player.Name
        
        if Settings.ESP.ShowHealth then
            local Health = math.floor(Humanoid.Health)
            local MaxHealth = Humanoid.MaxHealth
            Info = Info .. "\n" .. Health .. "/" .. MaxHealth
        end
        
        if Settings.ESP.ShowDistance then
            local LocalCharacter = game.Players.LocalPlayer.Character
            if LocalCharacter and LocalCharacter:FindFirstChild("HumanoidRootPart") then
                local Distance = (RootPart.Position - LocalCharacter.HumanoidRootPart.Position).Magnitude
                Info = Info .. "\n" .. math.floor(Distance) .. " studs"
            end
        end
        
        TextLabel.Text = Info
    end)
    
    table.insert(ESPConnections, Connection)
end

-- Connect ESP for all players
for _, Player in ipairs(game.Players:GetPlayers()) do
    if Player ~= game.Players.LocalPlayer then
        if Player.Character then
            CreateESP(Player)
        end
        Player.CharacterAdded:Connect(function()
            CreateESP(Player)
        end)
    end
end

game.Players.PlayerAdded:Connect(function(Player)
    if Player ~= game.Players.LocalPlayer then
        Player.CharacterAdded:Connect(function()
            CreateESP(Player)
        end)
    end
end)

-- ==========================================
-- CREATE UI ELEMENTS
-- ==========================================
local y = 5

-- SILENT AIM SECTION
local SectionLabel1 = Instance.new("TextLabel")
SectionLabel1.Size = UDim2.new(1, -20, 0, 30)
SectionLabel1.Position = UDim2.new(0, 10, 0, y)
SectionLabel1.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SectionLabel1.Text = "SILENT AIM"
SectionLabel1.TextColor3 = Color3.fromRGB(255, 200, 0)
SectionLabel1.Font = Enum.Font.SourceSansBold
SectionLabel1.TextSize = 14
SectionLabel1.Parent = ContentFrame
y = y + 35

-- Silent Aim Toggle
Library:CreateToggle(ContentFrame, "Enable Silent Aim", Settings.SilentAim.Enabled, function(value)
    Settings.SilentAim.Enabled = value
end)
y = y + 45

-- Distance Slider
Library:CreateSlider(ContentFrame, "Max Distance", 50, 500, Settings.SilentAim.MaxDistance, function(value)
    Settings.SilentAim.MaxDistance = value
end)
y = y + 55

-- Hit Part Dropdown
Library:CreateDropdown(ContentFrame, "Hit Part", {"Head", "HumanoidRootPart", "Torso"}, Settings.SilentAim.HitPart, function(value)
    Settings.SilentAim.HitPart = value
end)
y = y + 45

-- Prediction Slider
Library:CreateSlider(ContentFrame, "Prediction", 0, 0.5, Settings.SilentAim.Prediction, function(value)
    Settings.SilentAim.Prediction = value
end)
y = y + 55

-- Team Check Toggle
Library:CreateToggle(ContentFrame, "Team Check", Settings.SilentAim.TeamCheck, function(value)
    Settings.SilentAim.TeamCheck = value
end)
y = y + 45

-- FOV Toggle
Library:CreateToggle(ContentFrame, "Show FOV Circle", Settings.SilentAim.ShowFOV, function(value)
    Settings.SilentAim.ShowFOV = value
    FOVCircle.Visible = value
end)
y = y + 45

-- FOV Size Slider
Library:CreateSlider(ContentFrame, "FOV Size", 50, 400, Settings.SilentAim.FOVSize, function(value)
    Settings.SilentAim.FOVSize = value
    FOVCircle.Radius = value
end)
y = y + 55

-- ESP SECTION
local SectionLabel2 = Instance.new("TextLabel")
SectionLabel2.Size = UDim2.new(1, -20, 0, 30)
SectionLabel2.Position = UDim2.new(0, 10, 0, y)
SectionLabel2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SectionLabel2.Text = "ESP"
SectionLabel2.TextColor3 = Color3.fromRGB(0, 200, 255)
SectionLabel2.Font = Enum.Font.SourceSansBold
SectionLabel2.TextSize = 14
SectionLabel2.Parent = ContentFrame
y = y + 35

-- ESP Toggle
Library:CreateToggle(ContentFrame, "Enable ESP", Settings.ESP.Enabled, function(value)
    Settings.ESP.Enabled = value
end)
y = y + 45

-- ESP Team Check Toggle
Library:CreateToggle(ContentFrame, "ESP Team Check", Settings.ESP.TeamCheck, function(value)
    Settings.ESP.TeamCheck = value
end)
y = y + 45

-- Health Toggle
Library:CreateToggle(ContentFrame, "Show Health", Settings.ESP.ShowHealth, function(value)
    Settings.ESP.ShowHealth = value
end)
y = y + 45

-- Distance Toggle
Library:CreateToggle(ContentFrame, "Show Distance", Settings.ESP.ShowDistance, function(value)
    Settings.ESP.ShowDistance = value
end)
y = y + 45

-- Set content size
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, y + 10)

-- Close Button functionality
CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    wait(0.5)
    MainFrame.Visible = true
end)

-- Update FOV circle
game:GetService("RunService").RenderStepped:Connect(function()
    if Settings.SilentAim.ShowFOV then
        FOVCircle.Visible = true
        FOVCircle.Position = game.Workspace.CurrentCamera.ViewportSize / 2
    else
        FOVCircle.Visible = false
    end
end)

-- Notification
game.StarterGui:SetCore("SendNotification", {
    Title = "Ohio Script v2.0",
    Text = "Loaded successfully! UI is ready.",
    Duration = 3
})

print("Ohio Script v2.0 loaded!")
