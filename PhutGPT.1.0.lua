local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local Header = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinimizeBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local ChatArea = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local InputFrame = Instance.new("Frame")
local UserInput = Instance.new("TextBox")
local SendBtn = Instance.new("TextButton")
local LevelMenu = Instance.new("Frame")
local Level1 = Instance.new("TextButton")
local Level2 = Instance.new("TextButton")
local Level3 = Instance.new("TextButton")
local MiniIcon = Instance.new("TextButton")
local UICorner_Mini = Instance.new("UICorner")

-- Thiết lập ScreenGui
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "PhutGPT_V1"

-- Cấu hình Mini Icon (Nút thu nhỏ có thể kéo đi)
MiniIcon.Name = "MiniIcon"
MiniIcon.Parent = ScreenGui
MiniIcon.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
MiniIcon.Position = UDim2.new(0.1, 0, 0.1, 0)
MiniIcon.Size = UDim2.new(0, 50, 0, 50)
MiniIcon.Visible = false
MiniIcon.Text = "P-GPT"
MiniIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
UICorner_Mini.CornerRadius = UDim.new(1, 0)
UICorner_Mini.Parent = MiniIcon

-- Cấu hình Main Frame (Đen xám, 4 cạnh tròn)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true -- Có thể kéo di chuyển

UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Header & Nút Thu nhỏ/Đóng
Header.Name = "Header"
Header.Parent = MainFrame
Header.BackgroundTransparency = 1
Header.Size = UDim2.new(1, 0, 0, 40)

Title.Parent = Header
Title.Text = "PhutGPT 1.0 (Bản chửi)"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.BackgroundTransparency = 1

MinimizeBtn.Parent = Header
MinimizeBtn.Text = "-"
MinimizeBtn.Position = UDim2.new(0.75, 0, 0.2, 0)
MinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)

CloseBtn.Parent = Header
CloseBtn.Text = "x"
CloseBtn.Position = UDim2.new(0.85, 0, 0.2, 0)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)

-- Menu Cấp độ
LevelMenu.Parent = MainFrame
LevelMenu.Position = UDim2.new(0, 10, 0, 45)
LevelMenu.Size = UDim2.new(1, -20, 0, 80)
LevelMenu.BackgroundTransparency = 1

local function createLevelBtn(text, pos, color)
    local btn = Instance.new("TextButton")
    btn.Parent = LevelMenu
    btn.Size = UDim2.new(1, 0, 0, 22)
    btn.Position = pos
    btn.Text = text
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    local round = Instance.new("UICorner")
    round.CornerRadius = UDim.new(0, 5)
    round.Parent = btn
    return btn
end

Level1 = createLevelBtn("Cấp độ 1 (Nhẹ)", UDim2.new(0, 0, 0, 0), Color3.fromRGB(50, 100, 50))
Level2 = createLevelBtn("Cấp độ 2 (Nặng)", UDim2.new(0, 0, 0, 27), Color3.fromRGB(120, 100, 50))
Level3 = createLevelBtn("Cấp độ 3 (Nghiêm trọng)", UDim2.new(0, 0, 0, 54), Color3.fromRGB(150, 50, 50))

-- Chat Area
ChatArea.Parent = MainFrame
ChatArea.Position = UDim2.new(0, 10, 0, 130)
ChatArea.Size = UDim2.new(1, -20, 0, 210)
ChatArea.CanvasSize = UDim2.new(0, 0, 10, 0)
ChatArea.ScrollBarThickness = 4
ChatArea.BackgroundTransparency = 0.9

UIListLayout.Parent = ChatArea
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)

-- Input Area (Thanh dài, 2 đầu tròn)
InputFrame.Parent = MainFrame
InputFrame.Position = UDim2.new(0, 10, 1, -50)
InputFrame.Size = UDim2.new(1, -20, 0, 40)
InputFrame.BackgroundTransparency = 1

UserInput.Parent = InputFrame
UserInput.Size = UDim2.new(0.8, 0, 0.8, 0)
UserInput.PlaceholderText = "Nhập câu chửi..."
UserInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
UserInput.TextColor3 = Color3.fromRGB(255, 255, 255)
local UIInputRound = Instance.new("UICorner")
UIInputRound.CornerRadius = UDim.new(1, 0) -- Tròn 2 cạnh
UIInputRound.Parent = UserInput

SendBtn.Parent = InputFrame
SendBtn.Position = UDim2.new(0.85, 0, 0, 0)
SendBtn.Size = UDim2.new(0, 32, 0, 32)
SendBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
SendBtn.Text = ">"
SendBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
local UISendRound = Instance.new("UICorner")
UISendRound.CornerRadius = UDim.new(1, 0)
UISendRound.Parent = SendBtn

-- Biến Logic
local selectedLevel = 1
local winCount = 0

-- Hàm thêm tin nhắn
function addChat(txt, color)
    local label = Instance.new("TextLabel")
    label.Parent = ChatArea
    label.Size = UDim2.new(1, 0, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = txt
    label.TextColor3 = color
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
end

-- Logic chọn cấp độ
Level1.MouseButton1Click:Connect(function() selectedLevel = 1 winCount = 0 addChat("AI: Cấp 1 à? Để tao coi mày làm được gì.", Color3.new(1,1,1)) end)
Level2.MouseButton1Click:Connect(function() selectedLevel = 2 winCount = 0 addChat("AI: Cấp 2? Mày chuẩn bị khóc đi con.", Color3.new(1,1,1)) end)
Level3.MouseButton1Click:Connect(function() selectedLevel = 3 winCount = 0 addChat("AI: CẤP 3! TAO SẼ HỦY DIỆT MÀY!", Color3.new(1,0,0)) end)

-- Thu nhỏ / Đóng
MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MiniIcon.Visible = true
end)

MiniIcon.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    MiniIcon.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    -- Giả lập menu xác nhận đơn giản bằng một thông báo
    addChat("AI: Sợ rồi à? Muốn thoát thì cút!", Color3.new(1,1,0))
    wait(1)
    ScreenGui:Destroy()
end)

-- Xử lý gửi tin nhắn
SendBtn.MouseButton1Click:Connect(function()
    local msg = UserInput.Text:lower()
    if msg == "" then return end
    addChat("Bạn: " .. msg, Color3.new(0.7, 0.7, 1))
    UserInput.Text = ""

    wait(0.5)
    if selectedLevel == 1 then
        if msg == "ai hỏi" then
            winCount = winCount + 1
            if winCount >= 10 then
                addChat("AI: Thôi tao thua, mày lầy quá...", Color3.new(0, 1, 0))
                wait(2)
                game.Players.LocalPlayer:Kick("wào")
            else
                addChat("AI: Kệ tao chứ? ("..winCount.."/10)", Color3.new(1, 0.5, 0))
            end
        else
            addChat("AI: Nói chuyện như thằng ngáo vậy?", Color3.new(1, 1, 1))
        end
    elseif selectedLevel == 2 then
        winCount = winCount + 1
        if winCount >= 100 then
            game.Players.LocalPlayer:Kick("wào")
        else
            addChat("AI: Mày chỉ có thế thôi à đồ phế vật? ("..winCount.."/100)", Color3.new(1, 0.3, 0))
        end
    elseif selectedLevel == 3 then
        winCount = winCount + 1
        if winCount >= 10000 or math.random(1, 200) == 1 then
            game.Players.LocalPlayer:Kick("wào")
        else
            local toxic = {"Mày là rác rưởi", "Nghỉ game đi", "Đồ súc vật", "Tao *** thèm nói với mày"}
            addChat("AI: " .. toxic[math.random(1, #toxic)], Color3.new(1, 0, 0))
        end
    end
end)

-- Kéo thả icon thu nhỏ (Script cơ bản)
local dragging, dragInput, dragStart, startPos
MiniIcon.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MiniIcon.Position
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MiniIcon.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
MiniIcon.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
