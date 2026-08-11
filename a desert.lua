-- ==============================================================================
-- ДЕСРТ (A DESRT) | HIT HUB FLUENT UI ULTIMATE MASTER v1.1 (FULL UPDATE)
-- ==============================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Защищенный контейнер с поддержкой gethui для любых эксплойтов
local protectedParent = (gethui and gethui()) or CoreGui

-- Очистка старых элементов интерфейса от прошлых запусков
pcall(function()
    for _, gui in ipairs(protectedParent:GetChildren()) do
        if gui.Name == "HitHubFluentToggleGui" or gui.Name == "HitHubGuideArrow" then
            gui:Destroy()
        end
    end
    for _, gui in ipairs(CoreGui:GetChildren()) do
        if gui.Name == "HitHubFluentToggleGui" or gui.Name == "HitHubGuideArrow" then
            gui:Destroy()
        end
    end
end)

-- Функция строгой проверки игрока
local function isPlayerCharacter(obj)
    if not obj then return false end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character and (obj == player.Character or obj:IsDescendantOf(player.Character)) then
            return true
        end
    end
    return false
end

-- Загрузка библиотеки Fluent UI
local successLib, Fluent = pcall(function()
    return loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
end)

local successSave, SaveManager = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
end)

local successInterface, InterfaceManager = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()
end)

if not successLib or not Fluent then
    return
end

-- Создание главного окна Fluent UI
local Window = Fluent:CreateWindow({
    Title = "Hit Hub | Десрт [v1.1 Updated]",
    SubTitle = "Ultimate Edition",
    TabWidth = 160,
    Size = UDim2.fromOffset(620, 520),
    Acrylic = false,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightShift
})

-- Создание кнопки открытия/закрытия в правом верхнем углу
local ToggleGui = Instance.new("ScreenGui")
ToggleGui.Name = "HitHubFluentToggleGui"
ToggleGui.Parent = protectedParent
ToggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ToggleGui.DisplayOrder = 2147483647
ToggleGui.ResetOnSpawn = false
ToggleGui.IgnoreGuiInset = true

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleBtn"
ToggleButton.Parent = ToggleGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
ToggleButton.Position = UDim2.new(1, -160, 0, 15)
ToggleButton.Size = UDim2.new(0, 145, 0, 40)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "  👑   HitHub Меню"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 14
ToggleButton.AutoButtonColor = true
ToggleButton.Active = true
ToggleButton.Selectable = true
ToggleButton.ZIndex = 10000

local Corner = Instance.new("UICorner", ToggleButton)
Corner.CornerRadius = UDim.new(0, 8)

local UIStroke = Instance.new("UIStroke", ToggleButton)
UIStroke.Color = Color3.fromRGB(138, 43, 226)
UIStroke.Thickness = 2

-- Поиск главного GUI библиотеки в защищенном контейнере или CoreGui
local fluentMainGui = nil
task.spawn(function()
    task.wait(0.8)
    for _, gui in ipairs(protectedParent:GetChildren()) do
        if gui:IsA("ScreenGui") and gui ~= ToggleGui and (gui:FindFirstChild("Root") or gui.Name:lower():find("fluent")) then
            fluentMainGui = gui
            break
        end
    end
    if not fluentMainGui then
        for _, gui in ipairs(CoreGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui ~= ToggleGui and (gui:FindFirstChild("Root") or gui.Name:lower():find("fluent")) then
                fluentMainGui = gui
                break
            end
        end
    end
end)

-- Функция открытия и закрытия меню
local isOpen = true
local function toggleMenu()
    isOpen = not isOpen
    
    if not fluentMainGui then
        for _, gui in ipairs(protectedParent:GetChildren()) do
            if gui:IsA("ScreenGui") and gui ~= ToggleGui and (gui:FindFirstChild("Root") or gui.Name:lower():find("fluent")) then
                fluentMainGui = gui
                break
            end
        end
    end
    
    if fluentMainGui then
        fluentMainGui.Enabled = isOpen
    end
end

-- Привязка клика по кнопке
ToggleButton.MouseButton1Click:Connect(toggleMenu)
ToggleButton.TouchTap:Connect(toggleMenu)

-- Привязка к горячей клавише (Правый Шифт / RightShift или RightControl)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.RightControl then
            toggleMenu()
        end
    end
end)

-- Создание вкладок
local Tabs = {
    Player = Window:AddTab({ Title = "Игрок", Icon = "user" }),
    Fun = Window:AddTab({ Title = "Читы v1.1", Icon = "zap" }),
    Car = Window:AddTab({ Title = "Машина", Icon = "truck" }),
    ESP = Window:AddTab({ Title = "ESP и Стрелка", Icon = "eye" }),
    Teleport = Window:AddTab({ Title = "Телепорты", Icon = "navigation" }),
    World = Window:AddTab({ Title = "Мир", Icon = "globe" }),
    Settings = Window:AddTab({ Title = "Настройки", Icon = "settings" })
}

local Options = Fluent.Options

-- ==========================================
-- 1. ИГРОК
-- ==========================================
Tabs.Player:AddParagraph({
    Title = "Характеристики персонажа v1.1",
    Content = "Настройте скорость, прыжки, Noclip, Fly и обзор камеры."
})

local customSpeed = 32
Tabs.Player:AddToggle("SpeedToggle", { Title = "Скорость бега", Default = false })
Options.SpeedToggle:OnChanged(function()
    local state = Options.SpeedToggle.Value
    task.spawn(function()
        while state and Options.SpeedToggle.Value do
            task.wait(0.1)
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = customSpeed end
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)
end)

Tabs.Player:AddSlider("SpeedSlider", {
    Title = "Значение скорости",
    Min = 16,
    Max = 200,
    Default = 32,
    Rounding = 0,
    Callback = function(Value) customSpeed = Value end
})

local customJump = 100
Tabs.Player:AddToggle("JumpToggle", { Title = "Супер прыжок", Default = false })
Options.JumpToggle:OnChanged(function()
    local state = Options.JumpToggle.Value
    task.spawn(function()
        while state and Options.JumpToggle.Value do
            task.wait(0.1)
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = customJump end
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = 50 end
    end)
end)

Tabs.Player:AddSlider("JumpSlider", {
    Title = "Высота прыжка",
    Min = 50,
    Max = 400,
    Default = 100,
    Rounding = 0,
    Callback = function(Value) customJump = Value end
})

local infJumpEnabled = false
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

Tabs.Player:AddToggle("InfJumpToggle", { Title = "Бесконечный прыжок", Default = false })
Options.InfJumpToggle:OnChanged(function() infJumpEnabled = Options.InfJumpToggle.Value end)

local noclipEnabled = false
RunService.Stepped:Connect(function()
    if noclipEnabled then
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end)

Tabs.Player:AddToggle("NoclipToggle", { Title = "Режим Noclip (Сквозь стены)", Default = false })
Options.NoclipToggle:OnChanged(function() noclipEnabled = Options.NoclipToggle.Value end)

local flyActive = false
local flySpeed = 50
Tabs.Player:AddToggle("FlyToggle", { Title = "Полет персонажа (Fly)", Default = false })
Options.FlyToggle:OnChanged(function()
    flyActive = Options.FlyToggle.Value
    task.spawn(function()
        while flyActive do
            task.wait()
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root and hum then
                hum.PlatformStand = true
                local cam = Workspace.CurrentCamera
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end
                
                root.AssemblyLinearVelocity = moveDir * flySpeed
            end
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end)
end)

Tabs.Player:AddSlider("FlySpeedSlider", {
    Title = "Скорость полета",
    Min = 20,
    Max = 150,
    Default = 50,
    Rounding = 0,
    Callback = function(Value) flySpeed = Value end
})

Tabs.Player:AddSlider("FOVSlider", {
    Title = "Поле зрения (FOV)",
    Min = 70,
    Max = 130,
    Default = 70,
    Rounding = 0,
    Callback = function(Value) Workspace.CurrentCamera.FieldOfView = Value end
})

-- ==========================================
-- 2. ИНТЕРЕСНОЕ / ЧИТЫ v1.1
-- ==========================================
Tabs.Fun:AddParagraph({
    Title = "⚡ Расширенные читы v1.1",
    Content = "Бессмертие, защита от голода, невидимость и инструмент удаления."
})

local godModeActive = false
RunService.Heartbeat:Connect(function()
    if godModeActive then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)

Tabs.Fun:AddToggle("GodModeToggle", { Title = "👑 Бессмертие (GodMode)", Default = false })
Options.GodModeToggle:OnChanged(function() godModeActive = Options.GodModeToggle.Value end)

local survivalActive = false
task.spawn(function()
    while true do
        task.wait(0.5)
        if survivalActive then
            local char = LocalPlayer.Character
            if char then
                for _, v in ipairs(char:GetDescendants()) do
                    if (v:IsA("NumberValue") or v:IsA("IntValue")) then
                        local n = v.Name:lower()
                        if n:find("stamina") or n:find("energy") or n:find("hunger") or n:find("thirst") or n:find("food") or n:find("water") then
                            v.Value = v.MaxValue or 100
                        end
                    end
                end
            end
        end
    end
end)

Tabs.Fun:AddToggle("SurvivalToggle", { Title = "🍏 Бесконечная энергия / Анти-голод", Default = false })
Options.SurvivalToggle:OnChanged(function() survivalActive = Options.SurvivalToggle.Value end)

local invisibilityActive = false
Tabs.Fun:AddToggle("InvisToggle", { Title = "👻 Невидимость персонажа", Default = false })
Options.InvisToggle:OnChanged(function()
    invisibilityActive = Options.InvisToggle.Value
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                if invisibilityActive then
                    part.Transparency = 1
                else
                    if part.Name ~= "HumanoidRootPart" then part.Transparency = 0 end
                end
            end
        end
    end
end)

local deleteToolActive = false
local deleteConnection
Tabs.Fun:AddToggle("DeleteToolToggle", { Title = "🛠️ Удаление предметов кликом", Description = "Нажмите на любой предмет, чтобы удалить его из мира", Default = false })
Options.DeleteToolToggle:OnChanged(function()
    deleteToolActive = Options.DeleteToolToggle.Value
    if deleteToolActive then
        deleteConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton1 then
                local mouse = LocalPlayer:GetMouse()
                local target = mouse.Target
                if target and not isPlayerCharacter(target) then
                    target:Destroy()
                    Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Предмет успешно удален!", Duration = 2 })
                end
            end
        end)
    else
        if deleteConnection then deleteConnection:Disconnect() end
    end
end)

Tabs.Fun:AddToggle("InstantPromptToggle", { Title = "⚡ Моментальное подбирание (Fast Prompt)", Default = false })
Options.InstantPromptToggle:OnChanged(function()
    local state = Options.InstantPromptToggle.Value
    task.spawn(function()
        while state and Options.InstantPromptToggle.Value do
            task.wait(0.5)
            for _, prompt in ipairs(Workspace:GetDescendants()) do
                if prompt:IsA("ProximityPrompt") then
                    prompt.HoldDuration = 0
                end
            end
        end
    end)
end)

-- ==========================================
-- 3. МАШИНА И АВТОСБОРКА
-- ==========================================
Tabs.Car:AddParagraph({
    Title = "🚗 Управление автомобилем и Автосборка",
    Content = "Ремонт, топливо, телепорт деталей и автосборка машины."
})

Tabs.Car:AddButton({
    Title = "🔧 Полная авто-починка машины",
    Description = "Востанавливает здоровье и прочность машины",
    Callback = function()
        local vehicle = nil
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("VehicleSeat") then
                vehicle = obj.Parent
                break
            end
        end
        if not vehicle then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and (obj.Name:lower():find("car") or obj.Name:lower():find("truck")) then
                    vehicle = obj
                    break
                end
            end
        end

        if vehicle then
            for _, v in ipairs(vehicle:GetDescendants()) do
                if v:IsA("NumberValue") or v:IsA("IntValue") then
                    if v.Name:lower():find("health") or v.Name:lower():find("hp") or v.Name:lower():find("durability") then
                        v.Value = v.MaxValue or 100
                    end
                end
                if v:IsA("BasePart") then
                    v.Transparency = 0
                    v.CanCollide = true
                end
            end
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Машина полностью отремонтирована!", Duration = 3 })
        else
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Машина не найдена!", Duration = 3 })
        end
    end
})

Tabs.Car:AddButton({
    Title = "Перевернуть машину",
    Description = "Возвращает автомобиль на колеса",
    Callback = function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart
        if seat and seat:IsA("VehicleSeat") then
            local vehicle = seat.Parent
            if vehicle:IsA("Model") and vehicle.PrimaryPart then
                vehicle:SetPrimaryPartCFrame(vehicle.PrimaryPart.CFrame + Vector3.new(0, 5, 0))
            else
                seat.CFrame = seat.CFrame + Vector3.new(0, 5, 0)
            end
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Машина перевернута!", Duration = 3 })
        else
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Вы не сидите за рулем!", Duration = 3 })
        end
    end
})

local fuelEnabled = false
Tabs.Car:AddToggle("FuelToggle", { Title = "Бесконечное топливо", Default = false })
Options.FuelToggle:OnChanged(function()
    fuelEnabled = Options.FuelToggle.Value
    task.spawn(function()
        while fuelEnabled do
            task.wait(1)
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local seat = hum and hum.SeatPart
            if seat and seat:IsA("VehicleSeat") then
                local vehicle = seat.Parent
                for _, v in ipairs(vehicle:GetDescendants()) do
                    if (v:IsA("NumberValue") or v:IsA("IntValue")) and (v.Name:lower():find("fuel") or v.Name:lower():find("gas")) then
                        v.Value = v.MaxValue or 100
                    end
                end
            end
        end
    end)
end)

local carFlyActive = false
Tabs.Car:AddToggle("CarFlyToggle", { Title = "Полет на машине", Default = false })
Options.CarFlyToggle:OnChanged(function()
    carFlyActive = Options.CarFlyToggle.Value
    task.spawn(function()
        while carFlyActive do
            task.wait()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local seat = hum and hum.SeatPart
            if seat and seat:IsA("VehicleSeat") then
                local vehicle = seat.Parent
                local pv = vehicle.PrimaryPart or seat
                if pv then
                    pv.AssemblyLinearVelocity = Vector3.new(0, 5, 0)
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        pv.AssemblyLinearVelocity = Workspace.CurrentCamera.CFrame.LookVector * 80
                    end
                end
            end
        end
    end)
end)

Tabs.Car:AddButton({
    Title = "✨ Авто-собрать машину (Притянуть детали)",
    Description = "Телепортирует все найденные детали к машине",
    Callback = function()
        local vehicle = nil
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("VehicleSeat") then
                vehicle = obj.Parent
                break
            end
        end
        if not vehicle then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and (obj.Name:lower():find("car") or obj.Name:lower():find("truck")) then
                    vehicle = obj
                    break
                end
            end
        end

        if vehicle then
            local vPart = vehicle.PrimaryPart or vehicle:FindFirstChildWhichIsA("BasePart")
            if vPart then
                local count = 0
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if (obj:IsA("BasePart") or obj:IsA("Model")) and not isPlayerCharacter(obj) then
                        local n = obj.Name:lower()
                        if n:find("engine") or n:find("wheel") or n:find("tire") or n:find("fuel") or n:find("can") or n:find("box") or n:find("metal") or n:find("battery") or n:find("radiator") then
                            local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                            if part and part ~= vPart then
                                part.CFrame = vPart.CFrame + Vector3.new(math.random(-4, 4), 3, math.random(-4, 4))
                                count = count + 1
                            end
                        end
                    end
                end
                Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Собрано деталей к машине: " .. count, Duration = 4 })
            else
                Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Не найден центр машины!", Duration = 3 })
            end
        else
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Сначала сядьте в машину или подойдите к ней!", Duration = 3 })
        end
    end
})

-- ==========================================
-- 4. ESP И СТРЕЛКА-УКАЗАТЕЛЬ К СЛОТУ + ВЫБОР ЦВЕТА И ТРАСЕР ПРИ ПОКУПКЕ/ВЗЯТИИ
-- ==========================================
Tabs.ESP:AddParagraph({
    Title = "🎯 Расширенный ESP и Трасеры v1.1",
    Content = "Настройте цвета подсветки, фильтры и трасер к месту установки предмета."
})

local espColor = Color3.fromRGB(0, 255, 120)

Tabs.ESP:AddColorpicker("ESPColorPicker", {
    Title = "🎨 Цвет подсветки предметов (ESP)",
    Description = "Выберите любой цвет для ESP на карте",
    Default = Color3.fromRGB(0, 255, 120),
    Callback = function(Value)
        espColor = Value
    end
})

local f_fuel = true
local f_engine = true
local f_wheel = true
local f_box = true
local f_metal = true
local f_battery = true
local f_radiator = true
local f_tools = true

Tabs.ESP:AddToggle("F_Fuel", { Title = "Канистры / Топливо", Default = true })
Options.F_Fuel:OnChanged(function() f_fuel = Options.F_Fuel.Value end)

Tabs.ESP:AddToggle("F_Engine", { Title = "Двигатели", Default = true })
Options.F_Engine:OnChanged(function() f_engine = Options.F_Engine.Value end)

Tabs.ESP:AddToggle("F_Wheel", { Title = "Колеса / Шины", Default = true })
Options.F_Wheel:OnChanged(function() f_wheel = Options.F_Wheel.Value end)

Tabs.ESP:AddToggle("F_Box", { Title = "Ящики / Кейсы", Default = true })
Options.F_Box:OnChanged(function() f_box = Options.F_Box.Value end)

Tabs.ESP:AddToggle("F_Metal", { Title = "Металл / Ресурсы", Default = true })
Options.F_Metal:OnChanged(function() f_metal = Options.F_Metal.Value end)

Tabs.ESP:AddToggle("F_Battery", { Title = "Аккумуляторы", Default = true })
Options.F_Battery:OnChanged(function() f_battery = Options.F_Battery.Value end)

Tabs.ESP:AddToggle("F_Radiator", { Title = "Радиаторы", Default = true })
Options.F_Radiator:OnChanged(function() f_radiator = Options.F_Radiator.Value end)

Tabs.ESP:AddToggle("F_Tools", { Title = "Инструменты / Ключи", Default = true })
Options.F_Tools:OnChanged(function() f_tools = Options.F_Tools.Value end)

local itemEspActive = false
Tabs.ESP:AddToggle("ItemESPToggle", { Title = "Включить ESP выбранных предметов", Default = false })
Options.ItemESPToggle:OnChanged(function()
    itemEspActive = Options.ItemESPToggle.Value
    task.spawn(function()
        while itemEspActive do
            task.wait(0.5)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if (obj:IsA("BasePart") or obj:IsA("Model")) and not isPlayerCharacter(obj) then
                    local n = obj.Name:lower()
                    local shouldShow = false
                    
                    if f_fuel and (n:find("fuel") or n:find("can") or n:find("gas")) then shouldShow = true end
                    if f_engine and (n:find("engine") or n:find("motor")) then shouldShow = true end
                    if f_wheel and (n:find("wheel") or n:find("tire")) then shouldShow = true end
                    if f_box and (n:find("box") or n:find("crate") or n:find("case")) then shouldShow = true end
                    if f_metal and (n:find("metal") or n:find("iron") or n:find("scrap")) then shouldShow = true end
                    if f_battery and (n:find("battery") or n:find("accumulator")) then shouldShow = true end
                    if f_radiator and (n:find("radiator") or n:find("cooler")) then shouldShow = true end
                    if f_tools and (n:find("tool") or n:find("wrench") or n:find("jack")) then shouldShow = true end

                    local target = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                    if shouldShow then
                        if target and not target:FindFirstChild("HitHubESP") then
                            local hl = Instance.new("Highlight")
                            hl.Name = "HitHubESP"
                            hl.FillColor = espColor
                            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            hl.Parent = target
                        elseif target and target:FindFirstChild("HitHubESP") then
                            target.HitHubESP.FillColor = espColor
                        end
                    else
                        if target and target:FindFirstChild("HitHubESP") then
                            target.HitHubESP:Destroy()
                        end
                    end
                end
            end
        end
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:FindFirstChild("HitHubESP") then obj.HitHubESP:Destroy() end
        end
    end)
end)

local guideArrowActive = false
local arrowGui = Instance.new("ScreenGui")
arrowGui.Name = "HitHubGuideArrow"
arrowGui.Parent = protectedParent
arrowGui.DisplayOrder = 2147483647
arrowGui.Enabled = false

local arrowLabel = Instance.new("TextLabel")
arrowLabel.Parent = arrowGui
arrowLabel.BackgroundTransparency = 1
arrowLabel.Position = UDim2.new(0.5, -125, 0.12, 0)
arrowLabel.Size = UDim2.new(0, 250, 0, 40)
arrowLabel.Font = Enum.Font.GothamBold
arrowLabel.Text = "🎯 Куда ставить: [ 0м ]"
arrowLabel.TextColor3 = Color3.fromRGB(0, 255, 120)
arrowLabel.TextSize = 16
arrowLabel.TextStrokeTransparency = 0

-- Трасер на экране (Drawing Line) от персонажа/предмета к месту установки
local tracerLine = nil
if Drawing then
    tracerLine = Drawing.new("Line")
    tracerLine.Visible = false
    tracerLine.Thickness = 2
    tracerLine.Color = Color3.fromRGB(0, 255, 120)
    tracerLine.Transparency = 1
end

Tabs.ESP:AddToggle("GuideArrowToggle", { Title = "Включить указатель и Трасер к месту установки", Default = false })
Options.GuideArrowToggle:OnChanged(function()
    guideArrowActive = Options.GuideArrowToggle.Value
    arrowGui.Enabled = guideArrowActive
    if tracerLine then tracerLine.Visible = guideArrowActive end

    task.spawn(function()
        while guideArrowActive do
            task.wait(0.03)
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local targetPos = nil
                local targetPart = nil

                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("VehicleSeat") then
                        targetPart = obj
                        targetPos = obj.Position
                        break
                    end
                end
                if not targetPos then
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and (obj.Name:lower():find("car") or obj.Name:lower():find("truck")) then
                            if obj.PrimaryPart then
                                targetPart = obj.PrimaryPart
                                targetPos = targetPart.Position
                                break
                            end
                        end
                    end
                end

                if targetPos then
                    local dist = math.floor((root.Position - targetPos).Magnitude)
                    arrowLabel.Text = "📌 Слот установки: [ " .. dist .. "м ]"
                    arrowLabel.TextColor3 = espColor

                    -- Рисуем трасер если поддерживается Drawing
                    if tracerLine then
                        local vector, onScreen = Camera:WorldToViewportPoint(targetPos)
                        if onScreen then
                            local charPos, charOnScreen = Camera:WorldToViewportPoint(root.Position)
                            if charOnScreen then
                                tracerLine.From = Vector2.new(charPos.X, charPos.Y)
                                tracerLine.To = Vector2.new(vector.X, vector.Y)
                                tracerLine.Color = espColor
                                tracerLine.Visible = true
                            else
                                tracerLine.Visible = false
                            end
                        else
                            tracerLine.Visible = false
                        end
                    end
                else
                    arrowLabel.Text = "📌 Машина не найдена"
                    if tracerLine then tracerLine.Visible = false end
                end
            end
        end
        if tracerLine then tracerLine.Visible = false end
    end)
end)

-- ==========================================
-- 5. ТЕЛЕПОРТЫ ЛУТА И ПРЕДМЕТОВ
-- ==========================================
Tabs.Teleport:AddParagraph({
    Title = "📦 Телепортация предметов v1.1",
    Content = "Массовый стяг лута или телепорт определенного выбранного предмета к вам."
})

Tabs.Teleport:AddButton({
    Title = "📥 Телепортировать ВСЕ предметы к себе",
    Callback = function()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local count = 0
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if (obj:IsA("BasePart") or obj:IsA("Model")) and not isPlayerCharacter(obj) then
                    local n = obj.Name:lower()
                    if n:find("fuel") or n:find("can") or n:find("engine") or n:find("wheel") or n:find("tire") or n:find("box") or n:find("metal") or n:find("battery") or n:find("radiator") or n:find("item") then
                        local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                        if part and part ~= root then
                            part.CFrame = root.CFrame + Vector3.new(math.random(-3, 3), 2, math.random(-3, 3))
                            count = count + 1
                        end
                    end
                end
            end
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Телепортировано предметов: " .. count, Duration = 4 })
        end
    end
})

local selectedTeleportItem = "Двигатель"
Tabs.Teleport:AddDropdown("SelectSpecificItem", {
    Title = "Выбрать определенный предмет",
    Values = { "Двигатель", "Колесо", "Канистра", "Ящик", "Аккумулятор", "Радиатор", "Металл" },
    Default = 1,
    Callback = function(val)
        selectedTeleportItem = val
    end
})

Tabs.Teleport:AddButton({
    Title = "⚡ Телепортировать выбранный предмет к себе",
    Callback = function()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local targetPart = nil
        local minDist = math.huge

        for _, obj in ipairs(Workspace:GetDescendants()) do
            if (obj:IsA("BasePart") or obj:IsA("Model")) and not isPlayerCharacter(obj) then
                local n = obj.Name:lower()
                local match = false

                if selectedTeleportItem == "Двигатель" and (n:find("engine") or n:find("motor")) then match = true
                elseif selectedTeleportItem == "Колесо" and (n:find("wheel") or n:find("tire")) then match = true
                elseif selectedTeleportItem == "Канистра" and (n:find("fuel") or n:find("can") or n:find("gas")) then match = true
                elseif selectedTeleportItem == "Ящик" and (n:find("box") or n:find("crate")) then match = true
                elseif selectedTeleportItem == "Аккумулятор" and (n:find("battery") or n:find("accumulator")) then match = true
                elseif selectedTeleportItem == "Радиатор" and (n:find("radiator") or n:find("cooler")) then match = true
                elseif selectedTeleportItem == "Металл" and (n:find("metal") or n:find("iron") or n:find("scrap")) then match = true end

                if match then
                    local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                    if part then
                        local dist = (root.Position - part.Position).Magnitude
                        if dist < minDist then
                            minDist = dist
                            targetPart = part
                        end
                    end
                end
            end
        end

        if targetPart then
            targetPart.CFrame = root.CFrame + Vector3.new(0, 3, -3)
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Предмет (" .. selectedTeleportItem .. ") успешно телепортирован!", Duration = 3 })
        else
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Предмет '" .. selectedTeleportItem .. "' не найден на карте!", Duration = 3 })
        end
    end
})

Tabs.Teleport:AddButton({
    Title = "🚗 Телепорт к машине",
    Callback = function()
        local targetPart = nil
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("VehicleSeat") then
                targetPart = obj
                break
            end
        end
        if not targetPart then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and (obj.Name:lower():find("car") or obj.Name:lower():find("truck")) then
                    targetPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                    break
                end
            end
        end

        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root and targetPart then
            root.CFrame = targetPart.CFrame + Vector3.new(0, 5, 0)
            Fluent:Notify({ Title = "Hit Hub v1.1", Content = "Телепорт к машине выполнен!", Duration = 3 })
        else
            Fluent:Notify({ Title = "HitHub v1.1", Content = "Машина не найдена!", Duration = 3 })
        end
    end
})

-- ==========================================
-- 6. МИР
-- ==========================================
local brightEnabled = false
Tabs.World:AddToggle("FullbrightToggle", { Title = "Полное освещение (Fullbright)", Default = false })
Options.FullbrightToggle:OnChanged(function()
    brightEnabled = Options.FullbrightToggle.Value
    task.spawn(function()
        while brightEnabled do
            task.wait(0.5)
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 999999
        end
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
    end)
end)

Tabs.World:AddSlider("TimeSlider", {
    Title = "Время суток",
    Min = 0,
    Max = 24,
    Default = 14,
    Rounding = 1,
    Callback = function(Value) Lighting.ClockTime = Value end
})

Tabs.World:AddToggle("NoFogToggle", { Title = "Убрать туман", Default = false })
Options.NoFogToggle:OnChanged(function()
    local fogState = Options.NoFogToggle.Value
    task.spawn(function()
        while fogState and Options.NoFogToggle.Value do
            task.wait(0.5)
            Lighting.FogEnd = 999999
        end
        Lighting.FogEnd = 100000
    end)
end)

-- ==========================================
-- 7. НАСТРОЙКИ (СМЕНА ЦВЕТА И ТЕМЫ МЕНЮ)
-- ==========================================
Tabs.Settings:AddParagraph({
    Title = "⚙️ Настройки внешнего вида",
    Content = "Измените тему или основной цвет меню по вашему вкусу."
})

local themesList = {"Dark", "Light", "Darker", "Aqua", "Amethyst", "Rose"}
Tabs.Settings:AddDropdown("MenuThemeDropdown", {
    Title = "Тема оформления меню",
    Values = themesList,
    Default = 1,
    Callback = function(Value)
        pcall(function()
            Fluent:SetTheme(Value)
        end)
    end
})

if successInterface and InterfaceManager then
    InterfaceManager:BuildInterfaceSection(Tabs.Settings)
end

if successSave and SaveManager then
    SaveManager:BuildConfigSection(Tabs.Settings)
end

Tabs.Settings:AddButton({
    Title = "Выгрузить скрипт v1.1",
    Description = "Полностью удалить интерфейс с экрана",
    Callback = function()
        ToggleGui:Destroy()
        arrowGui:Destroy()
        if tracerLine then tracerLine:Remove() end
        Fluent:Destroy()
    end
})

Window:SelectTab(1)

if successSave and SaveManager then
    SaveManager:LoadAutoloadConfig()
end

Fluent:Notify({
    Title = "Hit Hub v1.1 запущен",
    Content = "Цвет меню, цвет ESP и трасеры настроены!",
    Duration = 4
})
