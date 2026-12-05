--============================================================
--  SA HUB  —  Voxel Wars 隐蔽防封版
--  Author : 零屿
--  Version: v1.0.0
--============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer

local AvatarImageId = "rbxassetid://83125797391597"

if getgenv then
    if type(getgenv().SA_HUB_DESTROY) == "function" then pcall(getgenv().SA_HUB_DESTROY) end
    getgenv().SA_HUB_LOADED = true
end

local GlobalConns = {}
local function trackConn(c) table.insert(GlobalConns, c) return c end

local Theme = {
    bg = Color3.fromRGB(20, 22, 30),
    bgTrans = 0.45,
    itemBg = Color3.fromRGB(255, 255, 255),
    itemTrans = 0.88,
    text = Color3.fromRGB(255, 255, 255),
    subtext = Color3.fromRGB(170, 180, 200),
    accent = Color3.fromRGB(0, 150, 255),
    accent2 = Color3.fromRGB(150, 80, 255),
    danger = Color3.fromRGB(255, 69, 58),
    W = 692, H = 480, SIDEBAR_W = 184, RADIUS = 16,
    fontBold = Enum.Font.SourceSansBold,
    fontSemi = Enum.Font.SourceSansSemibold,
    font = Enum.Font.SourceSans,
}

local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function corner(parent, radius) return new("UICorner", { CornerRadius = UDim.new(0, radius or Theme.RADIUS) }, parent) end
local function stroke(parent, color, transparency, thickness) 
    return new("UIStroke", { Color = color or Color3.fromRGB(255, 255, 255), Transparency = transparency or 0.6, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, parent) 
end
local function tween(inst, time, props, style, dir)
    local t = TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end
local function frosted(parent, radius, transparency)
    local f = new("Frame", { BackgroundColor3 = Theme.bg, BackgroundTransparency = transparency or Theme.bgTrans, BorderSizePixel = 0 }, parent)
    corner(f, radius or Theme.RADIUS)
    stroke(f, Color3.fromRGB(255, 255, 255), 0.5, 1.5)
    local sheen = new("Frame", { Size = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0 }, f)
    corner(sheen, (radius or Theme.RADIUS) - 1)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.85), NumberSequenceKeypoint.new(1.00, 1.00) }) }, sheen)
    return f
end

-- 隐蔽化处理：将GUI塞入更难检测的层级
local function getGuiParent()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

-- 随机化名字，防止特征扫描
local gui = new("ScreenGui", { Name = tostring(math.random(100000,999999)) .. "_Config", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true })
gui.Parent = getGuiParent()

-- 调用执行器 API 保护 GUI (防截图/防扫描)
pcall(function()
    if syn and syn.protect_gui then syn.protect_gui(gui) end
    if protectgui then protectgui(gui) end
    if fluxus and fluxus.protect_gui then fluxus.protect_gui(gui) end
end)

local uiScale = new("UIScale", { Scale = 1 }, gui)
local function updateScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local sc = math.min(vp.X / (Theme.W + 40), vp.Y / (Theme.H + 40))
    uiScale.Scale = math.min(sc, 1)
end
updateScale()
if workspace.CurrentCamera then trackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)) end

--============================================================
-- 主窗口 UI
--============================================================
local win = frosted(gui, Theme.RADIUS)
win.Size = UDim2.new(0, Theme.W, 0, Theme.H)
win.Position = UDim2.new(0.5, -Theme.W / 2, 0.5, -Theme.H / 2)
win.ClipsDescendants = false

local ctrlFrame = new("Frame", { Size = UDim2.new(0, 80, 0, 30), Position = UDim2.new(1, -95, 0, 15), BackgroundTransparency = 1, ZIndex = 10 }, win)
local minBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.85, Text = "－", Font = Theme.fontBold, TextSize = 18, TextColor3 = Theme.text, AutoButtonColor = false }, ctrlFrame)
corner(minBtn, 15); stroke(minBtn, Color3.fromRGB(255, 255, 255), 0.5, 1)

local closeBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 42, 0, 0), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.2, Text = "×", Font = Theme.fontBold, TextSize = 22, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false }, ctrlFrame)
corner(closeBtn, 15); stroke(closeBtn, Color3.fromRGB(255, 255, 255), 0.4, 1)

local sidebar = new("Frame", { Size = UDim2.new(0, Theme.SIDEBAR_W, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.05, BorderSizePixel = 0 }, win)
corner(sidebar, 12); stroke(sidebar, Color3.fromRGB(255, 255, 255), 0.6, 1)

local logoFrame = new("Frame", { Size = UDim2.new(0, 140, 0, 80), Position = UDim2.new(0.5, -70, 0, 5), BackgroundTransparency = 1 }, sidebar)
local saText = new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 5), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA", TextSize = 42, TextColor3 = Color3.fromRGB(255, 255, 255) }, logoFrame)
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }), Rotation = 90 }, saText)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 45), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "HUB", TextSize = 22, TextColor3 = Theme.text }, logoFrame)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 86), BackgroundTransparency = 1, Font = Theme.font, Text = "作者：零屿", TextSize = 12, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Center }, sidebar)

local content = new("Frame", { Size = UDim2.new(1, -Theme.SIDEBAR_W - 36, 1, -24), Position = UDim2.new(0, Theme.SIDEBAR_W + 24, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.05, BorderSizePixel = 0, ClipsDescendants = true }, win)
corner(content, 12); stroke(content, Color3.fromRGB(255, 255, 255), 0.6, 1)

local tabs = {}
local tabY = 115
local function switchTab(name)
    for n, t in pairs(tabs) do
        t.page.Visible = (n == name)
        if t.button then
            t.button.BackgroundTransparency = (n == name) and 0.8 or 1
            t.button.TextColor3 = (n == name) and Theme.text or Theme.subtext
            if t.indicator then t.indicator.Visible = (n == name) end
        end
    end
end

local function createTab(name, display)
    local btn = new("TextButton", { Size = UDim2.new(1, -16, 0, 38), Position = UDim2.new(0, 8, 0, tabY), BackgroundColor3 = Theme.bg, BackgroundTransparency = 1, BorderSizePixel = 0, Font = Theme.fontSemi, Text = display, TextSize = 14, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, sidebar)
    corner(btn, 8)
    new("UIPadding", { PaddingLeft = UDim.new(0, 12) }, btn)
    local ind = new("Frame", { Size = UDim2.new(0, 3, 0.55, 0), Position = UDim2.new(0, -4, 0.225, 0), BackgroundColor3 = Theme.accent, BorderSizePixel = 0, Visible = false }, btn)
    corner(ind, 2)
    tabY = tabY + 38 + 6
    local page = new("ScrollingFrame", { Size = UDim2.new(1, -24, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Theme.accent, CanvasSize = UDim2.new(0, 0, 0, 0), Visible = false }, content)
    tabs[name] = { button = btn, page = page, indicator = ind }
    trackConn(btn.MouseButton1Click:Connect(function() switchTab(name) end))
    page:SetAttribute("NextY", 0)
    return page
end

local function updateCanvas(page) local y = page:GetAttribute("NextY") or 0; page.CanvasSize = UDim2.new(0, 0, 0, y + 10) end
local function makeSection(parent, title)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0, y), BackgroundTransparency = 1 }, parent)
    new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = title, TextSize = 12, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, row)
    parent:SetAttribute("NextY", y + 26 + 6); updateCanvas(parent)
end

local function makeToggle(parent, text, default, callback)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 42), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local track = new("Frame", { Size = UDim2.new(0, 42, 0, 22), Position = UDim2.new(1, -56, 0.5, -11), BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, row)
    corner(track, 11); stroke(track, Color3.fromRGB(255, 255, 255), 0.5, 1)
    local knob = new("Frame", { Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 2, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0, BorderSizePixel = 0 }, track)
    corner(knob, 9); stroke(knob, Color3.fromRGB(0, 0, 0), 0.8, 1)
    local state = default or false
    local function apply(silent)
        if state then
            tween(track, 0.18, { BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.1 }); tween(knob, 0.18, { Position = UDim2.new(1, -20, 0.5, -9) })
        else
            tween(track, 0.18, { BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2 }); tween(knob, 0.18, { Position = UDim2.new(0, 2, 0.5, -9) })
        end
        if not silent and callback then task.spawn(callback, state) end
    end
    local click = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(click.MouseButton1Click:Connect(function() state = not state; apply(false) end))
    apply(true)
    parent:SetAttribute("NextY", y + 42 + 10); updateCanvas(parent)
end

local function makeSlider(parent, text, minVal, maxVal, defVal, callback)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 52), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -130, 0, 18), Position = UDim2.new(0, 14, 0, 8), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 13, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local valLabel = new("TextLabel", { Size = UDim2.new(0, 100, 0, 18), Position = UDim2.new(1, -114, 0, 8), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = tostring(defVal), TextSize = 13, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Right }, row)
    local track = new("Frame", { Size = UDim2.new(1, -28, 0, 8), Position = UDim2.new(0, 14, 0, 34), BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, row)
    corner(track, 4); stroke(track, Color3.fromRGB(255, 255, 255), 0.6, 1)
    local ratio0 = math.clamp((defVal - minVal) / (maxVal - minVal), 0, 1)
    local fill = new("Frame", { Size = UDim2.new(ratio0, 0, 1, 0), BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0 }, track)
    corner(fill, 4); new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }) }, fill)
    local knob = new("Frame", { Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(ratio0, -9, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 2 }, track)
    corner(knob, 9); stroke(knob, Theme.accent, 0, 2)
    local function setRatio(r, fire)
        r = math.clamp(r, 0, 1); local v = minVal + (maxVal - minVal) * r
        fill.Size = UDim2.new(r, 0, 1, 0); knob.Position = UDim2.new(r, -9, 0.5, -9); valLabel.Text = string.format("%.1f", v)
        if fire and callback then task.spawn(callback, v) end
    end
    local dragging = false
    local hit = new("TextButton", { Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 0, 28), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; local m = UserInputService:GetMouseLocation(); setRatio((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local m = UserInputService:GetMouseLocation(); setRatio((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end))
    setRatio(ratio0, false); parent:SetAttribute("NextY", y + 52 + 10); updateCanvas(parent)
end

local function makeButton(parent, text, callback, danger)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("TextButton", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = danger and Theme.danger or Theme.itemBg, BackgroundTransparency = danger and 0.2 or Theme.itemTrans, BorderSizePixel = 0, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = danger and Color3.fromRGB(255, 255, 255) or Theme.text, AutoButtonColor = false }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), danger and 0.4 or 0.85, 1)
    trackConn(row.MouseEnter:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.1 or 0.75 }) end))
    trackConn(row.MouseLeave:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.2 or Theme.itemTrans }) end))
    trackConn(row.MouseButton1Click:Connect(function() local ok, err = pcall(callback); if not ok then warn(err) end end))
    parent:SetAttribute("NextY", y + 40 + 10); updateCanvas(parent)
end

--============================================================
-- 隐蔽功能逻辑
--============================================================
local State = { speed = 16, jump = 50, fly = false, noclip = false, infJump = false, esp = false, aimbot = false, magic = false }
local Fly = { enabled = false, bv = nil, speed = 50 }
local flyKeys = { W = false, A = false, S = false, D = false, Up = false, Down = false }
local noclipConn, infJumpConn, espConns = {}
local AimbotFOV = 120
local AimbotSmooth = 30
local AimbotTargetPart = "Head"

local function applyWalkSpeed(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = State.speed end end
local function applyJumpPower(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.UseJumpPower = true; hum.JumpPower = State.jump end end

-- Fly
trackConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not Fly.enabled then return end
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = true elseif k == Enum.KeyCode.A then flyKeys.A = true elseif k == Enum.KeyCode.S then flyKeys.S = true elseif k == Enum.KeyCode.D then flyKeys.D = true elseif k == Enum.KeyCode.Space then flyKeys.Up = true elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = true end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = false elseif k == Enum.KeyCode.A then flyKeys.A = false elseif k == Enum.KeyCode.S then flyKeys.S = false elseif k == Enum.KeyCode.D then flyKeys.D = false elseif k == Enum.KeyCode.Space then flyKeys.Up = false elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = false end
end))
trackConn(RunService.RenderStepped:Connect(function()
    if not Fly.enabled then return end
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not hrp or not Fly.bv or not workspace.CurrentCamera then return end
    local cam = workspace.CurrentCamera; local move = Vector3.new()
    if flyKeys.W then move += cam.CFrame.LookVector end; if flyKeys.S then move -= cam.CFrame.LookVector end
    if flyKeys.A then move -= cam.CFrame.RightVector end; if flyKeys.D then move += cam.CFrame.RightVector end
    if flyKeys.Up then move += Vector3.new(0, 1, 0) end; if flyKeys.Down then move -= Vector3.new(0, 1, 0) end
    if move.Magnitude > 0 then move = move.Unit * math.min(Fly.speed, 100) end
    Fly.bv.Velocity = move
end))
local function mountFly()
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if not hrp then return false end
    local old = hrp:FindFirstChild("SAHUB_FLY"); if old then old:Destroy() end
    Fly.bv = new("BodyVelocity", { Name = "SAHUB_FLY", MaxForce = Vector3.new(1e5, 1e5, 1e5), Velocity = Vector3.new() }, hrp)
    return true
end
local function setFly(state)
    Fly.enabled = state
    if state then if not mountFly() then task.delay(1, function() if Fly.enabled then mountFly() end end) end
    else if Fly.bv then Fly.bv:Destroy(); Fly.bv = nil end; for k in pairs(flyKeys) do flyKeys[k] = false end end
end

-- Noclip & InfJump
local function setNoclip(state)
    State.noclip = state
    if state then
        if noclipConn then return end
        noclipConn = trackConn(RunService.Stepped:Connect(function()
            local char = LP.Character; if not char then return end
            for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end
        end))
    else if noclipConn then noclipConn:Disconnect(); noclipConn = nil end end
end
local function setInfJump(state)
    State.infJump = state
    if state then
        if infJumpConn then return end
        infJumpConn = trackConn(UserInputService.JumpRequest:Connect(function() local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end))
    else if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end end
end

-- Voxel ESP
local chamsFolder = new("Folder", { Name = "Render" }, workspace)
local function attachESP(char)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            new("Highlight", { Name = "Visual", Adornee = part, FillColor = Theme.accent, FillTransparency = 0.6, OutlineColor = Color3.fromRGB(255, 255, 255), OutlineTransparency = 0 }, chamsFolder)
        end
    end
end
local function detachESP(char)
    if not char then return end
    for _, hl in ipairs(chamsFolder:GetChildren()) do
        if hl.Adornee and hl.Adornee:IsDescendantOf(char) then hl:Destroy() end
    end
end
local function setESP(state)
    State.esp = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then attachESP(p.Character); table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP))) end end
        table.insert(espConns, trackConn(Players.PlayerAdded:Connect(function(p) if p ~= LP then attachESP(p.Character); table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP))) end end)))
    else
        for _, c in ipairs(espConns) do if c.Connected then c:Disconnect() end end; espConns = {}
        for _, hl in ipairs(chamsFolder:GetChildren()) do hl:Destroy() end
    end
end

-- Voxel Aimbot
local function getTarget()
    local closest, shortest = nil, AimbotFOV
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
            local part = p.Character:FindFirstChild(AimbotTargetPart) or p.Character:FindFirstChild("HumanoidRootPart")
            if part then
                local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)).Magnitude
                    if dist < shortest then shortest = dist; closest = part end
                end
            end
        end
    end
    return closest
end

trackConn(RunService.RenderStepped:Connect(function()
    if State.aimbot then
        local target = getTarget()
        if target and workspace.CurrentCamera then
            local currentCF = workspace.CurrentCamera.CFrame
            local targetCF = CFrame.new(currentCF.Position, target.Position)
            local alpha = math.clamp(AimbotSmooth / 100, 0.01, 1)
            workspace.CurrentCamera.CFrame = currentCF:Lerp(targetCF, alpha)
        end
    end
end))

-- Magic Bullet
trackConn(RunService.Heartbeat:Connect(function()
    if State.magic then
        local target = getTarget()
        if target and (target.Position - (LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") and LP.Character.HumanoidRootPart.Position or Vector3.zero)).Magnitude < 150 then
            for _, obj in ipairs(workspace:GetChildren()) do
                if obj:IsA("BasePart") and (obj.Name:lower():find("bullet") or obj.Name:lower():find("projectile")) then
                    if obj.Position:Distance(target.Position) < 150 then
                        obj.CFrame = CFrame.new(obj.Position, target.Position)
                        obj.Velocity = (target.Position - obj.Position).Unit * 250
                    end
                end
            end
        end
    end
end))

--============================================================
-- 页面组装 (作者 -> 功能 -> 方块大战)
--============================================================

-- 1. 作者信息
local pageAuthor = createTab("author", "作者信息")
local authorCard = new("Frame", { Size = UDim2.new(1, 0, 0, 120), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, pageAuthor)
corner(authorCard, 12); stroke(authorCard, Color3.fromRGB(255, 255, 255), 0.85, 1)

local avatar = new("ImageLabel", { Size = UDim2.new(0, 72, 0, 72), Position = UDim2.new(0, 16, 0.5, -36), BackgroundColor3 = Color3.fromRGB(40, 45, 60), BorderSizePixel = 0, Image = AvatarImageId, ScaleType = Enum.ScaleType.Crop }, authorCard)
corner(avatar, 36); stroke(avatar, Color3.fromRGB(255, 255, 255), 0.4, 2)
new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零", TextSize = 32, TextColor3 = Theme.accent, ZIndex = 0 }, avatar)

new("TextLabel", { Size = UDim2.new(1, -110, 0, 26), Position = UDim2.new(0, 104, 0, 28), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零屿", TextSize = 20, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 20), Position = UDim2.new(0, 104, 0, 56), BackgroundTransparency = 1, Font = Theme.font, Text = "SA HUB 开发者", TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 18), Position = UDim2.new(0, 104, 0, 78), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = "版本 v1.0.0", TextSize = 12, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
pageAuthor:SetAttribute("NextY", 130)

local function makeInfoRow(parent, key, value, accent)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 38), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = key, TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, row)
    new("TextLabel", { Size = UDim2.new(0.58, -14, 1, 0), Position = UDim2.new(0.42, 0, 0, 0), BackgroundTransparency = 1, Font = accent and Theme.fontBold or Theme.fontSemi, Text = value, TextSize = 13, TextColor3 = accent or Theme.text, TextXAlignment = Enum.TextXAlignment.Right }, row)
    parent:SetAttribute("NextY", y + 38 + 10); updateCanvas(parent)
end

makeSection(pageAuthor, "详细列表")
makeInfoRow(pageAuthor, "昵称", "零屿", Theme.accent)
makeInfoRow(pageAuthor, "身份", "SA HUB 核心开发者")
makeInfoRow(pageAuthor, "脚本", "SA HUB")
makeInfoRow(pageAuthor, "版本", "v1.0.0", Theme.accent)
makeInfoRow(pageAuthor, "联系方式", "[待填写]")

-- 2. 基础功能
local pageMain = createTab("main", "基础功能")
makeSection(pageMain, "移动增强")
makeSlider(pageMain, "行走速度", 16, 200, State.speed, function(v) State.speed = v; applyWalkSpeed(LP.Character) end)
makeSlider(pageMain, "跳跃高度", 50, 300, State.jump, function(v) State.jump = v; applyJumpPower(LP.Character) end)
makeToggle(pageMain, "飞行模式 (WASD控制)", false, setFly)
makeSlider(pageMain, "飞行速度 (防封上限100)", 10, 100, Fly.speed, function(v) Fly.speed = v end)
makeToggle(pageMain, "穿墙模式", false, setNoclip)
makeToggle(pageMain, "无限跳跃", false, setInfJump)
makeSection(pageMain, "服务器操作")
makeButton(pageMain, "重新加入游戏", function() pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end)
makeButton(pageMain, "切换服务器 (防自动执行)", function()
    pcall(function()
        local res = game:GetService("HttpService"):JSONDecode(game:HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)))
        local list = {}
        for _, s in ipairs(res.data or {}) do if s.id ~= game.JobId and s.playing < s.maxPlayers then table.insert(list, s.id) end end
        if #list > 0 then
            if getgenv then getgenv().SA_HUB_AUTO_EXEC = false end
            if queue_on_teleport then queue_on_teleport("") end
            TeleportService:TeleportToPlaceInstance(game.PlaceId, list[math.random(1, #list)], LP)
        end
    end)
end, true)

-- 3. 方块大战
local pageVoxel = createTab("voxel", "方块大战")
makeSection(pageVoxel, "自瞄与追踪 (防封优化)")
makeToggle(pageVoxel, "平滑自瞄 (非硬锁)", false, function(v) State.aimbot = v end)
makeSlider(pageVoxel, "平滑度 (越小越快)", 1, 100, AimbotSmooth, function(v) AimbotSmooth = v end)
makeSlider(pageVoxel, "自瞄范围 (FOV)", 50, 500, AimbotFOV, function(v) AimbotFOV = v end)
makeToggle(pageVoxel, "魔法子弹追踪", false, function(v) State.magic = v end)

makeSection(pageVoxel, "视觉")
makeToggle(pageVoxel, "方块高亮透视", false, setESP)

switchTab("author")

--============================================================
-- 拖拽与弹窗
--============================================================
local function makeDraggable(frame, dragArea)
    local dragging, dragStart, startPos
    trackConn(dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
end

local dragArea = new("TextButton", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, win)
makeDraggable(win, dragArea)

local confirmGui = frosted(gui, 16, 0.05)
confirmGui.Size = UDim2.new(0, 280, 0, 140)
confirmGui.Position = UDim2.new(0.5, -140, 0.5, -70)
confirmGui.Visible = false
confirmGui.ZIndex = 100

new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 20), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "是否确定退出 SA HUB？", TextSize = 16, TextColor3 = Theme.text, ZIndex = 101 }, confirmGui)

local yesBtn = new("TextButton", { Size = UDim2.new(0, 100, 0, 36), Position = UDim2.new(0, 20, 0, 80), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.1, Text = "退出", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(yesBtn, 10); stroke(yesBtn, Color3.fromRGB(255, 255, 255), 0.2, 1)
local noBtn = new("TextButton", { Size = UDim2.new(0, 100, 0, 36), Position = UDim2.new(1, -120, 0, 80), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = 0.2, Text = "取消", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Theme.text, AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(noBtn, 10); stroke(noBtn, Color3.fromRGB(255, 255, 255), 0.4, 1)

trackConn(closeBtn.MouseButton1Click:Connect(function() confirmGui.Visible = true end))
trackConn(noBtn.MouseButton1Click:Connect(function() confirmGui.Visible = false end))

local island = new("Frame", { Size = UDim2.new(0, 100, 0, 32), Position = UDim2.new(0.5, -50, 0, 10), BackgroundColor3 = Theme.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0, Visible = false, ZIndex = 50 }, gui)
corner(island, 16); stroke(island, Theme.accent, 0.2, 1.5)
new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA HUB", TextSize = 14, TextColor3 = Theme.text, ZIndex = 51 }, island)
local islandDrag = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 52 }, island)

local isDraggingIsland = false
local startIslandPos, startIslandMouse, movedDist = nil, nil, 0

trackConn(islandDrag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingIsland = true; startIslandPos = island.Position; startIslandMouse = input.Position; movedDist = 0
    end
end))
trackConn(UserInputService.InputChanged:Connect(function(input)
    if isDraggingIsland and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - startIslandMouse
        movedDist = movedDist + math.abs(delta.X) + math.abs(delta.Y)
        island.Position = UDim2.new(startIslandPos.X.Scale, startIslandPos.X.Offset + delta.X, startIslandPos.Y.Scale, startIslandPos.Y.Offset + delta.Y)
    end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    if isDraggingIsland and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        isDraggingIsland = false
        if movedDist < 10 then island.Visible = false; win.Visible = true end
    end
end))
trackConn(minBtn.MouseButton1Click:Connect(function() win.Visible = false; island.Visible = true end))

--============================================================
-- 重生与清理
--============================================================
trackConn(LP.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    applyWalkSpeed(char); applyJumpPower(char)
    if Fly.enabled and char:FindFirstChild("HumanoidRootPart") then mountFly() end
    if State.esp then attachESP(char) end
end))
if LP.Character then applyWalkSpeed(LP.Character); applyJumpPower(LP.Character) end

local function destroy()
    for _, c in ipairs(GlobalConns) do if c.Connected then c:Disconnect() end end
    if noclipConn then noclipConn:Disconnect() end
    if infJumpConn then infJumpConn:Disconnect() end
    if Fly.bv then Fly.bv:Destroy() end
    if chamsFolder then chamsFolder:Destroy() end
    gui:Destroy()
    if getgenv then getgenv().SA_HUB_LOADED = nil end
end
if getgenv then getgenv().SA_HUB_DESTROY = destroy end

trackConn(yesBtn.MouseButton1Click:Connect(destroy))
trackConn(UserInputService.InputBegan:Connect(function(input, gp) if not gp and input.KeyCode == Enum.KeyCode.RightControl then win.Visible = not win.Visible; if win.Visible then island.Visible = false end end end))