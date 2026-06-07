local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Lighting = game:GetService("Lighting")

local Window = Rayfield:CreateWindow({
   Name = "M7nk Apocalypse Hub 🌋 | 🗿",
   LoadingTitle = "مرحباً يا أسطورة!",
   LoadingSubtitle = "كل ميزات الدمار في مكان واحد 👌"
})

-- تبويب التخريب الشامل
local Tab = Window:CreateTab("قسم الدمار الشامل", nil)

-- 1. مود يوم القيامة
Tab:CreateButton({Name = "مود يوم القيامة (البركان) 🌋", Callback = function()
    Lighting.Ambient = Color3.fromRGB(255, 0, 0)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 0, 0)
    Lighting.Brightness = 5
    local fog = Instance.new("Atmosphere", Lighting)
    fog.Density = 0.5
    fog.Color = Color3.fromRGB(255, 0, 0)
end})

-- 2. الطيران
local flying = false
Tab:CreateToggle({Name = "طيران اللاعب (Fly) ✈️", Callback = function(v)
    flying = v
    local HRP = LocalPlayer.Character.HumanoidRootPart
    if flying then
        local BV = Instance.new("BodyVelocity", HRP)
        BV.Name = "M7nkFly"
        BV.MaxForce = Vector3.new(100000, 100000, 100000)
        BV.Velocity = Vector3.new(0, 50, 0)
    else
        if HRP:FindFirstChild("M7nkFly") then HRP.M7nkFly:Destroy() end
    end
end})

-- 3. التجميد والفك
Tab:CreateButton({Name = "تجميد الجميع (Freeze) 🧊", Callback = function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then plr.Character.HumanoidRootPart.Anchored = true end
    end
end})

Tab:CreateButton({Name = "فك التجميد 🧊", Callback = function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character then plr.Character.HumanoidRootPart.Anchored = false end
    end
end})

-- 4. وضعية الشبح
Tab:CreateToggle({Name = "وضعية الشبح 👻", Callback = function(v)
    LocalPlayer.Character.HumanoidRootPart.Transparency = v and 1 or 0
end})

-- 5. دفع الناس
Tab:CreateButton({Name = "دفع الجميع بعيداً 💥", Callback = function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local Force = Instance.new("BodyVelocity", plr.Character.HumanoidRootPart)
            Force.Velocity = Vector3.new(math.random(-50,50), 50, math.random(-50,50))
            Force.MaxForce = Vector3.new(100000, 100000, 100000)
            task.wait(0.5); Force:Destroy()
        end
    end
end})

-- 6. تغيير الأوقات
Tab:CreateButton({Name = "تغيير الوقت (ليل/نهار) ☀️/🌑", Callback = function()
    Lighting.TimeOfDay = (Lighting.TimeOfDay == "12:00:00") and "00:00:00" or "12:00:00"
end})

Rayfield:Notify({Title = "جاهز يا أسطورة!", Content = "كل الميزات مفعلة الآن.. استمتع في التخريب! 👌", Duration = 5})
