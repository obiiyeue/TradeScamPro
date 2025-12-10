-- PERMA TROLL 24H SCRIPT

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Hàm tạo GUI (gọi lại mỗi lần respawn)
local function createTroll()
    -- tránh tạo trùng
    if player.PlayerGui:FindFirstChild("PermaTrollGui") then return end

    local gui = Instance.new("ScreenGui")
    gui.Name = "PermaTrollGui"
    gui.ResetOnSpawn = false
    gui.Parent = player.PlayerGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1,0,1,0)
    bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
    bg.BackgroundTransparency = 0.4
    bg.Parent = gui

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1,0,1,0)
    txt.BackgroundTransparency = 1
    txt.Text = "CÓ CÁI LỒN"
    txt.TextScaled = true
    txt.Font = Enum.Font.GothamBlack
    txt.TextColor3 = Color3.fromRGB(255, 235, 120)
    txt.Parent = bg

    -- rung rung cho cay 😏
    task.spawn(function()
        while gui.Parent do
            txt.Rotation = math.random(-2,2)
            task.wait(0.05)
        end
    end)
end

-- Tạo lần đầu
createTroll()

-- Mỗi lần respawn lại hiện tiếp
player.CharacterAdded:Connect(function()
    task.wait(1)
    createTroll()
end)