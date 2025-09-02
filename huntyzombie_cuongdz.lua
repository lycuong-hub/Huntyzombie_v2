-- 🟢 Load UI Library
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/refs/heads/main/UiREDzV2.lua")))()

-- 🟢 Tạo Window chính
local Window = Library:MakeWindow({
    Hub = {
        Title = "HuntyZombie Autofarm v3",
        Animation = "Cường Script Hub"
    },
    Key = {
        KeySystem = false
    }
})

-- 🟢 Tạo Tabs
local TabAutoFarm = Window:MakeTab({Name = "AutoFarm", Icon = "rbxassetid://6023426923"})
local TabSettings = Window:MakeTab({Name = "Settings", Icon = "rbxassetid://6022668898"})

-- 🟢 Biến lưu
local SaveFile = "HuntyZombie_Config.json"
local HttpService = game:GetService("HttpService")

local Settings = {
    AutoFarm = false,
    AutoOpenDoor = false,
    AutoSkillZ = false,
    AutoSkillX = false,
    AutoSkillY = false,
    AutoRespawn = true,
}

-- 🟢 Save & Load Settings
local function SaveSettings()
    writefile(SaveFile, HttpService:JSONEncode(Settings))
end

local function LoadSettings()
    if isfile(SaveFile) then
        local data = readfile(SaveFile)
        local decoded = HttpService:JSONDecode(data)
        for k,v in pairs(decoded) do
            Settings[k] = v
        end
    end
end

LoadSettings()

-- 🟢 Hàm giả lập phím
local VirtualInputManager = game:GetService("VirtualInputManager")

local function PressKey(key)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(0.1)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
end

-- 🟢 AutoFarm Zombie
TabAutoFarm:AddToggle({
    Name = "Auto Farm Zombie",
    Default = Settings.AutoFarm,
    Callback = function(Value)
        Settings.AutoFarm = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoFarm do
                    task.wait(0.5)
                    for _, mob in pairs(workspace:GetChildren()) do
                        if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)
                            game:GetService("VirtualUser"):ClickButton1(Vector2.new())
                        end
                    end
                end
            end)
        end
    end
})

-- 🟢 Auto Open Doors
TabAutoFarm:AddToggle({
    Name = "Auto Open Doors",
    Default = Settings.AutoOpenDoor,
    Callback = function(Value)
        Settings.AutoOpenDoor = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoOpenDoor do
                    task.wait(1)
                    for _, door in pairs(workspace:GetDescendants()) do
                        if door:IsA("ProximityPrompt") and door.Parent then
                            fireproximityprompt(door)
                        end
                    end
                end
            end)
        end
    end
})

-- 🟢 Auto Skill Z
TabAutoFarm:AddToggle({
    Name = "Auto Skill [Z]",
    Default = Settings.AutoSkillZ,
    Callback = function(Value)
        Settings.AutoSkillZ = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoSkillZ do
                    task.wait(2)
                    PressKey(Enum.KeyCode.Z)
                end
            end)
        end
    end
})

-- 🟢 Auto Skill X
TabAutoFarm:AddToggle({
    Name = "Auto Skill [X]",
    Default = Settings.AutoSkillX,
    Callback = function(Value)
        Settings.AutoSkillX = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoSkillX do
                    task.wait(3)
                    PressKey(Enum.KeyCode.X)
                end
            end)
        end
    end
})

-- 🟢 Auto Skill Y
TabAutoFarm:AddToggle({
    Name = "Auto Skill [Y]",
    Default = Settings.AutoSkillY,
    Callback = function(Value)
        Settings.AutoSkillY = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoSkillY do
                    task.wait(4)
                    PressKey(Enum.KeyCode.Y)
                end
            end)
        end
    end
})

-- 🟢 Auto Respawn
TabAutoFarm:AddToggle({
    Name = "Auto Respawn khi chết",
    Default = Settings.AutoRespawn,
    Callback = function(Value)
        Settings.AutoRespawn = Value
        SaveSettings()
        if Value then
            spawn(function()
                while Settings.AutoRespawn do
                    task.wait(1)
                    local player = game.Players.LocalPlayer
                    if player.Character and player.Character:FindFirstChild("Humanoid") then
                        player.Character.Humanoid.Died:Connect(function()
                            task.wait(3) -- chờ một chút cho game respawn
                            player:LoadCharacter() -- respawn lại
                        end)
                    end
                end
            end)
        end
    end
})

-- 🟢 Nút Reset Config
TabSettings:AddButton({
    Name = "Reset Settings",
    Callback = function()
        Settings = {
            AutoFarm = false,
            AutoOpenDoor = false,
            AutoSkillZ = false,
            AutoSkillX = false,
            AutoSkillY = false,
            AutoRespawn = true,
        }
        SaveSettings()
        Library:Notification("Đã reset cài đặt!", 3)
    end
})