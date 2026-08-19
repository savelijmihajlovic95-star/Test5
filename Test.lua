 -- Поместите в StarterGui (ВАЖНО: StarterGui, не StarterPlayerScripts!)

local player = game.Players.LocalPlayer

-- Создаем ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NoclipGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

-- Создаем кнопку
local button = Instance.new("TextButton")
button.Name = "NoclipButton"
button.Size = UDim2.new(0, 180, 0, 45)
button.Position = UDim2.new(0.5, -90, 0.9, 0)
button.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
button.Text = "🔓 NOCLIP"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.BorderSizePixel = 0
button.Parent = screenGui

-- Закругление
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = button

-- Тень для красоты
local shadow = Instance.new("UIStroke")
shadow.Color = Color3.fromRGB(0, 0, 0)
shadow.Thickness = 2
shadow.Transparency = 0.5
shadow.Parent = button

-- Переменные
local isNoclip = false

-- Функция переключения
local function toggleNoclip()
    isNoclip = not isNoclip
    
    if isNoclip then
        button.Text = "🔒 ВЫКЛЮЧИТЬ"
        button.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    else
        button.Text = "🔓 NOCLIP"
        button.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    end
end

-- Нажатие на кнопку
button.MouseButton1Click:Connect(toggleNoclip)

-- Перетаскивание (простое и надежное)
local dragging = false
local dragStart = nil
local buttonStart = nil

button.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        buttonStart = button.Position
    end
end)

button.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        button.Position = UDim2.new(
            buttonStart.X.Scale,
            buttonStart.X.Offset + delta.X,
            buttonStart.Y.Scale,
            buttonStart.Y.Offset + delta.Y
        )
    end
end)

-- NOCLIP логика
game:GetService("RunService").Stepped:Connect(function()
    local character = player.Character
    if isNoclip and character and character.PrimaryPart then
        for _, part in ipairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    elseif character and character.PrimaryPart then
        for _, part in ipairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end)

-- Горячая клавиша V
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.V then
        toggleNoclip()
    end
end)

print("✅ Кнопка Noclip создана! Нажми V или кликни по кнопке.") а само название оставь
