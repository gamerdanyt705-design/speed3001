-- Build A Boat Auto Farm Script
-- Создание GUI

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("Build A Boat Farm", "Ocean")

-- Переменные
local autoFarm = false
local goldPerSecond = 20

-- Вкладка Main
local MainTab = Window:NewTab("Main")
local MainSection = MainTab:NewSection("Auto Farm")

-- Переключатель авто-фарма
MainSection:NewToggle("Auto Farm Gold", "Автоматический фарм золота", function(state)
    autoFarm = state
    if autoFarm then
        print("Auto Farm включен")
    else
        print("Auto Farm выключен")
    end
end)

-- Слайдер для золота в секунду
MainSection:NewSlider("Gold Per Second", "Количество золота в секунду", 100, 1, function(s)
    goldPerSecond = s
    print("Gold/sec установлено на: " .. s)
end)

-- Кнопка телепорта на финиш
MainSection:NewButton("Teleport to End", "Телепорт к финишу", function()
    local player = game.Players.LocalPlayer
    local char = player.Character
    if char then
        char.HumanoidRootPart.CFrame = workspace.BoatStages.NormalStages.TheEnd.DarknessPart.CFrame
    end
end)

-- Вкладка Settings
local SettingsTab = Window:NewTab("Settings")
local SettingsSection = SettingsTab:NewSection("Настройки")

SettingsSection:NewButton("Destroy GUI", "Закрыть меню", function()
    game:GetService("CoreGui"):FindFirstChild("Library"):Destroy()
end)

-- Основной цикл фарма
spawn(function()
    while wait(1) do
        if autoFarm then
            local player = game.Players.LocalPlayer
            
            -- Метод 1: Добавление золота напрямую
            pcall(function()
                local stats = player:FindFirstChild("Data") or player:FindFirstChild("leaderstats")
                if stats then
                    local gold = stats:FindFirstChild("Gold") or stats:FindFirstChild("Coins")
                    if gold then
                        gold.Value = gold.Value + goldPerSecond
                    end
                end
            end)
            
            -- Метод 2: Телепорт к золотым блокам
            pcall(function()
                for _, v in pairs(workspace:GetDescendants()) do
                    if v.Name == "GoldBlock" or v.Name == "Coin" then
                        if v:IsA("BasePart") then
                            firetouchinterest(player.Character.HumanoidRootPart, v, 0)
                            wait(0.01)
                            firetouchinterest(player.Character.HumanoidRootPart, v, 1)
                        end
                    end
                end
            end)
        end
    end
end)

-- Анти-кик
local mt = getrawmetatable(game)
local old = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if method == "Kick" then
        return wait(9e9)
    end
    return old(self, ...)
end)
setreadonly(mt, true)

print("Build A Boat Script загружен!")
print("Создано специально для вас")
