-- [[ NDS PREMIUM HUB - XENO EDITION ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- 1. СОЗДАНИЕ ИНТЕРФЕЙСА
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NDS_Ultimate_Hub"
ScreenGui.ResetOnSpawn = false
-- Пытаемся поместить в CoreGui, чтобы не удалялось при смерти
local success, err = pcall(function() ScreenGui.Parent = CoreGui end)
if not success then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- ====================
-- МЕНЮ КЛЮЧА
-- ====================
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 300, 0, 150)
KeyFrame.Position = UDim2.new(0.5, -150, 0.5, -75)
KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyFrame.BorderSizePixel = 2
KeyFrame.BorderColor3 = Color3.fromRGB(80, 80, 80)
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = ScreenGui

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
KeyTitle.Text = "🔑 Введите ключ доступа"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 16
KeyTitle.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderText = "Введите ключ здесь..."
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.Text = ""
KeyInput.ClearTextOnFocus = false
KeyInput.Parent = KeyFrame

local SubmitButton = Instance.new("TextButton")
SubmitButton.Size = UDim2.new(0.4, 0, 0, 30)
SubmitButton.Position = UDim2.new(0.3, 0, 0.75, 0)
SubmitButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
SubmitButton.Text = "ВОЙТИ"
SubmitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitButton.Font = Enum.Font.GothamBold
SubmitButton.TextSize = 14
SubmitButton.Parent = KeyFrame

-- ====================
-- ГЛАВНОЕ МЕНЮ (Скрыто по умолчанию)
-- ====================
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 450)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(100, 100, 255)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false -- Скрыто до ввода ключа
MainFrame.Parent = ScreenGui

local MainTitle = Instance.new("TextLabel")
MainTitle.Size = UDim2.new(1, 0, 0, 40)
MainTitle.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
MainTitle.Text = "🌪️ NDS Ultimate Hub"
MainTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
MainTitle.Font = Enum.Font.GothamBold
MainTitle.TextSize = 18
MainTitle.Parent = MainFrame

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, 0, 1, -50)
Scroll.Position = UDim2.new(0, 0, 0, 50)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 6
Scroll.Parent = MainFrame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 10)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Layout.Parent = Scroll

-- Функция для системных уведомлений
local function Notify(title, text)
    StarterGui:SetCore("SendNotification", {
        Title = title;
        Text = text;
        Duration = 5;
    })
end

-- ==========================================
-- 2. СИСТЕМА КЛЮЧА
-- ==========================================
local CORRECT_KEY = "ndshub"

local function CheckLogin()
    if KeyInput.Text == CORRECT_KEY then
        KeyFrame.Visible = false
        MainFrame.Visible = true
        Notify("Успешно!", "Поздравляю, вы вошли в скрипт.")
    else
        KeyInput.Text = "НЕВЕРНЫЙ КЛЮЧ!"
        task.wait(1)
        KeyInput.Text = ""
    end
end

-- Вход по кнопке
SubmitButton.MouseButton1Click:Connect(CheckLogin)

-- Вход по нажатию Enter в поле ввода
KeyInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        CheckLogin()
    end
end)

-- ==========================================
-- 3. СОЗДАНИЕ КНОПОК
-- ==========================================
local function CreateToggle(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    btn.Text = text .. " [ВЫКЛ]"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 15
    btn.Parent = Scroll
    
    local isEnabled = false
    
    btn.MouseButton1Click:Connect(function()
        isEnabled = not isEnabled
        if isEnabled then
            btn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
            btn.Text = text .. " [ВКЛ]"
        else
            btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
            btn.Text = text .. " [ВЫКЛ]"
        end
        callback(isEnabled)
    end)
    return btn
end

local function CreateButton(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 15
    btn.Parent = Scroll
    btn.MouseButton1Click:Connect(callback)
end

-- ==========================================
-- 4. ЛОГИКА ФУНКЦИЙ
-- ==========================================

-- УЛУЧШЕННЫЙ ФЛИНГ (Отталкивание)
local flingConnection
CreateToggle("💥 Мощное Отталкивание", function(state)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    
    if state then
        if root then
            -- Создаем невидимую часть для коллизий
            local flingPart = Instance.new("Part")
            flingPart.Name = "FlingHitbox"
            flingPart.Size = Vector3.new(5, 5, 5)
            flingPart.Transparency = 1
            flingPart.CanCollide = false
            flingPart.Massless = true
            flingPart.Parent = char

            local weld = Instance.new("WeldConstraint")
            weld.Part0 = root
            weld.Part1 = flingPart
            weld.Parent = flingPart

            -- Заставляем невидимую часть бешено вращаться физически
            local bav = Instance.new("BodyAngularVelocity")
            bav.Name = "FlingSpinner"
            bav.AngularVelocity = Vector3.new(0, 99999, 0)
            bav.MaxTorque = Vector3.new(0, math.huge, 0)
            bav.P = math.huge
            bav.Parent = root

            -- Обновляем коллизии каждую секунду, чтобы сервер регистрировал удары
            flingConnection = RunService.Stepped:Connect(function()
                if flingPart and root then
                    for _, p in pairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                            local otherRoot = p.Character.HumanoidRootPart
                            local dist = (root.Position - otherRoot.Position).Magnitude
                            -- Если игрок близко, толкаем его
                            if dist < 6 then
                                otherRoot.Velocity = ((otherRoot.Position - root.Position).Unit * 500) + Vector3.new(0, 300, 0)
                            end
                        end
                    end
                end
            end)
        end
    else
        -- Выключение
        if flingConnection then flingConnection:Disconnect() end
        if char then
            if char:FindFirstChild("FlingHitbox") then char.FlingHitbox:Destroy() end
            if root and root:FindFirstChild("FlingSpinner") then root.FlingSpinner:Destroy() end
        end
    end
end)

-- АВТО-ВЫЖИВАНИЕ (Платформа в космосе)
local safePlatform
CreateToggle("🛡️ Безопасная Зона", function(state)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    
    if state then
        if not safePlatform then
            safePlatform = Instance.new("Part")
            safePlatform.Size = Vector3.new(100, 5, 100)
            safePlatform.Position = Vector3.new(0, 2500, 0)
            safePlatform.Anchored = true
            safePlatform.BrickColor = BrickColor.new("Bright green")
            safePlatform.Parent = Workspace
        end
        if root then
            root.CFrame = safePlatform.CFrame + Vector3.new(0, 10, 0)
        end
    else
        -- Возвращаемся на спавн
        if root then
            root.CFrame = CFrame.new(-264, 195, 388) -- Примерные координаты башни спавна NDS
        end
    end
end)

-- АНТИ-УРОН ОТ ПАДЕНИЯ
CreateButton("🚫 Удалить урон от падения", function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("FallDamageScript") then
        char.FallDamageScript:Destroy()
        Notify("Успех", "Урон от падения отключен до следующей смерти.")
    else
        Notify("Ошибка", "Скрипт падения не найден (возможно, уже удален).")
    end
end)

-- БЫСТРЫЙ БЕГ
local speedConnection
CreateToggle("⚡ Быстрый бег (Speed 50)", function(state)
    if state then
        speedConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = 50 end
        end)
    else
        if speedConnection then speedConnection:Disconnect() end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end)

-- УДАЛИТЬ ГРАВИТАЦИЮ
CreateToggle("🌌 Лунная Гравитация", function(state)
    if state then
        Workspace.Gravity = 50
    else
        Workspace.Gravity = 196.2
    end
end)

-- ЗАКРЫТЬ СКРИПТ
CreateButton("❌ Закрыть Hub", function()
    ScreenGui:Destroy()
    if flingConnection then flingConnection:Disconnect() end
    if speedConnection then speedConnection:Disconnect() end
    Workspace.Gravity = 196.2
end)
