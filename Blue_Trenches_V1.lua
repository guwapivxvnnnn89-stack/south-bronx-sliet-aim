-- BLUE TRENCHES V1
-- Cosmetic interface demo only.
-- For a Roblox experience you own or have permission to modify.
-- The buttons below only change their displayed state; they do not farm,
-- aim at players, alter gameplay, or bypass Roblox protections.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
if not player then
    warn("BLUE TRENCHES: Run this from a client LocalScript.")
    return
end

local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("BlueTrenchesV1")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "BlueTrenchesV1"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(238, 190)
main.Position = UDim2.new(0.5, -119, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(10, 12, 19)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 11)
mainCorner.Parent = main

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(0, 145, 255)
outline.Thickness = 1.7
outline.Parent = main

local top = Instance.new("Frame")
top.Name = "TopBar"
top.Size = UDim2.new(1, 0, 0, 42)
top.BackgroundColor3 = Color3.fromRGB(15, 24, 39)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 11)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -48, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "BLUE TRENCHES"
title.TextColor3 = Color3.fromRGB(55, 175, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(28, 26)
close.Position = UDim2.new(1, -35, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(25, 48, 73)
close.Text = "×"
close.TextColor3 = Color3.fromRGB(220, 240, 255)
close.Font = Enum.Font.GothamBold
close.TextSize = 20
close.AutoButtonColor = true
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)

local function makeToggle(labelText, y)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Name = labelText:gsub("%s+", "") .. "Toggle"
    button.Size = UDim2.new(1, -24, 0, 34)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Color3.fromRGB(20, 31, 47)
    button.BorderSizePixel = 0
    button.Text = labelText .. "  [ OFF ]"
    button.TextColor3 = Color3.fromRGB(225, 237, 250)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 12
    button.Parent = main
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Color = Color3.fromRGB(0, 105, 190)
    buttonStroke.Thickness = 1
    buttonStroke.Parent = button

    button.Activated:Connect(function()
        enabled = not enabled
        button.Text = labelText .. (enabled and "  [ ON ]" or "  [ OFF ]")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(0, 75, 135)
            or Color3.fromRGB(20, 31, 47)
    end)

    return button
end

makeToggle("Aim Trainer UI", 55)
makeToggle("Farm UI", 97)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(1, -24, 0, 26)
minimize.Position = UDim2.fromOffset(12, 141)
minimize.BackgroundColor3 = Color3.fromRGB(15, 42, 67)
minimize.BorderSizePixel = 0
minimize.Text = "MINIMIZE"
minimize.TextColor3 = Color3.fromRGB(100, 195, 255)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 11
minimize.Parent = main
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 6)

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    main.Size = minimized and UDim2.fromOffset(238, 42) or UDim2.fromOffset(238, 190)
    minimize.Visible = not minimized
    for _, child in ipairs(main:GetChildren()) do
        if child ~= top and child ~= outline and child ~= minimize then
            if child:IsA("GuiObject") then
                child.Visible = not minimized
            end
        end
    end
    title.Text = minimized and "BLUE TRENCHES  •  TAP TO RESTORE" or "BLUE TRENCHES"
end)

top.InputBegan:Connect(function(input)
    local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
    local isTouch = input.UserInputType == Enum.UserInputType.Touch
    if not isMouse and not isTouch then
        return
    end

    if minimized then
        minimized = false
        main.Size = UDim2.fromOffset(238, 190)
        minimize.Visible = true
        for _, child in ipairs(main:GetChildren()) do
            if child ~= top and child ~= outline and child ~= minimize then
                if child:IsA("GuiObject") then
                    child.Visible = true
                end
            end
        end
        title.Text = "BLUE TRENCHES"
        return
    end

    local startPosition = main.Position
    local startPoint = input.Position
    local moveConnection
    local endConnection

    moveConnection = UserInputService.InputChanged:Connect(function(changed)
        if changed.UserInputType ~= input.UserInputType then
            return
        end

        local delta = changed.Position - startPoint
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end)

    endConnection = UserInputService.InputEnded:Connect(function(ended)
        if ended.UserInputType == input.UserInputType then
            if moveConnection then moveConnection:Disconnect() end
            if endConnection then endConnection:Disconnect() end
        end
    end)
end)

close.Activated:Connect(function()
    gui.Enabled = false
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or input.KeyCode ~= Enum.KeyCode.RightShift then
        return
    end

    gui.Enabled = not gui.Enabled
end)
