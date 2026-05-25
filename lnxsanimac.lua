-- ===================== INTRO SEQUENCE =====================
do
        local _TS  = game:GetService("TweenService")
        local _SS  = game:GetService("SoundService")
        local _PL  = game:GetService("Players").LocalPlayer
        local _PG  = _PL:WaitForChild("PlayerGui")

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "LNXXXS HUB"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.DisplayOrder = 999
        screenGui.Parent = _PG

        local bg = Instance.new("Frame")
        bg.Size = UDim2.new(1,0,1,0)
        bg.BackgroundColor3 = Color3.new(0,0,0)
        bg.BackgroundTransparency = 0.4
        bg.BorderSizePixel = 0
        bg.Parent = screenGui

        local image = Instance.new("ImageLabel")
        image.Size = UDim2.new(1,0,1,0)
        image.BackgroundTransparency = 1
        image.Image = "rbxassetid://9jqQm"
        image.ImageColor3 = Color3.fromRGB(255,255,255)
        image.ImageTransparency = 1
        image.Parent = bg

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(0.9,0,0.25,0)
        title.Position = UDim2.new(0.05,0,0.35,0)
        title.BackgroundTransparency = 1
        title.Text = "LNXXXS HUB"
        title.TextColor3 = Color3.fromRGB(255,255,255)
        title.TextTransparency = 1
        title.TextScaled = true
        title.Font = Enum.Font.GothamBlack
        title.TextStrokeTransparency = 0.4
        title.TextStrokeColor3 = Color3.new(0,0,0)
        title.Parent = bg

        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://136350225160627"
        sound.Volume = 0.75
        sound.Looped = false
        sound.Parent = _SS
        sound:Play()

        local fadeIn = TweenInfo.new(0.7, Enum.EasingStyle.Quint)
        _TS:Create(image, fadeIn, {ImageTransparency = 0}):Play()
        _TS:Create(title, fadeIn, {TextTransparency = 0}):Play()

        task.wait(5)

        local fadeOut = TweenInfo.new(1.1, Enum.EasingStyle.Quint)
        _TS:Create(bg,    fadeOut, {BackgroundTransparency = 1}):Play()
        _TS:Create(image, fadeOut, {ImageTransparency = 1}):Play()
        _TS:Create(title, fadeOut, {TextTransparency = 1}):Play()

        task.wait(1.3)
        screenGui:Destroy()
        sound:Stop()
        sound:Destroy()
end
-- ===================== END INTRO =====================

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService  = game:GetService("HttpService")
local Lighting     = game:GetService("Lighting")
local LP = Players.LocalPlayer

local Players         = game:GetService("Players")
local RunService      = game:GetService("RunService")
local UIS             = game:GetService("UserInputService")
local TweenService    = game:GetService("TweenService")
local HttpService     = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Lighting        = game:GetService("Lighting")
local LP              = Players.LocalPlayer

local _isfile   = isfile   or (syn and syn.isfile)   or function() return false end
local _readfile = readfile  or (syn and syn.readfile)  or function() return nil  end
local _writefile= writefile or (syn and syn.writefile) or function() end
local getconnections = getconnections or get_signal_cons or getconnects or (syn and syn.get_signal_cons)

-- ============================================================
-- STATE
-- ============================================================
local State = {
    normalSpeed=60, carrySpeed=30, laggerSpeed=15,
    aimbotSpeed=56.5,
    speedToggled=false, laggerEnabled=false,
    infJumpEnabled=false, antiRagdollEnabled=false, fpsBoostEnabled=false,
    guiVisible=true, uiLocked=false,
    isStealing=false, stealStartTime=nil, lastStealTick=0,
    autoLeftEnabled=false, autoRightEnabled=false,
    autoLeftPhase=1, autoRightPhase=1,
    medusaLastUsed=0, medusaDebounce=false, medusaCounterEnabled=false,
    batAimbotToggled=false, autoSwingEnabled=false,
    hittingCooldown=false,
    batCounterEnabled=false, batCounterDebounce=false,
    dropEnabled=false, batLockEnabled=false,
    lastMoveDir=Vector3.new(0,0,0),
    unwalkEnabled=false,
    _prevCarry=30, _prevSpeed=false,
    _laggerOriginalCarry=30,
    autoStealEnabled=false,
    duelLaggerActive=false,
    duelLaggerThread=nil,
    countdownActive=false,
    autoTpDownEnabled=false,
    autoTpDownThreshold=20,
}

local Keys = {
    speed      = Enum.KeyCode.Q,
    lagger     = Enum.KeyCode.R,
    autoLeft   = Enum.KeyCode.Z,
    autoRight  = Enum.KeyCode.C,
    drop       = Enum.KeyCode.H,
    tpDown     = Enum.KeyCode.V,
    aimbot     = Enum.KeyCode.E,
    unwalk     = Enum.KeyCode.U,
    guiHide    = Enum.KeyCode.LeftControl,
    duelLagger = Enum.KeyCode.F,
    instaReset = Enum.KeyCode.G,
}

local Steal = {
    AutoStealEnabled=false, StealRadius=65, StealDuration=1.4,
    Data={}, plotCache={}, plotCacheTime={}, cachedPrompts={}, promptCacheTime=0,
}

local Presets = {}
local PRESET_FILE = "opiumhubPresets.json"
local LAST_PRESET_FILE = "opiumhubLastPreset.json"
local CONFIG_FILE = "opiumhubConfig.json"

local POS={
    L1=Vector3.new(-476.48,-6.28,92.73), L2=Vector3.new(-483.12,-4.95,94.80),
    R1=Vector3.new(-476.16,-6.52,25.62), R2=Vector3.new(-483.04,-5.09,23.14),
}

local Conns={autoSteal=nil,antiRag=nil,autoLeft=nil,autoRight=nil,aimbot=nil,anchor={},progress=nil,batCounter=nil,unwalk=nil}

-- ============================================================
-- ANIMATION PACKS
-- ============================================================
local PACKS = {
    ["Adidas Sports"]          = {WalkAnim=18537392113,RunAnim=18537384940,JumpAnim=18537380791,FallAnim=18537367238,SwimIdle=18537387180,Swim=18537389531,Animation1=18537376492,Animation2=18537371272,ClimbAnim=18537363391},
    ["Adidas Community"]       = {WalkAnim=122150855457006,RunAnim=82598234841035,JumpAnim=75290611992385,FallAnim=98600215928904,SwimIdle=109346520324160,Swim=133308483266208,Animation1=122257458498464,Animation2=102357151005774,ClimbAnim=88763136693023},
    ["Adidas Aura"]            = {WalkAnim=83842218823011,RunAnim=118320322718866,JumpAnim=109996626521204,FallAnim=95603166884636,SwimIdle=94922130551805,Swim=134530128383903,Animation1=110211186840347,Animation2=114191137265065,ClimbAnim=97824616490448},
    ["Wicked Popular"]         = {WalkAnim=92072849924640,RunAnim=72301599441680,JumpAnim=104325245285198,FallAnim=121152442762481,Animation1=118832222982049,ClimbAnim=131326830509784,SwimIdle=113199415118199,Swim=99384245425157,Animation2=76049494037641},
    ["Elder"]                  = {WalkAnim=10921111375,RunAnim=10921104374,JumpAnim=10921107367,FallAnim=10921105765,SwimIdle=10921110146,Swim=10921108971,ClimbAnim=10921100400,Animation1=10921101664,Animation2=10921102574},
    ["Zombie"]                 = {WalkAnim=10921355261,RunAnim=616163682,JumpAnim=10921351278,FallAnim=10921350320,SwimIdle=10921353442,Swim=10921352344,Animation1=10921344533,Animation2=10921345304,ClimbAnim=10921343576},
    ["Mage"]                   = {WalkAnim=10921152678,RunAnim=10921148209,JumpAnim=10921149743,FallAnim=10921148939,SwimIdle=10921151661,Swim=10921150788,ClimbAnim=10921143404,Animation1=10921144709,Animation2=10921145797},
    ["Catwalk Glam"]           = {WalkAnim=109168724482748,RunAnim=81024476153754,JumpAnim=116936326516985,FallAnim=92294537340807,SwimIdle=98854111361360,Swim=134591743181628,ClimbAnim=119377220967554,Animation1=133806214992291,Animation2=94970088341563},
    ["Astronaut"]              = {WalkAnim=10921046031,RunAnim=10921039308,JumpAnim=10921042494,FallAnim=10921040576,SwimIdle=10921045006,Swim=10921044000,ClimbAnim=10921032124,Animation1=10921034824,Animation2=10921036806},
    ["Wicked Dancing Through Life"] = {WalkAnim=73718308412641,RunAnim=135515454877967,JumpAnim=78508480717326,FallAnim=78147885297412,SwimIdle=129183123083281,Swim=110657013921774,ClimbAnim=129447497744818,Animation1=92849173543269,Animation2=132238900951109},
    ["Werewolf"]               = {WalkAnim=10921342074,RunAnim=10921336997,FallAnim=10921337907,SwimIdle=10921341319,Swim=10921340419,ClimbAnim=10921329322,Animation1=10921330408,Animation2=10921333667},
    ["Superhero"]              = {WalkAnim=10921298616,RunAnim=10921291831,JumpAnim=10921294559,FallAnim=10921293373,SwimIdle=10921297391,Swim=10921295495,ClimbAnim=10921286911,Animation1=10921288909,Animation2=10921290167},
    ["Toy"]                    = {WalkAnim=10921312010,RunAnim=10921306285,JumpAnim=10921308158,FallAnim=10921307241,SwimIdle=10921310341,Swim=10921309319,ClimbAnim=10921300839,Animation1=10921301576},
    ["No Boundaries"]          = {WalkAnim=18747074203,RunAnim=18747070484,JumpAnim=18747069148,FallAnim=18747062535,SwimIdle=18747071682,Swim=18747073181,ClimbAnim=18747060903,Animation1=18747067405,Animation2=18747063918},
    ["NFL"]                    = {WalkAnim=110358958299415,RunAnim=117333533048078,JumpAnim=119846112151352,FallAnim=129773241321032,SwimIdle=79090109939093,Swim=132697394189921,ClimbAnim=134630013742019,Animation1=92080889861410,Animation2=74451233229259},
    ["Amazon Unboxed"]         = {WalkAnim=90478085024465,RunAnim=134824450619865,JumpAnim=121454505477205,FallAnim=94788218468396,SwimIdle=129126268464847,Swim=105962919001086,ClimbAnim=121145883950231,Animation1=98281136301627},
    ["Vampire"]                = {WalkAnim=10921326949,RunAnim=10921320299,JumpAnim=10921322186,FallAnim=10921321317,SwimIdle=10921325443,Swim=10921324408,ClimbAnim=10921314188,Animation1=10921315373},
    ["Ninja"]                  = {RunAnim=656118852,WalkAnim=656121766,JumpAnim=656117878,FallAnim=656115606,Swim=656119721,SwimIdle=656121397,ClimbAnim=656114359,Animation1=656117400,Animation2=656118341},
    ["Robot"]                  = {RunAnim=616091570,WalkAnim=616095330,JumpAnim=616090535,FallAnim=616087089,Swim=616092998,SwimIdle=616094091,ClimbAnim=616086039,Animation1=616088211,Animation2=616089559},
    ["Levitation"]             = {RunAnim=616010382,WalkAnim=616013216,JumpAnim=616008936,FallAnim=616005863,Swim=616011509,SwimIdle=616012453,ClimbAnim=616003713,Animation1=616006778,Animation2=616008087},
    ["Stylish"]                = {RunAnim=616140816,WalkAnim=616146177,JumpAnim=616139451,FallAnim=616134815,Swim=616143378,SwimIdle=616144772,ClimbAnim=616133594,Animation1=616136790,Animation2=616138447},
    ["Bubbly"]                 = {RunAnim=910025107,WalkAnim=910034870,JumpAnim=910016857,FallAnim=910001910,Swim=910028158,SwimIdle=910030921,ClimbAnim=909997997,Animation1=910004836,Animation2=910009958},
    ["Cartoon"]                = {RunAnim=742638842,WalkAnim=742640026,JumpAnim=742637942,FallAnim=742637151,Swim=742639220,SwimIdle=742639812,ClimbAnim=742636889,Animation1=742637544,Animation2=742638445},
}
local _animCurrentPack = "(ninguno)"
local _animApplying = false
local _animCurrentPackLbl = nil

local PLOT_CACHE_DURATION=2
local PROMPT_CACHE_REFRESH=0.15
local STEAL_COOLDOWN=0.1
local MEDUSA_COOLDOWN=25
local DROP_AUTO_OFF_DELAY=0.15

local isTouchEnabled = UIS.TouchEnabled
local duelLaggerWaitTime = isTouchEnabled and 5.8 or 0.25

local h,hrp
local speedBoxRefs={}
local keybindBtnRefs={}
local toggleRefs={}
local mbGroup
local setAL, setAR, setAB

-- ============================================================
-- HELPER FUNCTIONS
-- ============================================================
local function getKeyName(kc)
    local n = kc.Name
    if n == "Unknown" then return "X" end
    if n == "LeftControl" then return "CTRL" end
    if n == "RightControl" then return "RCTL" end
    if n == "LeftShift" then return "SHFT" end
    if n == "Space" then return "SPC" end
    return n:sub(1, 4):upper()
end


-- ============================================================
-- PRESET FUNCTIONS
-- ============================================================
local function buildPresetSnapshot()
    return {
        normalSpeed=State.normalSpeed, carrySpeed=State.carrySpeed, laggerSpeed=State.laggerSpeed,
        aimbotSpeed=State.aimbotSpeed,
        stealRadius=Steal.StealRadius, stealDuration=Steal.StealDuration,
        infJump=State.infJumpEnabled, antiRagdoll=State.antiRagdollEnabled,
        fpsBoost=State.fpsBoostEnabled, medusaCounter=State.medusaCounterEnabled,
        batCounter=State.batCounterEnabled, autoSteal=Steal.AutoStealEnabled,
    }
end

local function savePresetsFile()
    local ok,encoded=pcall(function() return HttpService:JSONEncode(Presets) end)
    if ok then pcall(function() _writefile(PRESET_FILE,encoded) end) end
end

local function loadPresetsFile()
    local hasFile=false; pcall(function() hasFile=_isfile(PRESET_FILE) end)
    if not hasFile then return end
    local raw; pcall(function() raw=_readfile(PRESET_FILE) end)
    if not raw then return end
    local ok,decoded=pcall(function() return HttpService:JSONDecode(raw) end)
    if ok and decoded then Presets=decoded end
end

local function saveLastPresetName(name)
    local ok,encoded=pcall(function() return HttpService:JSONEncode({lastPreset=name}) end)
    if ok then pcall(function() _writefile(LAST_PRESET_FILE,encoded) end) end
end

local function loadLastPresetName()
    local hasFile=false; pcall(function() hasFile=_isfile(LAST_PRESET_FILE) end)
    if not hasFile then return nil end
    local raw; pcall(function() raw=_readfile(LAST_PRESET_FILE) end)
    if not raw then return nil end
    local ok,decoded=pcall(function() return HttpService:JSONDecode(raw) end)
    if ok and decoded then return decoded.lastPreset end
    return nil
end

-- ============================================================
-- CONFIG SAVE/LOAD
-- ============================================================
local function saveConfig()
    local cfg = {
        normalSpeed = State.normalSpeed,
        carrySpeed = State.carrySpeed,
        laggerSpeed = State.laggerSpeed,
        aimbotSpeed = State.aimbotSpeed,
        stealRadius = Steal.StealRadius,
        stealDuration = Steal.StealDuration,
        speedKey = Keys.speed.Name,
        autoLeftKey = Keys.autoLeft.Name,
        autoRightKey = Keys.autoRight.Name,
        guiHideKey = Keys.guiHide.Name,
        dropKey = Keys.drop.Name,
        laggerKey = Keys.lagger.Name,
        tpDownKey = Keys.tpDown.Name,
        aimbotKey = Keys.aimbot.Name,
        unwalkKey = Keys.unwalk.Name,
        duelLaggerKey = Keys.duelLagger.Name,
        instaResetKey = Keys.instaReset.Name,
        autoTpDownThreshold = State.autoTpDownThreshold,
    }
    local ok, enc = pcall(function() return HttpService:JSONEncode(cfg) end)
    if ok and enc then 
        pcall(function() _writefile(CONFIG_FILE, enc) end) 
    end
end

local function loadConfig()
    local has = false
    pcall(function() has = _isfile(CONFIG_FILE) end)
    if not has then return end
    local raw
    pcall(function() raw = _readfile(CONFIG_FILE) end)
    if not raw then return end
    local cfg
    local ok = pcall(function() cfg = HttpService:JSONDecode(raw) end)
    if not ok or not cfg then return end
    
    if cfg.normalSpeed then State.normalSpeed = cfg.normalSpeed end
    if cfg.carrySpeed then State.carrySpeed = cfg.carrySpeed end
    if cfg.laggerSpeed then State.laggerSpeed = cfg.laggerSpeed end
    if cfg.aimbotSpeed then State.aimbotSpeed = cfg.aimbotSpeed end
    if cfg.stealRadius then Steal.StealRadius = cfg.stealRadius end
    if cfg.stealDuration then Steal.StealDuration = cfg.stealDuration end
    
    local function tryKey(field, kt)
        if cfg[field] and Enum.KeyCode[cfg[field]] then
            Keys[kt] = Enum.KeyCode[cfg[field]]
        end
    end
    tryKey("speedKey", "speed")
    tryKey("autoLeftKey", "autoLeft")
    tryKey("autoRightKey", "autoRight")
    tryKey("guiHideKey", "guiHide")
    tryKey("dropKey", "drop")
    tryKey("laggerKey", "lagger")
    tryKey("tpDownKey", "tpDown")
    tryKey("aimbotKey", "aimbot")
    tryKey("unwalkKey", "unwalk")
    tryKey("duelLaggerKey", "duelLagger")
    tryKey("instaResetKey", "instaReset")
    if cfg.autoTpDownThreshold then State.autoTpDownThreshold = cfg.autoTpDownThreshold end
end

-- ============================================================
-- CLEANUP OLD GUIs
-- ============================================================
for _,name in pairs({"LNXXXS HUB"}) do
    pcall(function() local o=game:GetService("CoreGui"):FindFirstChild(name); if o then o:Destroy() end end)
    pcall(function() local o=LP:WaitForChild("PlayerGui"):FindFirstChild(name); if o then o:Destroy() end end)
end

-- ============================================================
-- ROOT GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "LNXXXS HUB"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.IgnoreGuiInset = true
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then pcall(function() gui.Parent = LP.PlayerGui end) end

local uiScaleObj=Instance.new("UIScale",gui)
uiScaleObj.Scale=0.9

-- ============================================================
-- COLORS
-- ============================================================
local C = {
    bg          = Color3.fromRGB(5, 5, 5),
    panel       = Color3.fromRGB(26, 26, 26),
    card        = Color3.fromRGB(32, 32, 32),
    cardHov     = Color3.fromRGB(38, 38, 38),
    border      = Color3.fromRGB(48, 48, 48),
    borderDim   = Color3.fromRGB(36, 36, 36),
    text        = Color3.fromRGB(230, 230, 230),
    textSub     = Color3.fromRGB(130, 130, 130),
    textDim     = Color3.fromRGB(75, 75, 75),
    accent      = Color3.fromRGB(255, 255, 255),
    pillOff     = Color3.fromRGB(38, 38, 38),
    pillOn      = Color3.fromRGB(50, 50, 50),
    dotOff      = Color3.fromRGB(65, 65, 65),
    dotOn       = Color3.fromRGB(255, 255, 255),
    header      = Color3.fromRGB(8, 8, 8),
    chipBg      = Color3.fromRGB(40, 40, 40),
    chipText    = Color3.fromRGB(150, 150, 150),
}


-- ============================================================
-- HELPERS
-- ============================================================
local function mkCorner(p,r) local c=Instance.new("UICorner",p); c.CornerRadius=UDim.new(0,r or 8); return c end
local function mkStroke(p,col,th)
    local s=Instance.new("UIStroke",p); s.Color=col or Color3.fromRGB(50,50,50); s.Thickness=th or 1
    s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; return s
end

local function makeDraggable(frame, handle, force)
    local src=handle or frame
    local dragging,dragInput,dragStart,startPos=false,nil,nil,nil
    src.InputBegan:Connect(function(inp)
        if State.uiLocked and not force then return end
        if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
            dragging=true; dragStart=inp.Position; startPos=frame.Position
            inp.Changed:Connect(function() if inp.UserInputState==Enum.UserInputState.End then dragging=false end end)
        end
    end)
    src.InputChanged:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then dragInput=inp end
    end)
    UIS.InputChanged:Connect(function(inp)
        if inp==dragInput and dragging and (force or not State.uiLocked) then
            local dx=inp.Position.X-dragStart.X; local dy=inp.Position.Y-dragStart.Y
            frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+dx,startPos.Y.Scale,startPos.Y.Offset+dy)
        end
    end)
end

-- ============================================================
-- MAIN WINDOW
-- ============================================================
local WIN_W = 330
local WIN_H = 580

local mainOuter = Instance.new("Frame", gui)
mainOuter.Name = "MainOuter"
mainOuter.Size = UDim2.new(0, WIN_W, 0, WIN_H)
mainOuter.Position = UDim2.new(0, 8, 0, 8)
mainOuter.BackgroundColor3 = C.bg
mainOuter.BorderSizePixel = 0
mainOuter.ClipsDescendants = false
mkCorner(mainOuter, 14)
mkStroke(mainOuter, C.border, 1)
makeDraggable(mainOuter)

-- ============================================================
-- HEADER
-- ============================================================
local HEADER_H = 96
local headerFrame = Instance.new("Frame", mainOuter)
headerFrame.Size = UDim2.new(1, 0, 0, HEADER_H)
headerFrame.Position = UDim2.new(0, 0, 0, 0)
headerFrame.BackgroundColor3 = C.header
headerFrame.BorderSizePixel = 0
headerFrame.ZIndex = 3
mkCorner(headerFrame, 14)

local accentStripe = Instance.new("Frame", headerFrame)
accentStripe.Size = UDim2.new(0, 3, 0, 52)
accentStripe.Position = UDim2.new(0, 0, 0.5, -26)
accentStripe.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
accentStripe.BorderSizePixel = 0
accentStripe.ZIndex = 4
mkCorner(accentStripe, 2)

local avatarBg = Instance.new("Frame", headerFrame)
avatarBg.Size = UDim2.new(0, 52, 0, 52)
avatarBg.Position = UDim2.new(0, 16, 0.5, -26)
avatarBg.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
avatarBg.BorderSizePixel = 0
avatarBg.ZIndex = 4
mkCorner(avatarBg, 26)
mkStroke(avatarBg, Color3.fromRGB(55, 55, 55), 1)

local avatarImg = Instance.new("ImageLabel", avatarBg)
avatarImg.Size = UDim2.new(1, -4, 1, -4)
avatarImg.Position = UDim2.new(0, 2, 0, 2)
avatarImg.BackgroundTransparency = 1
avatarImg.Image = ""
avatarImg.ZIndex = 5
mkCorner(avatarImg, 24)

local usernameLbl = Instance.new("TextLabel", headerFrame)
usernameLbl.Size = UDim2.new(1, -140, 0, 22)
usernameLbl.Position = UDim2.new(0, 78, 0, 20)
usernameLbl.BackgroundTransparency = 1
usernameLbl.Text = LP.DisplayName
usernameLbl.TextColor3 = C.text
usernameLbl.Font = Enum.Font.GothamBlack
usernameLbl.TextSize = 16
usernameLbl.TextXAlignment = Enum.TextXAlignment.Left
usernameLbl.ZIndex = 4

local handleLbl = Instance.new("TextLabel", headerFrame)
handleLbl.Size = UDim2.new(1, -140, 0, 14)
handleLbl.Position = UDim2.new(0, 78, 0, 44)
handleLbl.BackgroundTransparency = 1
handleLbl.Text = "@" .. LP.Name
handleLbl.TextColor3 = C.textSub
handleLbl.Font = Enum.Font.Gotham
handleLbl.TextSize = 11
handleLbl.TextXAlignment = Enum.TextXAlignment.Left
handleLbl.ZIndex = 4

local badgeBg = Instance.new("Frame", headerFrame)
badgeBg.Size = UDim2.new(0, 90, 0, 18)
badgeBg.Position = UDim2.new(0, 78, 0, 64)
badgeBg.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
badgeBg.BorderSizePixel = 0
badgeBg.ZIndex = 4
mkCorner(badgeBg, 4)
mkStroke(badgeBg, Color3.fromRGB(60, 60, 60), 1)

local badgeLbl = Instance.new("TextLabel", badgeBg)
badgeLbl.Size = UDim2.new(1, 0, 1, 0)
badgeLbl.BackgroundTransparency = 1
badgeLbl.Text = "LNXXXS HUB"
badgeLbl.TextColor3 = Color3.fromRGB(160, 160, 160)
badgeLbl.Font = Enum.Font.GothamBold
badgeLbl.TextSize = 9
badgeLbl.ZIndex = 5

task.spawn(function()
    pcall(function()
        local img = Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        avatarImg.Image = img
    end)
end)

local minimizeBtn = Instance.new("TextButton", headerFrame)
minimizeBtn.Size = UDim2.new(0, 28, 0, 28)
minimizeBtn.Position = UDim2.new(1, -42, 0, 12)
minimizeBtn.BackgroundColor3 = C.card
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "--”"
minimizeBtn.TextColor3 = C.textSub
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 14
minimizeBtn.ZIndex = 5
mkCorner(minimizeBtn, 7)
mkStroke(minimizeBtn, C.border, 1)
minimizeBtn.MouseButton1Click:Connect(function()
    mainOuter.Visible = false
end)

local headerDiv = Instance.new("Frame", mainOuter)
headerDiv.Size = UDim2.new(1, 0, 0, 1)
headerDiv.Position = UDim2.new(0, 0, 0, HEADER_H)
headerDiv.BackgroundColor3 = C.border
headerDiv.BorderSizePixel = 0
headerDiv.ZIndex = 3


-- ============================================================
-- SPEED DISPLAY BAR
-- ============================================================
local speedBar = Instance.new("Frame", mainOuter)
speedBar.Size = UDim2.new(1, 0, 0, 62)
speedBar.Position = UDim2.new(0, 0, 0, HEADER_H + 1)
speedBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
speedBar.BorderSizePixel = 0
speedBar.ZIndex = 3

local speedLL = Instance.new("UIListLayout", speedBar)
speedLL.FillDirection = Enum.FillDirection.Horizontal
speedLL.SortOrder = Enum.SortOrder.LayoutOrder
speedLL.Padding = UDim.new(0, 0)

local function makeSpeedCol(label, stateKey, order)
    local col = Instance.new("Frame", speedBar)
    col.Size = UDim2.new(1/3, 0, 1, 0)
    col.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    col.BorderSizePixel = 0
    col.ZIndex = 3
    col.LayoutOrder = order

    if order < 3 then
        local div = Instance.new("Frame", col)
        div.Size = UDim2.new(0, 1, 0.6, 0)
        div.Position = UDim2.new(1, 0, 0.2, 0)
        div.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        div.BorderSizePixel = 0
        div.ZIndex = 4
    end

    local lbl = Instance.new("TextLabel", col)
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.Position = UDim2.new(0, 0, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.textSub
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 10
    lbl.ZIndex = 4

    local valWrap = Instance.new("Frame", col)
    valWrap.Size = UDim2.new(0.82, 0, 0, 30)
    valWrap.Position = UDim2.new(0.09, 0, 0, 24)
    valWrap.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    valWrap.BorderSizePixel = 0
    valWrap.ZIndex = 4
    mkCorner(valWrap, 7)
    mkStroke(valWrap, Color3.fromRGB(45, 45, 45), 1)

    local valBox = Instance.new("TextBox", valWrap)
    valBox.Size = UDim2.new(1, 0, 1, 0)
    valBox.Position = UDim2.new(0, 0, 0, 0)
    valBox.BackgroundTransparency = 1
    valBox.Text = tostring(State[stateKey])
    valBox.TextColor3 = C.text
    valBox.Font = Enum.Font.GothamBlack
    valBox.TextSize = 18
    valBox.ClearTextOnFocus = false
    valBox.ZIndex = 5
    valBox.FocusLost:Connect(function()
        local n = tonumber(valBox.Text)
        if n and n > 0 and n <= 500 then
            State[stateKey] = n
            valBox.Text = tostring(n)
        else
            valBox.Text = tostring(State[stateKey])
        end
        task.spawn(saveConfig)
    end)
    speedBoxRefs[stateKey] = valBox
    return valBox
end

makeSpeedCol("Normal", "normalSpeed", 1)
makeSpeedCol("Carry", "carrySpeed", 2)
makeSpeedCol("Lagger", "laggerSpeed", 3)

local speedBarDiv = Instance.new("Frame", mainOuter)
speedBarDiv.Size = UDim2.new(1, 0, 0, 1)
speedBarDiv.Position = UDim2.new(0, 0, 0, HEADER_H + 63)
speedBarDiv.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
speedBarDiv.BorderSizePixel = 0
speedBarDiv.ZIndex = 3

-- ============================================================
-- SCROLL AREA
-- ============================================================
local SCROLL_Y = HEADER_H + 64
local scrollFrame = Instance.new("ScrollingFrame", mainOuter)
scrollFrame.Size = UDim2.new(1, 0, 1, -SCROLL_Y)
scrollFrame.Position = UDim2.new(0, 0, 0, SCROLL_Y)
scrollFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
scrollFrame.BackgroundTransparency = 0
scrollFrame.BorderSizePixel = 0
scrollFrame.ClipsDescendants = true
scrollFrame.ScrollBarThickness = 2
scrollFrame.ScrollBarImageColor3 = C.border
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollFrame.ZIndex = 2
mkCorner(scrollFrame, 14)

local scrollLL = Instance.new("UIListLayout", scrollFrame)
scrollLL.SortOrder = Enum.SortOrder.LayoutOrder
scrollLL.Padding = UDim.new(0, 2)

local scrollPad = Instance.new("UIPadding", scrollFrame)
scrollPad.PaddingLeft = UDim.new(0, 10)
scrollPad.PaddingRight = UDim.new(0, 10)
scrollPad.PaddingTop = UDim.new(0, 8)
scrollPad.PaddingBottom = UDim.new(0, 12)

local loCount = 0
local function LO() loCount = loCount + 1; return loCount end

-- ============================================================
-- SECTION HEADER
-- ============================================================
local function makeSectionHeader(label)
    local gap = Instance.new("Frame", scrollFrame)
    gap.Size = UDim2.new(1, 0, 0, 4)
    gap.BackgroundTransparency = 1
    gap.BorderSizePixel = 0
    gap.LayoutOrder = LO()

    local row = Instance.new("Frame", scrollFrame)
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.LayoutOrder = LO()
    row.ZIndex = 3

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label:upper()
    lbl.TextColor3 = Color3.fromRGB(160, 160, 160)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4
end

local function makeDivider()
    local f = Instance.new("Frame", scrollFrame)
    f.Size = UDim2.new(1, 0, 0, 1)
    f.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    f.BorderSizePixel = 0
    f.LayoutOrder = LO()
end


-- ============================================================
-- TOGGLE ROW WITH KEYBIND SUPPORT
-- ============================================================
local function makeToggleRow(label, defaultOn, onToggle, keyRef)
    local row = Instance.new("Frame", scrollFrame)
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = C.bg
    row.BorderSizePixel = 0
    row.LayoutOrder = LO()
    row.ZIndex = 3

    local div = Instance.new("Frame", row)
    div.Size = UDim2.new(1, -28, 0, 1)
    div.Position = UDim2.new(0, 14, 1, -1)
    div.BackgroundColor3 = C.borderDim
    div.BorderSizePixel = 0
    div.ZIndex = 4

    local lblX = 14
    
    if keyRef then
        local chip = Instance.new("TextButton", row)
        chip.Size = UDim2.new(0, 32, 0, 24)
        chip.Position = UDim2.new(0, 14, 0.5, -12)
        chip.BackgroundColor3 = C.chipBg
        chip.BorderSizePixel = 0
        chip.Text = getKeyName(Keys[keyRef] or Enum.KeyCode.Unknown)
        chip.TextColor3 = C.chipText
        chip.Font = Enum.Font.GothamBold
        chip.TextSize = 9
        chip.ZIndex = 5
        mkCorner(chip, 6)
        mkStroke(chip, C.borderDim, 1)
        keybindBtnRefs[keyRef] = chip
        
        local listening = false
        local lkb, lgp = nil, nil
        
        local function stopListening(key)
            listening = false
            if lkb then lkb:Disconnect(); lkb = nil end
            if lgp then lgp:Disconnect(); lgp = nil end
            chip.TextColor3 = C.chipText
            if key then
                Keys[keyRef] = key
                chip.Text = getKeyName(key)
                task.spawn(saveConfig)
            else
                chip.Text = getKeyName(Keys[keyRef] or Enum.KeyCode.Unknown)
            end
        end
        
        chip.MouseButton1Click:Connect(function()
            if listening then stopListening(nil); return end
            listening = true
            chip.Text = "..."
            chip.TextColor3 = C.text
            
            lkb = UIS.InputBegan:Connect(function(inp)
                if not listening then return end
                if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
                if inp.KeyCode == Enum.KeyCode.Escape then stopListening(nil); return end
                stopListening(inp.KeyCode)
            end)
            
            lgp = UIS.InputBegan:Connect(function(inp)
                if not listening then return end
                local isGp = inp.UserInputType == Enum.UserInputType.Gamepad1 or 
                            inp.UserInputType == Enum.UserInputType.Gamepad2
                if not isGp then return end
                if inp.KeyCode == Enum.KeyCode.Unknown then return end
                stopListening(inp.KeyCode)
            end)
        end)
        
        lblX = 54
    end

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -(lblX + 66), 1, 0)
    lbl.Position = UDim2.new(0, lblX, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4

    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0, 44, 0, 24)
    pill.Position = UDim2.new(1, -58, 0.5, -12)
    pill.BackgroundColor3 = defaultOn and C.pillOn or C.pillOff
    pill.BorderSizePixel = 0
    pill.ZIndex = 5
    mkCorner(pill, 12)
    mkStroke(pill, C.border, 1)

    local dot = Instance.new("Frame", pill)
    dot.Size = UDim2.new(0, 16, 0, 16)
    dot.Position = defaultOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    dot.BackgroundColor3 = defaultOn and C.dotOn or C.dotOff
    dot.BorderSizePixel = 0
    dot.ZIndex = 6
    mkCorner(dot, 8)

    local isOn = defaultOn or false
    local function setV(on)
        isOn = on
        TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {BackgroundColor3 = on and C.pillOn or C.pillOff}):Play()
        TweenService:Create(dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
            Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
            BackgroundColor3 = on and C.dotOn or C.dotOff
        }):Play()
    end
    local function toggle() isOn = not isOn; setV(isOn); if onToggle then pcall(onToggle, isOn) end end

    local clk = Instance.new("TextButton", row)
    clk.Size = UDim2.new(1, -66, 1, 0)
    clk.Position = UDim2.new(0, lblX, 0, 0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    clk.ZIndex = 5
    clk.BorderSizePixel = 0
    clk.MouseButton1Click:Connect(toggle)

    local pClk = Instance.new("TextButton", pill)
    pClk.Size = UDim2.new(1, 0, 1, 0)
    pClk.BackgroundTransparency = 1
    pClk.Text = ""
    pClk.ZIndex = 7
    pClk.BorderSizePixel = 0
    pClk.MouseButton1Click:Connect(toggle)

    return setV
end

-- ============================================================
-- INPUT ROW
-- ============================================================
local function makeInputRow(label, default, onChange)
    local row = Instance.new("Frame", scrollFrame)
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = C.bg
    row.BorderSizePixel = 0
    row.LayoutOrder = LO()
    row.ZIndex = 3

    local div = Instance.new("Frame", row)
    div.Size = UDim2.new(1, -28, 0, 1)
    div.Position = UDim2.new(0, 14, 1, -1)
    div.BackgroundColor3 = C.borderDim
    div.BorderSizePixel = 0
    div.ZIndex = 4

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(0.6, 0, 1, 0)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4

    local boxWrap = Instance.new("Frame", row)
    boxWrap.Size = UDim2.new(0, 70, 0, 30)
    boxWrap.Position = UDim2.new(1, -84, 0.5, -15)
    boxWrap.BackgroundColor3 = C.card
    boxWrap.BorderSizePixel = 0
    mkCorner(boxWrap, 6)
    local bs = mkStroke(boxWrap, C.border, 1)

    local box = Instance.new("TextBox", boxWrap)
    box.Size = UDim2.new(1, -8, 1, 0)
    box.Position = UDim2.new(0, 4, 0, 0)
    box.BackgroundTransparency = 1
    box.Text = tostring(default)
    box.TextColor3 = C.text
    box.Font = Enum.Font.GothamBold
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.ZIndex = 5
    box.TextXAlignment = Enum.TextXAlignment.Center
    box.Focused:Connect(function()
        TweenService:Create(bs,TweenInfo.new(0.15),{Color=Color3.fromRGB(120,120,120)}):Play()
    end)
    box.FocusLost:Connect(function()
        TweenService:Create(bs,TweenInfo.new(0.15),{Color=C.border}):Play()
        if onChange then
            local n=tonumber(box.Text)
            if n then onChange(n) else box.Text=tostring(default) end
        end
    end)
    
    return box, row
end

-- ============================================================
-- BUTTON ROW
-- ============================================================
local function makeButtonRow(label, btnText, onClick)
    local row = Instance.new("Frame", scrollFrame)
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = C.bg
    row.BorderSizePixel = 0
    row.LayoutOrder = LO()
    row.ZIndex = 3

    local div = Instance.new("Frame", row)
    div.Size = UDim2.new(1, -28, 0, 1)
    div.Position = UDim2.new(0, 14, 1, -1)
    div.BackgroundColor3 = C.borderDim
    div.BorderSizePixel = 0
    div.ZIndex = 4

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(0.5, 0, 1, 0)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4

    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(0, 80, 0, 28)
    btn.Position = UDim2.new(1, -94, 0.5, -14)
    btn.BackgroundColor3 = C.card
    btn.BorderSizePixel = 0
    btn.Text = btnText
    btn.TextColor3 = C.text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.ZIndex = 5
    mkCorner(btn, 7)
    mkStroke(btn, C.border, 1)
    btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3=C.cardHov}):Play() end)
    btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3=C.card}):Play() end)
    btn.MouseButton1Click:Connect(onClick)
    return btn
end


-- ============================================================
-- FUNCTIONS (CORE LOGIC) - FIXED BAT AIMBOT & INFINITE JUMP
-- ============================================================

-- TP DOWN
local function doTpDown()
    pcall(function()
        local c=LP.Character; if not c then return end
        local root=c:FindFirstChild("HumanoidRootPart"); if not root then return end
        local rp=RaycastParams.new(); rp.FilterDescendantsInstances={c}; rp.FilterType=Enum.RaycastFilterType.Exclude
        local res=workspace:Raycast(root.Position,Vector3.new(0,-1000,0),rp)
        if res then
            root.CFrame=CFrame.new(res.Position+Vector3.new(0,root.Size.Y/2+0.5,0))
            root.AssemblyLinearVelocity=Vector3.zero
        end
    end)
end

-- DROP BRAINROT
local function runDropBrainrot()
    if State.dropEnabled then return end
    State.dropEnabled=true
    task.spawn(function()
        local colConn=RunService.Stepped:Connect(function()
            if not State.dropEnabled then return end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character then
                    for _,part in ipairs(p.Character:GetChildren()) do
                        if part:IsA("BasePart") then part.CanCollide=false end
                    end
                end
            end
        end)
        task.spawn(function()
            while State.dropEnabled do
                RunService.Heartbeat:Wait()
                local c=LP.Character; local root=c and c:FindFirstChild("HumanoidRootPart")
                if not root then continue end
                local vel=root.Velocity
                root.Velocity=vel*10000+Vector3.new(0,10000,0)
                RunService.RenderStepped:Wait()
                if root and root.Parent then root.Velocity=vel end
                RunService.Stepped:Wait()
                if root and root.Parent then root.Velocity=vel+Vector3.new(0,0.1,0) end
            end
        end)
        task.wait(DROP_AUTO_OFF_DELAY)
        State.dropEnabled=false
        colConn:Disconnect()
    end)
end

-- ============================================================
-- FIXED BAT AIMBOT - PROPERLY FINDS BAT & CORRECT VELOCITY
-- ============================================================
local VYSE_AIMBOT_SPEED = 56.5
local VYSE_HIT_DIST = 5
local SWING_COOLDOWN = 0.08

-- Get Bat Tool (FIXED)
local function getBat()
    local char = LP.Character
    if not char then return nil end
    
    -- Check equipped
    local tool = char:FindFirstChild("Bat")
    if tool and tool:IsA("Tool") then return tool end
    
    -- Check backpack
    local backpack = LP:FindFirstChild("Backpack")
    if backpack then
        tool = backpack:FindFirstChild("Bat")
        if tool and tool:IsA("Tool") then
            -- Equip it
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function() hum:EquipTool(tool) end)
            end
            return tool
        end
    end
    return nil
end

-- Swing Bat (FIXED)
local function tryHitBat()
    if State.hittingCooldown then return end
    State.hittingCooldown = true
    
    pcall(function()
        local bat = getBat()
        if bat then
            pcall(function() bat:Activate() end)
            local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
            if remote then
                pcall(function() remote:FireServer() end)
            end
        end
    end)
    
    task.delay(SWING_COOLDOWN, function()
        State.hittingCooldown = false
    end)
end

-- Get Closest Player (FIXED - with health check)
local function getClosestPlayer()
    local char = LP.Character
    if not char then return nil, math.huge end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil, math.huge end
    
    local closest, dist = nil, math.huge
    
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local tr = p.Character:FindFirstChild("HumanoidRootPart")
            local ph = p.Character:FindFirstChildOfClass("Humanoid")
            if tr and ph and ph.Health > 0 then
                local d = (hrp.Position - tr.Position).Magnitude
                if d < dist then
                    dist = d
                    closest = p
                end
            end
        end
    end
    return closest, dist
end

-- Bat Aimbot (AlignOrientation body rotation + velocity movement)
local _aimbotAttach = nil
local _aimbotAlignOri = nil

local function startBatAimbot()
    if Conns.aimbot then return end

    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.AutoRotate = false end

    _aimbotAttach = Instance.new("Attachment", hrp)

    _aimbotAlignOri = Instance.new("AlignOrientation")
    _aimbotAlignOri.Attachment0 = _aimbotAttach
    _aimbotAlignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
    _aimbotAlignOri.RigidityEnabled = true
    _aimbotAlignOri.MaxTorque = math.huge
    _aimbotAlignOri.Responsiveness = 200
    _aimbotAlignOri.Parent = hrp

    Conns.aimbot = RunService.Heartbeat:Connect(function()
        if not State.batAimbotToggled then return end
        if State.countdownActive then return end

        local c = LP.Character
        if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local target, dist = getClosestPlayer()
        if target and target.Character then
            local tr = target.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                -- Rotate body toward target using AlignOrientation
                local lookPos = Vector3.new(tr.Position.X, root.Position.Y, tr.Position.Z)
                if _aimbotAlignOri and _aimbotAlignOri.Parent then
                    _aimbotAlignOri.CFrame = CFrame.lookAt(root.Position, lookPos)
                end

                -- Move toward target with velocity
                local direction = (tr.Position - root.Position).Unit
                root.Velocity = direction * State.aimbotSpeed

                if dist <= VYSE_HIT_DIST and State.autoSwingEnabled then
                    tryHitBat()
                end
            end
        else
            root.Velocity = Vector3.zero
        end
    end)
end

-- Stop Bat Aimbot
local function stopBatAimbot()
    if Conns.aimbot then
        Conns.aimbot:Disconnect()
        Conns.aimbot = nil
    end

    if _aimbotAlignOri then _aimbotAlignOri:Destroy(); _aimbotAlignOri = nil end
    if _aimbotAttach then _aimbotAttach:Destroy(); _aimbotAttach = nil end

    local char = LP.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.AutoRotate = true end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Velocity = Vector3.zero end
    end
    State.hittingCooldown = false
end

-- ============================================================
-- FIXED INFINITE JUMP - DIRECT VELOCITY METHOD (WORKING)
-- ============================================================

-- Main Infinite Jump (FIXED)
UIS.JumpRequest:Connect(function()
    if not State.infJumpEnabled then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        root.Velocity = Vector3.new(root.Velocity.X, 55, root.Velocity.Z)
    end
end)

-- Anti-Fall Velocity Cap (FIXED)
RunService.Heartbeat:Connect(function()
    if not State.infJumpEnabled then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if root and root.Velocity.Y < -120 then
        root.Velocity = Vector3.new(root.Velocity.X, -120, root.Velocity.Z)
    end
end)


-- ============================================================
-- DUEL LAGGER ENGINE
-- ============================================================
local function duelBomb(amt)
    local main, spam = {}, {{}}
    local z = spam[1]
    for i = 1, amt do
        local t = {}
        table.insert(z, t)
        z = t
    end
    local max = math.min(499999/(amt+2), 1500)
    for i = 1, max do
        table.insert(main, spam)
    end
    pcall(function()
        game:GetService("RobloxReplicatedStorage").SetPlayerBlockList:FireServer(main)
    end)
end

local duelLaggerStatusLabel = nil
local duelLaggerSwitchBall = nil

local function toggleDuelLagger()
    State.duelLaggerActive = not State.duelLaggerActive

    if duelLaggerStatusLabel then
        duelLaggerStatusLabel.Text = State.duelLaggerActive and "STATUS: ACTIVE" or "STATUS: INACTIVE"
        duelLaggerStatusLabel.TextColor3 = State.duelLaggerActive
            and Color3.fromRGB(220, 220, 220)
            or Color3.fromRGB(90, 90, 90)
    end

    if duelLaggerSwitchBall then
        TweenService:Create(duelLaggerSwitchBall, TweenInfo.new(0.2), {
            Position = State.duelLaggerActive
                and UDim2.new(1, -16, 0.5, -8)
                or UDim2.new(0, 2, 0.5, -8),
            BackgroundColor3 = State.duelLaggerActive
                and Color3.fromRGB(220, 220, 220)
                or Color3.fromRGB(60, 60, 60),
        }):Play()
    end

    if State.duelLaggerActive then
        State.duelLaggerThread = task.spawn(function()
            while State.duelLaggerActive do
                pcall(function()
                    game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
                end)
                duelBomb(270)
                task.wait(duelLaggerWaitTime)
            end
        end)
    else
        if State.duelLaggerThread then
            task.cancel(State.duelLaggerThread)
            State.duelLaggerThread = nil
        end
    end
end

-- ============================================================
-- MEDUSA COUNTER
-- ============================================================
local function findMedusa()
    local c=LP.Character; if not c then return nil end
    for _,t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") then
            local n=t.Name:lower()
            if n:find("medusa") or n:find("head") or n:find("stone") then return t end
        end
    end
    local bp=LP:FindFirstChild("Backpack")
    if bp then
        for _,t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") then
                local n=t.Name:lower()
                if n:find("medusa") or n:find("head") or n:find("stone") then return t end
            end
        end
    end
    return nil
end

local function useMedusaCounter()
    if State.medusaDebounce then return end
    if tick()-State.medusaLastUsed<MEDUSA_COOLDOWN then return end
    local c=LP.Character; if not c then return end
    State.medusaDebounce=true
    local med=findMedusa()
    if not med then State.medusaDebounce=false; return end
    if med.Parent~=c then
        local hum2=c:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2:EquipTool(med) end
    end
    pcall(function() med:Activate() end)
    State.medusaLastUsed=tick()
    State.medusaDebounce=false
end

local function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if part.Anchored and part.Transparency==1 then useMedusaCounter() end
    end)
end

local function setupMedusaCounter(char)
    for _,c2 in pairs(Conns.anchor) do pcall(function() c2:Disconnect() end) end
    Conns.anchor={}
    if not char then return end
    for _,part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
    end
    table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
    end))
end

local function stopMedusaCounter()
    for _,c2 in pairs(Conns.anchor) do pcall(function() c2:Disconnect() end) end
    Conns.anchor={}
end

-- ============================================================
-- ANTI RAGDOLL
-- ============================================================
local function startAntiRagdoll()
    if Conns.antiRag then Conns.antiRag:Disconnect() end
    Conns.antiRag=RunService.Heartbeat:Connect(function()
        if not State.antiRagdollEnabled then return end
        local c=LP.Character; if not c then return end
        local hum2=c:FindFirstChildOfClass("Humanoid")
        local root=c:FindFirstChild("HumanoidRootPart")
        if not hum2 or not root then return end
        if hum2.Health<=0 then return end
        local st=hum2:GetState()
        if st==Enum.HumanoidStateType.Dead then return end
        if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
            pcall(function() hum2:ChangeState(Enum.HumanoidStateType.GettingUp) end)
            pcall(function() workspace.CurrentCamera.CameraSubject=hum2 end)
            pcall(function()
                local PM=LP.PlayerScripts:FindFirstChild("PlayerModule")
                if PM then
                    local CM=require(PM:FindFirstChild("ControlModule"))
                    if CM then CM:Enable() end
                end
            end)
            root.Velocity=Vector3.new(0,0,0)
            root.RotVelocity=Vector3.new(0,0,0)
        end
        for _,obj in ipairs(c:GetDescendants()) do
            pcall(function()
                if obj:IsA("Motor6D") and obj.Enabled==false then obj.Enabled=true end
            end)
        end
    end)
end

local function stopAntiRagdoll()
    if Conns.antiRag then Conns.antiRag:Disconnect(); Conns.antiRag=nil end
end

-- ============================================================
-- AUTO LEFT / RIGHT
-- ============================================================
local function faceSouth()
    pcall(function()
        local c=LP.Character; if not c then return end
        local root=c:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame=CFrame.new(root.Position)*CFrame.Angles(0,0,0) end
    end)
end

local function faceNorth()
    pcall(function()
        local c=LP.Character; if not c then return end
        local root=c:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame=CFrame.new(root.Position)*CFrame.Angles(0,math.rad(180),0) end
    end)
end

local function startAutoLeft()
    if Conns.autoLeft then Conns.autoLeft:Disconnect() end
    State.autoLeftPhase=1
    Conns.autoLeft=RunService.Heartbeat:Connect(function()
        if not State.autoLeftEnabled then return end
        if State.countdownActive then return end  -- ANTI-DETECT: Stop during countdown
        local c=LP.Character; if not c then return end
        local root=c:FindFirstChild("HumanoidRootPart")
        local hum2=c:FindFirstChildOfClass("Humanoid")
        if not root or not hum2 then return end
        local spd=State.normalSpeed
        if State.autoLeftPhase==1 then
            local tgt=Vector3.new(POS.L1.X,root.Position.Y,POS.L1.Z)
            if (tgt-root.Position).Magnitude<1 then
                State.autoLeftPhase=2
                local d=(POS.L2-root.Position)
                local mv=Vector3.new(d.X,0,d.Z).Unit
                hum2:Move(mv,false)
                root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
                return
            end
            local d=(POS.L1-root.Position)
            local mv=Vector3.new(d.X,0,d.Z).Unit
            hum2:Move(mv,false)
            root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
        elseif State.autoLeftPhase==2 then
            local tgt=Vector3.new(POS.L2.X,root.Position.Y,POS.L2.Z)
            if (tgt-root.Position).Magnitude<1 then
                hum2:Move(Vector3.zero,false)
                root.AssemblyLinearVelocity=Vector3.zero
                State.autoLeftEnabled=false
                if Conns.autoLeft then Conns.autoLeft:Disconnect(); Conns.autoLeft=nil end
                State.autoLeftPhase=1
                faceSouth()
                return
            end
            local d=(POS.L2-root.Position)
            local mv=Vector3.new(d.X,0,d.Z).Unit
            hum2:Move(mv,false)
            root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
        end
    end)
end

local function stopAutoLeft()
    if Conns.autoLeft then Conns.autoLeft:Disconnect(); Conns.autoLeft=nil end
    State.autoLeftPhase=1
    local c=LP.Character
    if c then
        local hum2=c:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2:Move(Vector3.zero,false) end
    end
end

local function startAutoRight()
    if Conns.autoRight then Conns.autoRight:Disconnect() end
    State.autoRightPhase=1
    Conns.autoRight=RunService.Heartbeat:Connect(function()
        if not State.autoRightEnabled then return end
        if State.countdownActive then return end  -- ANTI-DETECT: Stop during countdown
        local c=LP.Character; if not c then return end
        local root=c:FindFirstChild("HumanoidRootPart")
        local hum2=c:FindFirstChildOfClass("Humanoid")
        if not root or not hum2 then return end
        local spd=State.normalSpeed
        if State.autoRightPhase==1 then
            local tgt=Vector3.new(POS.R1.X,root.Position.Y,POS.R1.Z)
            if (tgt-root.Position).Magnitude<1 then
                State.autoRightPhase=2
                local d=(POS.R2-root.Position)
                local mv=Vector3.new(d.X,0,d.Z).Unit
                hum2:Move(mv,false)
                root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
                return
            end
            local d=(POS.R1-root.Position)
            local mv=Vector3.new(d.X,0,d.Z).Unit
            hum2:Move(mv,false)
            root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
        elseif State.autoRightPhase==2 then
            local tgt=Vector3.new(POS.R2.X,root.Position.Y,POS.R2.Z)
            if (tgt-root.Position).Magnitude<1 then
                hum2:Move(Vector3.zero,false)
                root.AssemblyLinearVelocity=Vector3.zero
                State.autoRightEnabled=false
                if Conns.autoRight then Conns.autoRight:Disconnect(); Conns.autoRight=nil end
                State.autoRightPhase=1
                faceNorth()
                return
            end
            local d=(POS.R2-root.Position)
            local mv=Vector3.new(d.X,0,d.Z).Unit
            hum2:Move(mv,false)
            root.AssemblyLinearVelocity=Vector3.new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)
        end
    end)
end

local function stopAutoRight()
    if Conns.autoRight then Conns.autoRight:Disconnect(); Conns.autoRight=nil end
    State.autoRightPhase=1
    local c=LP.Character
    if c then
        local hum2=c:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2:Move(Vector3.zero,false) end
    end
end


-- ============================================================
-- BAT COUNTER
-- ============================================================
local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}

local function findBatForCounter()
    local c=LP.Character; if not c then return nil end
    local bp=LP:FindFirstChildOfClass("Backpack")
    for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name))
        if t then return t end
    end
    for _,ch in ipairs(c:GetChildren()) do
        if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
    end
    if bp then
        for _,ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
    end
    return nil
end

local function swingBatForCounter(bat,char)
    local hum2=char:FindFirstChildOfClass("Humanoid")
    if bat.Parent~=char then
        if hum2 then pcall(function() hum2:EquipTool(bat) end) end
        task.wait(0.05)
    end
    local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then
        pcall(function() remote:FireServer() end)
        task.wait(0.15)
        pcall(function() remote:FireServer() end)
    else
        pcall(function() bat:Activate() end)
        task.wait(0.15)
        pcall(function() bat:Activate() end)
    end
end

local function startBatCounter()
    if Conns.batCounter then return end
    Conns.batCounter=RunService.Heartbeat:Connect(function()
        if not State.batCounterEnabled then return end
        if State.batCounterDebounce then return end
        local char=LP.Character; if not char then return end
        local hum2=char:FindFirstChildOfClass("Humanoid"); if not hum2 then return end
        local st=hum2:GetState()
        local isRagdolled=st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown
        if isRagdolled then
            State.batCounterDebounce=true
            task.spawn(function()
                local bat=findBatForCounter()
                if bat then swingBatForCounter(bat,char) end
                task.wait(0.5)
                State.batCounterDebounce=false
            end)
        end
    end)
end

local function stopBatCounter()
    if Conns.batCounter then Conns.batCounter:Disconnect(); Conns.batCounter=nil end
    State.batCounterDebounce=false
end

-- ============================================================
-- UNWALK (NO ANIMATIONS)
-- ============================================================
local _unwalkAnimations={}

local function _disableAnimations()
    local char=LP.Character; if not char then return end
    local hum2=char:FindFirstChildOfClass("Humanoid"); if not hum2 then return end
    for _,track in pairs(_unwalkAnimations) do pcall(function() track:Stop() end) end
    _unwalkAnimations={}
    local animator=hum2:FindFirstChildOfClass("Animator")
    if animator then
        for _,track in pairs(animator:GetPlayingAnimationTracks()) do
            track:Stop()
            table.insert(_unwalkAnimations,track)
        end
    end
end

local function startUnwalk()
    _disableAnimations()
    if Conns.unwalk then Conns.unwalk:Disconnect() end
    Conns.unwalk=RunService.Heartbeat:Connect(function()
        if not State.unwalkEnabled then return end
        _disableAnimations()
    end)
end

local function stopUnwalk()
    if Conns.unwalk then Conns.unwalk:Disconnect(); Conns.unwalk=nil end
    _unwalkAnimations={}
    local c=LP.Character
    if c then
        local anim=c:FindFirstChild("Animate")
        if anim and anim:IsA("LocalScript") and anim.Disabled then anim.Disabled=false end
    end
end

-- ============================================================
-- FPS BOOST
-- ============================================================
local function applyFPSBoost()
    pcall(function() setfpscap(999999999) end)
    local function pO(v) pcall(function()
        if v:IsA("Model") then v.LevelOfDetail=Enum.ModelLevelOfDetail.Disabled; v.ModelStreamingMode=Enum.ModelStreamingMode.Nonatomic
        elseif v:IsA("MeshPart") then v.CastShadow=false; v.DoubleSided=false; v.RenderFidelity=Enum.RenderFidelity.Performance
        elseif v:IsA("BasePart") then v.CastShadow=false; v.Material=Enum.Material.Plastic; v.Reflectance=0
        elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1
        elseif v:IsA("SpecialMesh") then v.TextureId=""
        elseif v:IsA("Fire") or v:IsA("SpotLight") or v:IsA("Smoke") or v:IsA("Sparkles") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then v.Enabled=false
        elseif v:IsA("SurfaceAppearance") or v:IsA("MaterialVariant") then v:Destroy()
        elseif v:IsA("Attachment") then v.Visible=false end
    end) end
    for _,v in pairs(workspace:GetDescendants()) do pO(v) end
    pcall(function()
        for _,v in pairs(Lighting:GetDescendants()) do pcall(function() if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("Clouds") or v:IsA("PostEffect") or v:IsA("ColorCorrectionEffect") then v:Destroy() end end) end
        pcall(function() sethiddenproperty(Lighting,"Technology",Enum.Technology.Legacy) end)
        Lighting.GlobalShadows=false; Lighting.FogEnd=9e9; Lighting.Brightness=0
        local ter=workspace:FindFirstChildOfClass("Terrain")
        if ter then pcall(function() sethiddenproperty(ter,"Decoration",false) end); ter.WaterReflectance=0; ter.WaterTransparency=0.7; ter.WaterWaveSize=0; ter.WaterWaveSpeed=0 end
    end)
    workspace.DescendantAdded:Connect(function(v) if State.fpsBoostEnabled then task.spawn(pO,v) end end)
end


-- ============================================================
-- AUTO STEAL SYSTEM
-- ============================================================
local function isMyPlotByName(pn)
    local ct=tick()
    if Steal.plotCache[pn] and (ct-(Steal.plotCacheTime[pn] or 0))<PLOT_CACHE_DURATION then
        return Steal.plotCache[pn]
    end
    local plots=workspace:FindFirstChild("Plots")
    if not plots then Steal.plotCache[pn]=false; Steal.plotCacheTime[pn]=ct; return false end
    local plot=plots:FindFirstChild(pn)
    if not plot then Steal.plotCache[pn]=false; Steal.plotCacheTime[pn]=ct; return false end
    local sign=plot:FindFirstChild("PlotSign")
    if sign then
        local yb=sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then
            local r=yb.Enabled==true
            Steal.plotCache[pn]=r
            Steal.plotCacheTime[pn]=ct
            return r
        end
    end
    Steal.plotCache[pn]=false
    Steal.plotCacheTime[pn]=ct
    return false
end

local function findNearestPrompt()
    local c=LP.Character; if not c then return nil end
    local root=c:FindFirstChild("HumanoidRootPart"); if not root then return nil end
    local ct=tick()
    if ct-Steal.promptCacheTime<PROMPT_CACHE_REFRESH and #Steal.cachedPrompts>0 then
        local np,nd=nil,math.huge
        for _,data in ipairs(Steal.cachedPrompts) do
            if data.spawn then
                local dist=(data.spawn.Position-root.Position).Magnitude
                if dist<=Steal.StealRadius and dist<nd then np=data.prompt; nd=dist end
            end
        end
        if np then return np end
    end
    Steal.cachedPrompts={}
    Steal.promptCacheTime=ct
    local plots=workspace:FindFirstChild("Plots")
    if not plots then return nil end
    local np,nd=nil,math.huge
    for _,plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods=plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _,pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base=pod:FindFirstChild("Base")
                local sp=base and base:FindFirstChild("Spawn")
                if sp then
                    local att=sp:FindFirstChild("PromptAttachment")
                    if att then
                        for _,child in ipairs(att:GetChildren()) do
                            if child:IsA("ProximityPrompt") then
                                local dist=(sp.Position-root.Position).Magnitude
                                table.insert(Steal.cachedPrompts,{prompt=child,spawn=sp})
                                if dist<=Steal.StealRadius and dist<nd then np=child; nd=dist end
                                break
                            end
                        end
                    end
                end
            end)
        end
    end
    return np
end

local function executeSteal(prompt)
    local ct=tick()
    if ct-State.lastStealTick<STEAL_COOLDOWN then return end
    if State.isStealing then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt]={hold={},trigger={},ready=true}
        pcall(function()
            if getconnections then
                for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold,c.Function) end
                end
                for _,c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger,c.Function) end
                end
            else
                Steal.Data[prompt].useFallback=true
            end
        end)
    end
    local data=Steal.Data[prompt]
    if not data.ready then return end
    data.ready=false
    State.isStealing=true
    State.stealStartTime=ct
    State.lastStealTick=ct
    task.spawn(function()
        local ok=false
        pcall(function()
            if not data.useFallback then
                for _,fn in ipairs(data.hold) do task.spawn(fn) end
                task.wait(Steal.StealDuration)
                for _,fn in ipairs(data.trigger) do task.spawn(fn) end
                ok=true
            end
        end)
        if not ok and fireproximityprompt then
            pcall(function() fireproximityprompt(prompt); ok=true end)
        end
        if not ok then
            pcall(function()
                prompt:InputHoldBegin()
                task.wait(Steal.StealDuration)
                prompt:InputHoldEnd()
            end)
        end
        task.wait(Steal.StealDuration*0.3)
        task.wait(0.05)
        data.ready=true
        State.isStealing=false
    end)
end

local function startAutoSteal()
    if Conns.autoSteal then return end
    Conns.autoSteal=RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or State.isStealing then return end
        local p=findNearestPrompt()
        if p then executeSteal(p) end
    end)
end

local function stopAutoSteal()
    if Conns.autoSteal then Conns.autoSteal:Disconnect(); Conns.autoSteal=nil end
    State.isStealing=false
    State.lastStealTick=0
    Steal.plotCache={}
    Steal.plotCacheTime={}
    Steal.cachedPrompts={}
end

-- ============================================================
-- ANIMATION PACK FUNCTIONS
-- ============================================================
local function _waitForAnimate(char)
    for _ = 1, 40 do
        local a = char:FindFirstChild("Animate")
        if a and a:FindFirstChild("idle") and a:FindFirstChild("run") and a:FindFirstChild("walk") then
            return a
        end
        task.wait(0.1)
    end
    return nil
end

local function _setAnim(animObj, id)
    if animObj and id then
        animObj.AnimationId = "rbxassetid://" .. tostring(id)
    end
end

local function _stopAllTracks(hum)
    if not hum then return end
    for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
        pcall(function() t:Stop(0) end)
    end
end

local function _ensureAnim(folder, name)
    if not folder then return nil end
    local a = folder:FindFirstChild(name)
    if not a then
        a = Instance.new("Animation")
        a.Name = name
        a.Parent = folder
    end
    return a
end

local function _pickField(pack, ...)
    for i = 1, select("#", ...) do
        local k = select(i, ...)
        local v = pack[k]
        if v ~= nil then return v end
    end
    return nil
end

local function applyAnimPack(packName)
    if _animApplying then return false end
    _animApplying = true
    local pack = PACKS[packName]
    if not pack then _animApplying = false; return false end
    local char = LP.Character or LP.CharacterAdded:Wait()
    local animate = _waitForAnimate(char)
    if not animate then _animApplying = false; return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    _stopAllTracks(hum)
    local runObj      = _ensureAnim(animate:FindFirstChild("run"),      "RunAnim")
    local walkObj     = _ensureAnim(animate:FindFirstChild("walk"),     "WalkAnim")
    local jumpObj     = _ensureAnim(animate:FindFirstChild("jump"),     "JumpAnim")
    local fallObj     = _ensureAnim(animate:FindFirstChild("fall"),     "FallAnim")
    local climbObj    = _ensureAnim(animate:FindFirstChild("climb"),    "ClimbAnim")
    local swimObj     = _ensureAnim(animate:FindFirstChild("swim"),     "Swim")
    local swimIdleObj = _ensureAnim(animate:FindFirstChild("swimidle"), "SwimIdle")
    local idleFolder  = animate:FindFirstChild("idle")
    _setAnim(walkObj,     _pickField(pack, "WalkAnim", "Walk"))
    _setAnim(runObj,      _pickField(pack, "RunAnim",  "Run"))
    _setAnim(jumpObj,     _pickField(pack, "JumpAnim", "Jump"))
    _setAnim(fallObj,     _pickField(pack, "FallAnim", "Fall"))
    _setAnim(climbObj,    _pickField(pack, "ClimbAnim","Climb"))
    _setAnim(swimObj,     _pickField(pack, "Swim"))
    _setAnim(swimIdleObj, _pickField(pack, "SwimIdle") or _pickField(pack, "Swim"))
    if idleFolder then
        local a1 = _pickField(pack, "Animation1")
        local a2 = _pickField(pack, "Animation2")
        if a1 or a2 then
            local id1 = a1 or a2
            local id2 = a2 or a1
            local s1 = idleFolder:FindFirstChild("Animation1") or _ensureAnim(idleFolder, "Animation1")
            local s2 = idleFolder:FindFirstChild("Animation2") or _ensureAnim(idleFolder, "Animation2")
            _setAnim(s1, id1)
            _setAnim(s2, id2)
        end
    end
    animate.Disabled = true
    task.wait(0.06)
    animate.Disabled = false
    if hum then
        pcall(function()
            hum:ChangeState(Enum.HumanoidStateType.Landed)
            task.wait(0.03)
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end)
    end
    _animCurrentPack = packName
    if _animCurrentPackLbl then
        _animCurrentPackLbl.Text = "Activo: " .. packName
    end
    _animApplying = false
    return true
end

-- ============================================================
-- AUTO TP DOWN
-- ============================================================
task.spawn(function()
    while true do
        task.wait(0.1)
        if State.autoTpDownEnabled then
            local c = LP.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if root and root.Parent then
                if root.Position.Y >= State.autoTpDownThreshold then
                    pcall(function()
                        local rp = RaycastParams.new()
                        rp.FilterDescendantsInstances = {c}
                        rp.FilterType = Enum.RaycastFilterType.Exclude
                        local res = workspace:Raycast(root.Position, Vector3.new(0, -1000, 0), rp)
                        if res then
                            root.CFrame = CFrame.new(res.Position + Vector3.new(0, root.Size.Y / 2 + 0.5, 0))
                            root.AssemblyLinearVelocity = Vector3.zero
                        else
                            root.CFrame = CFrame.new(root.Position.X, -8.80, root.Position.Z)
                            root.AssemblyLinearVelocity = Vector3.zero
                        end
                    end)
                end
            end
        end
    end
end)

-- ============================================================
-- PRESET APPLY FUNCTION
-- ============================================================
local function applyPreset(data)
    if data.normalSpeed then State.normalSpeed=data.normalSpeed; if speedBoxRefs.normalSpeed then speedBoxRefs.normalSpeed.Text=tostring(data.normalSpeed) end end
    if data.carrySpeed  then State.carrySpeed=data.carrySpeed;   if speedBoxRefs.carrySpeed  then speedBoxRefs.carrySpeed.Text=tostring(data.carrySpeed)   end end
    if data.laggerSpeed then State.laggerSpeed=data.laggerSpeed; if speedBoxRefs.laggerSpeed then speedBoxRefs.laggerSpeed.Text=tostring(data.laggerSpeed)  end end
    if data.aimbotSpeed then State.aimbotSpeed=data.aimbotSpeed end
    if data.stealRadius then
        Steal.StealRadius=data.stealRadius; Steal.cachedPrompts={}; Steal.promptCacheTime=0
    end
    if data.stealDuration then Steal.StealDuration=data.stealDuration end
    if data.infJump~=nil       and toggleRefs.infJump       then State.infJumpEnabled=data.infJump; toggleRefs.infJump(data.infJump) end
    if data.antiRagdoll~=nil   and toggleRefs.antiRagdoll   then State.antiRagdollEnabled=data.antiRagdoll;   toggleRefs.antiRagdoll(data.antiRagdoll); if data.antiRagdoll then startAntiRagdoll() else stopAntiRagdoll() end end
    if data.fpsBoost~=nil      and toggleRefs.fpsBoost      then State.fpsBoostEnabled=data.fpsBoost;         toggleRefs.fpsBoost(data.fpsBoost);         if data.fpsBoost then pcall(applyFPSBoost) end end
    if data.medusaCounter~=nil and toggleRefs.medusaCounter then State.medusaCounterEnabled=data.medusaCounter; toggleRefs.medusaCounter(data.medusaCounter); if data.medusaCounter then setupMedusaCounter(LP.Character) else stopMedusaCounter() end end
    if data.batCounter~=nil    and toggleRefs.batCounter    then State.batCounterEnabled=data.batCounter;     toggleRefs.batCounter(data.batCounter);     if data.batCounter then startBatCounter() else stopBatCounter() end end
    if data.autoSteal~=nil     and toggleRefs.autoSteal     then Steal.AutoStealEnabled=data.autoSteal; toggleRefs.autoSteal(data.autoSteal); if data.autoSteal then pcall(startAutoSteal) else stopAutoSteal() end end
end


-- ============================================================
-- BUILD MENU SECTIONS
-- ============================================================

-- === AUTO SECTION ===
makeSectionHeader("AUTO")

toggleRefs.autoSteal = makeToggleRow("Auto Steal", false, function(on)
    Steal.AutoStealEnabled = on
    State.autoStealEnabled = on
    if on then
        if not pcall(startAutoSteal) then
            Steal.AutoStealEnabled=false
            if toggleRefs.autoSteal then toggleRefs.autoSteal(false) end
        end
    else
        stopAutoSteal()
    end
end)

toggleRefs.antiRagdoll = makeToggleRow("Anti Ragdoll", false, function(on)
    State.antiRagdollEnabled = on
    if on then startAntiRagdoll() else stopAntiRagdoll() end
end)

toggleRefs.infJump = makeToggleRow("Infinite Jump", false, function(on)
    State.infJumpEnabled = on
end)

toggleRefs.medusaCounter = makeToggleRow("Medusa Counter", false, function(on)
    State.medusaCounterEnabled = on
    if on then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
end)

toggleRefs.autoTpDown = makeToggleRow("Auto TP Down", false, function(on)
    State.autoTpDownEnabled = on
end)

local autoTpDownBox
autoTpDownBox = makeInputRow("TP Down Y Threshold", State.autoTpDownThreshold, function(n)
    if n >= 1 and n <= 9999 then
        State.autoTpDownThreshold = math.floor(n)
        task.spawn(saveConfig)
    end
end)

makeInputRow("Steal Radius", Steal.StealRadius, function(n)
    if n >= 5 and n <= 300 then
        Steal.StealRadius = math.floor(n)
        Steal.cachedPrompts={}
        Steal.promptCacheTime=0
        task.spawn(saveConfig)
    end
end)

makeInputRow("Steal Duration", Steal.StealDuration, function(n)
    if n >= 0.05 and n <= 2 then 
        Steal.StealDuration = n
        task.spawn(saveConfig)
    end
end)

makeDivider()

-- === COMBAT SECTION ===
makeSectionHeader("COMBAT")

-- FIXED: Auto left/right now auto-disable aimbot when turned on
toggleRefs.autoLeft = makeToggleRow("Auto Left", false, function(on)
    State.autoLeftEnabled = on
    if on and State.batAimbotToggled then
        State.batAimbotToggled = false
        stopBatAimbot()
        if toggleRefs.aimbot then toggleRefs.aimbot(false) end
        if setAB then setAB(false) end
    end
    if on then startAutoLeft() else stopAutoLeft() end
end, "autoLeft")

toggleRefs.autoRight = makeToggleRow("Auto Right", false, function(on)
    State.autoRightEnabled = on
    if on and State.batAimbotToggled then
        State.batAimbotToggled = false
        stopBatAimbot()
        if toggleRefs.aimbot then toggleRefs.aimbot(false) end
        if setAB then setAB(false) end
    end
    if on then startAutoRight() else stopAutoRight() end
end, "autoRight")

-- FIXED: Aimbot now auto-disables auto left/right when turned on
toggleRefs.aimbot = makeToggleRow("Bat Aimbot", false, function(on)
    State.batAimbotToggled = on
    if on then
        if State.autoLeftEnabled then
            State.autoLeftEnabled = false
            stopAutoLeft()
            if toggleRefs.autoLeft then toggleRefs.autoLeft(false) end
            if setAL then setAL(false) end
        end
        if State.autoRightEnabled then
            State.autoRightEnabled = false
            stopAutoRight()
            if toggleRefs.autoRight then toggleRefs.autoRight(false) end
            if setAR then setAR(false) end
        end
        pcall(startBatAimbot)
    else
        stopBatAimbot()
    end
end, "aimbot")

makeInputRow("Aimbot Speed", State.aimbotSpeed, function(n)
    if n >= 1 and n <= 500 then 
        State.aimbotSpeed = n
        task.spawn(saveConfig)
    end
end)

toggleRefs.batCounter = makeToggleRow("Bat Counter", false, function(on)
    State.batCounterEnabled = on
    if on then startBatCounter() else stopBatCounter() end
end)

toggleRefs.autoSwing = makeToggleRow("Auto Swing", false, function(on)
    State.autoSwingEnabled = on
end)

-- ADDED: Drop Brainrot with keybind
makeToggleRow("Drop Brainrot", false, function(on)
    if on and not State.dropEnabled then runDropBrainrot() end
end, "drop")

-- ADDED: TP Down with keybind
makeToggleRow("TP Down", false, function(on)
    if on then doTpDown() end
end, "tpDown")

makeDivider()

-- === SPEED SECTION ===
makeSectionHeader("SPEED")

toggleRefs.carryMode = makeToggleRow("Carry Mode", false, function(on)
    State.speedToggled = on
end, "speed")

toggleRefs.laggerMode = makeToggleRow("Lagger Mode", false, function(on)
    State.laggerEnabled = on
    if on then
        State._laggerOriginalCarry = State.carrySpeed
        State._prevSpeed = State.speedToggled
        State.speedToggled = false
    else
        State.carrySpeed = State._laggerOriginalCarry or 30
        State.speedToggled = State._prevSpeed or false
        if speedBoxRefs.carrySpeed then
            speedBoxRefs.carrySpeed.Text = tostring(State.carrySpeed)
        end
    end
end, "lagger")

makeDivider()


-- === VISUALS SECTION ===
makeSectionHeader("VISUALS")

toggleRefs.unwalk = makeToggleRow("Unwalk", false, function(on)
    State.unwalkEnabled = on
    if on then startUnwalk() else stopUnwalk() end
end, "unwalk")

makeToggleRow("Remove Accessories", false, function(on)
    if on then
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                for _, obj in ipairs(p.Character:GetDescendants()) do
                    if obj:IsA("Accessory") or obj:IsA("Hat") then pcall(function() obj:Destroy() end) end
                end
            end
        end
    end
end)

local nightModeEnabled = false
local defBrightness = Lighting.Brightness
local defClockTime = Lighting.ClockTime
local defOutdoorAmbient = Lighting.OutdoorAmbient
local defExposureComp = Lighting.ExposureCompensation

makeToggleRow("Dark Mode", false, function(on)
    nightModeEnabled = on
    if on then
        local sky = Lighting:FindFirstChild("lnxxxsDarkSky") or Instance.new("Sky")
        sky.Name = "lnxxxsDarkSky"
        sky.SkyboxBk = "rbxassetid://159454299"; sky.SkyboxDn = "rbxassetid://159454296"
        sky.SkyboxFt = "rbxassetid://159454293"; sky.SkyboxLf = "rbxassetid://159454286"
        sky.SkyboxRt = "rbxassetid://159454289"; sky.SkyboxUp = "rbxassetid://159454291"
        sky.Parent = Lighting
        Lighting.Brightness = 0; Lighting.ClockTime = 0
        Lighting.ExposureCompensation = -2
        Lighting.OutdoorAmbient = Color3.fromRGB(0,0,0)
    else
        local s = Lighting:FindFirstChild("opiumDarkSky"); if s then s:Destroy() end
        Lighting.Brightness = defBrightness; Lighting.ClockTime = defClockTime
        Lighting.ExposureCompensation = defExposureComp; Lighting.OutdoorAmbient = defOutdoorAmbient
    end
end)

-- FOV Changer
do
    local cam = workspace.CurrentCamera
    local defaultFOV = cam.FieldOfView
    local currentFOV = defaultFOV

    local fovRow = Instance.new("Frame", scrollFrame)
    fovRow.Size = UDim2.new(1, 0, 0, 68)
    fovRow.BackgroundColor3 = C.bg
    fovRow.BorderSizePixel = 0
    fovRow.LayoutOrder = LO()
    fovRow.ZIndex = 3

    local fovDiv = Instance.new("Frame", fovRow)
    fovDiv.Size = UDim2.new(1, -28, 0, 1)
    fovDiv.Position = UDim2.new(0, 14, 1, -1)
    fovDiv.BackgroundColor3 = C.borderDim
    fovDiv.BorderSizePixel = 0
    fovDiv.ZIndex = 4

    local fovLbl = Instance.new("TextLabel", fovRow)
    fovLbl.Size = UDim2.new(0.5, 0, 0, 22)
    fovLbl.Position = UDim2.new(0, 14, 0, 8)
    fovLbl.BackgroundTransparency = 1
    fovLbl.Text = "FOV Changer"
    fovLbl.TextColor3 = C.text
    fovLbl.Font = Enum.Font.GothamBold
    fovLbl.TextSize = 13
    fovLbl.TextXAlignment = Enum.TextXAlignment.Left
    fovLbl.ZIndex = 4

    local fovValLbl = Instance.new("TextLabel", fovRow)
    fovValLbl.Size = UDim2.new(0, 40, 0, 22)
    fovValLbl.Position = UDim2.new(1, -54, 0, 8)
    fovValLbl.BackgroundTransparency = 1
    fovValLbl.Text = tostring(math.floor(currentFOV))
    fovValLbl.TextColor3 = C.textSub
    fovValLbl.Font = Enum.Font.GothamBold
    fovValLbl.TextSize = 12
    fovValLbl.TextXAlignment = Enum.TextXAlignment.Right
    fovValLbl.ZIndex = 4

    local slTrack = Instance.new("Frame", fovRow)
    slTrack.Size = UDim2.new(1, -28, 0, 6)
    slTrack.Position = UDim2.new(0, 14, 0, 40)
    slTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    slTrack.BorderSizePixel = 0
    mkCorner(slTrack, 3)
    slTrack.ZIndex = 4

    local slFill = Instance.new("Frame", slTrack)
    slFill.Size = UDim2.new((currentFOV - 60) / 140, 0, 1, 0)
    slFill.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
    slFill.BorderSizePixel = 0
    mkCorner(slFill, 3)
    slFill.ZIndex = 5

    local slHandle = Instance.new("Frame", slTrack)
    slHandle.Size = UDim2.new(0, 14, 0, 14)
    slHandle.Position = UDim2.new((currentFOV - 60) / 140, -7, 0.5, -7)
    slHandle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    slHandle.BorderSizePixel = 0
    mkCorner(slHandle, 7)
    slHandle.ZIndex = 6

    local slBtn = Instance.new("TextButton", slTrack)
    slBtn.Size = UDim2.new(1, 0, 0, 30)
    slBtn.Position = UDim2.new(0, 0, 0.5, -15)
    slBtn.BackgroundTransparency = 1
    slBtn.Text = ""
    slBtn.ZIndex = 7
    slBtn.BorderSizePixel = 0

    local function setFOV(fov)
        fov = math.clamp(math.floor(fov), 60, 200)
        currentFOV = fov
        local t = (fov - 60) / 140
        slFill.Size = UDim2.new(t, 0, 1, 0)
        slHandle.Position = UDim2.new(t, -7, 0.5, -7)
        fovValLbl.Text = fov
        pcall(function() workspace.CurrentCamera.FieldOfView = fov end)
    end

    local fovDragging = false
    local function updateFromInput(inp)
        local trackAbs = slTrack.AbsolutePosition
        local trackW = slTrack.AbsoluteSize.X
        local rx = math.clamp(inp.Position.X - trackAbs.X, 0, trackW)
        setFOV(60 + (rx / trackW) * 140)
    end

    slBtn.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            fovDragging = true
            updateFromInput(inp)
        end
    end)

    UIS.InputChanged:Connect(function(inp)
        if not fovDragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            updateFromInput(inp)
        end
    end)

    UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            fovDragging = false
        end
    end)

    RunService.RenderStepped:Connect(function()
        if workspace.CurrentCamera.FieldOfView ~= currentFOV then
            pcall(function() workspace.CurrentCamera.FieldOfView = currentFOV end)
        end
    end)
end

makeDivider()

-- === ANIMATIONS SECTION ===
makeSectionHeader("ANIMATIONS")

do
    -- Current pack label
    local animCurrRow = Instance.new("Frame", scrollFrame)
    animCurrRow.Size = UDim2.new(1, 0, 0, 32)
    animCurrRow.BackgroundColor3 = C.bg
    animCurrRow.BorderSizePixel = 0
    animCurrRow.LayoutOrder = LO()
    animCurrRow.ZIndex = 3

    local animCurrLbl = Instance.new("TextLabel", animCurrRow)
    animCurrLbl.Size = UDim2.new(1, -28, 1, 0)
    animCurrLbl.Position = UDim2.new(0, 14, 0, 0)
    animCurrLbl.BackgroundTransparency = 1
    animCurrLbl.Text = "Activo: (ninguno)"
    animCurrLbl.TextColor3 = C.textSub
    animCurrLbl.Font = Enum.Font.GothamBold
    animCurrLbl.TextSize = 11
    animCurrLbl.TextXAlignment = Enum.TextXAlignment.Left
    animCurrLbl.ZIndex = 4
    _animCurrentPackLbl = animCurrLbl

    -- Search box row
    local animSearchRow = Instance.new("Frame", scrollFrame)
    animSearchRow.Size = UDim2.new(1, 0, 0, 44)
    animSearchRow.BackgroundColor3 = C.bg
    animSearchRow.BorderSizePixel = 0
    animSearchRow.LayoutOrder = LO()
    animSearchRow.ZIndex = 3

    local animSearchWrap = Instance.new("Frame", animSearchRow)
    animSearchWrap.Size = UDim2.new(1, -28, 0, 30)
    animSearchWrap.Position = UDim2.new(0, 14, 0.5, -15)
    animSearchWrap.BackgroundColor3 = C.card
    animSearchWrap.BorderSizePixel = 0
    animSearchWrap.ZIndex = 4
    mkCorner(animSearchWrap, 8)
    local animSS = mkStroke(animSearchWrap, C.border, 1)

    local animSearchBox = Instance.new("TextBox", animSearchWrap)
    animSearchBox.Size = UDim2.new(1, -12, 1, 0)
    animSearchBox.Position = UDim2.new(0, 6, 0, 0)
    animSearchBox.BackgroundTransparency = 1
    animSearchBox.PlaceholderText = "Buscar pack..."
    animSearchBox.PlaceholderColor3 = C.textSub
    animSearchBox.Text = ""
    animSearchBox.TextColor3 = C.text
    animSearchBox.Font = Enum.Font.GothamBold
    animSearchBox.TextSize = 12
    animSearchBox.ClearTextOnFocus = false
    animSearchBox.ZIndex = 5
    animSearchBox.TextXAlignment = Enum.TextXAlignment.Left
    animSearchBox.Focused:Connect(function()
        TweenService:Create(animSS, TweenInfo.new(0.15), {Color=Color3.fromRGB(120,120,120)}):Play()
    end)
    animSearchBox.FocusLost:Connect(function()
        TweenService:Create(animSS, TweenInfo.new(0.15), {Color=C.border}):Play()
    end)

    -- Build sorted list of pack names
    local allPackNames = {}
    for name in pairs(PACKS) do table.insert(allPackNames, name) end
    table.sort(allPackNames)

    -- Container for all pack buttons
    local animBtnsFrame = Instance.new("Frame", scrollFrame)
    animBtnsFrame.Size = UDim2.new(1, 0, 0, 0)
    animBtnsFrame.AutomaticSize = Enum.AutomaticSize.Y
    animBtnsFrame.BackgroundTransparency = 1
    animBtnsFrame.BorderSizePixel = 0
    animBtnsFrame.LayoutOrder = LO()
    animBtnsFrame.ZIndex = 3

    local animBtnsLL = Instance.new("UIListLayout", animBtnsFrame)
    animBtnsLL.SortOrder = Enum.SortOrder.LayoutOrder
    animBtnsLL.Padding = UDim.new(0, 2)

    local animBtnPad = Instance.new("UIPadding", animBtnsFrame)
    animBtnPad.PaddingLeft = UDim.new(0, 0)
    animBtnPad.PaddingRight = UDim.new(0, 0)
    animBtnPad.PaddingTop = UDim.new(0, 2)
    animBtnPad.PaddingBottom = UDim.new(0, 4)

    local animBtnRefs = {}

    for i, name in ipairs(allPackNames) do
        local row = Instance.new("Frame", animBtnsFrame)
        row.Name = "AnimPack_" .. i
        row.Size = UDim2.new(1, 0, 0, 40)
        row.BackgroundColor3 = C.card
        row.BorderSizePixel = 0
        row.LayoutOrder = i
        row.ZIndex = 4
        mkCorner(row, 8)
        local rowStroke = mkStroke(row, C.border, 1)

        local nameLbl = Instance.new("TextLabel", row)
        nameLbl.Size = UDim2.new(1, -100, 1, 0)
        nameLbl.Position = UDim2.new(0, 12, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = name
        nameLbl.TextColor3 = C.text
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 12
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.ZIndex = 5

        local applyBtn = Instance.new("TextButton", row)
        applyBtn.Size = UDim2.new(0, 72, 0, 26)
        applyBtn.Position = UDim2.new(1, -84, 0.5, -13)
        applyBtn.BackgroundColor3 = C.card
        applyBtn.BorderSizePixel = 0
        applyBtn.Text = "Aplicar"
        applyBtn.TextColor3 = C.text
        applyBtn.Font = Enum.Font.GothamBold
        applyBtn.TextSize = 11
        applyBtn.ZIndex = 5
        mkCorner(applyBtn, 6)
        mkStroke(applyBtn, C.border, 1)

        applyBtn.MouseEnter:Connect(function()
            TweenService:Create(applyBtn, TweenInfo.new(0.1), {BackgroundColor3=C.cardHov}):Play()
        end)
        applyBtn.MouseLeave:Connect(function()
            TweenService:Create(applyBtn, TweenInfo.new(0.1), {BackgroundColor3=C.card}):Play()
        end)

        local packNameCapture = name
        applyBtn.MouseButton1Click:Connect(function()
            applyBtn.Text = "..."
            task.spawn(function()
                local ok = applyAnimPack(packNameCapture)
                applyBtn.Text = ok and "OK!" or "Error"
                task.wait(1.5)
                if applyBtn and applyBtn.Parent then
                    applyBtn.Text = "Aplicar"
                end
            end)
        end)

        animBtnRefs[name] = row
    end

    -- Filter logic
    animSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local txt = animSearchBox.Text:lower()
        for packName, row in pairs(animBtnRefs) do
            row.Visible = (txt == "") or (packName:lower():find(txt, 1, true) ~= nil)
        end
    end)
end

makeDivider()

-- === SETTINGS SECTION ===
makeSectionHeader("SETTINGS")

makeInputRow("UI Scale", 1.0, function(n)
    if n >= 0.5 and n <= 2.0 then
        if uiScaleObj then uiScaleObj.Scale = n end
    end
end)

toggleRefs.fpsBoost = makeToggleRow("FPS Boost", false, function(on)
    State.fpsBoostEnabled = on
    if on then pcall(applyFPSBoost) end
end)

makeToggleRow("Lock UI", false, function(on)
    State.uiLocked = on
end)

toggleRefs.hideButtons = makeToggleRow("Hide Buttons", false, function(on)
    if mbGroup then mbGroup.Visible = not on end
end)

makeDivider()

-- === PRESETS ===
makeSectionHeader("PRESETS")

local pNameWrap = Instance.new("Frame", scrollFrame)
pNameWrap.Size = UDim2.new(1, 0, 0, 50)
pNameWrap.BackgroundColor3 = C.bg
pNameWrap.BorderSizePixel = 0
pNameWrap.LayoutOrder = LO()
pNameWrap.ZIndex = 3

local pDiv = Instance.new("Frame", pNameWrap)
pDiv.Size = UDim2.new(1, -28, 0, 1)
pDiv.Position = UDim2.new(0, 14, 1, -1)
pDiv.BackgroundColor3 = C.borderDim
pDiv.BorderSizePixel = 0
pDiv.ZIndex = 4

local pBoxWrap = Instance.new("Frame", pNameWrap)
pBoxWrap.Size = UDim2.new(1, -28, 0, 32)
pBoxWrap.Position = UDim2.new(0, 14, 0.5, -16)
pBoxWrap.BackgroundColor3 = C.card
pBoxWrap.BorderSizePixel = 0
mkCorner(pBoxWrap, 8)
local pbs = mkStroke(pBoxWrap, C.border, 1)

local presetNameBox = Instance.new("TextBox", pBoxWrap)
presetNameBox.Size = UDim2.new(1, -16, 1, 0)
presetNameBox.Position = UDim2.new(0, 8, 0, 0)
presetNameBox.BackgroundTransparency = 1
presetNameBox.PlaceholderText = "Preset name..."
presetNameBox.PlaceholderColor3 = C.textSub
presetNameBox.Text = ""
presetNameBox.TextColor3 = C.text
presetNameBox.Font = Enum.Font.GothamBold
presetNameBox.TextSize = 12
presetNameBox.ClearTextOnFocus = false
presetNameBox.ZIndex = 5
presetNameBox.TextXAlignment = Enum.TextXAlignment.Left
presetNameBox.Focused:Connect(function()
    TweenService:Create(pbs,TweenInfo.new(0.15),{Color=Color3.fromRGB(120,120,120)}):Play()
end)
presetNameBox.FocusLost:Connect(function()
    TweenService:Create(pbs,TweenInfo.new(0.15),{Color=C.border}):Play()
end)

local savePRow = Instance.new("Frame", scrollFrame)
savePRow.Size = UDim2.new(1, 0, 0, 46)
savePRow.BackgroundColor3 = C.bg
savePRow.BorderSizePixel = 0
savePRow.LayoutOrder = LO()

local savePDiv = Instance.new("Frame", savePRow)
savePDiv.Size = UDim2.new(1, -28, 0, 1)
savePDiv.Position = UDim2.new(0, 14, 1, -1)
savePDiv.BackgroundColor3 = C.borderDim
savePDiv.BorderSizePixel = 0

local savePBtn = Instance.new("TextButton", savePRow)
savePBtn.Size = UDim2.new(1, -28, 0, 32)
savePBtn.Position = UDim2.new(0, 14, 0.5, -16)
savePBtn.BackgroundColor3 = C.card
savePBtn.BorderSizePixel = 0
savePBtn.Text = "+ Save Preset"
savePBtn.TextColor3 = C.text
savePBtn.Font = Enum.Font.GothamBold
savePBtn.TextSize = 12
savePBtn.ZIndex = 4
mkCorner(savePBtn, 8)
mkStroke(savePBtn, C.border, 1)
savePBtn.MouseEnter:Connect(function()
    TweenService:Create(savePBtn,TweenInfo.new(0.1),{BackgroundColor3=C.cardHov}):Play()
end)
savePBtn.MouseLeave:Connect(function()
    TweenService:Create(savePBtn,TweenInfo.new(0.1),{BackgroundColor3=C.card}):Play()
end)

local presetListFrame = Instance.new("Frame", scrollFrame)
presetListFrame.Size = UDim2.new(1, 0, 0, 0)
presetListFrame.AutomaticSize = Enum.AutomaticSize.Y
presetListFrame.BackgroundTransparency = 1
presetListFrame.BorderSizePixel = 0
presetListFrame.LayoutOrder = LO()
presetListFrame.ZIndex = 3

local pListLL = Instance.new("UIListLayout", presetListFrame)
pListLL.SortOrder = Enum.SortOrder.LayoutOrder
pListLL.Padding = UDim.new(0, 0)

local pListPad = Instance.new("UIPadding", presetListFrame)
pListPad.PaddingLeft = UDim.new(0, 14)
pListPad.PaddingRight = UDim.new(0, 14)
pListPad.PaddingTop = UDim.new(0, 4)
pListPad.PaddingBottom = UDim.new(0, 8)

local emptyLbl = Instance.new("TextLabel", presetListFrame)
emptyLbl.Name = "EmptyLabel"
emptyLbl.Size = UDim2.new(1, 0, 0, 28)
emptyLbl.BackgroundTransparency = 1
emptyLbl.Text = "No presets saved yet."
emptyLbl.TextColor3 = C.textSub
emptyLbl.Font = Enum.Font.Gotham
emptyLbl.TextSize = 11
emptyLbl.TextXAlignment = Enum.TextXAlignment.Center
emptyLbl.LayoutOrder = 1
emptyLbl.ZIndex = 4

local rebuildPresetList
rebuildPresetList = function()
    if not presetListFrame then return end
    for _, child in ipairs(presetListFrame:GetChildren()) do
        if child.Name ~= "EmptyLabel" and not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
    local el = presetListFrame:FindFirstChild("EmptyLabel")
    if el then el.Visible = (#Presets == 0) end
    
    for i, preset in ipairs(Presets) do
        local row = Instance.new("Frame", presetListFrame)
        row.Name = "Preset_"..i
        row.Size = UDim2.new(1, 0, 0, 38)
        row.BackgroundColor3 = C.card
        row.BorderSizePixel = 0
        row.LayoutOrder = i+1
        row.ZIndex = 4
        mkCorner(row, 8)
        mkStroke(row, C.border, 1)

        local nameLbl = Instance.new("TextLabel", row)
        nameLbl.Size = UDim2.new(1, -100, 1, 0)
        nameLbl.Position = UDim2.new(0, 10, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = preset.name
        nameLbl.TextColor3 = C.text
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 12
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.ZIndex = 5

        local loadBtn = Instance.new("TextButton", row)
        loadBtn.Size = UDim2.new(0, 46, 0, 26)
        loadBtn.Position = UDim2.new(1, -100, 0.5, -13)
        loadBtn.BackgroundColor3 = Color3.fromRGB(45,45,45)
        loadBtn.BorderSizePixel = 0
        loadBtn.Text = "Load"
        loadBtn.TextColor3 = C.text
        loadBtn.Font = Enum.Font.GothamBold
        loadBtn.TextSize = 11
        loadBtn.ZIndex = 5
        mkCorner(loadBtn, 6)
        mkStroke(loadBtn, C.border, 1)
        loadBtn.MouseButton1Click:Connect(function()
            applyPreset(preset.data)
            saveLastPresetName(preset.name)
            loadBtn.Text = "X"
            task.delay(1.2, function()
                if loadBtn and loadBtn.Parent then loadBtn.Text = "Load" end
            end)
        end)

        local delBtn = Instance.new("TextButton", row)
        delBtn.Size = UDim2.new(0, 34, 0, 26)
        delBtn.Position = UDim2.new(1, -50, 0.5, -13)
        delBtn.BackgroundColor3 = Color3.fromRGB(55,22,22)
        delBtn.BorderSizePixel = 0
        delBtn.Text = "X"
        delBtn.TextColor3 = Color3.fromRGB(200,70,70)
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 11
        delBtn.ZIndex = 5
        mkCorner(delBtn, 6)
        delBtn.MouseButton1Click:Connect(function()
            table.remove(Presets, i)
            savePresetsFile()
            rebuildPresetList()
        end)
    end
end

savePBtn.MouseButton1Click:Connect(function()
    local nm = presetNameBox.Text:match("^%s*(.-)%s*$")
    if nm == "" then
        savePBtn.Text = "Name required!"
        task.delay(1.5, function() savePBtn.Text = "+ Save Preset" end)
        return
    end
    local found = false
    for i, p in ipairs(Presets) do
        if p.name == nm then
            Presets[i].data = buildPresetSnapshot()
            found = true
            break
        end
    end
    if not found then
        table.insert(Presets, {name=nm, data=buildPresetSnapshot()})
    end
    savePresetsFile()
    presetNameBox.Text = ""
    savePBtn.Text = "Saved!"
    task.delay(1.5, function() savePBtn.Text = "+ Save Preset" end)
    rebuildPresetList()
end)


-- ============================================================
-- REOPEN BUTTON
-- ============================================================
local reopenBtn = Instance.new("TextButton", gui)
reopenBtn.Name = "OpiumReopenBtn"
reopenBtn.Size = UDim2.new(0, 80, 0, 32)
reopenBtn.Position = UDim2.new(0, 10, 0, 10)
reopenBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
reopenBtn.BorderSizePixel = 0
reopenBtn.Text = "LNXXXS HUB"
reopenBtn.TextColor3 = Color3.fromRGB(160, 160, 160)
reopenBtn.Font = Enum.Font.GothamBlack
reopenBtn.TextSize = 14
reopenBtn.ZIndex = 200
reopenBtn.Visible = true
mkCorner(reopenBtn, 8)
mkStroke(reopenBtn, Color3.fromRGB(60, 60, 60), 1.5)
reopenBtn.MouseButton1Click:Connect(function()
    mainOuter.Visible = not mainOuter.Visible
end)

do
    local rbDragging, rbDragStart, rbStartPos = false, nil, nil
    reopenBtn.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            rbDragging = true
            rbDragStart = inp.Position
            rbStartPos = reopenBtn.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then rbDragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if not rbDragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            local d = inp.Position - rbDragStart
            reopenBtn.Position = UDim2.new(
                rbStartPos.X.Scale, rbStartPos.X.Offset + d.X,
                rbStartPos.Y.Scale, rbStartPos.Y.Offset + d.Y
            )
        end
    end)
    UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            rbDragging = false
        end
    end)
end


-- ============================================================
-- MOBILE BUTTONS (FIXED with mutual exclusion)
-- ============================================================
local QS, QG, QR = 58, 6, 10
local Q_OFF = Color3.fromRGB(10, 10, 10)
local Q_ON = Color3.fromRGB(85, 85, 85)
local Q_BORDER = Color3.fromRGB(35, 35, 35)
local Q_BORDER_ON = Color3.fromRGB(160, 160, 160)
local Q_TEXT = Color3.fromRGB(255, 255, 255)

local QW = QS * 2 + QG
local QH = QS * 4 + QG * 3

mbGroup = Instance.new("Frame", gui)
mbGroup.Name = "MobileButtons"
mbGroup.Size = UDim2.new(0, QW + 20, 0, QH + 20)
mbGroup.Position = UDim2.new(1, -QW - 34, 0.5, -QH/2 - 10)
mbGroup.BackgroundTransparency = 1
mbGroup.BorderSizePixel = 0
mbGroup.Active = true
mbGroup.ZIndex = 100

makeDraggable(mbGroup)

local function makeMobileBtn(label, col, row, isToggle, onAction)
    local relX = 10 + col*(QS+QG)
    local relY = 10 + row*(QS+QG)
    
    local frame = Instance.new("Frame", mbGroup)
    frame.Size = UDim2.new(0, QS, 0, QS)
    frame.Position = UDim2.new(0, relX, 0, relY)
    frame.BackgroundColor3 = Q_OFF
    frame.BorderSizePixel = 0
    frame.Active = true
    frame.ZIndex = 102
    mkCorner(frame, QR)
    
    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Q_BORDER
    stroke.Thickness = 1.5
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = label
    btn.TextColor3 = Q_TEXT
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextWrapped = true
    btn.LineHeight = 1.25
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.ZIndex = 103
    
    local isOn = false
    btn.MouseButton1Click:Connect(function()
        if isToggle then
            isOn = not isOn
            TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = isOn and Q_ON or Q_OFF}):Play()
            TweenService:Create(stroke, TweenInfo.new(0.15), {Color = isOn and Q_BORDER_ON or Q_BORDER}):Play()
            if onAction then onAction(isOn) end
        else
            TweenService:Create(frame, TweenInfo.new(0.08), {BackgroundColor3 = Q_ON}):Play()
            TweenService:Create(stroke, TweenInfo.new(0.08), {Color = Q_BORDER_ON}):Play()
            task.delay(0.25, function()
                TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = Q_OFF}):Play()
                TweenService:Create(stroke, TweenInfo.new(0.15), {Color = Q_BORDER}):Play()
            end)
            if onAction then onAction() end
        end
    end)
    
    local function setter(s)
        isOn = s
        TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = s and Q_ON or Q_OFF}):Play()
        TweenService:Create(stroke, TweenInfo.new(0.15), {Color = s and Q_BORDER_ON or Q_BORDER}):Play()
    end
    
    return frame, setter
end

-- Row 0: DROP BR | AUTO LEFT
makeMobileBtn("DROP\nBR", 0, 0, false, function()
    if not State.dropEnabled then runDropBrainrot() end
end)

local _, setALfn = makeMobileBtn("AUTO\nLEFT", 1, 0, true, function(on)
    State.autoLeftEnabled = on
    if toggleRefs.autoLeft then toggleRefs.autoLeft(on) end
    if on then
        if State.autoRightEnabled then
            State.autoRightEnabled = false
            if setAR then setAR(false) end
            if toggleRefs.autoRight then toggleRefs.autoRight(false) end
            stopAutoRight()
        end
        if State.batAimbotToggled then
            State.batAimbotToggled = false
            if setAB then setAB(false) end
            if toggleRefs.aimbot then toggleRefs.aimbot(false) end
            stopBatAimbot()
        end
        startAutoLeft()
    else
        stopAutoLeft()
    end
end)
setAL = setALfn

-- Row 1: BAT LOCK | AUTO RIGHT
local _, setABfn = makeMobileBtn("BAT\nLOCK", 0, 1, true, function(on)
    State.batAimbotToggled = on
    if toggleRefs.aimbot then toggleRefs.aimbot(on) end
    if on then
        if State.autoLeftEnabled then
            State.autoLeftEnabled = false
            if setAL then setAL(false) end
            if toggleRefs.autoLeft then toggleRefs.autoLeft(false) end
            stopAutoLeft()
        end
        if State.autoRightEnabled then
            State.autoRightEnabled = false
            if setAR then setAR(false) end
            if toggleRefs.autoRight then toggleRefs.autoRight(false) end
            stopAutoRight()
        end
        startBatAimbot()
    else
        stopBatAimbot()
    end
end)
setAB = setABfn

local _, setARfn = makeMobileBtn("AUTO\nRIGHT", 1, 1, true, function(on)
    State.autoRightEnabled = on
    if toggleRefs.autoRight then toggleRefs.autoRight(on) end
    if on then
        if State.autoLeftEnabled then
            State.autoLeftEnabled = false
            if setAL then setAL(false) end
            if toggleRefs.autoLeft then toggleRefs.autoLeft(false) end
            stopAutoLeft()
        end
        if State.batAimbotToggled then
            State.batAimbotToggled = false
            if setAB then setAB(false) end
            if toggleRefs.aimbot then toggleRefs.aimbot(false) end
            stopBatAimbot()
        end
        startAutoRight()
    else
        stopAutoRight()
    end
end)
setAR = setARfn

-- Row 2: TP DOWN | CARRY SPD
makeMobileBtn("TP\nDOWN", 0, 2, false, function()
    doTpDown()
end)

makeMobileBtn("CARRY\nSPD", 1, 2, true, function(on)
    State.speedToggled = on
    if toggleRefs.carryMode then toggleRefs.carryMode(on) end
end)

-- Row 3: BAT CTR | LAGGER MODE
makeMobileBtn("BAT\nCTR", 0, 3, true, function(on)
    State.batCounterEnabled = on
    if on then startBatCounter() else stopBatCounter() end
end)

makeMobileBtn("LAGGER\nMODE", 1, 3, true, function(on)
    State.laggerEnabled = on
    if toggleRefs.laggerMode then toggleRefs.laggerMode(on) end
    if on then
        State._laggerOriginalCarry = State.carrySpeed
        State.speedToggled = false
    else
        State.carrySpeed = State._laggerOriginalCarry or 30
        if speedBoxRefs.carrySpeed then
            speedBoxRefs.carrySpeed.Text = tostring(State.carrySpeed)
        end
    end
end)

-- ============================================================
-- CHARACTER SETUP
-- ============================================================
local function setupChar(char)
    task.wait(0.1)
    h=char:WaitForChild("Humanoid",5)
    hrp=char:WaitForChild("HumanoidRootPart",5)
    if not h or not hrp then return end
    
    local head=char:FindFirstChild("Head")
    if head then
        local oldBB=head:FindFirstChild("opiumhubBB")
        if oldBB then oldBB:Destroy() end
        
        local bb=Instance.new("BillboardGui",head)
        bb.Name="opiumhubBB"
        bb.Size=UDim2.new(0,180,0,76)
        bb.StudsOffset=Vector3.new(0,3,0)
        bb.AlwaysOnTop=true

        local ragdollLbl=Instance.new("TextLabel",bb)
        ragdollLbl.Name="RagdollTimerLbl"
        ragdollLbl.Size=UDim2.new(1,0,0,26)
        ragdollLbl.Position=UDim2.new(0,0,0,0)
        ragdollLbl.BackgroundTransparency=1
        ragdollLbl.Text=""
        ragdollLbl.TextColor3=Color3.fromRGB(255,80,80)
        ragdollLbl.Font=Enum.Font.GothamBlack
        ragdollLbl.TextScaled=true
        ragdollLbl.TextStrokeTransparency=0.1
        ragdollLbl.TextStrokeColor3=Color3.new(0,0,0)
        ragdollLbl.Visible=false

        local speedBillLbl=Instance.new("TextLabel",bb)
        speedBillLbl.Name="SpeedBillLbl"
        speedBillLbl.Size=UDim2.new(1,0,0,24)
        speedBillLbl.Position=UDim2.new(0,0,0,26)
        speedBillLbl.BackgroundTransparency=1
        speedBillLbl.Text="0.0"
        speedBillLbl.TextColor3=Color3.fromRGB(210,210,210)
        speedBillLbl.Font=Enum.Font.GothamBlack
        speedBillLbl.TextScaled=true
        speedBillLbl.TextStrokeTransparency=0.1
        speedBillLbl.TextStrokeColor3=Color3.new(0,0,0)

        local lbl2=Instance.new("TextLabel",bb)
        lbl2.Size=UDim2.new(1,0,0,24)
        lbl2.Position=UDim2.new(0,0,0,52)
        lbl2.BackgroundTransparency=1
        lbl2.Text="LNXXXS HUB"
        lbl2.TextColor3=Color3.fromRGB(255,255,255)
        lbl2.Font=Enum.Font.GothamBold
        lbl2.TextScaled=true
        lbl2.TextStrokeTransparency=0.1
        lbl2.TextStrokeColor3=Color3.new(0,0,0)
    end

    local ragTimerActive = false
    local function startRagdollTimer()
        if ragTimerActive then return end
        ragTimerActive = true
        State.countdownActive = true  -- DETECTION: Countdown started
        task.spawn(function()
            local char2 = LP.Character
            local head2 = char2 and char2:FindFirstChild("Head")
            local bb2 = head2 and head2:FindFirstChild("opiumhubBB")
            local timerLbl = bb2 and bb2:FindFirstChild("RagdollTimerLbl")
            if not timerLbl then ragTimerActive = false; State.countdownActive = false; return end
            local countdown = 3
            timerLbl.Visible = true
            timerLbl.TextColor3 = Color3.fromRGB(255, 80, 80)
            while countdown > 0 do
                timerLbl.Text = tostring(countdown)
                timerLbl.TextColor3 = ({Color3.fromRGB(255, 60, 60),Color3.fromRGB(255, 140, 40),Color3.fromRGB(255, 220, 40)})[math.max(1, 4 - countdown)]
                task.wait(1)
                countdown = countdown - 1
            end
            timerLbl.Text = "READY TO STEAL"
            timerLbl.TextColor3 = Color3.fromRGB(80, 255, 120)
            repeat task.wait(0.1) until (function()
                local c3 = LP.Character
                local hum3 = c3 and c3:FindFirstChildOfClass("Humanoid")
                if not hum3 then return true end
                local st3 = hum3:GetState()
                return st3 ~= Enum.HumanoidStateType.Physics and st3 ~= Enum.HumanoidStateType.Ragdoll and st3 ~= Enum.HumanoidStateType.FallingDown
            end)()
            timerLbl.Visible = false
            timerLbl.Text = ""
            ragTimerActive = false
            State.countdownActive = false  -- DETECTION: Countdown ended
        end)
    end

    RunService.Heartbeat:Connect(function()
        local hum2 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if not hum2 then return end
        local st = hum2:GetState()
        if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
            startRagdollTimer()
        end
    end)
    
    if Conns.unwalk then Conns.unwalk:Disconnect(); Conns.unwalk=nil end
    _unwalkAnimations={}
    if State.unwalkEnabled then task.wait(0.3); startUnwalk() end
    stopAntiRagdoll()
    if State.antiRagdollEnabled then task.wait(0.5); startAntiRagdoll() end
    if State.medusaCounterEnabled then setupMedusaCounter(char) end
    if State.batAimbotToggled then stopBatAimbot(); task.wait(0.2); pcall(startBatAimbot) end
    if State.batCounterEnabled then task.wait(0.3); startBatCounter() end
end

LP.CharacterAdded:Connect(setupChar)
if LP.Character then task.spawn(function() setupChar(LP.Character) end) end

-- ============================================================
-- RUNTIME LOOPS
-- ============================================================
RunService.Stepped:Connect(function()
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            for _,part in ipairs(p.Character:GetChildren()) do
                if part:IsA("BasePart") then part.CanCollide=false end
            end
        end
    end
end)

local MOVE_KEYS={
    [Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
    [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true
}

RunService.RenderStepped:Connect(function()
    if not (h and hrp) then return end
    
    if not State.batAimbotToggled and not State.autoLeftEnabled and not State.autoRightEnabled then
        local md=h.MoveDirection
        local spd
        if State.laggerEnabled then
            spd=State.laggerSpeed
        elseif State.speedToggled then
            spd=State.carrySpeed
        else
            spd=State.normalSpeed
        end
        
        if md.Magnitude>0 then
            State.lastMoveDir=md
            hrp.Velocity=Vector3.new(md.X*spd,hrp.Velocity.Y,md.Z*spd)
        elseif State.antiRagdollEnabled and State.lastMoveDir.Magnitude>0 then
            local anyHeld=false
            for key in pairs(MOVE_KEYS) do
                if UIS:IsKeyDown(key) then anyHeld=true; break end
            end
            if anyHeld then
                hrp.Velocity=Vector3.new(State.lastMoveDir.X*spd,hrp.Velocity.Y,State.lastMoveDir.Z*spd)
            end
        end
    end
    
    pcall(function()
        local head2=LP.Character and LP.Character:FindFirstChild("Head")
        if head2 then
            local bb2=head2:FindFirstChild("opiumhubBB")
            local sl=bb2 and bb2:FindFirstChild("SpeedBillLbl")
            if sl then
                sl.Text=string.format("%.1f",Vector3.new(hrp.Velocity.X,0,hrp.Velocity.Z).Magnitude)
            end
        end
    end)
end)

-- ============================================================
-- INPUT HANDLERS
-- ============================================================
UIS.InputBegan:Connect(function(inp, gp)
    if gp then return end
    local t = inp.UserInputType
    local isKb = t==Enum.UserInputType.Keyboard
    local isGP = t==Enum.UserInputType.Gamepad1 or t==Enum.UserInputType.Gamepad2
    if not isKb and not isGP then return end
    local kc = inp.KeyCode
    if kc == Enum.KeyCode.Unknown then return end
    
    if kc == Keys.speed then
        State.speedToggled = not State.speedToggled
        if toggleRefs.carryMode then toggleRefs.carryMode(State.speedToggled) end
    elseif kc == Keys.lagger then
        State.laggerEnabled = not State.laggerEnabled
        if toggleRefs.laggerMode then toggleRefs.laggerMode(State.laggerEnabled) end
        if State.laggerEnabled then
            State._laggerOriginalCarry = State.carrySpeed
            State._prevSpeed = State.speedToggled
            State.speedToggled = false
        else
            State.carrySpeed = State._laggerOriginalCarry or 30
            State.speedToggled = State._prevSpeed or false
            if speedBoxRefs.carrySpeed then
                speedBoxRefs.carrySpeed.Text = tostring(State.carrySpeed)
            end
        end
    elseif kc == Keys.autoLeft then
        State.autoLeftEnabled = not State.autoLeftEnabled
        if toggleRefs.autoLeft then toggleRefs.autoLeft(State.autoLeftEnabled) end
        if setAL then setAL(State.autoLeftEnabled) end
        if State.autoLeftEnabled and State.batAimbotToggled then
            State.batAimbotToggled = false
            stopBatAimbot()
            if setAB then setAB(false) end
            if toggleRefs.aimbot then toggleRefs.aimbot(false) end
        end
        if State.autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
    elseif kc == Keys.autoRight then
        State.autoRightEnabled = not State.autoRightEnabled
        if toggleRefs.autoRight then toggleRefs.autoRight(State.autoRightEnabled) end
        if setAR then setAR(State.autoRightEnabled) end
        if State.autoRightEnabled and State.batAimbotToggled then
            State.batAimbotToggled = false
            stopBatAimbot()
            if setAB then setAB(false) end
            if toggleRefs.aimbot then toggleRefs.aimbot(false) end
        end
        if State.autoRightEnabled then startAutoRight() else stopAutoRight() end
    elseif kc == Keys.drop then
        if not State.dropEnabled then runDropBrainrot() end
    elseif kc == Keys.tpDown then
        doTpDown()
    elseif kc == Keys.aimbot then
        State.batAimbotToggled = not State.batAimbotToggled
        if toggleRefs.aimbot then toggleRefs.aimbot(State.batAimbotToggled) end
        if setAB then setAB(State.batAimbotToggled) end
        if State.batAimbotToggled then
            if State.autoLeftEnabled then
                State.autoLeftEnabled = false
                stopAutoLeft()
                if setAL then setAL(false) end
                if toggleRefs.autoLeft then toggleRefs.autoLeft(false) end
            end
            if State.autoRightEnabled then
                State.autoRightEnabled = false
                stopAutoRight()
                if setAR then setAR(false) end
                if toggleRefs.autoRight then toggleRefs.autoRight(false) end
            end
            pcall(startBatAimbot)
        else
            stopBatAimbot()
        end
    elseif kc == Keys.unwalk then
        State.unwalkEnabled = not State.unwalkEnabled
        if toggleRefs.unwalk then toggleRefs.unwalk(State.unwalkEnabled) end
        if State.unwalkEnabled then startUnwalk() else stopUnwalk() end
    elseif kc == Keys.duelLagger then
        toggleDuelLagger()
    elseif kc == Keys.instaReset then
        doInstaReset()
    elseif kc == Keys.guiHide then
        mbGroup.Visible = not mbGroup.Visible
    end
end)

-- ============================================================
-- INIT
-- ============================================================
loadPresetsFile()
loadConfig()
rebuildPresetList()

do
    local lastPresetName = loadLastPresetName()
    if lastPresetName and lastPresetName ~= "" then
        for _, preset in ipairs(Presets) do
            if preset.name == lastPresetName then
                applyPreset(preset.data)
                print("[LNXXXS HUB] Auto-loaded preset: " .. lastPresetName)
                break
            end
        end
    end
end

for keyRef, btn in pairs(keybindBtnRefs) do
    if Keys[keyRef] then
        btn.Text = getKeyName(Keys[keyRef])
    end
end

if speedBoxRefs.normalSpeed then speedBoxRefs.normalSpeed.Text = tostring(State.normalSpeed) end
if speedBoxRefs.carrySpeed then speedBoxRefs.carrySpeed.Text = tostring(State.carrySpeed) end
if speedBoxRefs.laggerSpeed then speedBoxRefs.laggerSpeed.Text = tostring(State.laggerSpeed) end

mainOuter.Size = UDim2.new(0, 0, 0, 0)
mainOuter.Visible = true
TweenService:Create(mainOuter, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, WIN_W, 0, WIN_H)
}):Play()

task.spawn(function()
    while task.wait(10) do
        pcall(saveConfig)
    end
end)

print("[OPIUM HUB v5.3 FIXED3] âœ… All fixes applied!")
print("âœ“ Bat Aimbot: FIXED velocity & tool finding")
print("âœ“ Infinite Jump: FIXED with direct velocity method")
print("âœ“ Auto Left/Right <-> Aimbot: FIXED mutual exclusion")
print("âœ“ TP Down: Keybind added (V)")
print("âœ“ Drop Brainrot: Keybind added (H)")






