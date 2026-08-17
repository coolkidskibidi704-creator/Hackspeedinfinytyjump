--[[
    Script: Speed + Fly + Infinite Jump + Menu Toggle (Mobile)
    Chạm vào nút menu (góc trái trên) để mở/đóng
    Điều chỉnh: thanh trượt Speed và FlySpeed
--]]

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local humanoid = char:WaitForChild("Humanoid")

-- Trạng thái
local speedEnabled = false
local flyEnabled = false
local jumpEnabled = false
local speedValue = 50
local flySpeedValue = 80
local menuOpen = false

-- BodyVelocity cho fly
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
bv.Velocity = Vector3.new(0,0,0)

-- Tạo ScreenGui (scale cho mobile)
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

-- Nút menu (góc trái trên)
local menuBtn = Instance.new("ImageButton")
menuBtn.Size = UDim2.new(0, 60, 0, 60)
menuBtn.Position = UDim2.new(0.02, 0, 0.02, 0)
menuBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
menuBtn.BackgroundTransparency = 0.3
menuBtn.Image = "rbxassetid://6031094879" -- icon menu
menuBtn.Parent = screenGui

-- Frame menu chính (dạng danh sách dọc)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 340)
frame.Position = UDim2.new(0.02, 0, 0.12, 0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BackgroundTransparency = 0.15
frame.Visible = false
frame.Parent = screenGui

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "⚡ MENU HACK"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Button Speed
local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.9,0,0,45)
speedBtn.Position = UDim2.new(0.05,0,0.15,0)
speedBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
speedBtn.Text = "🚀 Speed: OFF"
speedBtn.TextColor3 = Color3.new(1,1,1)
speedBtn.TextScaled = true
speedBtn.Parent = frame
speedBtn.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    speedBtn.Text = speedEnabled and "🚀 Speed: ON" or "🚀 Speed: OFF"
end)

-- Thanh trượt Speed (TextBox nhập số)
local speedSlider = Instance.new("TextBox")
speedSlider.Size = UDim2.new(0.9,0,0,40)
speedSlider.Position = UDim2.new(0.05,0,0.32,0)
speedSlider.BackgroundColor3 = Color3.fromRGB(50,50,50)
speedSlider.Text = "Speed: 50"
speedSlider.TextColor3 = Color3.new(1,1,1)
speedSlider.TextScaled = true
speedSlider.ClearTextOnFocus = false
speedSlider.Parent = frame
speedSlider.FocusLost:Connect(function(enter)
    if enter then
        local val = tonumber(speedSlider.Text)
        if val and val > 0 then
            speedValue = val
            speedSlider.Text = "Speed: " .. val
        end
    end
end)

-- Button Fly
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.9,0,0,45)
flyBtn.Position = UDim2.new(0.05,0,0.48,0)
flyBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
flyBtn.Text = "✈️ Fly: OFF"
flyBtn.TextColor3 = Color3.new(1,1,1)
flyBtn.TextScaled = true
flyBtn.Parent = frame
flyBtn.MouseButton1Click:Connect(function()
    flyEnabled = not flyEnabled
    flyBtn.Text = flyEnabled and "✈️ Fly: ON" or "✈️ Fly: OFF"
    if flyEnabled then
        bv.Parent = hrp
    else
        bv.Parent = nil
    end
end)

-- Thanh trượt FlySpeed
local flySlider = Instance.new("TextBox")
flySlider.Size = UDim2.new(0.9,0,0,40)
flySlider.Position = UDim2.new(0.05,0,0.65,0)
flySlider.BackgroundColor3 = Color3.fromRGB(50,50,50)
flySlider.Text = "FlySpeed: 80"
flySlider.TextColor3 = Color3.new(1,1,1)
flySlider.TextScaled = true
flySlider.ClearTextOnFocus = false
flySlider.Parent = frame
flySlider.FocusLost:Connect(function(enter)
    if enter then
        local val = tonumber(flySlider.Text)
        if val and val > 0 then
            flySpeedValue = val
            flySlider.Text = "FlySpeed: " .. val
        end
    end
end)

-- Button Infinite Jump
local jumpBtn = Instance.new("TextButton")
jumpBtn.Size = UDim2.new(0.9,0,0,45)
jumpBtn.Position = UDim2.new(0.05,0,0.82,0)
jumpBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
jumpBtn.Text = "🦘 Jump: OFF"
jumpBtn.TextColor3 = Color3.new(1,1,1)
jumpBtn.TextScaled = true
jumpBtn.Parent = frame
jumpBtn.MouseButton1Click:Connect(function()
    jumpEnabled = not jumpEnabled
    jumpBtn.Text = jumpEnabled and "🦘 Jump: ON" or "🦘 Jump: OFF"
end)

-- Toggle menu khi nhấn nút
menuBtn.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    frame.Visible = menuOpen
end)

-- Vòng lặp chính
game:GetService("RunService").Heartbeat:Connect(function(dt)
    -- Speed
    if speedEnabled and humanoid then
        humanoid.WalkSpeed = speedValue
    elseif humanoid then
        humanoid.WalkSpeed = 16
    end

    -- Fly (điều khiển bằng Touch)
    if flyEnabled and hrp then
        local moveDir = Vector3.new(0,0,0)
        local uis = game:GetService("UserInputService")
        -- Các phím ảo trên mobile: dùng Touch và phím mặc định
        if uis:IsKeyDown(Enum.KeyCode.W) or uis:IsKeyDown(Enum.KeyCode.Up) then
            moveDir = moveDir + hrp.CFrame.LookVector
        end
        if uis:IsKeyDown(Enum.KeyCode.S) or uis:IsKeyDown(Enum.KeyCode.Down) then
            moveDir = moveDir - hrp.CFrame.LookVector
        end
        if uis:IsKeyDown(Enum.KeyCode.A) or uis:IsKeyDown(Enum.KeyCode.Left) then
            moveDir = moveDir - hrp.CFrame.RightVector
        end
        if uis:IsKeyDown(Enum.KeyCode.D) or uis:IsKeyDown(Enum.KeyCode.Right) then
            moveDir = moveDir + hrp.CFrame.RightVector
        end
        if uis:IsKeyDown(Enum.KeyCode.Space) then
            moveDir = moveDir + Vector3.new(0,1,0)
        end
        if uis:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDir = moveDir - Vector3.new(0,1,0)
        end
        if moveDir.Magnitude > 0 then
            moveDir = moveDir.Unit * flySpeedValue
        else
            moveDir = Vector3.new(0,0,0)
        end
        bv.Velocity = moveDir
    end

    -- Infinite Jump (bắt sự kiện Jump trên mobile)
    if jumpEnabled and humanoid then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        -- Cho phép nhảy liên tục khi chạm nút Jump trên màn hình
        game:GetService("UserInputService").JumpRequest:Connect(function()
            if humanoid and humanoid:GetState() ~= Enum.HumanoidStateType.Jumping then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end
end)

-- Xử lý respawn
player.CharacterAdded:Connect(function(newChar)
    char = newChar
    hrp = char:WaitForChild("HumanoidRootPart")
    humanoid = char:WaitForChild("Humanoid")
    if flyEnabled then
        bv.Parent = hrp
    end
end)

-- Cập nhật menu khi frame bị đóng/mở
frame.ChildAdded:Connect(function(child)
    if child:IsA("TextButton") then
        child.AutoButtonColor = false
    end
end)
