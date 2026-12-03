-- SOHDEN HUB V2 - Key System & MM2 Role Scanner
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local FULL_KEY_LINK = "https://" .. "roaring-peony-76df8f" .. ".netlify.app"

if CoreGui:FindFirstChild("SohdenHub_KeySystem") then
    CoreGui.SohdenHub_KeySystem:Destroy()
end
if CoreGui:FindFirstChild("SohdenHub_MM2_Fix") then
    CoreGui.SohdenHub_MM2_Fix:Destroy()
end

local function LoadMainHub()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SohdenHub_MM2_Fix"
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 420, 0, 300)
    MainFrame.Position = UDim2.new(0.5, -210, 0.5, -150)
    MainFrame.BackgroundColor3 = Color3.fromRGB(16, 14, 24)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(110, 60, 220)
    MainStroke.Thickness = 1.5
    MainStroke.Parent = MainFrame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 45)
    Title.BackgroundTransparency = 1
    Title.Font = Enum.Font.GothamBold
    Title.Text = "SOHDEN HUB - MM2 ROLE DETECTOR"
    Title.TextColor3 = Color3.fromRGB(180, 130, 255)
    Title.TextSize = 15
    Title.Parent = MainFrame

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -38, 0, 8)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 60)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.Text = "✕"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.TextSize = 14
    CloseBtn.Parent = MainFrame

    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 6)
    CloseCorner.Parent = CloseBtn

    CloseBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    local ScanBtn = Instance.new("TextButton")
    ScanBtn.Size = UDim2.new(0.85, 0, 0, 45)
    ScanBtn.Position = UDim2.new(0.075, 0, 0.2, 0)
    ScanBtn.BackgroundColor3 = Color3.fromRGB(40, 32, 58)
    ScanBtn.Font = Enum.Font.GothamBold
    ScanBtn.Text = "ROLE SCANNER : OFF"
    ScanBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ScanBtn.TextSize = 14
    ScanBtn.Parent = MainFrame

    local ScanCorner = Instance.new("UICorner")
    ScanCorner.CornerRadius = UDim.new(0, 8)
    ScanCorner.Parent = ScanBtn

    local StatusLog = Instance.new("TextLabel")
    StatusLog.Size = UDim2.new(0.85, 0, 0, 140)
    StatusLog.Position = UDim2.new(0.075, 0, 0.42, 0)
    StatusLog.BackgroundColor3 = Color3.fromRGB(22, 18, 32)
    StatusLog.Font = Enum.Font.Code
    StatusLog.Text = "กดปุ่มเพื่อเริ่มสแกนบทบาทผู้เล่น..."
    StatusLog.TextColor3 = Color3.fromRGB(200, 200, 220)
    StatusLog.TextSize = 12
    StatusLog.TextXAlignment = Enum.TextXAlignment.Left
    StatusLog.TextYAlignment = Enum.TextYAlignment.Top
    StatusLog.TextWrapped = true
    StatusLog.Parent = MainFrame

    local LogCorner = Instance.new("UICorner")
    LogCorner.CornerRadius = UDim.new(0, 8)
    LogCorner.Parent = StatusLog

    local scanning = false

    ScanBtn.MouseButton1Click:Connect(function()
        scanning = not scanning
        if scanning then
            ScanBtn.BackgroundColor3 = Color3.fromRGB(110, 50, 220)
            ScanBtn.Text = "ROLE SCANNER : ON"
            task.spawn(function()
                while scanning do
                    local infoText = ""
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer then
                            local role = "Innocent (คนทั่วไป)"
                            local char = p.Character
                            local backpack = p:FindFirstChild("Backpack")
                            local hasKnife = (char and char:FindFirstChild("Knife")) or (backpack and backpack:FindFirstChild("Knife"))
                            local hasGun = (char and char:FindFirstChild("Gun")) or (backpack and backpack:FindFirstChild("Gun"))

                            if hasKnife then
                                role = "MURDERER (ฆาตกร 🔪)"
                            elseif hasGun then
                                role = "SHERIFF (ตำรวจ 🔫)"
                            end

                            infoText = infoText .. p.Name .. " -> " .. role .. "\n"

                            if char then
                                if not char:FindFirstChild("MM2_HL") then
                                    local hl = Instance.new("Highlight")
                                    hl.Name = "MM2_HL"
                                    hl.Parent = char
                                end
                                local hl = char:FindFirstChild("MM2_HL")
                                if hasKnife then
                                    hl.FillColor = Color3.fromRGB(255, 30, 30)
                                elseif hasGun then
                                    hl.FillColor = Color3.fromRGB(30, 144, 255)
                                else
                                    hl.FillColor = Color3.fromRGB(50, 255, 50)
                                end
                            end
                        end
                    end
                    StatusLog.Text = infoText
                    task.wait(1)
                end
            end)
        else
            ScanBtn.BackgroundColor3 = Color3.fromRGB(40, 32, 58)
            ScanBtn.Text = "ROLE SCANNER : OFF"
            StatusLog.Text = "กด ON ในการรัน"
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("MM2_HL") then
                    p.Character.MM2_HL:Destroy()
                end
            end
        end
    end)
end

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "SohdenHub_KeySystem"
KeyGui.Parent = CoreGui
KeyGui.ResetOnSpawn = false

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 380, 0, 260)
KeyFrame.Position = UDim2.new(0.5, -190, 0.5, -130)
KeyFrame.BackgroundColor3 = Color3.fromRGB(16, 14, 24)
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = KeyGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 10)
KeyCorner.Parent = KeyFrame

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Color = Color3.fromRGB(110, 60, 220)
KeyStroke.Thickness = 1.5
KeyStroke.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 42)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Text = "SOHDEN HUB - KEY SYSTEM"
KeyTitle.TextColor3 = Color3.fromRGB(180, 130, 255)
KeyTitle.TextSize = 15
KeyTitle.Parent = KeyFrame

local GuideLabel = Instance.new("TextLabel")
GuideLabel.Size = UDim2.new(0.86, 0, 0, 65)
GuideLabel.Position = UDim2.new(0.07, 0, 0.16, 0)
GuideLabel.BackgroundTransparency = 1
GuideLabel.Font = Enum.Font.Gotham
GuideLabel.Text = "วิธีรับ Key:\n1. กดปุ่ม 'รับ KEY' ด้านล่างเพื่อคัดลอกลิงก์ไปเปิดในเบราว์เซอร์\n2. กดติดตามช่อง YouTube และกดไลก์คลิปให้ครบ\n3. กดสร้างและคัดลอก Key (SoIDxxxxxxxx) มาวางด้านล่าง"
GuideLabel.TextColor3 = Color3.fromRGB(190, 190, 210)
GuideLabel.TextSize = 11.5
GuideLabel.TextXAlignment = Enum.TextXAlignment.Left
GuideLabel.TextWrapped = true
GuideLabel.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.86, 0, 0, 40)
KeyInput.Position = UDim2.new(0.07, 0, 0.48, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(28, 22, 42)
KeyInput.Font = Enum.Font.Gotham
KeyInput.PlaceholderText = "กรอกคีย์ที่นี่ (เช่น SoID12345678)"
KeyInput.PlaceholderColor3 = Color3.fromRGB(130, 130, 150)
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.TextSize = 13
KeyInput.ClearTextOnFocus = false
KeyInput.Parent = KeyFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = KeyInput

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0.41, 0, 0, 40)
GetKeyBtn.Position = UDim2.new(0.07, 0, 0.72, 0)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(45, 38, 68)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.Text = "รับ KEY (คัดลอกลิงก์)"
GetKeyBtn.TextColor3 = Color3.fromRGB(220, 220, 255)
GetKeyBtn.TextSize = 12
GetKeyBtn.Parent = KeyFrame

local GetKeyCorner = Instance.new("UICorner")
GetKeyCorner.CornerRadius = UDim.new(0, 8)
GetKeyCorner.Parent = GetKeyBtn

local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Size = UDim2.new(0.41, 0, 0, 40)
SubmitBtn.Position = UDim2.new(0.52, 0, 0.72, 0)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(110, 50, 220)
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.Text = "ยืนยัน KEY"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.TextSize = 13
SubmitBtn.Parent = KeyFrame

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 8)
SubmitCorner.Parent = SubmitBtn

GetKeyBtn.MouseButton1Click:Connect(function()
    local clipFunc = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)
    if clipFunc then
        pcall(function()
            clipFunc(FULL_KEY_LINK)
        end)
    end
    KeyInput.Text = FULL_KEY_LINK
    GetKeyBtn.Text = "คัดลอกลิงก์แล้ว! ✔"
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
    task.wait(2.5)
    GetKeyBtn.Text = "รับ KEY (คัดลอกลิงก์)"
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(45, 38, 68)
end)

SubmitBtn.MouseButton1Click:Connect(function()
    local enteredKey = KeyInput.Text
    if string.match(enteredKey, "^SoID%d%d%d%d%d%d%d%d$") then
---ใช้โค้ดอย่างระมัดระวัง
KeyGui:Destroy()
LoadMainHub()
else
LocalPlayer:Kick("\n[SOHDEN HUB]\nคีย์ไม่ถูกต้อง! กรุณาใช้คีย์ที่ขึ้นต้นด้วย SoID และตามด้วยตัวเลข 8 หลัก\nรับคีย์ได้ที่: " .. FULL_KEY_LINK)
end
end)
