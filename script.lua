local player = game.Players.LocalPlayer
local re = game:GetService("ReplicatedStorage"):WaitForChild("Vrtx"):WaitForChild("Events"):WaitForChild("RE"):WaitForChild("tapButtonClick")

-- ====================
-- UI
-- ====================
local guiParent
pcall(function() guiParent = game:GetService("CoreGui") end)
if not guiParent then guiParent = player:WaitForChild("PlayerGui") end

if guiParent:FindFirstChild("AutoTapGUI") then
    guiParent.AutoTapGUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoTapGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = guiParent

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 160, 0, 80)
frame.Position = UDim2.new(0.5, -80, 0.15, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "💰 AUTO TAP"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.88, 0, 0, 38)
toggleBtn.Position = UDim2.new(0.06, 0, 0, 30)
toggleBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 15
toggleBtn.Text = "自动: 关"
toggleBtn.Parent = frame
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 8)

-- ====================
-- 逻辑
-- ====================
local isRunning = false
local thread = nil

toggleBtn.MouseButton1Click:Connect(function()
    if isRunning then
        isRunning = false
        toggleBtn.Text = "自动: 关"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    else
        isRunning = true
        toggleBtn.Text = "自动: 开"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 200, 80)

        thread = task.spawn(function()
            while isRunning do
                re:FireServer(8)
                task.wait(0.1)
            end
        end)
    end
end)

print("Auto Tap GUI 已加载！")
