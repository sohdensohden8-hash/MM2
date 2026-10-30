-- SOHDEN HUB V2 - MM2 Fixed Role Scanner (ESP & Status)
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ลบ UI เก่าท้องกันซ้ำ
if CoreGui:FindFirstChild("SohdenHub_MM2_Fix") then
    CoreGui.SohdenHub_MM2_Fix:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SohdenHub_MM2_Fix"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- กรอบหลัก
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

-- หัวข้อ
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "SOHDEN HUB - MM2 ROLE DETECTOR"
Title.TextColor3 = Color3.fromRGB(180, 130, 255)
Title.TextSize = 15
Title.Parent = MainFrame

-- ปุ่มปิด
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
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- ปุ่มเปิดระบบเช็คบทบาท (Role Scan)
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

-- กล่องแสดงผลสถานะคนในเซิร์ฟ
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

-- ฟังก์ชันเช็คบทบาท MM2 แบบละเอียด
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
                        local color = Color3.fromRGB(50, 255, 50)
                        
                        -- เช็คจาก Backpack และ Character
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
                        
                        -- ทำ Highlight สีตามบทบาทให้ด้วย
                        if char then
                            if not char:FindFirstChild("MM2_HL") then
                                local hl = Instance.new("Highlight")
                                hl.Name = "MM2_HL"
                                hl.Parent = char
                            end
                            local hl = char:FindFirstChild("MM2_HL")
                            if hasKnife then
                                hl.FillColor = Color3.fromRGB(255, 30, 30) -- แดง
                            elseif hasGun then
                                hl.FillColor = Color3.fromRGB(30, 144, 255) -- ฟ้า
                            else
                                hl.FillColor = Color3.fromRGB(50, 255, 50) -- เขียว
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
        StatusLog.Text = "ปิดการทำงานแล้ว..."
        
        -- ลบ Highlight ทั้งหมดทิ้ง
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("MM2_HL") then
                p.Character.MM2_HL:Destroy()
            end
        end
    end
end)