-- MONARCH SYSTEM V35: TOTAL RECOVERY + EXPANDED CONTENT
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

-- --- SISTEMA DE SONIDO ---
local function PlaySystemSound(id)
    local s = Instance.new("Sound", workspace)
    s.SoundId = "rbxassetid://" .. tostring(id)
    s.Volume = 2
    s:Play()
    s:SetAttribute("SystemSound", true)
    s.Ended:Connect(function() s:Destroy() end)
end

-- INYECCIÓN: Sonido de Click Global
local CLICK_SOUND = 12550616118 
local function PlayClick() PlaySystemSound(CLICK_SOUND) end

-- --- SISTEMA DE PERSISTENCIA ---
-- INYECCIÓN: Archivo por nombre de usuario
local FILE_NAME = "sungjinwoomoveset" .. player.Name .. "_Data.json"
local Stats = {
    STR = 0, AGI = 3, VIT = 0, INT = 0, PER = 0, 
    Points = 0, Gold = 1000, Level = 1, Exp = 0, MaxExp = 100, Kills = 0,
    Rank = "E-RANK HUNTER", Title = "THE WEAKEST HUNTER", 
    Class = "NONE", Status = "NORMAL", Shadows = 0,
    FirstTime = true, ShadowWord = "ARISE",
    QuestKills = 0, ShadowUnlocked = false,
    PushUps = 0, RunningDist = 0
}

local function SaveFile()
    pcall(function() writefile(FILE_NAME, HttpService:JSONEncode(Stats)) end)
end

local function LoadFile()
    if isfile(FILE_NAME) then
        local success, content = pcall(function() return readfile(FILE_NAME) end)
        if success then
            local decoded = HttpService:JSONDecode(content)
            for k, v in pairs(decoded) do Stats[k] = v end
        end
    end
end
LoadFile()

-- INYECCIÓN: Lógica de Level Up
local function CheckLevelUp()
    while Stats.Exp >= Stats.MaxExp do
        Stats.Exp = Stats.Exp - Stats.MaxExp
        Stats.Level = Stats.Level + 1
        Stats.MaxExp = Stats.MaxExp + 50
        Stats.Points = Stats.Points + 5
        PlaySystemSound(109442741778023)
        print("LEVEL UP! Ahora eres nivel: "..Stats.Level)
    end
    SaveFile()
end

local InternalHP = 100 + (Stats.VIT * 10)
local function GetMaxHP() return 100 + (Stats.VIT * 10) end

-- --- GESTIÓN DE UI ---
local currentUI = nil
local function CloseUI()
    if currentUI then 
        local t = TweenService:Create(currentUI, TweenInfo.new(0.3), {Size = Vector3.new(0,0,0)})
        t:Play()
        t.Completed:Wait()
        currentUI:Destroy(); currentUI = nil 
    end
end

-- INYECCIÓN: Animación de Aparición
local function AnimateIn(part)
    local targetSize = part.Size
    part.Size = Vector3.new(0,0,0)
    TweenService:Create(part, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Size = targetSize}):Play()
end

local function CreateGlassWindow(size, offset, sideOffset)
    CloseUI()
    local p = Instance.new("Part", workspace)
    p.Size = size; p.Material = Enum.Material.Glass; p.Color = Color3.fromRGB(10, 12, 18); p.Transparency = 0.2; p.Anchored = true; p.CanCollide = false
    local cf = root.CFrame * CFrame.new(sideOffset or 0, 1.5, -offset) * CFrame.Angles(0, math.pi, 0)
    p.CFrame = cf
    local sg = Instance.new("SurfaceGui", p); sg.CanvasSize = Vector2.new(800, 600); sg.AlwaysOnTop = true; sg.Active = true
    local frame = Instance.new("Frame", sg); frame.Size = UDim2.new(1, 0, 1, 0); frame.BackgroundTransparency = 1
    currentUI = p
    AnimateIn(p)
    return p, frame
end

-- INYECCIÓN: Ventana Job Change (Derecha)
local function OpenJobChangeUI()
    local p, frame = CreateGlassWindow(Vector3.new(6, 4, 0.1), 4, 7)
    local bg = Instance.new("Frame", frame); bg.Size = UDim2.new(1,0,1,0); bg.BackgroundColor3 = Color3.fromRGB(5, 5, 10); bg.BorderSizePixel = 0
    local txt = Instance.new("TextLabel", bg); txt.Size = UDim2.new(0.9,0,0.4,0); txt.Position = UDim2.new(0.05,0,0.1,0); txt.TextColor3 = Color3.new(1,1,1); txt.Font = "Michroma"; txt.TextSize = 14; txt.BackgroundTransparency = 1; txt.TextWrapped = true
    txt.Text = "You have completed the class change quest, you are now a necromancer"
    
    local acc = Instance.new("TextButton", bg); acc.Text = "ACCEPT"; acc.Size = UDim2.new(0.4,0,0.15,0); acc.Position = UDim2.new(0.05,0,0.7,0); acc.BackgroundColor3 = Color3.fromRGB(0, 100, 200); acc.TextColor3 = Color3.new(1,1,1); acc.Font = "Michroma"
    local dec = Instance.new("TextButton", bg); dec.Text = "DECLINE"; dec.Size = UDim2.new(0.4,0,0.15,0); dec.Position = UDim2.new(0.55,0,0.7,0); dec.BackgroundColor3 = Color3.fromRGB(150, 0, 0); dec.TextColor3 = Color3.new(1,1,1); dec.Font = "Michroma"

    dec.MouseButton1Click:Connect(function()
        PlayClick()
        txt.Text = "Are you sure? This destiny cannot be easily avoided."
    end)

    acc.MouseButton1Click:Connect(function()
        PlayClick()
        txt.Text = "Due to your high level, your class has evolved to: SHADOW MONARCH."
        acc:Destroy(); dec:Destroy()
        task.wait(2)
        txt.Text = "What word will you use for your shadows?"
        local input = Instance.new("TextBox", bg); input.Size = UDim2.new(0.8,0,0.2,0); input.Position = UDim2.new(0.1,0,0.6,0); input.Text = "ARISE"; input.Font = "Michroma"; input.TextSize = 20; input.BackgroundColor3 = Color3.new(0,0,0); input.TextColor3 = Color3.fromRGB(0, 200, 255)
        local confirm = Instance.new("TextButton", bg); confirm.Text = "ESTABLISH WORD"; confirm.Size = UDim2.new(0.6,0,0.15,0); confirm.Position = UDim2.new(0.2,0,0.82,0); confirm.BackgroundColor3 = Color3.fromRGB(50, 50, 50); confirm.TextColor3 = Color3.new(1,1,1)
        
        confirm.MouseButton1Click:Connect(function()
            PlayClick()
            Stats.ShadowWord = input.Text:upper()
            Stats.ShadowUnlocked = true
            Stats.Class = "SHADOW MONARCH"
            Stats.Rank = "S-RANK"
            SaveFile()
            txt.Text = "Shadow Extraction word set to: " .. Stats.ShadowWord
            task.wait(1.5)
            CloseUI()
        end)
    end)
end

-- --- INTERFAZ DINÁMICA ---
local function BuildMainUI(frame, mode)
    frame:ClearAllChildren()
    local bg = Instance.new("Frame", frame); bg.Size = UDim2.new(1, 0, 1, 0); bg.BackgroundColor3 = Color3.fromRGB(8, 10, 15); bg.BorderSizePixel = 0
    
    local function CreateTab(txt, x, active, target)
        local t = Instance.new("TextButton", bg); t.Text = txt; t.Size = UDim2.new(0.2,0,0.1,0); t.Position = UDim2.new(x,0,0.05,0); t.Font = "Michroma"; t.TextSize = 15; t.BackgroundTransparency = 1
        t.TextColor3 = active and Color3.new(1,1,1) or Color3.fromRGB(120, 120, 120)
        if active then
            local line = Instance.new("Frame", t); line.Size = UDim2.new(0.8,0,0,2); line.Position = UDim2.new(0.1,0,0.8,0); line.BackgroundColor3 = Color3.fromRGB(0, 200, 255); line.BorderSizePixel = 0
        end
        t.MouseButton1Click:Connect(function() PlayClick(); BuildMainUI(frame, target) end)
    end

    CreateTab("STATS", 0.1, mode == "Stats", "Stats")
    CreateTab("SHOP", 0.3, mode == "Shop", "Shop")
    CreateTab("QUESTS", 0.5, mode == "Quests", "Quests")

    local content = Instance.new("Frame", bg); content.Size = UDim2.new(0.9,0,0.8,0); content.Position = UDim2.new(0.05,0,0.15,0); content.BackgroundTransparency = 1
    Instance.new("UIStroke", content).Color = Color3.fromRGB(0, 80, 120)

    if mode == "Stats" then
        local function CreateBar(label, val, max, x, col)
            local f = Instance.new("Frame", content); f.Size = UDim2.new(0.45, 0, 0.1, 0); f.Position = UDim2.new(x, 0, 0.05, 0); f.BackgroundColor3 = Color3.fromRGB(5, 7, 12); f.BorderSizePixel = 0
            local lbl = Instance.new("TextLabel", f); lbl.Text = label; lbl.Size = UDim2.new(0.2,0,1,0); lbl.BackgroundColor3 = col; lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = "Michroma"; lbl.TextSize = 12
            local fillBg = Instance.new("Frame", f); fillBg.Size = UDim2.new(0.7,0,0.2,0); fillBg.Position = UDim2.new(0.25,0,0.4,0); fillBg.BackgroundColor3 = Color3.new(0,0,0)
            local fill = Instance.new("Frame", fillBg); fill.Size = UDim2.new(math.clamp(val/max, 0, 1), 0, 1, 0); fill.BackgroundColor3 = col; fill.BorderSizePixel = 0
            local num = Instance.new("TextLabel", f); num.Text = math.floor(val).."/"..max; num.Size = UDim2.new(0.7,0,0.3,0); num.Position = UDim2.new(0.25,0,0.65,0); num.TextColor3 = Color3.new(1,1,1); num.Font = "Michroma"; num.TextSize = 10; num.BackgroundTransparency = 1
        end
        CreateBar("HP", InternalHP, GetMaxHP(), 0.02, Color3.fromRGB(220, 60, 60))
        CreateBar("LV "..Stats.Level, Stats.Exp, Stats.MaxExp, 0.52, Color3.fromRGB(40, 80, 150))

        local attrs = {{"Strength", "STR", Color3.fromRGB(180, 50, 50), 0.22}, {"Vitality", "VIT", Color3.fromRGB(50, 180, 80), 0.22}, {"Agility", "AGI", Color3.fromRGB(50, 180, 150), 0.35}, {"Intelligence", "INT", Color3.fromRGB(50, 100, 180), 0.35}, {"Perception", "PER", Color3.fromRGB(180, 150, 50), 0.48}}
        for i, data in ipairs(attrs) do
            local isRight = (i % 2 == 0); local x = isRight and 0.52 or 0.02
            local f = Instance.new("Frame", content); f.Size = UDim2.new(0.45, 0, 0.1, 0); f.Position = UDim2.new(x, 0, data[4], 0); f.BackgroundColor3 = Color3.fromRGB(12, 15, 22); f.BorderSizePixel = 0
            local s = Instance.new("TextLabel", f); s.Text = data[2]; s.Size = UDim2.new(0.15,0,1,0); s.TextColor3 = data[3]; s.Font = "Michroma"; s.TextSize = 12; s.BackgroundTransparency = 1
            local n = Instance.new("TextLabel", f); n.Text = data[1]; n.Size = UDim2.new(0.4,0,1,0); n.Position = UDim2.new(0.15,0,0,0); n.TextColor3 = Color3.new(1,1,1); n.Font = "Michroma"; n.TextSize = 12; n.TextXAlignment = 0; n.BackgroundTransparency = 1
            local v = Instance.new("TextLabel", f); v.Text = tostring(Stats[data[2]]); v.Size = UDim2.new(0.2,0,1,0); v.Position = UDim2.new(0.6,0,0,0); v.TextColor3 = Color3.fromRGB(0, 255, 150); v.Font = "Michroma"; v.TextSize = 14; v.BackgroundTransparency = 1
            local b = Instance.new("TextButton", f); b.Text = "+"; b.Size = UDim2.new(0.12,0,0.8,0); b.Position = UDim2.new(0.85,0,0.1,0); b.BackgroundColor3 = Color3.fromRGB(35, 45, 55); b.TextColor3 = Color3.new(1,1,1); b.BorderSizePixel = 0
            b.MouseButton1Click:Connect(function() PlayClick(); if Stats.Points > 0 then Stats.Points -= 1; Stats[data[2]] += 1; SaveFile(); BuildMainUI(frame, "Stats") end end)
        end
        
        local function Info(lbl, val, x, y, col)
            local t = Instance.new("TextLabel", content); t.Text = lbl; t.Size = UDim2.new(0.15,0,0.05,0); t.Position = UDim2.new(x,0,y,0); t.TextColor3 = Color3.fromRGB(150,150,150); t.Font = "Michroma"; t.TextSize = 10; t.BackgroundTransparency = 1; t.TextXAlignment = 0
            local v = Instance.new("TextLabel", content); v.Text = val; v.Size = UDim2.new(0.3,0,0.05,0); v.Position = UDim2.new(x+0.12,0,y,0); v.TextColor3 = col; v.Font = "Michroma"; v.TextSize = 10; v.BackgroundTransparency = 1; v.TextXAlignment = 0
        end
        Info("RANK", Stats.Rank, 0.05, 0.65, Color3.fromRGB(0, 200, 255))
        Info("TITLE", Stats.Title, 0.5, 0.65, Color3.fromRGB(220, 50, 50))
        Info("GOLD", Stats.Gold.." G", 0.5, 0.75, Color3.fromRGB(255, 200, 50))
        Info("POINTS", tostring(Stats.Points), 0.05, 0.75, Color3.fromRGB(0, 255, 150))

    elseif mode == "Shop" then
        local sc = Instance.new("ScrollingFrame", content); sc.Size = UDim2.new(0.95,0,0.9,0); sc.Position = UDim2.new(0.025,0,0.05,0); sc.BackgroundTransparency = 1; sc.ScrollBarThickness = 2; sc.CanvasSize = UDim2.new(0,0,3,0)
        local layout = Instance.new("UIListLayout", sc); layout.Padding = UDim.new(0,10)
        
        local function ShopItem(name, price, desc, action)
            local item = Instance.new("Frame", sc); item.Size = UDim2.new(1,0,0,60); item.BackgroundColor3 = Color3.fromRGB(15, 20, 30); item.BorderSizePixel = 0
            local n = Instance.new("TextLabel", item); n.Text = name; n.Size = UDim2.new(0.6,0,0.5,0); n.TextColor3 = Color3.new(1,1,1); n.Font = "Michroma"; n.TextSize = 12; n.TextXAlignment = 0; n.BackgroundTransparency = 1; n.Position = UDim2.new(0.02,0,0,0)
            local d = Instance.new("TextLabel", item); d.Text = desc; d.Size = UDim2.new(0.6,0,0.5,0); d.Position = UDim2.new(0.02,0,0.5,0); d.TextColor3 = Color3.fromRGB(0, 150, 255); d.Font = "Michroma"; d.TextSize = 9; d.TextXAlignment = 0; d.BackgroundTransparency = 1
            local b = Instance.new("TextButton", item); b.Text = price.." G"; b.Size = UDim2.new(0.25,0,0.6,0); b.Position = UDim2.new(0.7,0,0.2,0); b.BackgroundColor3 = Color3.fromRGB(200, 160, 0); b.Font = "Michroma"; b.TextSize = 11; b.BorderSizePixel = 0
            b.MouseButton1Click:Connect(function()
                PlayClick()
                if Stats.Gold >= price then 
                    Stats.Gold -= price; action(); SaveFile(); PlaySystemSound(109442741778023); BuildMainUI(frame, "Shop")
                end
            end)
        end
        ShopItem("Recovery Potion", 500, "Heals current HP to Max", function() InternalHP = GetMaxHP() end)
        ShopItem("Stat Bundle", 2500, "+5 Stat Points", function() Stats.Points += 5 end)
        ShopItem("XP Crystal", 5000, "Grants 500 EXP", function() Stats.Exp += 500; CheckLevelUp() end)
        ShopItem("Kasaka's Venom", 15000, "Permanent +10 Strength", function() Stats.STR += 10 end)
        ShopItem("Demon King's Ring", 25000, "Permanent +15 Intelligence", function() Stats.INT += 15 end)
        ShopItem("Hunter's Cloak", 10000, "Permanent +10 Vitality", function() Stats.VIT += 10 end)
        ShopItem("S-Rank Permit", 100000, "Force Rank Up to S-Rank", function() Stats.Rank = "S-RANK" end)
        ShopItem("Orb of Avarice", 50000, "Grants 50 Stat Points", function() Stats.Points += 50 end)

    elseif mode == "Quests" then
        local holder = Instance.new("ScrollingFrame", content); holder.Size = UDim2.new(1,0,1,0); holder.BackgroundTransparency = 1; holder.ScrollBarThickness = 0; holder.CanvasSize = UDim2.new(0,0,3,0)
        local layout = Instance.new("UIListLayout", holder); layout.Padding = UDim.new(0,20); layout.HorizontalAlignment = "Center"

        local function CreateQuestBox(title, progress, goal, rewardTxt, onClaim)
            local q = Instance.new("Frame", holder); q.Size = UDim2.new(0.9,0,0,120); q.BackgroundColor3 = Color3.fromRGB(12, 15, 22); q.BorderSizePixel = 0
            local t = Instance.new("TextLabel", q); t.Text = title; t.Size = UDim2.new(1,0,0.3,0); t.TextColor3 = Color3.fromRGB(0, 200, 255); t.Font = "Michroma"; t.TextSize = 14; t.BackgroundTransparency = 1
            local d = Instance.new("TextLabel", q); d.Text = "Progress: "..math.floor(progress).."/"..goal.."\nRewards: "..rewardTxt; d.Size = UDim2.new(1,0,0.4,0); d.Position = UDim2.new(0,0,0.3,0); d.TextColor3 = Color3.new(1,1,1); d.Font = "Michroma"; d.TextSize = 11; d.BackgroundTransparency = 1
            local b = Instance.new("TextButton", q); b.Text = (progress >= goal) and "CLAIM" or "INCOMPLETE"; b.Size = UDim2.new(0.6,0,0.25,0); b.Position = UDim2.new(0.2,0,0.7,0); b.BackgroundColor3 = (progress >= goal) and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(30, 30, 30); b.TextColor3 = Color3.new(1,1,1); b.Font = "Michroma"; b.BorderSizePixel = 0
            b.MouseButton1Click:Connect(function() PlayClick(); if progress >= goal then onClaim(); BuildMainUI(frame, "Quests") end end)
        end

        CreateQuestBox("DAILY: THE HUNT", Stats.QuestKills, 5, "+2000G, +10 Points", function() 
            Stats.QuestKills = 0; Stats.Gold += 2000; Stats.Points += 10; SaveFile() 
        end)

        CreateQuestBox("DAILY: STRENGTH WORKOUT", Stats.PushUps, 10, "+5 STR, +500 XP", function() 
            Stats.PushUps = 0; Stats.STR += 5; Stats.Exp += 500; CheckLevelUp() 
        end)

        CreateQuestBox("DAILY: RUNNING (1KM)", math.floor(Stats.RunningDist/3570), 1, "+5 VIT, +1000G", function() 
            Stats.RunningDist = 0; Stats.VIT += 5; Stats.Gold += 1000; SaveFile() 
        end)

        if Stats.Level >= 5 and not Stats.ShadowUnlocked then
            CreateQuestBox("JOB CHANGE: MONARCH", 1, 1, "SHADOW EXTRACTION", function() 
                OpenJobChangeUI()
            end)
        end
    end
end

-- --- LÓGICA DE PROGRESO DE ENTRENAMIENTO ---
task.spawn(function()
    local lastPos = root.Position
    local recentKills = {}
    while true do
        task.wait(1)
        if root and hum.MoveDirection.Magnitude > 0 then
            local dist = (root.Position - lastPos).Magnitude
            if dist > 0.5 and dist < 50 then Stats.RunningDist += dist end
        end
        lastPos = root.Position

        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= player and v.Character and v.Character:FindFirstChild("Humanoid") then
                if v.Character.Humanoid.Health <= 0 and (v.Character.HumanoidRootPart.Position - root.Position).Magnitude <= 15 then
                    if not recentKills[v.Name] then
                        recentKills[v.Name] = true
                        Stats.QuestKills += 1
                        SaveFile()
                        task.delay(5, function() recentKills[v.Name] = nil end)
                    end
                end
            end
        end
    end
end)

-- --- AVISO INTELIGENTE (BIENVENIDA) ---
local function LaunchNotification()
    PlaySystemSound(127760651205)
    local p, frame = CreateGlassWindow(Vector3.new(7, 5, 0.1), 4)
    local modal = Instance.new("Frame", frame); modal.Size = UDim2.new(0.8, 0, 0.6, 0); modal.Position = UDim2.new(0.1, 0, 0.2, 0); modal.BackgroundColor3 = Color3.fromRGB(5, 8, 12); modal.BorderSizePixel = 0
    Instance.new("UIStroke", modal).Color = Color3.fromRGB(0, 150, 255)
    local msg = Instance.new("TextLabel", modal); msg.Size = UDim2.new(0.9,0,0.4,0); msg.Position = UDim2.new(0.05,0,0.1,0); msg.TextColor3 = Color3.new(1,1,1); msg.Font = "Michroma"; msg.TextSize = 14; msg.BackgroundTransparency = 1; msg.TextWrapped = true
    local acc = Instance.new("TextButton", modal); acc.Text = "CONFIRM"; acc.Size = UDim2.new(0.4,0,0.2,0); acc.Position = UDim2.new(0.3,0,0.7,0); acc.BackgroundColor3 = Color3.fromRGB(15, 30, 45); acc.TextColor3 = Color3.new(1,1,1); acc.Font = "Michroma"; acc.BorderSizePixel = 0
    
    if Stats.FirstTime then
        acc.Text = "ACCEPT"
        local chosen = false
        acc.MouseButton1Click:Connect(function() PlayClick(); Stats.FirstTime = false; SaveFile(); chosen = true; CloseUI() end)
        
        -- INYECCIÓN: Lógica de muerte en 3 segundos
        task.spawn(function()
            for i = 3, 0, -1 do
                if chosen then break end
                msg.Text = "You have acquired the qualifications to be a Player. Will you accept?\n(Heart stops in: "..i..")"
                task.wait(1)
            end
            if not chosen then hum.Health = 0; CloseUI() end
        end)
    else
        msg.Text = "Bienvenid@ de vuelta, " .. player.DisplayName
        acc.MouseButton1Click:Connect(function() PlayClick(); CloseUI() end)
    end
end

-- --- COMANDOS ---
player.Chatted:Connect(function(msg)
    local m = msg:lower()
    if m == "open" then
        PlaySystemSound(109442741778023)
        local p, frame = CreateGlassWindow(Vector3.new(8, 6, 0.1), 5)
        BuildMainUI(frame, "Stats")
    elseif m == "close" then 
        CloseUI() 
    elseif m:find("pushup") then
        local oldPos = root.CFrame
        TweenService:Create(root, TweenInfo.new(0.4), {CFrame = oldPos * CFrame.new(0,-1.2,0)}):Play()
        task.wait(0.5)
        TweenService:Create(root, TweenInfo.new(0.4), {CFrame = oldPos}):Play()
        Stats.PushUps += 1
        SaveFile()
    elseif Stats.ShadowUnlocked and m == Stats.ShadowWord:lower() then
        PlaySystemSound(109442741778023)
        print("EXTRACTION ACTIVATED")
    end
end)

LaunchNotification()--// NOTIFICACIÓN DE AUTORÍA CON KICK INTERACTIVO (FINAL VER.)
local function LanzarAvisoQQQ()
    local StarterGui = game:GetService("StarterGui")
    local player = game.Players.LocalPlayer
    
    local Bindable = Instance.new("BindableFunction")
    
    Bindable.OnInvoke = function(buttonText)
        -- Ajustado para que coincida con el texto del botón exactamente
        if buttonText == "delete the account lil bro -_-" then
            player:Kick("\n[QQQ+ System]\nYou've been kicked out for being an idiot, lil bro lol\n(Just kidding, you can re-enter if you accept the conditions).")
        elseif buttonText == "lol, but ok" then
            print("El usuario aceptó los términos de QQQ+.")
        end
    end

    local success, err = pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "⚠️ Warning!!",
            Text = "This script has been created by QQQ+. If you got it from another YouTuber, unsubscribe from his channel.",
            Duration = 15,
            Icon = "rbxassetid://6031289232",
            Callback = Bindable,
            Button1 = "lol, but ok",
            Button2 = "delete the account lil bro -_-" -- Texto con el emoji
        })
    end)
    
    local s = Instance.new("Sound", workspace)
    s.SoundId = "rbxassetid://12550616118"
    s.Volume = 1
    s:Play()
    s.Ended:Connect(function() s:Destroy() end)
end

task.delay(1, LanzarAvisoQQQ)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- COLORES PRECISOS
local MONARCH_PURPLE = Color3.fromRGB(135, 0, 255)
local ULTIMATE_BLUE = Color3.fromRGB(20, 80, 225) -- El azul de tu imagen

-- --- 1. ELIMINAR CUADRADOS NEGROS ---
local function fixVFX(v)
    if v:IsA("ParticleEmitter") then
        v.LightEmission = 1 -- Evita que la textura se vuelva un bloque negro
        v.LightInfluence = 0
        v.Color = ColorSequence.new(MONARCH_PURPLE)
        
        -- Si la textura es de brillo (causante de cuadrados), la suavizamos
        if v.Texture:find("glow") or v.Texture:find("rbxassetid://1084969841") then
            v.Transparency = NumberSequence.new(0.8, 1)
        end
    elseif v:IsA("Trail") or v:IsA("Beam") then
        v.Color = ColorSequence.new(MONARCH_PURPLE)
    end
end

-- --- 2. ELIMINAR BARRA ROJA E INTERFAZ ---
local function fixInterface()
    local names = {
        ["Flowing Water"] = "Shadow Strike",
        ["Lethal Whirlwind Stream"] = "Dagger Rush",
        ["Hunter's Grasp"] = "Gate Switch",
        ["Prey's Peril"] = "Shadow Counter",
        ["RAMPAGE"] = "Your Time Is Up."
    }

    for _, v in pairs(PlayerGui:GetDescendants()) do
        -- Cambiar nombres de habilidades
        if v:IsA("TextLabel") and names[v.Text] then
            v.Text = names[v.Text]
            v.TextColor3 = Color3.new(1, 1, 1)
        end
        
        -- FIX ESPECÍFICO: Convertir barra roja de carga en azul
        if v:IsA("Frame") and (v.Name == "Fill" or v.Name:find("Bar")) then
            -- Si detecta el rojo característico de Garou, lo cambia a azul monarca
            if v.BackgroundColor3.R > 0.5 and v.BackgroundColor3.G < 0.4 then
                v.BackgroundColor3 = ULTIMATE_BLUE
                v.BorderColor3 = ULTIMATE_BLUE
            end
        end
        
        -- Estilo de la barra Ultimate (Imagen 3353)
        if v:IsA("Frame") and v.Parent and v.Parent.Name:find("Ultimate") then
            v.BackgroundColor3 = ULTIMATE_BLUE
            v.BorderSizePixel = 0
        end
    end
end

-- --- 3. BUCLE DE EJECUCIÓN ---
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char then
        -- Limpiar efectos del personaje y del mundo (golpes)
        for _, v in pairs(char:GetDescendants()) do fixVFX(v) end
        for _, v in pairs(workspace:GetChildren()) do
            if v.Name == "VFX" then
                for _, effect in pairs(v:GetDescendants()) do fixVFX(effect) end
            end
        end
    end
    fixInterface()
end)

print("Monarch System: Barra roja eliminada y VFX corregidos.")

