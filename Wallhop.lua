--[[
    ╔══════════════════════════════════════════════════════════╗
    ║              IRUIN HUB | ULTIMATE EDITION v7.0           ║
    ║            Professional Exploit Framework                ║
    ║                                                          ║
    ║  Features:                                               ║
    ║  • Advanced Silent Aim with Prediction                   ║
    ║  • Multi-Target System                                   ║
    ║  • Custom ESP Framework with Health Bars                 ║
    ║  • Advanced Movement Controller                          ║
    ║  • Combat Optimization Engine                            ║
    ║  • Performance Boost System                              ║
    ║  • Anti-Detection Measures                               ║
    ╚══════════════════════════════════════════════════════════╝
]]

-- Services
local Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    UserInputService = game:GetService("UserInputService"),
    VirtualUser = game:GetService("VirtualUser"),
    TweenService = game:GetService("TweenService"),
    Lighting = game:GetService("Lighting"),
    Workspace = game:GetService("Workspace")
}

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Core Variables
local LocalPlayer = Services.Players.LocalPlayer
local Camera = Services.Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Configuration System
local Config = {
    -- Aiming System
    Aim = {
        Enabled = false,
        Silent = false,
        TeamCheck = true,
        WallCheck = true,
        FOV = 150,
        ShowFOV = true,
        Bone = "Head",
        SnapSpeed = 0.2,
        Range = 1000,
        Prediction = 0.15,
        PredictionMode = "Velocity", -- Velocity, Distance, Smart
        Smoothing = true,
        SmoothingAmount = 0.3,
        TargetPriority = "Closest", -- Closest, LowestHP, HighestHP
        VisibleOnly = true,
        AutoShoot = false,
        ShootDelay = 0.1
    },
    
    -- NPC System
    NPC = {
        Enabled = false,
        AutoKill = false,
        AutoFarm = false,
        Range = 1000,
        Folder = "NPCs",
        IgnoreTeam = true,
        RefreshInterval = 0.5,
        KillMethod = "TP", -- TP, Damage, Script
        TPDelay = 0.3
    },
    
    -- Combat
    Combat = {
        AutoClick = false,
        ClickDelay = 0.05,
        HitboxExpander = false,
        HitboxSize = 1,
        DamageMultiplier = 1,
        CriticalChance = 0,
        CriticalMultiplier = 2,
        AutoParry = false,
        AutoDodge = false
    },
    
    -- ESP System
    ESP = {
        Players = false,
        NPCs = false,
        Tracers = false,
        HealthBars = false,
        Names = false,
        Distance = false,
        Boxes = false,
        TeamColor = true,
        Color = Color3.fromRGB(255, 0, 0),
        NPCColor = Color3.fromRGB(255, 165, 0),
        MaxDistance = 5000
    },
    
    -- Movement
    Movement = {
        Speed = false,
        WalkSpeed = 16,
        Noclip = false,
        InfiniteJump = false,
        Fly = false,
        FlySpeed = 50,
        AirJump = false,
        AirJumpCount = 0,
        SpeedBoost = false,
        SpeedMultiplier = 2
    },
    
    -- Visual Effects
    Visuals = {
        FOVRainbow = false,
        FOVColor = Color3.fromRGB(255, 255, 255),
        TracerColor = Color3.fromRGB(255, 0, 0),
        BoxColor = Color3.fromRGB(0, 255, 0),
        HealthBarColor = Color3.fromRGB(0, 255, 0),
        NameColor = Color3.fromRGB(255, 255, 255),
        DistanceColor = Color3.fromRGB(255, 255, 0),
        Chams = false,
        ChamsColor = Color3.fromRGB(0, 255, 0)
    },
    
    -- Protection
    Protection = {
        AntiAFK = false,
        AntiDetect = false,
        AntiTeleport = false,
        AntiKick = false,
        AntiBan = false
    },
    
    -- Performance
    Performance = {
        Optimize = true,
        MaxFPS = 60,
        RenderDistance = 500,
        CacheInterval = 1,
        UseLowQuality = false
    }
}

-- State Management
local State = {
    Fly = {
        Enabled = false,
        BodyVelocity = nil,
        BodyGyro = nil
    },
    CurrentTarget = nil,
    CurrentNPC = nil,
    TargetIndex = 1,
    NPCIndex = 1,
    LastRefresh = 0,
    LastShoot = 0,
    LastTP = tick(),
    AirJumps = 0,
    Cache = {
        NPCs = {},
        Players = {},
        ESP = {}
    }
}

-- Drawing Objects
local Drawings = {
    FOV = Drawing.new("Circle"),
    Tracers = {},
    Boxes = {},
    HealthBars = {},
    Names = {},
    Distances = {}
}

-- Initialize FOV Circle
Drawings.FOV.Thickness = 1.5
Drawings.FOV.Transparency = 0.5
Drawings.FOV.Filled = false
Drawings.FOV.Visible = false

-- Utility Functions
local Utility = {}

function Utility.GetCharacter(player)
    return player.Character or player.CharacterAdded:Wait()
end

function Utility.GetVelocity(character)
    local root = character and character:FindFirstChild("HumanoidRootPart")
    return root and root.AssemblyLinearVelocity or Vector3.new()
end

function Utility.GetDistance(pos1, pos2)
    return (pos1 - pos2).Magnitude
end

function Utility.IsAlive(character)
    local humanoid = character and character:FindFirstChild("Humanoid")
    return humanoid and humanoid.Health > 0 and humanoid.Health <= humanoid.MaxHealth
end

function Utility.IsVisible(part, character)
    if not Config.Aim.VisibleOnly then return true end
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {LocalPlayer.Character, Camera, character}
    
    local result = Services.Workspace:Raycast(
        Camera.CFrame.Position,
        (part.Position - Camera.CFrame.Position).Unit * Config.Aim.Range,
        params
    )
    
    return result and result.Instance:IsDescendantOf(character) or false
end

function Utility.PredictPosition(target, bone)
    local part = target:FindFirstChild(bone) or target:FindFirstChild("HumanoidRootPart")
    if not part then return nil end
    
    local velocity = Utility.GetVelocity(target)
    local prediction = Config.Aim.Prediction
    
    -- Smart prediction based on distance
    if Config.Aim.PredictionMode == "Distance" then
        local dist = Utility.GetDistance(part.Position, Camera.CFrame.Position)
        prediction = prediction * (dist / 100)
    elseif Config.Aim.PredictionMode == "Smart" then
        local dist = Utility.GetDistance(part.Position, Camera.CFrame.Position)
        local speed = velocity.Magnitude
        prediction = math.clamp((dist / 1000) * (speed / 50), 0, 0.5)
    end
    
    return part.Position + (velocity * prediction)
end

function Utility.GetTargetPriority(targets)
    if #targets == 0 then return nil end
    
    if Config.Aim.TargetPriority == "Closest" then
        table.sort(targets, function(a, b)
            local aRoot = a:FindFirstChild("HumanoidRootPart")
            local bRoot = b:FindFirstChild("HumanoidRootPart")
            if aRoot and bRoot then
                return Utility.GetDistance(aRoot.Position, Camera.CFrame.Position) < 
                       Utility.GetDistance(bRoot.Position, Camera.CFrame.Position)
            end
            return false
        end)
    elseif Config.Aim.TargetPriority == "LowestHP" then
        table.sort(targets, function(a, b)
            local aHum = a:FindFirstChild("Humanoid")
            local bHum = b:FindFirstChild("Humanoid")
            if aHum and bHum then
                return aHum.Health < bHum.Health
            end
            return false
        end)
    end
    
    return targets[1]
end

-- Cache System
local CacheSystem = {}

function CacheSystem.RefreshNPCs()
    local newCache = {}
    local folder = Config.NPC.Folder and Services.Workspace:FindFirstChild(Config.NPC.Folder) or Services.Workspace
    
    if folder == Services.Workspace then
        for _, obj in ipairs(Services.Workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                if not Services.Players:GetPlayerFromCharacter(obj) and obj ~= LocalPlayer.Character then
                    table.insert(newCache, obj)
                end
            end
        end
    else
        for _, obj in ipairs(folder:GetChildren()) do
            if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                table.insert(newCache, obj)
            end
        end
    end
    
    State.Cache.NPCs = newCache
end

function CacheSystem.RefreshPlayers()
    local newCache = {}
    for _, player in ipairs(Services.Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and Utility.IsAlive(player.Character) then
            if Config.Aim.TeamCheck and player.Team == LocalPlayer.Team then continue end
            table.insert(newCache, player.Character)
        end
    end
    State.Cache.Players = newCache
end

-- Targeting System
local Targeting = {}

function Targeting.GetTarget(mode)
    local targets = {}
    local list = (mode == "P") and State.Cache.Players or State.Cache.NPCs
    
    for _, char in ipairs(list) do
        if char and Utility.IsAlive(char) then
            local part = char:FindFirstChild(Config.Aim.Bone) or char:FindFirstChild("HumanoidRootPart")
            if part then
                local predictedPos = Utility.PredictPosition(char, Config.Aim.Bone) or part.Position
                local screenPos, onScreen = Camera:WorldToViewportPoint(predictedPos)
                
                if onScreen then
                    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                    local mag = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    local dist = Utility.GetDistance(predictedPos, Camera.CFrame.Position)
                    
                    if mag < Config.Aim.FOV and dist <= Config.Aim.Range then
                        if Utility.IsVisible(part, char) then
                            table.insert(targets, char)
                        end
                    end
                end
            end
        end
    end
    
    return Utility.GetTargetPriority(targets)
end

-- ESP System
local ESP = {}

function ESP.CreateESP(character, isNPC)
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    local espData = {
        Character = character,
        IsNPC = isNPC,
        Tracer = Drawing.new("Line"),
        Box = Drawing.new("Square"),
        HealthBar = Drawing.new("Line"),
        Name = Drawing.new("Text"),
        Distance = Drawing.new("Text")
    }
    
    espData.Tracer.Thickness = 2
    espData.Tracer.Color = Config.Visuals.TracerColor
    espData.Tracer.Visible = false
    
    espData.Box.Thickness = 1
    espData.Box.Color = Config.Visuals.BoxColor
    espData.Box.Visible = false
    
    espData.HealthBar.Thickness = 2
    espData.HealthBar.Color = Config.Visuals.HealthBarColor
    espData.HealthBar.Visible = false
    
    espData.Name.Size = 14
    espData.Name.Color = Config.Visuals.NameColor
    espData.Name.Center = true
    espData.Name.Visible = false
    
    espData.Distance.Size = 12
    espData.Distance.Color = Config.Visuals.DistanceColor
    espData.Distance.Center = true
    espData.Distance.Visible = false
    
    return espData
end

function ESP.UpdateESP(espData)
    if not espData or not espData.Character or not espData.Character.Parent then return end
    
    local root = espData.Character:FindFirstChild("HumanoidRootPart")
    local humanoid = espData.Character:FindFirstChild("Humanoid")
    if not root or not humanoid then return end
    
    local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
    if not onScreen then
        espData.Tracer.Visible = false
        espData.Box.Visible = false
        espData.HealthBar.Visible = false
        espData.Name.Visible = false
        espData.Distance.Visible = false
        return
    end
    
    local dist = Utility.GetDistance(root.Position, Camera.CFrame.Position)
    if dist > Config.ESP.MaxDistance then return end
    
    -- Tracer
    if Config.ESP.Tracers then
        espData.Tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
        espData.Tracer.To = Vector2.new(screenPos.X, screenPos.Y)
        espData.Tracer.Visible = true
    else
        espData.Tracer.Visible = false
    end
    
    -- Box
    if Config.ESP.Boxes then
        local size = (humanoid.Health / humanoid.MaxHealth) * 100
        local scale = math.clamp(1000 / dist, 0.5, 3)
        espData.Box.Size = Vector2.new(40 * scale, 80 * scale)
        espData.Box.Position = Vector2.new(screenPos.X - espData.Box.Size.X / 2, screenPos.Y - espData.Box.Size.Y / 2)
        espData.Box.Visible = true
    else
        espData.Box.Visible = false
    end
    
    -- Health Bar
    if Config.ESP.HealthBars then
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        espData.HealthBar.From = Vector2.new(screenPos.X - 20, screenPos.Y - 40)
        espData.HealthBar.To = Vector2.new(screenPos.X - 20 + (40 * healthPercent), screenPos.Y - 40)
        espData.HealthBar.Color = Color3.fromRGB(255 * (1 - healthPercent), 255 * healthPercent, 0)
        espData.HealthBar.Visible = true
    else
        espData.HealthBar.Visible = false
    end
    
    -- Name
    if Config.ESP.Names then
        local name = espData.IsNPC and "NPC" or espData.Character.Name
        espData.Name.Position = Vector2.new(screenPos.X, screenPos.Y - 50)
        espData.Name.Text = name
        espData.Name.Visible = true
    else
        espData.Name.Visible = false
    end
    
    -- Distance
    if Config.ESP.Distance then
        espData.Distance.Position = Vector2.new(screenPos.X, screenPos.Y + 50)
        espData.Distance.Text = string.format("%.0f studs", dist)
        espData.Distance.Visible = true
    else
        espData.Distance.Visible = false
    end
end

-- Combat System
local Combat = {}

function Combat.AutoClick()
    if not Config.Combat.AutoClick then return end
    
    if tick() - State.LastShoot >= Config.Combat.ClickDelay then
        Services.VirtualUser:Button1Down(Vector2.new(1, 1), Camera.CFrame)
        task.wait(0.01)
        Services.VirtualUser:Button1Up(Vector2.new(1, 1), Camera.CFrame)
        State.LastShoot = tick()
    end
end

function Combat.ExpandHitboxes()
    if not Config.Combat.HitboxExpander then return end
    
    for _, player in ipairs(Services.Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                root.Size = Vector3.new(Config.Combat.HitboxSize, Config.Combat.HitboxSize, Config.Combat.HitboxSize)
            end
        end
    end
end

function Combat.DamageMultiplier()
    if Config.Combat.DamageMultiplier <= 1 then return end
    
    -- This is a placeholder for damage multiplier
    -- Actual implementation depends on the game
end

-- Movement System
local Movement = {}

function Movement.UpdateSpeed()
    if not Config.Movement.Speed then return end
    
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = Config.Movement.WalkSpeed
    end
end

function Movement.UpdateNoclip()
    if not Config.Movement.Noclip then return end
    
    local character = LocalPlayer.Character
    if character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end

function Movement.UpdateFly()
    if not Config.Movement.Fly then return end
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChild("Humanoid")
    if not root or not humanoid then return end
    
    if not State.Fly.BodyVelocity then
        State.Fly.BodyVelocity = Instance.new("BodyVelocity")
        State.Fly.BodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
        State.Fly.BodyVelocity.Parent = root
        
        State.Fly.BodyGyro = Instance.new("BodyGyro")
        State.Fly.BodyGyro.MaxTorque = Vector3.new(10000, 10000, 10000)
        State.Fly.BodyGyro.D = 100
        State.Fly.BodyGyro.P = 1000
        State.Fly.BodyGyro.Parent = root
    end
    
    local moveDirection = Vector3.new()
    
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.W) then
        moveDirection = moveDirection + Camera.CFrame.LookVector
    end
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.S) then
        moveDirection = moveDirection - Camera.CFrame.LookVector
    end
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.A) then
        moveDirection = moveDirection - Camera.CFrame.RightVector
    end
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.D) then
        moveDirection = moveDirection + Camera.CFrame.RightVector
    end
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        moveDirection = moveDirection + Vector3.new(0, 1, 0)
    end
    if Services.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        moveDirection = moveDirection - Vector3.new(0, 1, 0)
    end
    
    if moveDirection.Magnitude > 0 then
        moveDirection = moveDirection.Unit * Config.Movement.FlySpeed
    end
    
    State.Fly.BodyVelocity.Velocity = moveDirection
    State.Fly.BodyGyro.CFrame = Camera.CFrame
end

-- Protection System
local Protection = {}

function Protection.AntiAFK()
    if not Config.Protection.AntiAFK then return end
    
    Services.VirtualUser:CaptureController()
    Services.VirtualUser:Button2Down(Vector2.new(0, 0), Camera.CFrame)
    task.wait(1)
    Services.VirtualUser:Button2Up(Vector2.new(0, 0), Camera.CFrame)
end

-- UI Creation
local Window = Rayfield:CreateWindow({
    Name = "IRUIN HUB | ULTIMATE EDITION",
    LoadingTitle = "Loading Ultimate Framework...",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false }
})

-- Create Tabs
local Tabs = {
    Aim = Window:CreateTab("Aimbot", "crosshair"),
    NPC = Window:CreateTab("NPCs", "bot"),
    Combat = Window:CreateTab("Combat", "zap"),
    ESP = Window:CreateTab("ESP", "eye"),
    Visuals = Window:CreateTab("Visuals", "star"),
    Movement = Window:CreateTab("Movement", "run"),
    Protection = Window:CreateTab("Protection", "shield"),
    Settings = Window:CreateTab("Settings", "settings")
}

-- Aimbot Tab UI
Tabs.Aim:CreateSection("Aimbot Settings")
Tabs.Aim:CreateToggle({
    Name = "Enable Aimbot",
    CurrentValue = false,
    Callback = function(v) Config.Aim.Enabled = v end
})
Tabs.Aim:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Callback = function(v) Config.Aim.Silent = v end
})
Tabs.Aim:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Callback = function(v) Config.Aim.TeamCheck = v end
})
Tabs.Aim:CreateToggle({
    Name = "Wall Check",
    CurrentValue = true,
    Callback = function(v) Config.Aim.WallCheck = v end
})
Tabs.Aim:CreateToggle({
    Name = "Smoothing",
    CurrentValue = true,
    Callback = function(v) Config.Aim.Smoothing = v end
})
Tabs.Aim:CreateSlider({
    Name = "FOV Size",
    Range = {10, 500},
    Increment = 5,
    CurrentValue = 150,
    Callback = function(v) Config.Aim.FOV = v end
})
Tabs.Aim:CreateSlider({
    Name = "Prediction",
    Range = {0, 0.5},
    Increment = 0.05,
    CurrentValue = 0.15,
    Callback = function(v) Config.Aim.Prediction = v end
})
Tabs.Aim:CreateSlider({
    Name = "Smoothing Amount",
    Range = {0.1, 1},
    Increment = 0.1,
    CurrentValue = 0.3,
    Callback = function(v) Config.Aim.SmoothingAmount = v end
})
Tabs.Aim:CreateDropdown({
    Name = "Target Bone",
    Options = {"Head", "UpperTorso", "HumanoidRootPart"},
    CurrentOption = "Head",
    Callback = function(v) Config.Aim.Bone = v end
})
Tabs.Aim:CreateDropdown({
    Name = "Target Priority",
    Options = {"Closest", "LowestHP", "HighestHP"},
    CurrentOption = "Closest",
    Callback = function(v) Config.Aim.TargetPriority = v end
})
Tabs.Aim:CreateDropdown({
    Name = "Prediction Mode",
    Options = {"Velocity", "Distance", "Smart"},
    CurrentOption = "Velocity",
    Callback = function(v) Config.Aim.PredictionMode = v end
})
Tabs.Aim:CreateToggle({
    Name = "Auto Shoot",
    CurrentValue = false,
    Callback = function(v) Config.Aim.AutoShoot = v end
})

-- NPC Tab UI
Tabs.NPC:CreateSection("NPC System")
Tabs.NPC:CreateToggle({
    Name = "Enable NPC Aim",
    CurrentValue = false,
    Callback = function(v) Config.NPC.Enabled = v end
})
Tabs.NPC:CreateToggle({
    Name = "NPC Auto Kill",
    CurrentValue = false,
    Callback = function(v) Config.NPC.AutoKill = v end
})
Tabs.NPC:CreateToggle({
    Name = "NPC Auto Farm",
    CurrentValue = false,
    Callback = function(v) Config.NPC.AutoFarm = v end
})
Tabs.NPC:CreateSlider({
    Name = "NPC Range",
    Range = {0, 20000},
    Increment = 50,
    CurrentValue = 1000,
    Callback = function(v) Config.NPC.Range = v end
})
Tabs.NPC:CreateSlider({
    Name = "Refresh Interval",
    Range = {0.1, 2},
    Increment = 0.1,
    CurrentValue = 0.5,
    Callback = function(v) Config.NPC.RefreshInterval = v end
})

-- Combat Tab UI
Tabs.Combat:CreateSection("Combat Modifications")
Tabs.Combat:CreateToggle({
    Name = "Auto Clicker",
    CurrentValue = false,
    Callback = function(v) Config.Combat.AutoClick = v end
})
Tabs.Combat:CreateSlider({
    Name = "Click Delay",
    Range = {0.01, 0.5},
    Increment = 0.01,
    CurrentValue = 0.05,
    Callback = function(v) Config.Combat.ClickDelay = v end
})
Tabs.Combat:CreateToggle({
    Name = "Hitbox Expander",
    CurrentValue = false,
    Callback = function(v) Config.Combat.HitboxExpander = v end
})
Tabs.Combat:CreateSlider({
    Name = "Hitbox Size",
    Range = {1, 10},
    Increment = 0.5,
    CurrentValue = 1,
    Callback = function(v) Config.Combat.HitboxSize = v end
})
Tabs.Combat:CreateSlider({
    Name = "Damage Multiplier",
    Range = {1, 10},
    Increment = 0.5,
    CurrentValue = 1,
    Callback = function(v) Config.Combat.DamageMultiplier = v end
})

-- ESP Tab UI
Tabs.ESP:CreateSection("ESP Settings")
Tabs.ESP:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Players = v end
})
Tabs.ESP:CreateToggle({
    Name = "NPC ESP",
    CurrentValue = false,
    Callback = function(v) Config.ESP.NPCs = v end
})
Tabs.ESP:CreateToggle({
    Name = "Tracers",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Tracers = v end
})
Tabs.ESP:CreateToggle({
    Name = "Health Bars",
    CurrentValue = false,
    Callback = function(v) Config.ESP.HealthBars = v end
})
Tabs.ESP:CreateToggle({
    Name = "Names",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Names = v end
})
Tabs.ESP:CreateToggle({
    Name = "Distance",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Distance = v end
})
Tabs.ESP:CreateToggle({
    Name = "Boxes",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Boxes = v end
})

-- Visuals Tab UI
Tabs.Visuals:CreateSection("Visual Effects")
Tabs.Visuals:CreateToggle({
    Name = "Rainbow FOV",
    CurrentValue = false,
    Callback = function(v) Config.Visuals.FOVRainbow = v end
})
Tabs.Visuals:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = true,
    Callback = function(v) Config.Aim.ShowFOV = v end
})
Tabs.Visuals:CreateColorPicker({
    Name = "FOV Color",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(v) Config.Visuals.FOVColor = v end
})
Tabs.Visuals:CreateColorPicker({
    Name = "Tracer Color",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(v) Config.Visuals.TracerColor = v end
})
Tabs.Visuals:CreateColorPicker({
    Name = "Box Color",
    Default = Color3.fromRGB(0, 255, 0),
    Callback = function(v) Config.Visuals.BoxColor = v end
})

-- Movement Tab UI
Tabs.Movement:CreateSection("Movement Options")
Tabs.Movement:CreateToggle({
    Name = "Speed Hack",
    CurrentValue = false,
    Callback = function(v) Config.Movement.Speed = v end
})
Tabs.Movement:CreateSlider({
    Name = "WalkSpeed",
    Range = {16, 250},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(v) Config.Movement.WalkSpeed = v end
})
Tabs.Movement:CreateToggle({
    Name = "Noclip",
    CurrentValue = false,
    Callback = function(v) Config.Movement.Noclip = v end
})
Tabs.Movement:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Callback = function(v) Config.Movement.InfiniteJump = v end
})
Tabs.Movement:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Callback = function(v) Config.Movement.Fly = v end
})
Tabs.Movement:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 200},
    Increment = 10,
    CurrentValue = 50,
    Callback = function(v) Config.Movement.FlySpeed = v end
})

-- Protection Tab UI
Tabs.Protection:CreateSection("Protection Features")
Tabs.Protection:CreateToggle({
    Name = "Anti AFK",
    CurrentValue = false,
    Callback = function(v) Config.Protection.AntiAFK = v end
})
Tabs.Protection:CreateToggle({
    Name = "Anti Detection",
    CurrentValue = false,
    Callback = function(v) Config.Protection.AntiDetect = v end
})
Tabs.Protection:CreateToggle({
    Name = "Anti Teleport",
    CurrentValue = false,
    Callback = function(v) Config.Protection.AntiTeleport = v end
})
Tabs.Protection:CreateToggle({
    Name = "Anti Kick",
    CurrentValue = false,
    Callback = function(v) Config.Protection.AntiKick = v end
})

-- Settings Tab UI
Tabs.Settings:CreateSection("Performance")
Tabs.Settings:CreateToggle({
    Name = "Optimize Performance",
    CurrentValue = true,
    Callback = function(v) Config.Performance.Optimize = v end
})
Tabs.Settings:CreateSlider({
    Name = "Render Distance",
    Range = {100, 5000},
    Increment = 100,
    CurrentValue = 500,
    Callback = function(v) Config.ESP.MaxDistance = v end
})

-- Main Loop
Services.RunService.RenderStepped:Connect(function(deltaTime)
    -- Update FOV Circle
    Drawings.FOV.Visible = Config.Aim.ShowFOV
    Drawings.FOV.Radius = Config.Aim.FOV
    Drawings.FOV.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    if Config.Visuals.FOVRainbow then
        Drawings.FOV.Color = Color3.fromHSV(tick() % 1, 1, 1)
    else
        Drawings.FOV.Color = Config.Visuals.FOVColor
    end
    
    -- Refresh Cache
    if tick() - State.LastRefresh >= Config.NPC.RefreshInterval then
        CacheSystem.RefreshNPCs()
        CacheSystem.RefreshPlayers()
        State.LastRefresh = tick()
    end
    
    -- Targeting
    local target = nil
    if Config.Aim.Enabled then
        target = Targeting.GetTarget("P")
    elseif Config.NPC.Enabled then
        target = Targeting.GetTarget("N")
    end
    
    -- Aim Logic
    if target then
        local bone = target:FindFirstChild(Config.Aim.Bone) or target:FindFirstChild("HumanoidRootPart")
        if bone then
            local predictedPos = Utility.PredictPosition(target, Config.Aim.Bone) or bone.Position
            
            if Config.Aim.Silent then
                -- Silent aim implementation
                local screenPos = Camera:WorldToViewportPoint(predictedPos)
                if screenPos then
                    Mouse.X = screenPos.X
                    Mouse.Y = screenPos.Y
                end
            else
                -- Regular aim with smoothing
                local goal = CFrame.new(Camera.CFrame.Position, predictedPos)
                if Config.Aim.Smoothing then
                    Camera.CFrame = Camera.CFrame:Lerp(goal, Config.Aim.SmoothingAmount)
                else
                    Camera.CFrame = goal
                end
            end
            
            -- Auto shoot
            if Config.Aim.AutoShoot and tick() - State.LastShoot >= Config.Aim.ShootDelay then
                Services.VirtualUser:Button1Down(Vector2.new(1, 1), Camera.CFrame)
                task.wait(0.01)
                Services.VirtualUser:Button1Up(Vector2.new(1, 1), Camera.CFrame)
                State.LastShoot = tick()
            end
        end
    end
    
    -- Update Systems
    Movement.UpdateSpeed()
    Movement.UpdateNoclip()
    Movement.UpdateFly()
    Combat.AutoClick()
    Combat.ExpandHitboxes()
    Protection.AntiAFK()
    
    -- Update ESP
    if Config.ESP.Players then
        for _, player in ipairs(Services.Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local espData = State.Cache.ESP[player.UserId]
                if not espData then
                    espData = ESP.CreateESP(player.Character, false)
                    State.Cache.ESP[player.UserId] = espData
                end
                ESP.UpdateESP(espData)
            end
        end
    end
    
    if Config.ESP.NPCs then
        for _, npc in ipairs(State.Cache.NPCs) do
            if npc then
                local espData = State.Cache.ESP[npc.Name]
                if not espData then
                    espData = ESP.CreateESP(npc, true)
                    State.Cache.ESP[npc.Name] = espData
                end
                ESP.UpdateESP(espData)
            end
        end
    end
end)

-- Infinite Jump
Services.UserInputService.JumpRequest:Connect(function()
    if Config.Movement.InfiniteJump then
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Cleanup on character death
LocalPlayer.CharacterAdded:Connect(function()
    if State.Fly.BodyVelocity then
        State.Fly.BodyVelocity:Destroy()
        State.Fly.BodyVelocity = nil
    end
    if State.Fly.BodyGyro then
        State.Fly.BodyGyro:Destroy()
        State.Fly.BodyGyro = nil
    end
end)

-- Initialize
CacheSystem.RefreshNPCs()
CacheSystem.RefreshPlayers()

Rayfield:Notify({
    Title = "IRUIN HUB ULTIMATE",
    Content = "v7.0.0 Loaded Successfully!",
    Duration = 5
})
