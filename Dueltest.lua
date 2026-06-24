-- Steal a Brainrot - Duels Helper Script (2026)
-- Вставь в любой инжектор (Fluxus, Delta, Solara и т.д.)

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

print("⚔️ Duels Helper загружен! Заходи в дуэль.")

-- Настройки (меняй как хочешь)
local speedBoost = 50          -- Скорость
local jumpBoost = 100          -- Высота прыжка
local autoGrab = true          -- Авто-захват brainrot
local antiHit = true           -- Анти-удар (меньше урона)

-- Скорость и прыжок
humanoid.WalkSpeed = speedBoost
humanoid.JumpPower = jumpBoost

game:GetService("RunService").RenderStepped:Connect(function()
    if humanoid and humanoid.Parent then
        humanoid.WalkSpeed = speedBoost
        humanoid.JumpPower = jumpBoost
    end
end)

-- Auto Grab / Instant Steal (если есть Remote)
local function trySteal()
    pcall(function()
        local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") or game:GetService("ReplicatedStorage")
        -- Попытка найти типичные remotes для steal
        if remotes:FindFirstChild("StealBrainrot") then
            remotes.StealBrainrot:FireServer()
        elseif remotes:FindFirstChild("Grab") then
            remotes.Grab:FireServer()
        end
    end)
end

-- Основной цикл
spawn(function()
    while wait(0.3) do
        if autoGrab then
            trySteal()
        end
        
        -- Простой anti-hit (сброс velocity)
        if antiHit and root then
            root.Velocity = Vector3.new(0, root.Velocity.Y, 0)
        end
    end
end)

-- Горячие клавиши
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then
        -- F = Быстрый grab/steal
        trySteal()
        print("🔥 Instant Steal!")
    elseif input.KeyCode == Enum.KeyCode.G then
        -- G = Toggle Auto Grab
        autoGrab = not autoGrab
        print("Auto Grab: " .. (autoGrab and "ВКЛ" or "ВЫКЛ"))
    end
end)

print("🔧 Управление:")
print("F - Мгновенный steal")
print("G - Вкл/выкл Auto Grab")
print("Заходи в дуэль и доминируй!")
