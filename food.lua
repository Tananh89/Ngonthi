-- Guess My Food - Simple Mobile GUI
-- Executor: Delta

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Xóa GUI cũ nếu có
pcall(function()
    player.PlayerGui.FoodHelper:Destroy()
end)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "FoodHelper"
gui.Parent = player.PlayerGui
gui.ResetOnSpawn = false

-- Main Frame
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 180, 0, 90)
frame.Position = UDim2.new(0.05, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

-- Bo góc
local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,12)

-- Title
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,25)
title.BackgroundTransparency = 1
title.Text = "🍔 Food Helper"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 14

-- Food Name
local foodLabel = Instance.new("TextLabel")
foodLabel.Parent = frame
foodLabel.Position = UDim2.new(0,10,0,30)
foodLabel.Size = UDim2.new(1,-20,0,25)
foodLabel.BackgroundTransparency = 1
foodLabel.Text = "Món ăn: ???"
foodLabel.TextColor3 = Color3.fromRGB(0,255,100)
foodLabel.Font = Enum.Font.Gotham
foodLabel.TextScaled = true

-- Toggle Button
local toggle = Instance.new("TextButton")
toggle.Parent = frame
toggle.Position = UDim2.new(0.1,0,0.68,0)
toggle.Size = UDim2.new(0.8,0,0,22)
toggle.Text = "Bật"
toggle.BackgroundColor3 = Color3.fromRGB(40,170,40)
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 14

local toggleCorner = Instance.new("UICorner", toggle)
toggleCorner.CornerRadius = UDim.new(0,8)

-- Resize Button
local resize = Instance.new("TextButton")
resize.Parent = frame
resize.Size = UDim2.new(0,22,0,22)
resize.Position = UDim2.new(1,-25,0,3)
resize.Text = "+"
resize.BackgroundColor3 = Color3.fromRGB(60,60,60)
resize.TextColor3 = Color3.new(1,1,1)

local resizeCorner = Instance.new("UICorner", resize)
resizeCorner.CornerRadius = UDim.new(1,0)

local enabled = false
local small = false

-- Resize GUI
resize.MouseButton1Click:Connect(function()
    small = not small

    if small then
        frame.Size = UDim2.new(0,120,0,50)
        foodLabel.Visible = false
        toggle.Visible = false
        resize.Text = "-"
    else
        frame.Size = UDim2.new(0,180,0,90)
        foodLabel.Visible = true
        toggle.Visible = true
        resize.Text = "+"
    end
end)

-- Toggle
toggle.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        toggle.Text = "Dừng"
        toggle.BackgroundColor3 = Color3.fromRGB(200,50,50)
    else
        toggle.Text = "Bật"
        toggle.BackgroundColor3 = Color3.fromRGB(40,170,40)
    end
end)

-- Tìm tên món ăn
task.spawn(function()
    while task.wait(1) do
        if enabled then
            pcall(function()

                -- Tự quét text trong game
                for _,v in pairs(workspace:GetDescendants()) do
                    if v:IsA("TextLabel") or v:IsA("TextBox") then
                        local txt = tostring(v.Text)

                        if #txt > 2 and #txt < 40 then
                            foodLabel.Text = "Món: "..txt
                        end
                    end
                end

            end)
        end
    end
end)