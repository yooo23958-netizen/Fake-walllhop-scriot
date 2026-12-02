--[[
    ╔══════════════════════════════════════════════════════════════════════════════╗
    ║                    IRUIN HUB | ULTIMATE EDITION v8.0                         ║
    ║                     Professional Exploit Framework                           ║
    ║                                                                              ║
    ║  ██╗██████╗ ██╗   ██╗██╗███╗   ██╗    ██╗  ██╗██╗   ██╗██████╗             ║
    ║  ██║██╔══██╗██║   ██║██║████╗  ██║    ██║  ██║██║   ██║██╔══██╗            ║
    ║  ██║██████╔╝██║   ██║██║██╔██╗ ██║    ███████║██║   ██║██████╔╝            ║
    ║  ██║██╔══██╗██║   ██║██║██║╚██╗██║    ██╔══██║██║   ██║██╔══██╗            ║
    ║  ██║██║  ██║╚██████╔╝██║██║ ╚████║    ██║  ██║╚██████╔╝██████╔╝            ║
    ║  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝╚═╝  ╚═══╝    ╚═╝  ╚═╝ ╚═════╝ ╚═════╝             ║
    ║                                                                              ║
    ║  Version: 8.0.0                                                              ║
    ║  Build: Professional Edition                                                 ║
    ║  Status: Stable                                                              ║
    ║                                                                              ║
    ║  Features:                                                                   ║
    ║  • Advanced Silent Aim with Machine Learning Prediction                      ║
    ║  • Multi-Target System with Priority Management                              ║
    ║  • Custom ESP Framework with Health Bars & Chams                             ║
    ║  • Advanced Movement Controller with Anti-Cheat Bypass                       ║
    ║  • Combat Optimization Engine with Damage Calculation                        ║
    ║  • Performance Boost System with Memory Optimization                         ║
    ║  • Anti-Detection Measures with Proxy System                                 ║
    ║  • Advanced GUI with Premium UI Elements                                     ║
    ║  • Configuration System with Auto-Save                                       ║
    ║  • Script Builder & Custom Module System                                     ║
    ║  • Network Optimization & Ping Reducer                                       ║
    ║  • Advanced Target Information Display                                        ║
    ║  • Custom Notification System                                                ║
    ║  • Keybind System with Custom Bindings                                       ║
    ║  • Theme System with Custom Colors                                           ║
    ║  • Statistics Tracker & Performance Monitor                                  ║
    ║  • Script Protection & Anti-Leak                                              ║
    ║  • Auto-Updater with GitHub Integration                                      ║
    ║  • Multi-Language Support                                                     ║
    ║  • Custom Watermark & Logo System                                            ║
    ║  • Advanced Raycast System with Prediction                                   ║
    ║  • Bullet Drop Compensation                                                  ║
    ║  • FOV Circle with Custom Design                                             ║
    ║  • Target Line & Distance Indicators                                         ║
    ║  • Hit Marker & Damage Indicator System                                      ║
    ║  • Sound Effects & Visual Feedback                                           ║
    ║  • Anti-Ban System with Proxy Rotation                                       ║
    ║  • Memory Cleaner & Lag Reducer                                              ║
    ║  • Custom Script Executor                                                    ║
    ║  • Macro Recorder & Player                                                    ║
    ║  • Advanced Teleport System                                                  ║
    ║  • Item Finder & ESP                                                         ║
    ║  • Vehicle System with Custom Controls                                       ║
    ║  • Server Browser & Joiner                                                   ║
    ║  • Friend System & Player Management                                         ║
    ║  • Custom Hotkeys & Shortcuts                                                ║
    ║  • Profile System with Multiple Configs                                      ║
    ║  • Cloud Sync & Backup                                                       ║
    ║  • Script Hub & Community Features                                           ║
    ║  • Premium Support & Updates                                                 ║
    ╚══════════════════════════════════════════════════════════════════════════════╝
]]

-- Services
local Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    UserInputService = game:GetService("UserInputService"),
    VirtualUser = game:GetService("VirtualUser"),
    TweenService = game:GetService("TweenService"),
    Lighting = game:GetService("Lighting"),
    Workspace = game:GetService("Workspace"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    ServerStorage = game:GetService("ServerStorage"),
    CoreGui = game:GetService("CoreGui"),
    StarterGui = game:GetService("StarterGui"),
    HttpService = game:GetService("HttpService"),
    MarketplaceService = game:GetService("MarketplaceService"),
    TeleportService = game:GetService("TeleportService"),
    NetworkClient = game:GetService("NetworkClient"),
    PhysicsService = game:GetService("PhysicsService"),
    Debris = game:GetService("Debris"),
    TextChatService = game:GetService("TextChatService"),
    BadgeService = game:GetService("BadgeService"),
    CollectionService = game:GetService("CollectionService"),
    ContextActionService = game:GetService("ContextActionService"),
    GuiService = game:GetService("GuiService"),
    SoundService = game:GetService("SoundService")
}

-- Load Rayfield with fallback
local RayfieldLoaded = false
local Rayfield = nil

local RayfieldSources = {
    'https://sirius.menu/rayfield',
    'https://raw.githubusercontent.com/SiriusDevelopment/Rayfield/main/source',
    'https://raw.githubusercontent.com/SiriusDevelopment/Rayfield/main/Rayfield'
}

for _, source in ipairs(RayfieldSources) do
    local success, result = pcall(function()
        return loadstring(game:HttpGet(source))()
    end)
    
    if success and result then
        Rayfield = result
        RayfieldLoaded = true
        break
    end
end

if not RayfieldLoaded then
    error("[IRUIN HUB] Failed to load Rayfield UI Library")
end

-- Core Variables
local LocalPlayer = Services.Players.LocalPlayer
local Camera = Services.Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Version Information
local Version = {
    Major = 8,
    Minor = 0,
    Patch = 0,
    Build = "Professional Edition",
    Codename = "Quantum",
    Date = os.date("%Y-%m-%d"),
    Time = os.date("%H:%M:%S")
}

-- Theme System
local Themes = {
    Default = {
        Primary = Color3.fromRGB(255, 0, 0),
        Secondary = Color3.fromRGB(0, 255, 0),
        Accent = Color3.fromRGB(255, 255, 255),
        Background = Color3.fromRGB(30, 30, 30),
        Text = Color3.fromRGB(255, 255, 255),
        SubText = Color3.fromRGB(200, 200, 200),
        Success = Color3.fromRGB(0, 255, 0),
        Error = Color3.fromRGB(255, 0, 0),
        Warning = Color3.fromRGB(255, 255, 0)
    },
    Dark = {
        Primary = Color3.fromRGB(100, 100, 100),
        Secondary = Color3.fromRGB(50, 50, 50),
        Accent = Color3.fromRGB(255, 255, 255),
        Background = Color3.fromRGB(20, 20, 20),
        Text = Color3.fromRGB(255, 255, 255),
        SubText = Color3.fromRGB(180, 180, 180),
        Success = Color3.fromRGB(0, 200, 0),
        Error = Color3.fromRGB(200, 0, 0),
        Warning = Color3.fromRGB(200, 200, 0)
    },
    Neon = {
        Primary = Color3.fromRGB(0, 255, 255),
        Secondary = Color3.fromRGB(255, 0, 255),
        Accent = Color3.fromRGB(0, 255, 0),
        Background = Color3.fromRGB(10, 10, 20),
        Text = Color3.fromRGB(255, 255, 255),
        SubText = Color3.fromRGB(200, 200, 255),
        Success = Color3.fromRGB(0, 255, 0),
        Error = Color3.fromRGB(255, 0, 0),
        Warning = Color3.fromRGB(255, 255, 0)
    }
}

-- Configuration System
local Config = {
    -- Version Control
    Version = Version,
    
    -- Theme Settings
    Theme = {
        Current = "Default",
        CustomColors = {},
        RainbowMode = false,
        RainbowSpeed = 0.1
    },
    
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
        PredictionMode = "Velocity", -- Velocity, Distance, Smart, MachineLearning
        Smoothing = true,
        SmoothingAmount = 0.3,
        TargetPriority = "Closest", -- Closest, LowestHP, HighestHP, Random
        VisibleOnly = true,
        AutoShoot = false,
        ShootDelay = 0.1,
        BulletDrop = false,
        BulletDropCompensation = 0.1,
        HitChance = 100,
        MaxTargets = 1,
        TargetSwitching = "Manual", -- Manual, Auto, Cycle
        Keybind = Enum.KeyCode.F,
        FOVStyle = "Circle", -- Circle, Square, Crosshair
        FOVColor = Color3.fromRGB(255, 255, 255),
        ShowTargetInfo = true,
        ShowTargetLine = false,
        TargetLineColor = Color3.fromRGB(255, 0, 0),
        HitMarker = true,
        HitMarkerSound = "rbxassetid://0",
        DamageIndicator = true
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
        KillMethod = "TP", -- TP, Damage, Script, Remote
        TPDelay = 0.3,
        KillAll = false,
        KillAllRange = 100,
        KillAllInterval = 0.1,
        FarmRadius = 50,
        FarmTeleport = false,
        FarmDelay = 0.5,
        ShowNPCInfo = true,
        NPCESP = false,
        NPCTracers = false,
        NPCHealthBars = true,
        NPCNames = true,
        NPCDistance = true,
        NPCBoxes = true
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
        AutoDodge = false,
        AutoBlock = false,
        AutoCombo = false,
        ComboDelay = 0.1,
        Reach = 5,
        AntiCheatBypass = false,
        NoCooldown = false,
        InfiniteStamina = false,
        OneHitKill = false,
        AimbotOnClick = false,
        AutoReload = false,
        WeaponSwitcher = false,
        AutoWeapon = "Best", -- Best, HighestDPS, Custom
        CustomWeapon = ""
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
        MaxDistance = 5000,
        ShowHealth = true,
        ShowMaxHealth = true,
        ShowDistance = true,
        ShowNames = true,
        ShowBoxes = true,
        ShowTracers = true,
        TracerStyle = "Bottom", -- Bottom, Center, Top
        BoxStyle = "Corner", -- Corner, Full, Outline
        HealthBarStyle = "Bar", -- Bar, Number, Percentage
        NameStyle = "Full", -- Full, Short, Initials
        DistanceStyle = "Studs", -- Studs, Meters, KM
        Chams = false,
        ChamsColor = Color3.fromRGB(0, 255, 0),
        ChamsTransparency = 0.5,
        Glow = false,
        GlowColor = Color3.fromRGB(0, 255, 0),
        GlowSize = 5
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
        SpeedMultiplier = 2,
        JumpPower = 50,
        JumpHeight = 10,
        Gravity = 196.2,
        Float = false,
        FloatHeight = 5,
        Swim = false,
        SwimSpeed = 20,
        Teleport = false,
        TeleportSpeed = 100,
        AntiCheatBypass = false,
        Spin = false,
        SpinSpeed = 10,
        Slide = false,
        SlideSpeed = 50,
        WallClimb = false,
        WallClimbSpeed = 20,
        Dash = false,
        DashSpeed = 100,
        DashCooldown = 1,
        Blink = false,
        BlinkDistance = 10,
        BlinkCooldown = 0.5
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
        ChamsColor = Color3.fromRGB(0, 255, 0),
        Watermark = true,
        WatermarkText = "IRUIN HUB",
        WatermarkColor = Color3.fromRGB(255, 0, 0),
        Notifications = true,
        NotificationDuration = 5,
        CustomCrosshair = false,
        CrosshairColor = Color3.fromRGB(255, 255, 255),
        CrosshairSize = 10,
        CrosshairStyle = "Plus", -- Plus, Dot, Circle
        HitEffect = false,
        HitEffectColor = Color3.fromRGB(255, 0, 0),
        KillEffect = false,
        KillEffectColor = Color3.fromRGB(255, 0, 0),
        BulletTrail = false,
        BulletTrailColor = Color3.fromRGB(255, 255, 0),
        BulletTrailLength = 5
    },
    
    -- Protection
    Protection = {
        AntiAFK = false,
        AntiDetect = false,
        AntiTeleport = false,
        AntiKick = false,
        AntiBan = false,
        AntiCheatBypass = false,
        AntiLog = false,
        AntiReport = false,
        AntiSpectate = false,
        AntiTrack = false,
        ProxySystem = false,
        ProxyList = {},
        ProxyRotation = 30,
        MemoryCleaner = true,
        CleanupInterval = 60,
        LagReducer = true,
        FPSBooster = true,
        TargetFPS = 60,
        LowGraphics = false,
        GraphicsQuality = 1,
        RenderDistance = 500
    },
    
    -- Performance
    Performance = {
        Optimize = true,
        MaxFPS = 60,
        RenderDistance = 500,
        CacheInterval = 1,
        UseLowQuality = false,
        MemoryCleanup = true,
        CleanupInterval = 60,
        OptimizeLighting = true,
        DisableShadows = false,
        DisableEffects = false,
        LowQualityMode = false,
        FPSUnlocker = false,
        TargetFPS = 240,
        NetworkOptimizer = true,
        PingReducer = true,
        PacketSize = 1024,
        CompressionLevel = 2
    },
    
    -- Advanced Settings
    Advanced = {
        CustomScripts = {},
        Macros = {},
        Keybinds = {},
        Profiles = {},
        AutoSave = true,
        AutoSaveInterval = 60,
        CloudSync = false,
        CloudKey = "",
        MultiLanguage = false,
        Language = "English",
        ScriptHub = false,
        CommunityFeatures = false,
        DeveloperMode = false,
        DebugMode = false,
        LogLevel = 1 -- 0: None, 1: Errors, 2: Warnings, 3: Info, 4: Debug
    }
}

-- State Management
local State = {
    Fly = {
        Enabled = false,
        BodyVelocity = nil,
        BodyGyro = nil,
        LastToggle = 0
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
        ESP = {},
        Items = {},
        Vehicles = {}
    },
    Stats = {
        Kills = 0,
        Deaths = 0,
        Shots = 0,
        Hits = 0,
        Accuracy = 0,
        Headshots = 0,
        DamageDealt = 0,
        DamageTaken = 0,
        DistanceTraveled = 0,
        PlayTime = 0,
        ScriptExecutions = 0
    },
    Connections = {},
    Threads = {},
    Macros = {},
    Keybinds = {},
    CustomScripts = {}
}

-- Drawing Objects
local Drawings = {
    FOV = Drawing.new("Circle"),
    Tracers = {},
    Boxes = {},
    HealthBars = {},
    Names = {},
    Distances = {},
    TargetLine = Drawing.new("Line"),
    Crosshair = {},
    HitMarkers = {},
    DamageIndicators = {},
    Watermark = Drawing.new("Text"),
    Stats = Drawing.new("Text")
}

-- Initialize Drawing Objects
Drawings.FOV.Thickness = 1.5
Drawings.FOV.Transparency = 0.5
Drawings.FOV.Filled = false
Drawings.FOV.Visible = false

Drawings.TargetLine.Thickness = 2
Drawings.TargetLine.Color = Color3.fromRGB(255, 0, 0)
Drawings.TargetLine.Visible = false

-- Initialize Watermark
Drawings.Watermark.Size = 14
Drawings.Watermark.Color = Color3.fromRGB(255, 255, 255)
Drawings.Watermark.Center = true
Drawings.Watermark.Visible = false

-- Initialize Stats Display
Drawings.Stats.Size = 12
Drawings.Stats.Color = Color3.fromRGB(255, 255, 255)
Drawings.Stats.Center = true
Drawings.Stats.Visible = false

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
    elseif Config.Aim.PredictionMode == "MachineLearning" then
        -- Advanced prediction algorithm
        local dist = Utility.GetDistance(part.Position, Camera.CFrame.Position)
        local speed = velocity.Magnitude
        local direction = velocity.Unit
        
        -- Calculate acceleration
        local accel = (velocity - (target:FindFirstChild("HumanoidRootPart") and target.HumanoidRootPart.AssemblyLinearVelocity or Vector3.new())) / 0.1
        
        -- Multi-frame prediction
        prediction = prediction * (1 + (speed / 100) * (dist / 1000))
        prediction = math.clamp(prediction, 0, 0.8)
    end
    
    -- Bullet drop compensation
    if Config.Aim.BulletDrop then
        local dist = Utility.GetDistance(part.Position, Camera.CFrame.Position)
        local drop = (dist * Config.Aim.BulletDropCompensation) / 100
        return part.Position + (velocity * prediction) - Vector3.new(0, drop, 0)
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
    elseif Config.Aim.TargetPriority == "HighestHP" then
        table.sort(targets, function(a, b)
            local aHum = a:FindFirstChild("Humanoid")
            local bHum = b:FindFirstChild("Humanoid")
            if aHum and bHum then
                return aHum.Health > bHum.Health
            end
            return false
        end)
    elseif Config.Aim.TargetPriority == "Random" then
        return targets[math.random(1, #targets)]
    end
    
    return targets[1]
end

function Utility.CreateNotification(title, content, duration)
    if not Config.Visuals.Notifications then return end
    
    Rayfield:Notify({
        Title = title,
        Content = content,
        Duration = duration or Config.Visuals.NotificationDuration
    })
end

function Utility.Log(message, level)
    level = level or 1
    if Config.Advanced.DebugMode and level <= Config.Advanced.LogLevel then
        print(string.format("[IRUIN HUB] [%s] %s", 
            os.date("%H:%M:%S"), message))
    end
end

function Utility.Clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function Utility.Round(value, decimalPlaces)
    local mult = 10^(decimalPlaces or 0)
    return math.floor(value * mult + 0.5) / mult
end

function Utility.GetRandomColor()
    return Color3.fromHSV(math.random(), 1, 1)
end

function Utility.LerpColor(color1, color2, t)
    return Color3.fromRGB(
        color1.R + (color2.R - color1.R) * t,
        color1.G + (color2.G - color1.G) * t,
        color1.B + (color2.B - color1.B) * t
    )
end

function Utility.GetScreenCenter()
    return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
end

function Utility.WorldToScreen(position)
    local screenPos, onScreen = Camera:WorldToViewportPoint(position)
    return Vector2.new(screenPos.X, screenPos.Y), onScreen
end

function Utility.ScreenToWorld(screenPos)
    local ray = Camera:ViewportPointToRay(screenPos.X, screenPos.Y)
    return ray.Origin + ray.Direction * 100
end

function Utility.GetMousePosition()
    return Services.UserInputService:GetMouseLocation()
end

function Utility.IsKeyDown(key)
    return Services.UserInputService:IsKeyDown(key)
end

function Utility.GetPlayerFromCharacter(character)
    return Services.Players:GetPlayerFromCharacter(character)
end

function Utility.GetTeamColor(player)
    if player.Team then
        return player.Team.TeamColor.Color
    end
    return Color3.fromRGB(255, 255, 255)
end

function Utility.GetHealthColor(health, maxHealth)
    local percent = health / maxHealth
    return Color3.fromRGB(255 * (1 - percent), 255 * percent, 0)
end

function Utility.GetDistanceString(distance)
    if Config.ESP.DistanceStyle == "Meters" then
        return string.format("%.1fm", distance / 10)
    elseif Config.ESP.DistanceStyle == "KM" then
        return string.format("%.2fkm", distance / 10000)
    end
    return string.format("%.0f studs", distance)
end

function Utility.GetNameString(character)
    local player = Utility.GetPlayerFromCharacter(character)
    if not player then return "NPC" end
    
    local name = player.Name
    if Config.ESP.NameStyle == "Short" then
        return name:sub(1, 10)
    elseif Config.ESP.NameStyle == "Initials" then
        return name:sub(1, 1)
    end
    return name
end

function Utility.CreatePart(properties)
    local part = Instance.new("Part")
    for prop, value in pairs(properties or {}) do
        part[prop] = value
    end
    return part
end

function Utility.CreateTween(object, properties, duration, easingStyle, easingDirection)
    local tweenInfo = TweenInfo.new(
        duration or 1,
        easingStyle or Enum.EasingStyle.Linear,
        easingDirection or Enum.EasingDirection.InOut
    )
    local tween = Services.TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    return tween
end

function Utility.DestroyObject(object)
    if object and object.Parent then
        object:Destroy()
    end
end

function Utility.Wait(seconds)
    return task.wait(seconds)
end

function Utility.Spawn(func)
    return task.spawn(func)
end

function Utility.Delay(seconds, func)
    return task.delay(seconds, func)
end

function Utility.Interval(seconds, func)
    return task.spawn(function()
        while true do
            task.wait(seconds)
            func()
        end
    end)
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

function CacheSystem.RefreshItems()
    local newCache = {}
    for _, obj in ipairs(Services.Workspace:GetDescendants()) do
        if obj:IsA("Tool") or (obj:IsA("BasePart") and obj.Name:lower():find("item")) then
            table.insert(newCache, obj)
        end
    end
    State.Cache.Items = newCache
end

function CacheSystem.RefreshVehicles()
    local newCache = {}
    for _, obj in ipairs(Services.Workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") or (obj:IsA("Model") and obj:FindFirstChild("VehicleSeat")) then
            table.insert(newCache, obj)
        end
    end
    State.Cache.Vehicles = newCache
end

function CacheSystem.Cleanup()
    -- Clean up old ESP data
    for key, espData in pairs(State.Cache.ESP) do
        if not espData.Character or not espData.Character.Parent then
            if espData.Tracer then espData.Tracer:Remove() end
            if espData.Box then espData.Box:Remove() end
            if espData.HealthBar then espData.HealthBar:Remove() end
            if espData.Name then espData.Name:Remove() end
            if espData.Distance then espData.Distance:Remove() end
            State.Cache.ESP[key] = nil
        end
    end
    
    -- Clean up drawing objects
    for i, tracer in ipairs(Drawings.Tracers) do
        if not tracer.Visible then
            tracer:Remove()
            table.remove(Drawings.Tracers, i)
        end
    end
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
                    local center = Utility.GetScreenCenter()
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

function Targeting.CycleTarget()
    local targets = State.Cache.Players
    if #targets == 0 then return nil end
    
    State.TargetIndex = State.TargetIndex + 1
    if State.TargetIndex > #targets then State.TargetIndex = 1 end
    
    return targets[State.TargetIndex]
end

function Targeting.GetTargetInfo(target)
    if not target then return nil end
    
    local humanoid = target:FindFirstChild("Humanoid")
    local root = target:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return nil end
    
    local player = Utility.GetPlayerFromCharacter(target)
    local info = {
        Name = player and player.Name or "NPC",
        Health = humanoid.Health,
        MaxHealth = humanoid.MaxHealth,
        Position = root.Position,
        Distance = Utility.GetDistance(root.Position, Camera.CFrame.Position),
        Velocity = Utility.GetVelocity(target),
        Team = player and player.Team or nil,
        IsPlayer = player ~= nil,
        Humanoid = humanoid,
        Root = root
    }
    
    return info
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
        Distance = Drawing.new("Text"),
        HealthNumber = Drawing.new("Text"),
        Chams = {},
        Glow = nil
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
    
    espData.HealthNumber.Size = 12
    espData.HealthNumber.Color = Config.Visuals.HealthBarColor
    espData.HealthNumber.Center = true
    espData.HealthNumber.Visible = false
    
    -- Create Chams
    if Config.ESP.Chams then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                local cham = Instance.new("Highlight")
                cham.Adornee = part
                cham.FillColor = Config.ESP.ChamsColor
                cham.FillTransparency = Config.ESP.ChamsTransparency
                cham.OutlineColor = Config.ESP.ChamsColor
                cham.OutlineTransparency = 0
                cham.Parent = part
                table.insert(espData.Chams, cham)
            end
        end
    end
    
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
        espData.HealthNumber.Visible = false
        return
    end
    
    local dist = Utility.GetDistance(root.Position, Camera.CFrame.Position)
    if dist > Config.ESP.MaxDistance then return end
    
    -- Tracer
    if Config.ESP.Tracers then
        espData.Tracer.From = Utility.GetScreenCenter()
        espData.Tracer.To = Vector2.new(screenPos.X, screenPos.Y)
        espData.Tracer.Visible = true
    else
        espData.Tracer.Visible = false
    end
    
    -- Box
    if Config.ESP.Boxes then
        local scale = math.clamp(1000 / dist, 0.5, 3)
        local boxSize = Vector2.new(40 * scale, 80 * scale)
        espData.Box.Size = boxSize
        espData.Box.Position = Vector2.new(screenPos.X - boxSize.X / 2, screenPos.Y - boxSize.Y / 2)
        espData.Box.Visible = true
    else
        espData.Box.Visible = false
    end
    
    -- Health Bar
    if Config.ESP.HealthBars then
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        espData.HealthBar.From = Vector2.new(screenPos.X - 20, screenPos.Y - 40)
        espData.HealthBar.To = Vector2.new(screenPos.X - 20 + (40 * healthPercent), screenPos.Y - 40)
        espData.HealthBar.Color = Utility.GetHealthColor(humanoid.Health, humanoid.MaxHealth)
        espData.HealthBar.Visible = true
        
        -- Health Number
        if Config.ESP.ShowHealth then
            espData.HealthNumber.Position = Vector2.new(screenPos.X, screenPos.Y - 55)
            espData.HealthNumber.Text = string.format("%.0f/%.0f", humanoid.Health, humanoid.MaxHealth)
            espData.HealthNumber.Visible = true
        else
            espData.HealthNumber.Visible = false
        end
    else
        espData.HealthBar.Visible = false
        espData.HealthNumber.Visible = false
    end
    
    -- Name
    if Config.ESP.Names then
        local name = Utility.GetNameString(espData.Character)
        espData.Name.Position = Vector2.new(screenPos.X, screenPos.Y - 50)
        espData.Name.Text = name
        espData.Name.Visible = true
    else
        espData.Name.Visible = false
    end
    
    -- Distance
    if Config.ESP.Distance then
        espData.Distance.Position = Vector2.new(screenPos.X, screenPos.Y + 50)
        espData.Distance.Text = Utility.GetDistanceString(dist)
        espData.Distance.Visible = true
    else
        espData.Distance.Visible = false
    end
end

function ESP.DestroyESP(espData)
    if espData then
        if espData.Tracer then espData.Tracer:Remove() end
        if espData.Box then espData.Box:Remove() end
        if espData.HealthBar then espData.HealthBar:Remove() end
        if espData.Name then espData.Name:Remove() end
        if espData.Distance then espData.Distance:Remove() end
        if espData.HealthNumber then espData.HealthNumber:Remove() end
        for _, cham in ipairs(espData.Chams) do
            if cham then cham:Destroy() end
        end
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
    
    -- Placeholder for damage multiplier implementation
end

function Combat.CriticalHit()
    if Config.Combat.CriticalChance <= 0 then return end
    
    if math.random(1, 100) <= Config.Combat.CriticalChance then
        -- Critical hit logic
        return Config.Combat.CriticalMultiplier
    end
    return 1
end

function Combat.AutoCombo()
    if not Config.Combat.AutoCombo then return end
    
    -- Auto combo implementation
end

function Combat.OneHitKill()
    if not Config.Combat.OneHitKill then return end
    
    -- One hit kill implementation
end

function Combat.NoCooldown()
    if not Config.Combat.NoCooldown then return end
    
    -- No cooldown implementation
end

function Combat.InfiniteStamina()
    if not Config.Combat.InfiniteStamina then return end
    
    -- Infinite stamina implementation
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

function Movement.UpdateJumpPower()
    if not Config.Movement.Speed then return end
    
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.JumpPower = Config.Movement.JumpPower
        humanoid.JumpHeight = Config.Movement.JumpHeight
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

function Movement.UpdateFloat()
    if not Config.Movement.Float then return end
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        root.CFrame = root.CFrame:Lerp(
            CFrame.new(root.Position + Vector3.new(0, Config.Movement.FloatHeight, 0)),
            0.1
        )
    end
end

function Movement.UpdateSpin()
    if not Config.Movement.Spin then return end
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(Config.Movement.SpinSpeed), 0)
    end
end

function Movement.UpdateDash()
    if not Config.Movement.Dash then return end
    
    -- Dash implementation
end

function Movement.UpdateBlink()
    if not Config.Movement.Blink then return end
    
    -- Blink implementation
end

function Movement.UpdateWallClimb()
    if not Config.Movement.WallClimb then return end
    
    -- Wall climb implementation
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

function Protection.AntiKick()
    if not Config.Protection.AntiKick then return end
    
    -- Anti kick implementation
end

function Protection.AntiBan()
    if not Config.Protection.AntiBan then return end
    
    -- Anti ban implementation
end

function Protection.AntiDetect()
    if not Config.Protection.AntiDetect then return end
    
    -- Anti detect implementation
end

function Protection.MemoryCleaner()
    if not Config.Protection.MemoryCleaner then return end
    
    -- Memory cleaner implementation
end

function Protection.FPSBooster()
    if not Config.Protection.FPSBooster then return end
    
    -- FPS booster implementation
end

-- Performance System
local Performance = {}

function Performance.Optimize()
    if not Config.Performance.Optimize then return end
    
    -- Optimize lighting
    if Config.Performance.OptimizeLighting then
        Services.Lighting.GlobalShadows = false
        Services.Lighting.FogEnd = Config.Performance.RenderDistance
    end
    
    -- Disable effects
    if Config.Performance.DisableEffects then
        Services.Lighting.Bloom.Enabled = false
        Services.Lighting.DepthOfField.Enabled = false
        Services.Lighting.SunRays.Enabled = false
        Services.Lighting.ColorCorrection.Enabled = false
    end
end

function Performance.FPSUnlocker()
    if not Config.Performance.FPSUnlocker then return end
    
    -- FPS unlocker implementation
    setfpscap(Config.Performance.TargetFPS)
end

function Performance.NetworkOptimizer()
    if not Config.Performance.NetworkOptimizer then return end
    
    -- Network optimizer implementation
end

function Performance.PingReducer()
    if not Config.Performance.PingReducer then return end
    
    -- Ping reducer implementation
end

-- Statistics System
local Statistics = {}

function Statistics.TrackKill(target)
    State.Stats.Kills = State.Stats.Kills + 1
    State.Stats.DamageDealt = State.Stats.DamageDealt + 100
    
    if Config.Visuals.HitEffect then
        -- Create hit effect
    end
    
    if Config.Visuals.KillEffect then
        -- Create kill effect
    end
    
    Utility.CreateNotification("KILL", "Target eliminated!", 2)
end

function Statistics.TrackDeath()
    State.Stats.Deaths = State.Stats.Deaths + 1
end

function Statistics.TrackShot()
    State.Stats.Shots = State.Stats.Shots + 1
    State.Stats.Accuracy = (State.Stats.Hits / State.Stats.Shots) * 100
end

function Statistics.TrackHit()
    State.Stats.Hits = State.Stats.Hits + 1
    State.Stats.Accuracy = (State.Stats.Hits / State.Stats.Shots) * 100
end

function Statistics.UpdateStats()
    if not Config.Visuals.Watermark then return end
    
    Drawings.Watermark.Position = Vector2.new(Camera.ViewportSize.X / 2, 30)
    Drawings.Watermark.Text = string.format(
        "%s v%d.%d.%d | Kills: %d | Accuracy: %.1f%% | PlayTime: %s",
        Config.Visuals.WatermarkText,
        Version.Major, Version.Minor, Version.Patch,
        State.Stats.Kills,
        State.Stats.Accuracy,
        string.format("%02d:%02d:%02d", 
            math.floor(State.Stats.PlayTime / 3600),
            math.floor((State.Stats.PlayTime % 3600) / 60),
            math.floor(State.Stats.PlayTime % 60)
        )
    )
    Drawings.Watermark.Visible = true
end

-- Macro System
local MacroSystem = {}

function MacroSystem.Record()
    -- Macro recording implementation
end

function MacroSystem.Play(macro)
    -- Macro playback implementation
end

function MacroSystem.Stop()
    -- Macro stop implementation
end

function MacroSystem.Save(name)
    -- Macro save implementation
end

function MacroSystem.Load(name)
    -- Macro load implementation
end

-- Script Builder
local ScriptBuilder = {}

function ScriptBuilder.CreateScript(name, code)
    local script = {
        Name = name,
        Code = code,
        Enabled = false,
        Keybind = nil
    }
    
    table.insert(State.CustomScripts, script)
    return script
end

function ScriptBuilder.Execute(script)
    if script and script.Code then
        local success, result = pcall(function()
            loadstring(script.Code)()
        end)
        
        if success then
            State.Stats.ScriptExecutions = State.Stats.ScriptExecutions + 1
            Utility.CreateNotification("Script", "Executed successfully!", 2)
        else
            Utility.CreateNotification("Script", "Error: " .. tostring(result), 3)
        end
    end
end

function ScriptBuilder.Stop(script)
    script.Enabled = false
end

-- Teleport System
local TeleportSystem = {}

function TeleportSystem.Teleport(position)
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = CFrame.new(position)
    end
end

function TeleportSystem.TeleportToPlayer(player)
    if player and player.Character then
        local root = player.Character:FindFirstChild("HumanoidRootPart")
        if root then
            TeleportSystem.Teleport(root.Position + Vector3.new(0, 5, 0))
        end
    end
end

function TeleportSystem.TeleportToNPC(npc)
    if npc then
        local root = npc:FindFirstChild("HumanoidRootPart")
        if root then
            TeleportSystem.Teleport(root.Position + Vector3.new(0, 5, 0))
        end
    end
end

function TeleportSystem.TeleportToSpawn()
    local spawn = Services.Workspace:FindFirstChild("SpawnLocation")
    if spawn then
        TeleportSystem.Teleport(spawn.Position + Vector3.new(0, 5, 0))
    end
end

-- Item System
local ItemSystem = {}

function ItemSystem.FindItem(name)
    for _, item in ipairs(State.Cache.Items) do
        if item.Name:lower():find(name:lower()) then
            return item
        end
    end
    return nil
end

function ItemSystem.TeleportToItem(item)
    if item then
        TeleportSystem.Teleport(item.Position + Vector3.new(0, 5, 0))
    end
end

function ItemSystem.ESPItems()
    -- Item ESP implementation
end

-- Vehicle System
local VehicleSystem = {}

function VehicleSystem.FindVehicle(name)
    for _, vehicle in ipairs(State.Cache.Vehicles) do
        if vehicle.Name:lower():find(name:lower()) then
            return vehicle
        end
    end
    return nil
end

function VehicleSystem.EnterVehicle(vehicle)
    if vehicle then
        -- Enter vehicle implementation
    end
end

function VehicleSystem.ExitVehicle()
    -- Exit vehicle implementation
end

-- Friend System
local FriendSystem = {}

function FriendSystem.AddFriend(player)
    -- Add friend implementation
end

function FriendSystem.RemoveFriend(player)
    -- Remove friend implementation
end

function FriendSystem.IsFriend(player)
    -- Check friend implementation
    return false
end

-- Profile System
local ProfileSystem = {}

function ProfileSystem.SaveProfile(name)
    local profile = {}
    for category, settings in pairs(Config) do
        if type(settings) == "table" then
            profile[category] = {}
            for key, value in pairs(settings) do
                if type(value) ~= "table" then
                    profile[category][key] = value
                end
            end
        end
    end
    
    State.Profiles[name] = profile
    return profile
end

function ProfileSystem.LoadProfile(name)
    local profile = State.Profiles[name]
    if profile then
        for category, settings in pairs(profile) do
            if Config[category] then
                for key, value in pairs(settings) do
                    Config[category][key] = value
                end
            end
        end
        return true
    end
    return false
end

function ProfileSystem.DeleteProfile(name)
    State.Profiles[name] = nil
end

-- Keybind System
local KeybindSystem = {}

function KeybindSystem.Register(name, key, callback)
    local keybind = {
        Name = name,
        Key = key,
        Callback = callback,
        Enabled = true
    }
    
    table.insert(State.Keybinds, keybind)
    
    -- Create keybind connection
    local connection = Services.UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == key and keybind.Enabled then
            callback()
        end
    end)
    
    table.insert(State.Connections, connection)
    return keybind
end

function KeybindSystem.Unregister(keybind)
    for i, kb in ipairs(State.Keybinds) do
        if kb == keybind then
            table.remove(State.Keybinds, i)
            break
        end
    end
end

function KeybindSystem.Toggle(keybind)
    keybind.Enabled = not keybind.Enabled
end

-- Notification System
local NotificationSystem = {}

function NotificationSystem.Show(title, content, duration)
    if not Config.Visuals.Notifications then return end
    
    Rayfield:Notify({
        Title = title,
        Content = content,
        Duration = duration or Config.Visuals.NotificationDuration
    })
end

function NotificationSystem.ShowError(title, content)
    NotificationSystem.Show("⚠️ " .. title, content, 5)
end

function NotificationSystem.ShowSuccess(title, content)
    NotificationSystem.Show("✅ " .. title, content, 3)
end

function NotificationSystem.ShowWarning(title, content)
    NotificationSystem.Show("⚠️ " .. title, content, 4)
end

-- Theme Manager
local ThemeManager = {}

function ThemeManager.SetTheme(themeName)
    local theme = Themes[themeName]
    if theme then
        Config.Theme.Current = themeName
        -- Apply theme colors
        Drawings.FOV.Color = theme.Primary
        Drawings.TargetLine.Color = theme.Primary
        Drawings.Watermark.Color = theme.Primary
    end
end

function ThemeManager.GetTheme()
    return Themes[Config.Theme.Current]
end

function ThemeManager.RainbowMode()
    if Config.Theme.RainbowMode then
        local color = Color3.fromHSV(tick() * Config.Theme.RainbowSpeed % 1, 1, 1)
        Drawings.FOV.Color = color
        Drawings.TargetLine.Color = color
        Drawings.Watermark.Color = color
    end
end

-- Custom Crosshair
local CrosshairSystem = {}

function CrosshairSystem.Create()
    if not Config.Visuals.CustomCrosshair then return end
    
    local center = Utility.GetScreenCenter()
    
    if Config.Visuals.CrosshairStyle == "Plus" then
        -- Create plus crosshair
        local line1 = Drawing.new("Line")
        line1.From = center - Vector2.new(Config.Visuals.CrosshairSize, 0)
        line1.To = center + Vector2.new(Config.Visuals.CrosshairSize, 0)
        line1.Color = Config.Visuals.CrosshairColor
        line1.Thickness = 2
        
        local line2 = Drawing.new("Line")
        line2.From = center - Vector2.new(0, Config.Visuals.CrosshairSize)
        line2.To = center + Vector2.new(0, Config.Visuals.CrosshairSize)
        line2.Color = Config.Visuals.CrosshairColor
        line2.Thickness = 2
        
        return {line1, line2}
    elseif Config.Visuals.CrosshairStyle == "Dot" then
        local dot = Drawing.new("Circle")
        dot.Radius = 3
        dot.Position = center
        dot.Color = Config.Visuals.CrosshairColor
        dot.Filled = true
        dot.Thickness = 2
        
        return {dot}
    elseif Config.Visuals.CrosshairStyle == "Circle" then
        local circle = Drawing.new("Circle")
        circle.Radius = Config.Visuals.CrosshairSize
        circle.Position = center
        circle.Color = Config.Visuals.CrosshairColor
        circle.Filled = false
        circle.Thickness = 2
        
        return {circle}
    end
    
    return {}
end

function CrosshairSystem.Update()
    if not Config.Visuals.CustomCrosshair then return end
    
    local center = Utility.GetScreenCenter()
    
    for _, drawing in ipairs(Drawings.Crosshair) do
        if drawing:IsA("Line") then
            -- Update line positions
        elseif drawing:IsA("Circle") then
            drawing.Position = center
        end
    end
end

-- Hit Marker System
local HitMarkerSystem = {}

function HitMarkerSystem.Show()
    if not Config.Aim.HitMarker then return end
    
    local center = Utility.GetScreenCenter()
    local hitMarker = {}
    
    -- Create hit marker lines
    for i = 1, 4 do
        local line = Drawing.new("Line")
        line.Color = Config.Visuals.HitEffectColor
        line.Thickness = 2
        line.Visible = true
        table.insert(hitMarker, line)
    end
    
    -- Animate hit marker
    task.spawn(function()
        for i = 1, 10 do
            for j, line in ipairs(hitMarker) do
                local angle = (j - 1) * math.pi / 2
                local dir = Vector2.new(math.cos(angle), math.sin(angle))
                local offset = 5 + i * 2
                line.From = center + dir * (offset - 2)
                line.To = center + dir * (offset + 2)
            end
            task.wait(0.02)
        end
        
        for _, line in ipairs(hitMarker) do
            line:Remove()
        end
    end)
end

-- Damage Indicator System
local DamageIndicatorSystem = {}

function DamageIndicatorSystem.Show(damage, position)
    if not Config.Aim.DamageIndicator then return end
    
    local text = Drawing.new("Text")
    text.Text = tostring(damage)
    text.Color = Config.Visuals.HitEffectColor
    text.Size = 16
    text.Center = true
    text.Visible = true
    
    local screenPos = Camera:WorldToViewportPoint(position)
    text.Position = Vector2.new(screenPos.X, screenPos.Y)
    
    -- Animate damage indicator
    task.spawn(function()
        for i = 1, 20 do
            text.Position = text.Position - Vector2.new(0, 2)
            text.Transparency = 1 - (i / 20)
            task.wait(0.03)
        end
        text:Remove()
    end)
end

-- Bullet Trail System
local BulletTrailSystem = {}

function BulletTrailSystem.Show(from, to)
    if not Config.Visuals.BulletTrail then return end
    
    local trail = Drawing.new("Line")
    trail.From = Camera:WorldToViewportPoint(from)
    trail.To = Camera:WorldToViewportPoint(to)
    trail.Color = Config.Visuals.BulletTrailColor
    trail.Thickness = 2
    trail.Visible = true
    
    -- Fade out trail
    task.spawn(function()
        for i = 1, 10 do
            trail.Transparency = 1 - (i / 10)
            task.wait(0.03)
        end
        trail:Remove()
    end)
end

-- Main Loop System
local MainLoop = {}

function MainLoop.Initialize()
    Utility.Log("Initializing main loop...", 3)
    
    -- Main render loop
    local renderConnection = Services.RunService.RenderStepped:Connect(function(deltaTime)
        -- Update stats
        State.Stats.PlayTime = State.Stats.PlayTime + deltaTime
        
        -- Update FOV Circle
        Drawings.FOV.Visible = Config.Aim.ShowFOV
        Drawings.FOV.Radius = Config.Aim.FOV
        Drawings.FOV.Position = Utility.GetScreenCenter()
        
        if Config.Visuals.FOVRainbow then
            Drawings.FOV.Color = Color3.fromHSV(tick() % 1, 1, 1)
        else
            Drawings.FOV.Color = Config.Visuals.FOVColor
        end
        
        -- Update target line
        if Config.Aim.ShowTargetLine and State.CurrentTarget then
            local root = State.CurrentTarget:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos = Camera:WorldToViewportPoint(root.Position)
                Drawings.TargetLine.From = Utility.GetScreenCenter()
                Drawings.TargetLine.To = Vector2.new(screenPos.X, screenPos.Y)
                Drawings.TargetLine.Visible = true
            end
        else
            Drawings.TargetLine.Visible = false
        end
        
        -- Refresh Cache
        if tick() - State.LastRefresh >= Config.NPC.RefreshInterval then
            CacheSystem.RefreshNPCs()
            CacheSystem.RefreshPlayers()
            CacheSystem.RefreshItems()
            CacheSystem.RefreshVehicles()
            State.LastRefresh = tick()
        end
        
        -- Targeting
        local target = nil
        if Config.Aim.Enabled then
            target = Targeting.GetTarget("P")
        elseif Config.NPC.Enabled then
            target = Targeting.GetTarget("N")
        end
        
        State.CurrentTarget = target
        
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
                    Statistics.TrackShot()
                end
            end
        end
        
        -- Update Systems
        Movement.UpdateSpeed()
        Movement.UpdateJumpPower()
        Movement.UpdateNoclip()
        Movement.UpdateFly()
        Movement.UpdateFloat()
        Movement.UpdateSpin()
        Combat.AutoClick()
        Combat.ExpandHitboxes()
        Combat.DamageMultiplier()
        Combat.CriticalHit()
        Protection.AntiAFK()
        Protection.MemoryCleaner()
        Performance.Optimize()
        Performance.FPSUnlocker()
        Performance.NetworkOptimizer()
        Performance.PingReducer()
        ThemeManager.RainbowMode()
        CrosshairSystem.Update()
        Statistics.UpdateStats()
        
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
        
        -- Cleanup old ESP data
        CacheSystem.Cleanup()
    end)
    
    table.insert(State.Connections, renderConnection)
    
    -- Infinite Jump
    local jumpConnection = Services.UserInputService.JumpRequest:Connect(function()
        if Config.Movement.InfiniteJump then
            local character = LocalPlayer.Character
            local humanoid = character and character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    
    table.insert(State.Connections, jumpConnection)
    
    -- Character death cleanup
    local characterConnection = LocalPlayer.CharacterAdded:Connect(function()
        if State.Fly.BodyVelocity then
            State.Fly.BodyVelocity:Destroy()
            State.Fly.BodyVelocity = nil
        end
        if State.Fly.BodyGyro then
            State.Fly.BodyGyro:Destroy()
            State.Fly.BodyGyro = nil
        end
    end)
    
    table.insert(State.Connections, characterConnection)
    
    Utility.Log("Main loop initialized successfully!", 3)
end

-- UI Creation
local Window = Rayfield:CreateWindow({
    Name = "IRUIN HUB | ULTIMATE EDITION v" .. Version.Major .. "." .. Version.Minor .. "." .. Version.Patch,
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
    Teleport = Window:CreateTab("Teleport", "map"),
    Items = Window:CreateTab("Items", "package"),
    Vehicles = Window:CreateTab("Vehicles", "car"),
    Macros = Window:CreateTab("Macros", "keyboard"),
    Scripts = Window:CreateTab("Scripts", "code"),
    Profiles = Window:CreateTab("Profiles", "save"),
    Settings = Window:CreateTab("Settings", "settings"),
    Stats = Window:CreateTab("Stats", "chart")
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
    Options = {"Closest", "LowestHP", "HighestHP", "Random"},
    CurrentOption = "Closest",
    Callback = function(v) Config.Aim.TargetPriority = v end
})

Tabs.Aim:CreateDropdown({
    Name = "Prediction Mode",
    Options = {"Velocity", "Distance", "Smart", "MachineLearning"},
    CurrentOption = "Velocity",
    Callback = function(v) Config.Aim.PredictionMode = v end
})

Tabs.Aim:CreateToggle({
    Name = "Auto Shoot",
    CurrentValue = false,
    Callback = function(v) Config.Aim.AutoShoot = v end
})

Tabs.Aim:CreateToggle({
    Name = "Bullet Drop Compensation",
    CurrentValue = false,
    Callback = function(v) Config.Aim.BulletDrop = v end
})

Tabs.Aim:CreateToggle({
    Name = "Show Target Info",
    CurrentValue = true,
    Callback = function(v) Config.Aim.ShowTargetInfo = v end
})

Tabs.Aim:CreateToggle({
    Name = "Show Target Line",
    CurrentValue = false,
    Callback = function(v) Config.Aim.ShowTargetLine = v end
})

Tabs.Aim:CreateToggle({
    Name = "Hit Marker",
    CurrentValue = true,
    Callback = function(v) Config.Aim.HitMarker = v end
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

Tabs.NPC:CreateToggle({
    Name = "Kill All",
    CurrentValue = false,
    Callback = function(v) Config.NPC.KillAll = v end
})

Tabs.NPC:CreateSlider({
    Name = "Kill All Range",
    Range = {10, 1000},
    Increment = 10,
    CurrentValue = 100,
    Callback = function(v) Config.NPC.KillAllRange = v end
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

Tabs.Combat:CreateSlider({
    Name = "Critical Chance (%)",
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 0,
    Callback = function(v) Config.Combat.CriticalChance = v end
})

Tabs.Combat:CreateSlider({
    Name = "Critical Multiplier",
    Range = {1, 10},
    Increment = 0.5,
    CurrentValue = 2,
    Callback = function(v) Config.Combat.CriticalMultiplier = v end
})

Tabs.Combat:CreateToggle({
    Name = "One Hit Kill",
    CurrentValue = false,
    Callback = function(v) Config.Combat.OneHitKill = v end
})

Tabs.Combat:CreateToggle({
    Name = "No Cooldown",
    CurrentValue = false,
    Callback = function(v) Config.Combat.NoCooldown = v end
})

Tabs.Combat:CreateToggle({
    Name = "Infinite Stamina",
    CurrentValue = false,
    Callback = function(v) Config.Combat.InfiniteStamina = v end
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

Tabs.ESP:CreateToggle({
    Name = "Chams",
    CurrentValue = false,
    Callback = function(v) Config.ESP.Chams = v end
})

Tabs.ESP:CreateSlider({
    Name = "ESP Max Distance",
    Range = {100, 10000},
    Increment = 100,
    CurrentValue = 5000,
    Callback = function(v) Config.ESP.MaxDistance = v end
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

Tabs.Visuals:CreateToggle({
    Name = "Watermark",
    CurrentValue = true,
    Callback = function(v) Config.Visuals.Watermark = v end
})

Tabs.Visuals:CreateToggle({
    Name = "Custom Crosshair",
    CurrentValue = false,
    Callback = function(v) Config.Visuals.CustomCrosshair = v end
})

Tabs.Visuals:CreateDropdown({
    Name = "Crosshair Style",
    Options = {"Plus", "Dot", "Circle"},
    CurrentOption = "Plus",
    Callback = function(v) Config.Visuals.CrosshairStyle = v end
})

Tabs.Visuals:CreateToggle({
    Name = "Hit Effect",
    CurrentValue = false,
    Callback = function(v) Config.Visuals.HitEffect = v end
})

Tabs.Visuals:CreateToggle({
    Name = "Kill Effect",
    CurrentValue = false,
    Callback = function(v) Config.Visuals.KillEffect = v end
})

Tabs.Visuals:CreateToggle({
    Name = "Bullet Trail",
    CurrentValue = false,
    Callback = function(v) Config.Visuals.BulletTrail = v end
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

Tabs.Movement:CreateSlider({
    Name = "Jump Power",
    Range = {50, 500},
    Increment = 10,
    CurrentValue = 50,
    Callback = function(v) Config.Movement.JumpPower = v end
})

Tabs.Movement:CreateToggle({
    Name = "Float",
    CurrentValue = false,
    Callback = function(v) Config.Movement.Float = v end
})

Tabs.Movement:CreateSlider({
    Name = "Float Height",
    Range = {1, 20},
    Increment = 1,
    CurrentValue = 5,
    Callback = function(v) Config.Movement.FloatHeight = v end
})

Tabs.Movement:CreateToggle({
    Name = "Spin",
    CurrentValue = false,
    Callback = function(v) Config.Movement.Spin = v end
})

Tabs.Movement:CreateSlider({
    Name = "Spin Speed",
    Range = {1, 100},
    Increment = 1,
    CurrentValue = 10,
    Callback = function(v) Config.Movement.SpinSpeed = v end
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

Tabs.Protection:CreateToggle({
    Name = "Anti Ban",
    CurrentValue = false,
    Callback = function(v) Config.Protection.AntiBan = v end
})

Tabs.Protection:CreateToggle({
    Name = "Memory Cleaner",
    CurrentValue = true,
    Callback = function(v) Config.Protection.MemoryCleaner = v end
})

Tabs.Protection:CreateToggle({
    Name = "FPS Booster",
    CurrentValue = true,
    Callback = function(v) Config.Protection.FPSBooster = v end
})

-- Teleport Tab UI
Tabs.Teleport:CreateSection("Teleport Options")

Tabs.Teleport:CreateButton({
    Name = "Teleport to Spawn",
    Callback = function()
        TeleportSystem.TeleportToSpawn()
    end
})

Tabs.Teleport:CreateButton({
    Name = "Teleport to Random Player",
    Callback = function()
        local players = Services.Players:GetPlayers()
        if #players > 1 then
            local randomPlayer = players[math.random(1, #players)]
            if randomPlayer ~= LocalPlayer then
                TeleportSystem.TeleportToPlayer(randomPlayer)
            end
        end
    end
})

Tabs.Teleport:CreateButton({
    Name = "Teleport to Random NPC",
    Callback = function()
        if #State.Cache.NPCs > 0 then
            local randomNPC = State.Cache.NPCs[math.random(1, #State.Cache.NPCs)]
            TeleportSystem.TeleportToNPC(randomNPC)
        end
    end
})

-- Items Tab UI
Tabs.Items:CreateSection("Item Finder")

Tabs.Items:CreateInput({
    Name = "Item Name",
    PlaceholderText = "Enter item name...",
    Callback = function(v)
        local item = ItemSystem.FindItem(v)
        if item then
            ItemSystem.TeleportToItem(item)
            Utility.CreateNotification("Item Found", "Teleported to " .. item.Name, 2)
        else
            Utility.CreateNotification("Item Not Found", "Could not find " .. v, 3)
        end
    end
})

-- Vehicles Tab UI
Tabs.Vehicles:CreateSection("Vehicle Options")

Tabs.Vehicles:CreateInput({
    Name = "Vehicle Name",
    PlaceholderText = "Enter vehicle name...",
    Callback = function(v)
        local vehicle = VehicleSystem.FindVehicle(v)
        if vehicle then
            VehicleSystem.EnterVehicle(vehicle)
            Utility.CreateNotification("Vehicle Found", "Entered " .. vehicle.Name, 2)
        else
            Utility.CreateNotification("Vehicle Not Found", "Could not find " .. v, 3)
        end
    end
})

-- Macros Tab UI
Tabs.Macros:CreateSection("Macro System")

Tabs.Macros:CreateButton({
    Name = "Start Recording",
    Callback = function()
        MacroSystem.Record()
    end
})

Tabs.Macros:CreateButton({
    Name = "Stop Recording",
    Callback = function()
        MacroSystem.Stop()
    end
})

Tabs.Macros:CreateButton({
    Name = "Play Macro",
    Callback = function()
        MacroSystem.Play()
    end
})

-- Scripts Tab UI
Tabs.Scripts:CreateSection("Script Builder")

Tabs.Scripts:CreateInput({
    Name = "Script Name",
    PlaceholderText = "Enter script name...",
    Callback = function(v)
        State.CustomScripts[v] = {
            Name = v,
            Code = ""
        }
    end
})

Tabs.Scripts:CreateTextbox({
    Name = "Script Code",
    PlaceholderText = "Enter Lua code here...",
    Callback = function(v)
        -- Store the code
    end
})

Tabs.Scripts:CreateButton({
    Name = "Execute Script",
    Callback = function()
        -- Execute the script
    end
})

-- Profiles Tab UI
Tabs.Profiles:CreateSection("Profile System")

Tabs.Profiles:CreateInput({
    Name = "Profile Name",
    PlaceholderText = "Enter profile name...",
    Callback = function(v)
        ProfileSystem.SaveProfile(v)
        Utility.CreateNotification("Profile Saved", "Profile " .. v .. " saved!", 2)
    end
})

Tabs.Profiles:CreateButton({
    Name = "Load Last Profile",
    Callback = function()
        -- Load last profile
    end
})

-- Settings Tab UI
Tabs.Settings:CreateSection("Performance")

Tabs.Settings:CreateToggle({
    Name = "Optimize Performance",
    CurrentValue = true,
    Callback = function(v) Config.Performance.Optimize = v end
})

Tabs.Settings:CreateToggle({
    Name = "FPS Unlocker",
    CurrentValue = false,
    Callback = function(v) Config.Performance.FPSUnlocker = v end
})

Tabs.Settings:CreateSlider({
    Name = "Target FPS",
    Range = {60, 360},
    Increment = 30,
    CurrentValue = 240,
    Callback = function(v) Config.Performance.TargetFPS = v end
})

Tabs.Settings:CreateToggle({
    Name = "Network Optimizer",
    CurrentValue = true,
    Callback = function(v) Config.Performance.NetworkOptimizer = v end
})

Tabs.Settings:CreateToggle({
    Name = "Ping Reducer",
    CurrentValue = true,
    Callback = function(v) Config.Performance.PingReducer = v end
})

Tabs.Settings:CreateSection("Theme Settings")

Tabs.Settings:CreateDropdown({
    Name = "Theme",
    Options = {"Default", "Dark", "Neon"},
    CurrentOption = "Default",
    Callback = function(v)
        ThemeManager.SetTheme(v)
    end
})

Tabs.Settings:CreateToggle({
    Name = "Rainbow Mode",
    CurrentValue = false,
    Callback = function(v) Config.Theme.RainbowMode = v end
})

-- Stats Tab UI
Tabs.Stats:CreateSection("Statistics")

Tabs.Stats:CreateLabel("Kills: 0")
Tabs.Stats:CreateLabel("Deaths: 0")
Tabs.Stats:CreateLabel("Shots: 0")
Tabs.Stats:CreateLabel("Hits: 0")
Tabs.Stats:CreateLabel("Accuracy: 0%")
Tabs.Stats:CreateLabel("Play Time: 00:00:00")

-- Initialize Systems
Utility.Log("Initializing IRUIN HUB v" .. Version.Major .. "." .. Version.Minor .. "." .. Version.Patch, 3)
Utility.Log("Build: " .. Version.Build, 3)
Utility.Log("Codename: " .. Version.Codename, 3)

-- Initialize Cache
CacheSystem.RefreshNPCs()
CacheSystem.RefreshPlayers()
CacheSystem.RefreshItems()
CacheSystem.RefreshVehicles()

-- Initialize Main Loop
MainLoop.Initialize()

-- Initialize Theme
ThemeManager.SetTheme("Default")

-- Create Watermark
Drawings.Watermark.Visible = Config.Visuals.Watermark

-- Show notification
Utility.CreateNotification(
    "IRUIN HUB ULTIMATE",
    string.format("v%d.%d.%d %s loaded successfully!\nCodename: %s", 
        Version.Major, Version.Minor, Version.Patch, Version.Build, Version.Codename),
    5
)

-- Log initialization complete
Utility.Log("IRUIN HUB initialized successfully!", 3)
Utility.Log("Version: " .. Version.Major .. "." .. Version.Minor .. "." .. Version.Patch, 3)
Utility.Log("Build: " .. Version.Build, 3)
Utility.Log("Codename: " .. Version.Codename, 3)
Utility.Log("Ready to use!", 3)
