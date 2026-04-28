--[[
    حقوق السكربت: قوطي (Gooti)
    وصف: سكربت نسخ أوامر أدمن سريع مع حماية وصورة جوجو
]]

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local GojoImage = Instance.new("ImageLabel")
local TargetBox = Instance.new("TextBox")
local StartButton = Instance.new("TextButton")
local StopButton = Instance.new("TextButton")
local StatusLabel = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local Credits = Instance.new("TextLabel")

-- إعدادات الشاشة والفتح والغلق
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "GojoAdmin_Gooti"

-- زر الفتح والغلق (Toggle Button)
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0, 10, 0.5, 0)
ToggleButton.Text = "GOJO"
ToggleButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.BorderSizePixel = 0

local visible = true
ToggleButton.MouseButton1Click:Connect(function()
    visible = not visible
    MainFrame.Visible = visible
end)

-- القائمة الرئيسية
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Size = UDim2.new(0, 320, 0, 520)
MainFrame.Position = UDim2.new(0.35, 0, 0.2, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

-- صورة جوجو
GojoImage.Parent = MainFrame
GojoImage.Size = UDim2.new(1, 0, 0.4, 0)
GojoImage.Image = "rbxassetid://6253634026"
GojoImage.BackgroundTransparency = 1

-- الحقوق (حقوق قوطي)
Credits.Parent = MainFrame
Credits.Size = UDim2.new(1, 0, 0.05, 0)
Credits.Position = UDim2.new(0, 0, 0.4, 0)
Credits.Text = "بواسطة: قوطي | Gooti الحقوق محفوظة"
Credits.TextColor3 = Color3.fromRGB(255, 255, 255)
Credits.BackgroundTransparency = 1
Credits.TextSize = 14

-- صندوق البحث
TargetBox.Parent = MainFrame
TargetBox.PlaceholderText = "اكتب أول حرفين من اسم اللاعب..."
TargetBox.Size = UDim2.new(0.9, 0, 0.07, 0)
TargetBox.Position = UDim2.new(0.05, 0, 0.48, 0)

-- الإكمال التلقائي لاسم اللاعب
TargetBox:GetPropertyChangedSignal("Text"):Connect(function()
    local input = TargetBox.Text:lower()
    if input ~= "" then
        for _, player in pairs(game.Players:GetPlayers()) do
            if player.Name:lower():sub(1, #input) == input then
                TargetBox.Text = player.Name
                break
            end
        end
    end
end)

-- قائمة الأوامر المطلوبة والمزيد
local attackCommands = {
    ":nv ", ":fling ", ":char miri ", ":ice ", ":jail ", 
    ":kill ", ":fly ", ":blind ", ":loopkill ", ":unwalkable ",
    ":fire ", ":explode ", ":clown ", ":punish "
}

local looping = false
local function secureSend(msg)
    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg, "All")
end

-- زر ابدأ النسخ
StartButton.Parent = MainFrame
StartButton.Text = "ابدأ النسخ (تخريب سريع 🔥)"
StartButton.BackgroundColor3 = Color3.fromRGB(75, 0, 130)
StartButton.Size = UDim2.new(0.9, 0, 0.08, 0)
StartButton.Position = UDim2.new(0.05, 0, 0.58, 0)
StartButton.TextColor3 = Color3.fromRGB(255, 255, 255)

StartButton.MouseButton1Click:Connect(function()
    if not looping then
        looping = true
        StatusLabel.Text = "جاري الهجوم.. النسخ شغال ✅"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        
        task.spawn(function()
            while looping do
                local target = TargetBox.Text
                if target ~= "" and target ~= game.Players.LocalPlayer.Name then
                    for _, cmd in pairs(attackCommands) do
                        if not looping then break end
                        secureSend(cmd .. target)
                        task.wait(0.03) -- سرعة خارقة جداً
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end)

-- زر إيقاف النسخ
StopButton.Parent = MainFrame
StopButton.Text = "إيقاف النسخ 🛑"
StopButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
StopButton.Size = UDim2.new(0.9, 0, 0.08, 0)
StopButton.Position = UDim2.new(0.05, 0, 0.68, 0)
StopButton.TextColor3 = Color3.fromRGB(255, 255, 255)

StopButton.MouseButton1Click:Connect(function()
    looping = false
    StatusLabel.Text = "الحالة: جاهز"
    StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
end)

-- حالة الحماية
StatusLabel.Parent = MainFrame
StatusLabel.Size = UDim2.new(1, 0, 0.1, 0)
StatusLabel.Position = UDim2.new(0, 0, 0.85, 0)
StatusLabel.Text = "الحماية مفعلة (حقوق قوطي)"
StatusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
