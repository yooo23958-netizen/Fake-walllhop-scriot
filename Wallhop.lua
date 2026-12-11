--[[
    IRUIN HUB | v11.0.0 ULTRA AIMBOT SYSTEM
    Separate Player Aimbot + Silent Aim
    NPC Aimbot working
]]

-- LOAD LIBRARY
local Success, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)

if not Success then
    warn("Failed to load Rayfield: " .. tostring(Rayfield))
    return
end

-- SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ============================================
-- CONFIGURATION
-- ============================================
local Config = {
    -- PLAYER AIMBOT
    PlayerAimEnabled = false,
    PlayerAimMethod = "Camera", -- "Mouse", "Camera", "Silent"
    PlayerAimBone = "Head",
    PlayerAimFOV = 150,
    PlayerAimRange = 1000,
    PlayerAimSnap = 0.2,
    PlayerAimPrediction = 0.15,
    PlayerAimWallCheck = true,
    PlayerAimTeamCheck = true,
    PlayerAimVisible = false,
    
    -- SILENT AIM
    SilentAimEnabled = false,
    SilentAimMethod = "Viewport", -- "Raycast", "Viewport", "Hybrid"
    SilentAimBone = "Head",
    SilentAimFOV = 180,
    SilentAimRange = 1000,
    SilentAimPrediction = 0.15,
    SilentAimWallCheck = false,
    SilentAimTeamCheck = true,
    
    -- NPC AIMBOT
    NpcAimEnabled = false,
    NpcAimBone = "Head",
    NpcAimFOV = 150,
    NpcAimRange = 1000,
    NpcAimSnap = 0.2,
    NpcAimWallCheck = true,
    
    -- COMBAT
    AutoKill = false,
    NpcAutoKill = false,
    TPDelay = 0.5,
    AutoClick = false,
    ClickDelay = 0.1,
    
    -- ESP
    EspEnabled = false,
    NpcEspEnabled = false,
    
    -- MOVEMENT
    SpeedEnabled = false,
    WalkSpeed = 16,
    JumpPower = 50,
    Noclip = false,
    FlyEnabled = false,
    FlySpeed = 50,
    
    -- PROTECTION
    AntiAFK = false
}

-- ============================================
-- CACHES
-- ============================================
local npcCache = {}
local lastNpcRefresh = 0
local lastTP = tick()
local currentTargetIndex = 1
local currentNpcIndex = 1

-- ============================================
-- DRAWING
-- ============================================
local PlayerFOVCircle = Drawing.new("Circle")
PlayerFOVCircle.Thickness = 1.5
PlayerFOVCircle.Transparency = 0.5
PlayerFOVCircle.Filled = false
PlayerFOVCircle.Visible = false
PlayerFOVCircle.Color = Color3.fromRGB(255, 0, 0)

local SilentFOVCircle = Drawing.new("Circle")
SilentFOVCircle.Thickness = 1.5
SilentFOVCircle.Transparency = 0.5
SilentFOVCircle.Filled = false
SilentFOVCircle.Visible = false
SilentFOVCircle.Color = Color3.fromRGB(0, 255, 0)

local NpcFOVCircle = Drawing.new("Circle")
NpcFOVCircle.Thickness = 1.5
NpcFOVCircle.Transparency = 0.5
NpcFOVCircle.Filled = false
NpcFOVCircle.Visible = false
NpcFOVCircle.Color = Color3.fromRGB(255, 165, 0)

-- ============================================
-- WINDOW
-- ============================================
local Window = Rayfield:CreateWindow({
    Name = "IRUIN HUB | v11.0.0 ULTRA",
    LoadingTitle = "Iruin Hub Ultra Aimbot System",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "IruinHub", 
        FileName = "UltraConfig"
    },
    KeySystem = false
})

-- ============================================
-- TABS
-- ============================================
local tabPlayerAim = Window:CreateTab("Player Aim", "crosshair")
local tabSilentAim = Window:CreateTab("Silent Aim", "target")
local tabNpcAim = Window:CreateTab("NPC Aim", "bot")
local tabCombat = Window:CreateTab("Combat", "zap")
local tabEsp = Window:CreateTab("ESP", "eye")
local tabMisc = Window:CreateTab("Movement", "rocket")
local tabProtection = Window:CreateTab("Protection", "shield")

-- ============================================
-- CORE FUNCTIONS
-- ============================================

-- CHECK VISIBILITY
local function IsVisible(part, character)
    if not Config.PlayerAimWallCheck then return true end
    
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    
    local origin = Camera.CFrame.Position
    local direction = (part.Position - origin).Unit * 1000
    
    local raycastResult = workspace:Raycast(origin, direction, rayParams)
    
    if raycastResult then
        return raycastResult.Instance:IsDescendantOf(character)
    end
    return false
end

-- REBUILD NPC CACHE
local function rebuildNpcCache()
    local newCache = {}
    
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
            if not Players:GetPlayerFromCharacter(obj) and obj ~= LocalPlayer.Character then
                table.insert(newCache, obj)
            end
        end
    end
    
    npcCache = newCache
end

-- PREDICT POSITION
local function predictPosition(target, prediction)
    if not prediction or prediction <= 0 then
        return target.Position
    end
    
    local velocity = target.Velocity or Vector3.new()
    return target.Position + (velocity * prediction)
end

-- TEAM CHECK
local function isEnemy(player)
    if not Config.PlayerAimTeamCheck then return true end
    return player.Team ~= LocalPlayer.Team
end

-- ============================================
-- PLAYER AIMBOT (COMPLETELY REWORKED)
-- ============================================

-- GET PLAYER TARGET - ULTRA PRECISE
local function getPlayerTarget()
    local closest, shortestDist = nil, Config.PlayerAimFOV
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    
    -- Iterate through all players
    for _, player in ipairs(Players:GetPlayers()) do
        -- Skip local player
        if player == LocalPlayer then continue end
        
        -- Check team
        if Config.PlayerAimTeamCheck and not isEnemy(player) then continue end
        
        -- Get character
        local character = player.Character
        if not character then continue end
        
        -- Check humanoid
        local humanoid = character:FindFirstChild("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end
        
        -- Get target part
        local part = character:FindFirstChild(Config.PlayerAimBone) or character:FindFirstChild("HumanoidRootPart")
        if not part then continue end
        
        -- Predict position
        local predictedPos = predictPosition(part, Config.PlayerAimPrediction)
        
        -- Check distance
        local distStuds = (predictedPos - Camera.CFrame.Position).Magnitude
        if distStuds > Config.PlayerAimRange then continue end
        
        -- Convert to screen position
        local pos, onScreen = Camera:WorldToViewportPoint(predictedPos)
        if not onScreen then continue end
        
        -- Calculate distance from center
        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
        
        -- Check if within FOV
        if mag < shortestDist then
            -- Wall check
            if Config.PlayerAimWallCheck then
                if IsVisible(part, character) then
                    shortestDist = mag
                    closest = character
                end
            else
                shortestDist = mag
                closest = character
            end
        end
    end
    
    return closest
end

-- PLAYER AIMBOT LOOP
local function doPlayerAim()
    if not Config.PlayerAimEnabled then return end
    
    local target = getPlayerTarget()
    if not target then return end
    
    local part = target:FindFirstChild(Config.PlayerAimBone) or target:FindFirstChild("HumanoidRootPart")
    if not part then return end
    
    local predictedPos = predictPosition(part, Config.PlayerAimPrediction)
    
    if Config.PlayerAimMethod == "Camera" then
        -- Smooth camera aim
        Camera.CFrame = Camera.CFrame:Lerp(
            CFrame.new(Camera.CFrame.Position, predictedPos), 
            Config.PlayerAimSnap
        )
    elseif Config.PlayerAimMethod == "Mouse" then
        -- Move mouse to target
        local screenPos = Camera:WorldToScreenPoint(predictedPos)
        if screenPos then
            mousemoverel(screenPos.X - Mouse.X, screenPos.Y - Mouse.Y)
        end
    end
end

-- ============================================
-- SILENT AIM (COMPLETELY REWORKED)
-- ============================================

-- GET SILENT AIM TARGET
local function getSilentTarget()
    local closest, shortestDist = nil, Config.SilentAimFOV
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if Config.SilentAimTeamCheck and not isEnemy(player) then continue end
        
        local character = player.Character
        if not character then continue end
        
        local humanoid = character:FindFirstChild("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end
        
        local part = character:FindFirstChild(Config.SilentAimBone) or character:FindFirstChild("HumanoidRootPart")
        if not part then continue end
        
        local predictedPos = predictPosition(part, Config.SilentAimPrediction)
        
        local distStuds = (predictedPos - Camera.CFrame.Position).Magnitude
        if distStuds > Config.SilentAimRange then continue end
        
        local pos, onScreen = Camera:WorldToViewportPoint(predictedPos)
        if not onScreen then continue end
        
        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
        
        if mag < shortestDist then
            -- Method specific checks
            if Config.SilentAimMethod == "Viewport" then
                -- Just check if on screen
                shortestDist = mag
                closest = {character = character, part = part, position = predictedPos}
            elseif Config.SilentAimMethod == "Raycast" then
                -- Check line of sight
                local rayParams = RaycastParams.new()
                rayParams.FilterType = Enum.RaycastFilterType.Exclude
                rayParams.FilterDescendantsInstances = {LocalPlayer.Character}
                
                local ray = workspace:Raycast(
                    Camera.CFrame.Position, 
                    (predictedPos - Camera.CFrame.Position).Unit * Config.SilentAimRange, 
                    rayParams
                )
                
                if ray and ray.Instance:IsDescendantOf(character) then
                    shortestDist = mag
                    closest = {character = character, part = part, position = predictedPos}
                end
            elseif Config.SilentAimMethod == "Hybrid" then
                -- Combine both methods
                if Config.SilentAimWallCheck then
                    local rayParams = RaycastParams.new()
                    rayParams.FilterType = Enum.RaycastFilterType.Exclude
                    rayParams.FilterDescendantsInstances = {LocalPlayer.Character}
                    
                    local ray = workspace:Raycast(
                        Camera.CFrame.Position, 
                        (predictedPos - Camera.CFrame.Position).Unit * Config.SilentAimRange, 
                        rayParams
                    )
                    
                    if ray and ray.Instance:IsDescendantOf(character) then
                        shortestDist = mag
                        closest = {character = character, part = part, position = predictedPos}
                    end
                else
                    shortestDist = mag
                    closest = {character = character, part = part, position = predictedPos}
                end
            end
        end
    end
    
    return closest
end

-- SILENT AIM HOOK
local oldIndex = nil
if not oldIndex then
    oldIndex = hookmetamethod(game, "__index", function(self, key)
        if Config.SilentAimEnabled and self == Mouse and key == "Hit" then
            local target = getSilentTarget()
            if target and target.part then
                return CFrame.new(Mouse.Origin.Position, target.position)
            end
        end
        return oldIndex(self, key)
    end)
end

-- ============================================
-- NPC AIMBOT (WORKING)
-- ============================================

-- GET NPC TARGET
local function getNpcTarget()
    local closest, shortestDist = nil, Config.NpcAimFOV
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    
    for _, npc in ipairs(npcCache) do
        if not npc then continue end
        
        local humanoid = npc:FindFirstChild("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end
        
        local part = npc:FindFirstChild(Config.NpcAimBone) or npc:FindFirstChild("HumanoidRootPart")
        if not part then continue end
        
        local predictedPos = predictPosition(part, 0)
        
        local distStuds = (predictedPos - Camera.CFrame.Position).Magnitude
        if distStuds > Config.NpcAimRange then continue end
        
        local pos, onScreen = Camera:WorldToViewportPoint(predictedPos)
        if not onScreen then continue end
        
        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
        
        if mag < shortestDist then
            if Config.NpcAimWallCheck then
                if IsVisible(part, npc) then
                    shortestDist = mag
                    closest = npc
                end
            else
                shortestDist = mag
                closest = npc
            end
        end
    end
    
    return closest
end

-- NPC AIMBOT LOOP
local function doNpcAim()
    if not Config.NpcAimEnabled then return end
    
    local target = getNpcTarget()
    if not target then return end
    
    local part = target:FindFirstChild(Config.NpcAimBone) or target:FindFirstChild("HumanoidRootPart")
    if not part then return end
    
    Camera.CFrame = Camera.CFrame:Lerp(
        CFrame.new(Camera.CFrame.Position, part.Position), 
        Config.NpcAimSnap
    )
end

-- ============================================
-- UI: PLAYER AIM TAB
-- ============================================
tabPlayerAim:CreateSection("Player Aimbot")

tabPlayerAim:CreateToggle({
    Name = "Enable Player Aimbot",
    CurrentValue = false,
    Flag = "PlayerAimEnabled",
    Callback = function(v) 
        Config.PlayerAimEnabled = v 
    end
})

tabPlayerAim:CreateDropdown({
    Name = "Aim Method",
    Options = {"Camera", "Mouse"},
    CurrentOption = "Camera",
    Flag = "PlayerAimMethod",
    Callback = function(v) 
        Config.PlayerAimMethod = v 
    end
})

tabPlayerAim:CreateSection("Target Selection")

tabPlayerAim:CreateDropdown({
    Name = "Target Bone",
    Options = {"Head", "UpperTorso", "HumanoidRootPart"},
    CurrentOption = "Head",
    Flag = "PlayerAimBone",
    Callback = function(v) 
        Config.PlayerAimBone = v 
    end
})

tabPlayerAim:CreateSlider({
    Name = "Aim FOV",
    Range = {10, 500},
    Increment = 5,
    CurrentValue = 150,
    Flag = "PlayerAimFOV",
    Callback = function(v) 
        Config.PlayerAimFOV = v 
    end
})

tabPlayerAim:CreateSlider({
    Name = "Aim Range",
    Range = {100, 5000},
    Increment = 100,
    CurrentValue = 1000,
    Flag = "PlayerAimRange",
    Callback = function(v) 
        Config.PlayerAimRange = v 
    end
})

tabPlayerAim:CreateSection("Aim Settings")

tabPlayerAim:CreateSlider({
    Name = "Snap Speed",
    Range = {0.1, 1},
    Increment = 0.1,
    CurrentValue = 0.2,
    Flag = "PlayerAimSnap",
    Callback = function(v) 
        Config.PlayerAimSnap = v 
    end
})

tabPlayerAim:CreateSlider({
    Name = "Prediction",
    Range = {0, 0.5},
    Increment = 0.05,
    CurrentValue = 0.15,
    Flag = "PlayerAimPrediction",
    Callback = function(v) 
        Config.PlayerAimPrediction = v 
    end
})

tabPlayerAim:CreateSection("Checks")

tabPlayerAim:CreateToggle({
    Name = "Wall Check",
    CurrentValue = true,
    Flag = "PlayerAimWallCheck",
    Callback = function(v) 
        Config.PlayerAimWallCheck = v 
    end
})

tabPlayerAim:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Flag = "PlayerAimTeamCheck",
    Callback = function(v) 
        Config.PlayerAimTeamCheck = v 
    end
})

tabPlayerAim:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = false,
    Flag = "PlayerAimVisible",
    Callback = function(v) 
        Config.PlayerAimVisible = v 
    end
})

-- ============================================
-- UI: SILENT AIM TAB
-- ============================================
tabSilentAim:CreateSection("Silent Aim")

tabSilentAim:CreateToggle({
    Name = "Enable Silent Aim",
    CurrentValue = false,
    Flag = "SilentAimEnabled",
    Callback = function(v) 
        Config.SilentAimEnabled = v 
    end
})

tabSilentAim:CreateDropdown({
    Name = "Silent Aim Method",
    Options = {"Viewport", "Raycast", "Hybrid"},
    CurrentOption = "Viewport",
    Flag = "SilentAimMethod",
    Callback = function(v) 
        Config.SilentAimMethod = v 
    end
})

tabSilentAim:CreateSection("Target Selection")

tabSilentAim:CreateDropdown({
    Name = "Target Bone",
    Options = {"Head", "UpperTorso", "HumanoidRootPart"},
    CurrentOption = "Head",
    Flag = "SilentAimBone",
    Callback = function(v) 
        Config.SilentAimBone = v 
    end
})

tabSilentAim:CreateSlider({
    Name = "Silent FOV",
    Range = {10, 500},
    Increment = 5,
    CurrentValue = 180,
    Flag = "SilentAimFOV",
    Callback = function(v) 
        Config.SilentAimFOV = v 
    end
})

tabSilentAim:CreateSlider({
    Name = "Silent Range",
    Range = {100, 5000},
    Increment = 100,
    CurrentValue = 1000,
    Flag = "SilentAimRange",
    Callback = function(v) 
        Config.SilentAimRange = v 
    end
})

tabSilentAim:CreateSection("Aim Settings")

tabSilentAim:CreateSlider({
    Name = "Prediction",
    Range = {0, 0.5},
    Increment = 0.05,
    CurrentValue = 0.15,
    Flag = "SilentAimPrediction",
    Callback = function(v) 
        Config.SilentAimPrediction = v 
    end
})

tabSilentAim:CreateSection("Checks")

tabSilentAim:CreateToggle({
    Name = "Wall Check",
    CurrentValue = false,
    Flag = "SilentAimWallCheck",
    Callback = function(v) 
        Config.SilentAimWallCheck = v 
    end
})

tabSilentAim:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Flag = "SilentAimTeamCheck",
    Callback = function(v) 
        Config.SilentAimTeamCheck = v 
    end
})

tabSilentAim:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = false,
    Flag = "SilentAimVisible",
    Callback = function(v) 
        Config.SilentAimVisible = v 
    end
})

-- ============================================
-- UI: NPC AIM TAB
-- ============================================
tabNpcAim:CreateSection("NPC Aimbot")

tabNpcAim:CreateToggle({
    Name = "Enable NPC Aimbot",
    CurrentValue = false,
    Flag = "NpcAimEnabled",
    Callback = function(v) 
        Config.NpcAimEnabled = v 
    end
})

tabNpcAim:CreateDropdown({
    Name = "Target Bone",
    Options = {"Head", "UpperTorso", "HumanoidRootPart"},
    CurrentOption = "Head",
    Flag = "NpcAimBone",
    Callback = function(v) 
        Config.NpcAimBone = v 
    end
})

tabNpcAim:CreateSlider({
    Name = "NPC FOV",
    Range = {10, 500},
    Increment = 5,
    CurrentValue = 150,
    Flag = "NpcAimFOV",
    Callback = function(v) 
        Config.NpcAimFOV = v 
    end
})

tabNpcAim:CreateSlider({
    Name = "NPC Range",
    Range = {100, 5000},
    Increment = 100,
    CurrentValue = 1000,
    Flag = "NpcAimRange",
    Callback = function(v) 
        Config.NpcAimRange = v 
    end
})

tabNpcAim:CreateSlider({
    Name = "Snap Speed",
    Range = {0.1, 1},
    Increment = 0.1,
    CurrentValue = 0.2,
    Flag = "NpcAimSnap",
    Callback = function(v) 
        Config.NpcAimSnap = v 
    end
})

tabNpcAim:CreateToggle({
    Name = "Wall Check",
    CurrentValue = true,
    Flag = "NpcAimWallCheck",
    Callback = function(v) 
        Config.NpcAimWallCheck = v 
    end
})

tabNpcAim:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = false,
    Flag = "NpcAimVisible",
    Callback = function(v) 
        Config.NpcAimVisible = v 
    end
})

-- ============================================
-- UI: COMBAT TAB
-- ============================================
tabCombat:CreateSection("Combat Mods")

tabCombat:CreateToggle({
    Name = "Auto TP Kill",
    CurrentValue = false,
    Flag = "AutoKill",
    Callback = function(v) 
        Config.AutoKill = v 
    end
})

tabCombat:CreateToggle({
    Name = "NPC Auto TP",
    CurrentValue = false,
    Flag = "NpcAutoKill",
    Callback = function(v) 
        Config.NpcAutoKill = v 
    end
})

tabCombat:CreateSlider({
    Name = "TP Delay",
    Range = {0.1, 5},
    Increment = 0.1,
    CurrentValue = 0.5,
    Flag = "TPDelay",
    Callback = function(v) 
        Config.TPDelay = v 
    end
})

tabCombat:CreateToggle({
    Name = "Auto Clicker",
    CurrentValue = false,
    Flag = "AutoClick",
    Callback = function(v) 
        Config.AutoClick = v 
    end
})

tabCombat:CreateSlider({
    Name = "Click Delay",
    Range = {0.01, 1},
    Increment = 0.01,
    CurrentValue = 0.1,
    Flag = "ClickDelay",
    Callback = function(v) 
        Config.ClickDelay = v 
    end
})

-- ============================================
-- UI: ESP TAB
-- ============================================
tabEsp:CreateSection("ESP Settings")

tabEsp:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Flag = "EspEnabled",
    Callback = function(v) 
        Config.EspEnabled = v 
    end
})

tabEsp:CreateToggle({
    Name = "NPC ESP",
    CurrentValue = false,
    Flag = "NpcEspEnabled",
    Callback = function(v) 
        Config.NpcEspEnabled = v 
    end
})

-- ============================================
-- UI: MOVEMENT TAB
-- ============================================
tabMisc:CreateSection("Movement")

tabMisc:CreateToggle({
    Name = "Speed Hack",
    CurrentValue = false,
    Flag = "SpeedEnabled",
    Callback = function(v) 
        Config.SpeedEnabled = v 
    end
})

tabMisc:CreateSlider({
    Name = "WalkSpeed",
    Range = {16, 500},
    Increment = 1,
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(v) 
        Config.WalkSpeed = v 
    end
})

tabMisc:CreateSlider({
    Name = "Jump Power",
    Range = {50, 500},
    Increment = 1,
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(v) 
        Config.JumpPower = v 
    end
})

tabMisc:CreateToggle({
    Name = "Noclip",
    CurrentValue = false,
    Flag = "Noclip",
    Callback = function(v) 
        Config.Noclip = v 
    end
})

tabMisc:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "FlyEnabled",
    Callback = function(v) 
        Config.FlyEnabled = v
    end
})

tabMisc:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 200},
    Increment = 5,
    CurrentValue = 50,
    Flag = "FlySpeed",
    Callback = function(v) 
        Config.FlySpeed = v 
    end
})

-- ============================================
-- UI: PROTECTION TAB
-- ============================================
tabProtection:CreateSection("Protection")

tabProtection:CreateToggle({
    Name = "Anti AFK",
    CurrentValue = false,
    Flag = "AntiAFK",
    Callback = function(v) 
        Config.AntiAFK = v 
    end
})

-- ============================================
-- FLY SYSTEM
-- ============================================
local flying = false
local flyBV, flyBG

local function toggleFly()
    flying = not flying
    if not LocalPlayer.Character then return end
    local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    if flying then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Velocity = Vector3.new()
        flyBV.Parent = hrp
        
        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.D = 100
        flyBG.P = 10000
        flyBG.Parent = hrp
    else
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        flyBV, flyBG = nil, nil
    end
end

-- ============================================
-- GET NEXT PLAYER
-- ============================================
local function GetNextPlayer()
    local targets = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
            table.insert(targets, p.Character)
        end
    end
    if #targets == 0 then return nil end
    if tick() - lastTP >= Config.TPDelay then
        currentTargetIndex = (currentTargetIndex % #targets) + 1
        lastTP = tick()
    end
    return targets[currentTargetIndex]
end

local function GetNextNpc()
    local targets = {}
    for _, npc in ipairs(npcCache) do
        if npc and npc:FindFirstChild("Humanoid") and npc.Humanoid.Health > 0 and npc:FindFirstChild("HumanoidRootPart") then
            table.insert(targets, npc)
        end
    end
    if #targets == 0 then return nil end
    if tick() - lastTP >= Config.TPDelay then
        currentNpcIndex = (currentNpcIndex % #targets) + 1
        lastTP = tick()
    end
    return targets[currentNpcIndex]
end

-- ============================================
-- MAIN LOOP
-- ============================================
RunService.RenderStepped:Connect(function()
    -- FOV CIRCLES
    PlayerFOVCircle.Visible = Config.PlayerAimVisible
    PlayerFOVCircle.Radius = Config.PlayerAimFOV
    PlayerFOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    SilentFOVCircle.Visible = Config.SilentAimVisible
    SilentFOVCircle.Radius = Config.SilentAimFOV
    SilentFOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    NpcFOVCircle.Visible = Config.NpcAimVisible
    NpcFOVCircle.Radius = Config.NpcAimFOV
    NpcFOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    -- REFRESH CACHES
    if tick() - lastNpcRefresh >= 2 then
        rebuildNpcCache()
        lastNpcRefresh = tick()
    end
    
    -- PLAYER AIMBOT
    doPlayerAim()
    
    -- NPC AIMBOT
    doNpcAim()
    
    -- AUTO KILL
    if Config.AutoKill and LocalPlayer.Character then
        local t = GetNextPlayer()
        if t and t:FindFirstChild("HumanoidRootPart") then 
            LocalPlayer.Character:PivotTo(t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)) 
        end
    end
    
    if Config.NpcAutoKill and LocalPlayer.Character then
        local npcTarget = GetNextNpc()
        if npcTarget and npcTarget:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character:PivotTo(npcTarget.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
        end
    end
    
    -- PLAYER ESP
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("IruinESP")
            if Config.EspEnabled then
                if not h then
                    h = Instance.new("Highlight")
                    h.Name = "IruinESP"
                    h.FillColor = Color3.fromRGB(255, 0, 0)
                    h.OutlineColor = Color3.fromRGB(255, 255, 255)
                    h.FillTransparency = 0.5
                    h.Parent = p.Character
                end
            elseif h then
                h:Destroy()
            end
        end
    end
    
    -- NPC ESP
    for _, npc in ipairs(npcCache) do
        if npc and npc.Parent then
            local h = npc:FindFirstChild("IruinNpcESP")
            if Config.NpcEspEnabled then
                if not h then
                    h = Instance.new("Highlight")
                    h.Name = "IruinNpcESP"
                    h.FillColor = Color3.fromRGB(255, 165, 0)
                    h.OutlineColor = Color3.fromRGB(255, 255, 255)
                    h.FillTransparency = 0.5
                    h.Parent = npc
                end
            elseif h then
                h:Destroy()
            end
        end
    end
    
    -- AUTO CLICKER
    if Config.AutoClick then
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
        task.wait(Config.ClickDelay)
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
    end
    
    -- SPEED HACK
    if Config.SpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Config.WalkSpeed
        LocalPlayer.Character.Humanoid.JumpPower = Config.JumpPower
    end
    
    -- NOCLIP
    if Config.Noclip and LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    -- FLY
    if flying and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp and flyBV then
            local moveDirection = Vector3.new()
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDirection = moveDirection + Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDirection = moveDirection - Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDirection = moveDirection - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDirection = moveDirection + Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection = moveDirection + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDirection = moveDirection - Vector3.new(0, 1, 0) end
            
            if moveDirection.Magnitude > 0 then
                moveDirection = moveDirection.Unit
            end
            
            flyBV.Velocity = moveDirection * Config.FlySpeed
        end
    end
    
    -- ANTI AFK
    if Config.AntiAFK then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Idle)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
            task.wait(0.5)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
        end
    end
end)

-- KEYBINDS
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F and Config.FlyEnabled then
        toggleFly()
    end
end)

-- INITIALIZE
rebuildNpcCache()

-- NOTIFY
Rayfield:Notify({
    Title = "IRUIN HUB",
    Content = "v11.0.0 Ultra Aimbot System Loaded!",
    Duration = 3
})
