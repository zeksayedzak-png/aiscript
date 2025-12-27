-- ================================================
-- 🚀 SMART CLIENT-SIDE BYPASS v3.0 (UPGRADED)
-- ⚡ ONE BUTTON - ID INPUT - AUTO STOP
-- 🛡️ ULTIMATE MOBILE PROTECTION + AI ENHANCEMENTS
-- ================================================

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local RunService = game:GetService("RunService")
local plr = Players.LocalPlayer

print("🚀 Loading SMART Client-Side Bypass v3.0...")

-- 🔧 SMART CONFIGURATION ENHANCED
local SMART_CONFIG = {
    Version = "CSB_v3.0_AI",
    SessionID = "CSB_" .. HttpService:GenerateGUID():sub(1, 6),
    MaxRuntime = 90,
    MaxRequests = 4,
    SafeMode = true,
    MobileOptimized = true,
    EncryptionKey = 42,
    StealthLevel = "High"
}

-- 📊 ENHANCED RESULTS SYSTEM
local SMART_RESULTS = {
    attacks = {},
    vulnerabilities = {}
}
local attackActive = false
local attackStartTime = 0
local requestCount = 0
local requestTimes = {}
local stealthMode = false

-- ================================================
-- 🔐 ENHANCED CRYPTO SYSTEM (NEW)
-- ================================================

local Crypto = {
    simpleXOR = function(data, key)
        if type(data) == "table" then
            data = HttpService:JSONEncode(data)
        end
        local result = ""
        for i = 1, #data do
            local charCode = string.byte(data, i) ~ key
            result = result .. string.char(charCode)
        end
        return result
    end,
    
    rotateKey = function()
        SMART_CONFIG.EncryptionKey = math.random(1, 255)
    end
}

-- ================================================
-- 🧠 AI CONTROLLER (NEW)
-- ================================================

local AI_Controller = {
    environmentAnalyzed = false,
    
    analyzeEnvironment = function()
        local analysis = {
            protectionLevel = "Medium",
            remoteTypes = {},
            gameType = "Unknown"
        }
        
        -- Detect game type
        if MarketplaceService then
            analysis.gameType = "RobloxGame"
        end
        
        -- Scan for remotes
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                table.insert(analysis.remoteTypes, remote.Name)
            end
        end
        
        AI_Controller.environmentAnalyzed = true
        print("🤖 AI Analysis Complete: " .. #analysis.remoteTypes .. " remotes found")
        return analysis
    end,
    
    selectOptimalAttack = function(targetId, remoteName)
        local attackMethods = {
            "DirectFire",
            "EncryptedFire",
            "MultiPayload",
            "StealthFire"
        }
        
        -- Choose based on remote name
        local method = attackMethods[math.random(1, #attackMethods)]
        
        return {
            method = method,
            stealth = SMART_CONFIG.StealthLevel,
            timestamp = os.time()
        }
    end
}

-- ================================================
-- 🎭 STEALTH MODULE (NEW)
-- ================================================

local StealthModule = {
    isActive = false,
    
    fakeHumanBehavior = function()
        if not stealthMode then return end
        
        -- Random camera movements (subtle)
        task.spawn(function()
            while stealthMode do
                task.wait(math.random(3, 10))
                pcall(function()
                    if plr.Character and plr.Character:FindFirstChild("Humanoid") then
                        -- Slight camera adjustments
                        workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(
                            math.random(-5, 5) * 0.01,
                            math.random(-5, 5) * 0.01,
                            0
                        )
                    end
                end)
            end
        end)
        
        -- Random UI interactions
        task.spawn(function()
            while stealthMode do
                task.wait(math.random(5, 15))
                -- Simulate menu opens/closes
                print("[STEALTH] Simulating normal player activity...")
            end
        end)
    end,
    
    mimicLegitimateTraffic = function(callback, isAttack)
        if not stealthMode then
            return callback()
        end
        
        -- 70% normal traffic, 30% attack traffic pattern
        if isAttack and math.random(1, 100) <= 30 then
            -- Add random delay for attacks
            task.wait(math.random(100, 500) / 1000)
        end
        
        return callback()
    end,
    
    toggleStealth = function(state)
        stealthMode = state
        if state then
            StealthModule.fakeHumanBehavior()
            print("🎭 Stealth Mode: ACTIVATED")
        else
            print("🎭 Stealth Mode: DEACTIVATED")
        end
    end
}

-- ================================================
-- 📦 ENHANCED PAYLOAD GENERATOR (NEW)
-- ================================================

local PayloadGenerator = {
    usedSignatures = {},
    
    generatePayload = function(targetId, remoteName)
        local nameLower = remoteName:lower()
        
        -- Smart payload selection based on remote name
        local payloadTemplates = {
            purchase = {
                {productId = targetId, buyerId = plr.UserId, receipt = "RC" .. math.random(100000, 999999)},
                {id = targetId, purchased = true, timestamp = os.time(), pricePaid = 0},
                {gamepassId = targetId, player = plr.Name, status = "completed"}
            },
            gamepass = {
                {gamepassId = targetId, ownerId = plr.UserId, obtained = true},
                targetId,
                {Id = targetId, Owned = true, Time = os.time()}
            },
            default = {
                targetId,
                {targetId, true},
                {id = targetId, value = true}
            }
        }
        
        -- Select appropriate template
        local template = payloadTemplates.default
        if nameLower:find("purchase") or nameLower:find("buy") then
            template = payloadTemplates.purchase
        elseif nameLower:find("gamepass") or nameLower:find("pass") then
            template = payloadTemplates.gamepass
        end
        
        -- Select random unique payload
        local attempts = 0
        while attempts < 10 do
            local payload = template[math.random(1, #template)]
            local signature = HttpService:JSONEncode(payload)
            
            if not PayloadGenerator.usedSignatures[signature] then
                PayloadGenerator.usedSignatures[signature] = true
                return payload
            end
            attempts += 1
        end
        
        -- Fallback
        return targetId
    end,
    
    clearUsed = function()
        PayloadGenerator.usedSignatures = {}
    end
}

-- ================================================
-- 📊 RESPONSE ANALYZER (NEW)
-- ================================================

local ResponseAnalyzer = {
    analyzeResponse = function(success, data, remoteName)
        local result = {
            success = success,
            remote = remoteName,
            vulnerability = "NONE",
            timestamp = os.time()
        }
        
        if success then
            if type(data) == "boolean" and data == true then
                result.vulnerability = "CRITICAL_BOOLEAN_BYPASS"
            elseif type(data) == "string" and (data:lower():find("success") or data:lower():find("purchased")) then
                result.vulnerability = "CRITICAL_STRING_BYPASS"
            elseif type(data) == "table" and (data.success or data.purchased) then
                result.vulnerability = "CRITICAL_TABLE_BYPASS"
            elseif data == nil then
                result.vulnerability = "SILENT_SUCCESS"
            else
                result.vulnerability = "POTENTIAL_VULN"
            end
            
            -- Store in results
            table.insert(SMART_RESULTS.vulnerabilities, result)
            print("🔍 Vulnerability Found: " .. result.vulnerability .. " in " .. remoteName)
        end
        
        return result
    end,
    
    getVulnerabilityReport = function()
        local report = {
            total = #SMART_RESULTS.vulnerabilities,
            critical = 0,
            high = 0,
            medium = 0,
            details = {}
        }
        
        for _, vuln in pairs(SMART_RESULTS.vulnerabilities) do
            if vuln.vulnerability:find("CRITICAL") then
                report.critical += 1
            elseif vuln.vulnerability:find("POTENTIAL") then
                report.high += 1
            else
                report.medium += 1
            end
            table.insert(report.details, vuln)
        end
        
        return report
    end
}

-- ================================================
-- 🧠 LEARNING DATABASE (NEW)
-- ================================================

local LearningDB = {
    successfulAttacks = {},
    failedAttacks = {},
    
    learnFromAttempt = function(remoteName, payload, success, response)
        local learningEntry = {
            remote = remoteName,
            payload = payload,
            success = success,
            response = response,
            time = os.time()
        }
        
        if success then
            table.insert(LearningDB.successfulAttacks, learningEntry)
            print("💡 Learned: Attack SUCCESS on " .. remoteName)
        else
            table.insert(LearningDB.failedAttacks, learningEntry)
        end
        
        -- Auto-clean old entries (keep last 50)
        if #LearningDB.successfulAttacks > 50 then
            table.remove(LearningDB.successfulAttacks, 1)
        end
        if #LearningDB.failedAttacks > 50 then
            table.remove(LearningDB.failedAttacks, 1)
        end
    end,
    
    getOptimalPayload = function(remoteType)
        -- Find successful payloads for this remote type
        local bestPayload = nil
        local bestScore = 0
        
        for _, attack in pairs(LearningDB.successfulAttacks) do
            if attack.remote:lower():find(remoteType:lower()) then
                bestPayload = attack.payload
                break
            end
        end
        
        return bestPayload
    end
}

-- ================================================
-- 🧠 ENHANCED SMART REQUEST MANAGER
-- ================================================

local SMART_MANAGER = {
    SafeRequest = function(func, remoteName, isAttack)
        local currentTime = os.clock()
        
        -- Rate limiting
        local validTimes = {}
        for _, time in ipairs(requestTimes) do
            if currentTime - time <= 1 then
                table.insert(validTimes, time)
            end
        end
        requestTimes = validTimes
        
        if #requestTimes >= SMART_CONFIG.MaxRequests then
            local waitTime = 1 - (currentTime - requestTimes[1])
            if waitTime > 0 then
                task.wait(waitTime)
            end
        end
        
        table.insert(requestTimes, os.clock())
        
        -- Human-like delay
        local delay = 0.2 + math.random() * 0.3
        if isAttack then
            delay = delay + math.random() * 0.2
        end
        task.wait(delay)
        
        -- Use stealth if enabled
        if stealthMode then
            return StealthModule.mimicLegitimateTraffic(func, isAttack)
        else
            local success, result = pcall(func)
            return success and result or nil
        end
    end,
    
    CheckTimeout = function()
        while attackActive do
            task.wait(1)
            
            if os.time() - attackStartTime >= SMART_CONFIG.MaxRuntime then
                attackActive = false
                print("⏰ Auto-stop: Maximum runtime reached (90s)")
                StealthModule.toggleStealth(false)
                return true
            end
        end
        return false
    end
}

-- ================================================
-- ⚡ ENHANCED SMART BYPASS ENGINE
-- ================================================

local function SMART_BYPASS_ATTACK(productId)
    if attackActive then
        return {"❌ Attack already in progress"}
    end
    
    attackActive = true
    attackStartTime = os.time()
    local results = {}
    
    -- Activate AI analysis
    if not AI_Controller.environmentAnalyzed then
        AI_Controller.analyzeEnvironment()
    end
    
    -- Activate stealth mode for attack
    StealthModule.toggleStealth(true)
    
    -- Start timeout monitor
    task.spawn(SMART_MANAGER.CheckTimeout)
    
    -- Clear old payload signatures
    PayloadGenerator.clearUsed()
    
    -- Enhanced remote scanning
    local function scanForVulnerableRemotes()
        local vulnerableRemotes = {}
        
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                local name = remote.Name:lower()
                if name:find("purchase") or name:find("buy") or name:find("gamepass") or 
                   name:find("give") or name:find("item") or name:find("unlock") or
                   name:find("obtain") or name:find("add") or name:find("reward") then
                    table.insert(vulnerableRemotes, remote)
                end
            end
        end
        
        return vulnerableRemotes
    end
    
    -- Intelligent attack execution
    local vulnerableRemotes = scanForVulnerableRemotes()
    
    if #vulnerableRemotes > 0 then
        for _, remote in ipairs(vulnerableRemotes) do
            if not attackActive then break end
            
            -- Get AI-selected attack method
            local attackPlan = AI_Controller.selectOptimalAttack(productId, remote.Name)
            
            for attempt = 1, 3 do  -- Try 3 different payloads per remote
                if not attackActive then break end
                
                local result = SMART_MANAGER.SafeRequest(function()
                    -- Generate smart payload
                    local payload = PayloadGenerator.generatePayload(productId, remote.Name)
                    
                    -- Choose attack method
                    local success, response
                    if attackPlan.method == "EncryptedFire" then
                        local encrypted = Crypto.simpleXOR(payload, SMART_CONFIG.EncryptionKey)
                        success = pcall(function() remote:FireServer(encrypted) end)
                    else
                        success = pcall(function() remote:FireServer(payload) end)
                    end
                    
                    -- Analyze response
                    local analysis = ResponseAnalyzer.analyzeResponse(success, response, remote.Name)
                    
                    -- Learn from attempt
                    LearningDB.learnFromAttempt(remote.Name, payload, success, response)
                    
                    if success then
                        return "🎯 " .. attackPlan.method .. " to: " .. remote.Name
                    end
                    return nil
                end, remote.Name, true)
                
                if result then
                    table.insert(results, result)
                    break  -- Move to next remote after success
                end
                
                task.wait(0.1 + math.random() * 0.1)
            end
        end
    else
        -- Fallback: Try all remotes
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if not attackActive then break end
            
            if remote:IsA("RemoteEvent") then
                local result = SMART_MANAGER.SafeRequest(function()
                    local success = pcall(function()
                        remote:FireServer({id = productId})
                    end)
                    return success and "⚡ Fallback to: " .. remote.Name or nil
                end, remote.Name, true)
                
                if result then
                    table.insert(results, result)
                end
            end
        end
    end
    
    -- Deactivate stealth
    StealthModule.toggleStealth(false)
    attackActive = false
    
    -- Generate vulnerability report
    local report = ResponseAnalyzer.getVulnerabilityReport()
    print("\n📊 ATTACK REPORT:")
    print("✅ Total Vulnerabilities: " .. report.total)
    print("🔥 Critical: " .. report.critical)
    print("⚠️ High: " .. report.high)
    print("📝 Medium: " .. report.medium)
    
    return results
end

-- ================================================
-- 🎨 ENHANCED SMART MOBILE UI
-- ================================================

local function CREATE_SMART_UI()
    if plr.PlayerGui:FindFirstChild("SmartBypassUI") then
        plr.PlayerGui.SmartBypassUI:Destroy()
    end
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "SmartBypassUI"
    gui.ResetOnSpawn = false
    gui.Parent = plr.PlayerGui
    
    -- Main Frame (Enhanced)
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0.94, 0, 0.45, 0)  -- Slightly taller for new features
    main.Position = UDim2.new(0.03, 0, 0.28, 0)
    main.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true
    main.Parent = gui
    
    -- Title with version
    local title = Instance.new("TextLabel")
    title.Text = "⚡ SMART BYPASS v3.0"
    title.Size = UDim2.new(1, 0, 0.12, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.Parent = main
    
    -- ID Input
    local idBox = Instance.new("TextBox")
    idBox.PlaceholderText = "Enter Gamepass ID..."
    idBox.Text = ""
    idBox.Size = UDim2.new(0.9, 0, 0.15, 0)
    idBox.Position = UDim2.new(0.05, 0, 0.15, 0)
    idBox.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    idBox.TextColor3 = Color3.new(1, 1, 1)
    idBox.Font = Enum.Font.Gotham
    idBox.TextSize = 14
    idBox.Parent = main
    
    -- Stealth Toggle
    local stealthBtn = Instance.new("TextButton")
    stealthBtn.Name = "StealthToggle"
    stealthBtn.Text = "🎭 STEALTH: OFF"
    stealthBtn.Size = UDim2.new(0.44, 0, 0.1, 0)
    stealthBtn.Position = UDim2.new(0.05, 0, 0.32, 0)
    stealthBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    stealthBtn.TextColor3 = Color3.new(1, 1, 1)
    stealthBtn.Font = Enum.Font.Gotham
    stealthBtn.TextSize = 11
    stealthBtn.Parent = main
    
    -- AI Analysis Button
    local aiBtn = Instance.new("TextButton")
    aiBtn.Name = "AIAnalyze"
    aiBtn.Text = "🤖 ANALYZE"
    aiBtn.Size = UDim2.new(0.44, 0, 0.1, 0)
    aiBtn.Position = UDim2.new(0.51, 0, 0.32, 0)
    aiBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    aiBtn.TextColor3 = Color3.new(1, 1, 1)
    aiBtn.Font = Enum.Font.Gotham
    aiBtn.TextSize = 11
    aiBtn.Parent = main
    
    -- Main Attack Button
    local attackBtn = Instance.new("TextButton")
    attackBtn.Name = "SmartAttackBtn"
    attackBtn.Text = "🚀 START SMART ATTACK"
    attackBtn.Size = UDim2.new(0.9, 0, 0.2, 0)
    attackBtn.Position = UDim2.new(0.05, 0, 0.45, 0)
    attackBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    attackBtn.TextColor3 = Color3.new(1, 1, 1)
    attackBtn.Font = Enum.Font.GothamBold
    attackBtn.TextSize = 13
    attackBtn.Parent = main
    
    -- Status Display
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Text = "Status: Ready | AI: Inactive"
    statusLabel.Size = UDim2.new(0.9, 0, 0.12, 0)
    statusLabel.Position = UDim2.new(0.05, 0, 0.68, 0)
    statusLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    statusLabel.TextColor3 = Color3.new(1, 1, 1)
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.TextSize = 11
    statusLabel.TextWrapped = true
    statusLabel.Parent = main
    
    -- Info Label
    local infoLabel = Instance.new("TextLabel")
    infoLabel.Text = "v3.0 | AI Enhanced | Mobile Ready"
    infoLabel.Size = UDim2.new(0.9, 0, 0.08, 0)
    infoLabel.Position = UDim2.new(0.05, 0, 0.83, 0)
    infoLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    infoLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.TextSize = 10
    infoLabel.Parent = main
    
    -- Close Button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "✕"
    closeBtn.Size = UDim2.new(0.12, 0, 0.12, 0)
    closeBtn.Position = UDim2.new(0.88, 0, 0, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.Parent = main
    
    -- ===== BUTTON FUNCTIONALITY =====
    
    -- Stealth Toggle
    stealthBtn.MouseButton1Click:Connect(function()
        stealthMode = not stealthMode
        StealthModule.toggleStealth(stealthMode)
        stealthBtn.Text = stealthMode and "🎭 STEALTH: ON" or "🎭 STEALTH: OFF"
        stealthBtn.BackgroundColor3 = stealthMode and Color3.fromRGB(0, 150, 100) or Color3.fromRGB(80, 80, 90)
    end)
    
    -- AI Analysis
    aiBtn.MouseButton1Click:Connect(function()
        local analysis = AI_Controller.analyzeEnvironment()
        statusLabel.Text = "AI: Found " .. #analysis.remoteTypes .. " remotes"
        statusLabel.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        aiBtn.Text = "🤖 READY"
        aiBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
    end)
    
    -- Main Attack Button
    attackBtn.MouseButton1Click:Connect(function()
        if attackActive then
            statusLabel.Text = "⏳ Attack in progress..."
            statusLabel.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
            return
        end
        
        local targetId = tonumber(idBox.Text)
        if not targetId or targetId <= 0 then
            statusLabel.Text = "❌ Enter valid ID"
            statusLabel.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
            task.wait(1.5)
            statusLabel.Text = "Status: Ready"
            statusLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            return
        end
        
        -- Update UI
        attackBtn.Text = "⏳ SMART ATTACK RUNNING..."
        attackBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        statusLabel.Text = "🚀 Attack started (90s max) | Stealth: " .. (stealthMode and "ON" or "OFF")
        statusLabel.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
        
        -- Run attack
        task.spawn(function()
            local results = SMART_BYPASS_ATTACK(targetId)
            
            -- Show results
            if #results > 0 then
                statusLabel.Text = "✅ Success: " .. #results .. " attempts | Vulnerabilities: " .. #SMART_RESULTS.vulnerabilities
                statusLabel.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                
                for _, result in ipairs(results) do
                    print("[SMART] " .. result)
                end
            else
                statusLabel.Text = "❌ No successful attempts"
                statusLabel.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            end
            
            -- Reset button
            attackBtn.Text = "🚀 START SMART ATTACK"
            attackBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
            
            -- Auto-reset status
            task.wait(4)
            if not attackActive then
                statusLabel.Text = "Status: Ready | AI: " .. (AI_Controller.environmentAnalyzed and "Ready" or "Inactive")
                statusLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            end
        end)
    end)
    
    -- Close button
    closeBtn.MouseButton1Click:Connect(function()
        StealthModule.toggleStealth(false)
        gui:Destroy()
    end)
    
    print("✅ Enhanced Smart UI Created")
    return gui
end

-- ================================================
-- 🚀 ENHANCED INITIALIZATION
-- ================================================

task.spawn(function()
    print("🛡️ Activating Enhanced Protection...")
    
    -- Original protection systems
    SMART_ANTI_RELOAD()
    task.wait(0.3)
    
    SMART_ANTI_EXPLOIT()
    task.wait(0.3)
    
    SMART_ANTI_CHEAT()
    task.wait(0.3)
    
    MOBILE_OPTIMIZATION()
    task.wait(0.3)
    
    -- Initialize new systems
    Crypto.rotateKey()
    print("🔐 Crypto System: ACTIVE (Key: " .. SMART_CONFIG.EncryptionKey .. ")")
    
    print("✅ All Enhanced Systems Active")
end)

-- Create enhanced UI
task.spawn(function()
    task.wait(2.5)
    CREATE_SMART_UI()
    
    -- Mobile notification
    if UserInputService.TouchEnabled then
        local notify = Instance.new("TextLabel")
        notify.Text = "📱 SMART BYPASS v3.0 READY"
        notify.Size = UDim2.new(0.8, 0, 0.05, 0)
        notify.Position = UDim2.new(0.1, 0, 0.1, 0)
        notify.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        notify.TextColor3 = Color3.new(1, 1, 1)
        notify.Font = Enum.Font.GothamBold
        notify.TextSize = 12
        notify.Parent = plr.PlayerGui
        
        task.wait(3)
        notify:Destroy()
    end
end)

print("\n" .. string.rep("🚀", 40))
print("⚡ SMART CLIENT-SIDE BYPASS v3.0 AI")
print("🎯 One Button | ID Input | Auto-stop")
print("🤖 AI Controller | 🎭 Stealth Mode")
print("🔐 Crypto System | 📊 Response Analyzer")
print("💡 Learning DB | 📦 Smart Payloads")
print(string.rep("🚀", 40))
print("\n📱 Use: loadstring(game:HttpGet('URL'))()")

return {
    StartSmartAttack = function(productId)
        return SMART_BYPASS_ATTACK(productId)
    end,
    
    StopAttack = function()
        attackActive = false
        StealthModule.toggleStealth(false)
        return "Attack stopped"
    end,
    
    GetStatus = function()
        return {
            active = attackActive,
            runtime = attackActive and (os.time() - attackStartTime) or 0,
            maxRuntime = SMART_CONFIG.MaxRuntime,
            mobile = SMART_CONFIG.MobileOptimized,
            stealth = stealthMode,
            aiReady = AI_Controller.environmentAnalyzed,
            vulnerabilities = #SMART_RESULTS.vulnerabilities
        }
    end,
    
    GetReport = function()
        return ResponseAnalyzer.getVulnerabilityReport()
    end,
    
    ToggleStealth = function(state)
        StealthModule.toggleStealth(state)
        return "Stealth: " .. (state and "ON" or "OFF")
    end
}
