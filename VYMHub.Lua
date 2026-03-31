local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")


local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaMobile"
ScreenGui.Parent = gui
ScreenGui.ResetOnSpawn = false

local MainBtn = Instance.new("TextButton")
MainBtn.Name = "MainBtn"
MainBtn.Parent = ScreenGui
MainBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
MainBtn.Position = UDim2.new(0, 20, 0.5, -50)
MainBtn.Size = UDim2.new(0, 80, 0, 80)
MainBtn.Font = Enum.Font.GothamBold
MainBtn.Text = "🔥"
MainBtn.TextScaled = true
MainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(1, 40)
MainCorner.Parent = MainBtn

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 255, 0)
MainStroke.Thickness = 3
MainStroke.Parent = MainBtn

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 20)
FrameCorner.Parent = MainFrame

local FrameStroke = Instance.new("UIStroke")
FrameStroke.Color = Color3.fromRGB(0, 255, 255)
FrameStroke.Thickness = 2
FrameStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 20, 0, 15)
Title.Size = UDim2.new(1, -80, 0, 50)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 DELTA MOBILE 🔥"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Position = UDim2.new(1, -60, 0, 15)
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 20)
CloseCorner.Parent = CloseBtn

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.Position = UDim2.new(0, 20, 0, 80)
ScrollFrame.Size = UDim2.new(1, -40, 1, -100)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 255)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1200)

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = ScrollFrame
ListLayout.Padding = UDim.new(0, 12)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function createButton(text, icon, callback)
    local Btn = Instance.new("TextButton")
    Btn.Parent = ScrollFrame
    Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    Btn.Size = UDim2.new(1, 0, 0, 70)
    Btn.Font = Enum.Font.GothamBold
    Btn.Text = icon .. "  " .. text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextScaled = true
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 15)
    BtnCorner.Parent = Btn
    
    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = Color3.fromRGB(100, 100, 255)
    BtnStroke.Thickness = 1
    BtnStroke.Parent = Btn
    
    Btn.MouseButton1Click:Connect(callback)
    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 100)}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 60)}):Play()
    end)
end

local function createToggle(text, icon, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Parent = ScrollFrame
    Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    Frame.Size = UDim2.new(1, 0, 0, 70)
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 15)
    Corner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 20, 0, 0)
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = icon .. "  " .. text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextScaled = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Parent = Frame
    ToggleBtn.BackgroundColor3 = default and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    ToggleBtn.Position = UDim2.new(1, -60, 0.15, 0)
    ToggleBtn.Size = UDim2.new(0, 40, 0, 40)
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.Text = default and "ON" or "OFF"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.TextScaled = true
    
    local TCorner = Instance.new("UICorner")
    TCorner.CornerRadius = UDim.new(1, 20)
    TCorner.Parent = ToggleBtn
    
    local state = default
    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state
        ToggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        ToggleBtn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

-- ===========================================
-- الميزات الرئيسية (Copy Paste جاهزة)
-- ===========================================

-- 1️⃣ Combat
createToggle("السيف التلقائي", "⚔️", false, function(state)
    _G.AutoSword = state
    spawn(function()
        while _G.AutoSword do
            pcall(function()
                for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                    if enemy:FindFirstChild("HumanoidRootPart") then
                        player.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                    end
                end
            end)
            wait(0.1)
        end
    end)
end)

createButton("هجوم جماعي", "💥", function()
    for i = 1, 50 do
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
    end
end)

-- 2️⃣ Auto Farm
createToggle("زراعة البوكي", "💰", false, function(state)
    _G.AutoBounty = state
end)

createToggle("زراعة الفاكهة", "🍎", false, function(state)
    _G.AutoFruit = state
end)

-- 3️⃣ Player Hacks
createToggle("الطيران", "✈️", false, function(state)
    _G.Fly = state
    if state then
        local char = player.Character
        local root = char.HumanoidRootPart
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(4000, 4000, 4000)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = root
        
        spawn(function()
            while _G.Fly and char.Parent do
                bv.Velocity = root.CFrame.LookVector * 50
                wait()
            end
            bv:Destroy()
        end)
    end
end)

createToggle("لا موت", "🛡️", false, function(state)
    _G.GodMode = state
    spawn(function()
        while _G.GodMode do
            if player.Character then
                player.Character.Humanoid.Health = 100
            end
            wait()
        end
    end)
end)

-- 4️⃣ Teleport
createButton("التاجر", "🛒", function()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(-3241, 44, -75)
end)

createButton("الجزيرة 1", "🏝️", function()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0)
end)

createButton("القرية", "🏘️", function()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(-500, 50, 100)
end)

-- 5️⃣ Items
createButton("فاكهة أسطورية", "🍌", function()
    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseFruit", "Leopard")
end)

createButton("سحب الأكياس", "🎒", function()
    for _, bag in pairs(workspace:GetChildren()) do
        if bag.Name == "Bag" then
            firetouchinterest(player.Character.HumanoidRootPart, bag.Handle, 0)
        end
    end
end)

-- 6️⃣ Speed & Jump
createButton("سرعة 500", "⚡", function()
    player.Character.Humanoid.WalkSpeed = 500
end)

createButton("قفز 200", "🦘", function()
    player.Character.Humanoid.JumpPower = 200
end)

MainBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- تحديث حجم الـ Scroll
ListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 20)
end)

-- رسالة الترحيب
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🔥 Delta Mobile Hub";
    Text = "تم تحميل السكريبت بنجاح! اضغط على 🔥";
    Duration = 5;
})

print("🔥 Delta Mobile Hub Loaded! اضغط على الزر الأحمر 🔥")
