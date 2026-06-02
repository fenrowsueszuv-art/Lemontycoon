--// Rayfield UI Yüklemesi
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

--// Linki arka planda ve güvenli bir şekilde panoya kopyala
pcall(function()
    setclipboard("https://link-hub.net/6168331/D18iRW4Y2Yj3")
end)

local Window = Rayfield:CreateWindow({
    Name = "Lemon Tycoon - Premium V12",
    LoadingTitle = "Lemon Engine V12 Loaded",
    LoadingSubtitle = "Fixes by AI Collaborator",
    ConfigurationSaving = { Enabled = false },
    KeySystem = true, -- Key sistemi aktif
    KeySettings = {
        Title = "Lemon Engine | Key System",
        Subtitle = "Link Panonuza Kopyalandı!",
        Note = "Key alma linki kopyalandı. Tarayıcınıza yapıştırıp keyi alın.",
        FileName = "LemonTycoonKey", -- Keyi bir kez girince bilgisayara kaydeder
        SaveKey = true, 
        GrabKeyFromUrl = false, 
        Key = {"script-beta2U9YPLGP8"}, -- Doğru key
    }
})

--// Menü oluştuktan sonra ekrana kopyalandı bildirimi gönder (Çökmeyi önler)
Rayfield:Notify({
    Title = "Link Otomatik Kopyalandı!",
    Content = "Key alma linki panonuza başarıyla kopyalandı. Tarayıcınıza yapıştırıp ilerleyin!",
    Duration = 6,
    Image = 4483362458,
})

local MainTab = Window:CreateTab("Main Automation", 4483362458)
local WorldTab = Window:CreateTab("World & Maze", 4483362458)

--// Servisler
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

--// GELİŞTİRİLMİŞ YANILMAZ ARSA BULUCU (İsmini arayarak bulur)
local function findMyTycoon()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextBox") then
            if v.Text:find(LocalPlayer.Name) or v.Text:lower():find("heellno7") then
                local current = v.Parent
                while current and current ~= workspace do
                    if current.Name:sub(1,6) == "Tycoon" or current.Name:lower():find("stand") or current:FindFirstChild("Purchases") then
                        return current
                    end
                    current = current.Parent
                end
            end
        end
    end
    for _, v in pairs(workspace:GetChildren()) do
        if v:FindFirstChild("Owner") and v.Owner.Value == LocalPlayer then
            return v
        end
    end
    return nil
end

local userTycoon = findMyTycoon()

if not userTycoon then
    Rayfield:Notify({
        Title = "Arsa Bulunamadı",
        Content = "Lütfen standınızın yakınında durup kodu tekrar çalıştırın!",
        Duration = 6,
    })
    userTycoon = workspace:FindFirstChildOfClass("Folder") 
end

--// Değişkenler
local AutoBuy = false
local AutoUpgrade = false
local AutoFruit = false
local AutoRebirth = false
local AutoEvolve = false

local function isSpamButton(name)
    local n = name:lower()
    if n:find("name") or n:find("edit") or n:find("rename") or n:find("text") or n:find("sign") or n:find("tabela") or n:find("custom") then
        return true
    end
    return false
end

-- 1. BUGSUZ OTO SATIN ALMA (INSTANT BUY)
local function buyAllAffordable()
    if not userTycoon or not userTycoon:FindFirstChild("Purchases") then return end
    for _, obj in ipairs(userTycoon.Purchases:GetDescendants()) do
        if obj:IsA("Model") and not isSpamButton(obj.Name) then
            local shown = obj:GetAttribute("Shown")
            local purchased = obj:GetAttribute("Purchased")
            if shown == true and purchased ~= true then
                local purchase = obj:FindFirstChild("Purchase")
                if purchase and purchase:IsA("RemoteFunction") then
                    pcall(function() purchase:InvokeServer() end)
                end
            end
        end
    end
end

task.spawn(function()
    while true do
        task.wait(0.3)
        if AutoBuy and userTycoon then
            pcall(buyAllAffordable)
        end
    end
end)

-- 2. MENÜ AÇMAYAN AKILLI OTO YÜKSELTME (AUTO UPGRADE)
local upgradeRemotes = {}
local lastUpgradeScan = 0

local function refreshUpgradeRemotes()
    upgradeRemotes = {}
    if not userTycoon or not userTycoon:FindFirstChild("Purchases") then return end
    for _, obj in ipairs(userTycoon.Purchases:GetDescendants()) do
        if obj:IsA("RemoteFunction") and obj.Name == "Upgrade" then
            if obj.Parent and not isSpamButton(obj.Parent.Name) then
                table.insert(upgradeRemotes, obj)
            end
        end
    end
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if AutoUpgrade and userTycoon then
            if tick() - lastUpgradeScan > 5 then
                refreshUpgradeRemotes()
                lastUpgradeScan = tick()
            end

            for _, remote in ipairs(upgradeRemotes) do
                if remote.Parent then
                    pcall(function() 
                        remote:InvokeServer(1)
                    end)
                end
            end
        end
    end
end)

-- 3. SIFIR IŞINLANMA - GÖRÜNMEZ LİMON TOPLAMA (GHOST HARVEST)
task.spawn(function()
    while true do
        task.wait(0.3)
        if AutoFruit then
            pcall(function()
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if not AutoFruit then break end
                    if obj:IsA("ClickDetector") and obj.Parent and obj.Parent.Name == "ClickPart" then
                        fireclickdetector(obj)
                    end
                end
            end)
        end
    end
end)

-- 4. AKILLI REBIRTH SİSTEMİ
local function getRebirthRemote()
    if not userTycoon or not userTycoon:FindFirstChild("Remotes") then return nil end
    return userTycoon.Remotes:FindFirstChild("Rebirth")
end

task.spawn(function()
    while true do
        task.wait(1.5)
        if AutoRebirth and userTycoon then
            local remote = getRebirthRemote()
            if remote then
                pcall(function() remote:InvokeServer() end)
            end
        end
    end
end)

-- 5. AKILLI EVOLVE SİSTEMİ
task.spawn(function()
    while true do
        task.wait(2.0)
        if AutoEvolve and userTycoon and userTycoon:FindFirstChild("Remotes") then
            local remote = userTycoon.Remotes:FindFirstChild("Evolve")
            if remote then
                pcall(function() remote:InvokeServer() end)
            end
        end
    end
end)

-- ========================================================================
-- RAYFIELD ARAYÜZ DEĞİŞTİRİCİLERİ
-- ========================================================================

MainTab:CreateToggle({
    Name = "Auto Buy (No Menu Spam)",
    CurrentValue = false,
    Flag = "AutoBuy",
    Callback = function(Value) AutoBuy = Value end,
})

MainTab:CreateToggle({
    Name = "Auto Upgrade (Safe Mode)",
    CurrentValue = false,
    Flag = "AutoUpgrade",
    Callback = function(Value) AutoUpgrade = Value end,
})

MainTab:CreateToggle({
    Name = "Auto Fruit (Zero Teleport - Ghost Harvest)",
    CurrentValue = false,
    Flag = "AutoFruit",
    Callback = function(Value) AutoFruit = Value end,
})

MainTab:CreateToggle({
    Name = "Auto Rebirth Loops",
    CurrentValue = false,
    Flag = "AutoRebirth",
    Callback = function(Value) AutoRebirth = Value end,
})

MainTab:CreateToggle({
    Name = "Auto Evolve (x10 Speed)",
    CurrentValue = false,
    Flag = "AutoEvolve",
    Callback = function(Value) AutoEvolve = Value end,
})

-- LABİRENT VE TELEPORT ÖZELLİKLERİ (WORLD TAB)
WorldTab:CreateButton({
    Name = "Teleport to Sewer Key Location",
    Callback = function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(-120, -45, 340)
        end
    end,
})

WorldTab:CreateButton({
    Name = "Teleport to UFO Key Location",
    Callback = function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(205, -45, -510)
        end
    end,
})

WorldTab:CreateButton({
    Name = "Instant Teleport to Stand",
    Callback = function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") and userTycoon then
            local base = userTycoon:FindFirstChild("Base") or userTycoon:FindFirstChildOfClass("BasePart")
            if base then
                char.HumanoidRootPart.CFrame = base.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end,
})
