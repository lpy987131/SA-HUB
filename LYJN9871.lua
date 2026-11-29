-- mini pro
function Notify(r0_14, r1_14, r2_14, r3_14)
  -- line: [0, 0] id: 14
  local r4_14 = game:GetService("StarterGui")
  if not r2_14 then
    if r2_14 ~= "" then
    end
  end
  r4_14:SetCore("SendNotification", r5_14)
  return
end
local r0_1 = loadstring(game:HttpGet("https://raw.githubusercontent.com/f20i30s40h/Library/main/LWUI"))
r0_1 = r0_1()
local r1_1 = r0_1:new("SA HUB")
local r2_1 = r1_1:Tab("当前公告", "16060333448")
local r3_1 = r2_1:section("本地信息", true)
local r4_1 = r2_1:section("关于作者", true)
local r5_1 = r1_1:Tab("主要", "16060333448")
local r6_1 = r5_1:section("玩家", true)
local r7_1 = r5_1:section("通用", true)
local r8_1 = r5_1:section("ESP", true)
local r9_1 = r5_1:section("其他", true)
local r10_1 = r5_1:section("UI设置", true)
local r11_1 = r1_1:Tab("驾驶帝国", "16060333448")
local r12_1 = r11_1:section("自动&刷钱", true)
local r13_1 = r1_1:Tab("伐木大亨2", "16060333448")
local r14_1 = r13_1:section("伐木大亨2", true)
local r15_1 = r1_1:Tab("鲨口求生2", "16060333448")
local r16_1 = r15_1:section("鲨口&求生", true)
local r17_1 = r1_1:Tab("doors", "16060333448")
local r18_1 = r17_1:section("主要", true)
local r19_1 = r1_1:Tab("力量传奇", "16060333448")
local r20_1 = r19_1:section("主要&功能", false)
local r21_1 = r19_1:section("自动收集", false)
local r22_1 = r19_1:section("跑步机", false)
local r23_1 = r19_1:section("岩石", false)
local r24_1 = r19_1:section("传送位置", false)
local r25_1 = r19_1:section("其他", false)
local r26_1 = r1_1:Tab("极速传奇", "16060333448")
local r27_1 = r26_1:section("自动&玩家", true)
local r28_1 = r26_1:section("传送位置", true)
local r29_1 = r1_1:Tab("忍者传奇", "16060333448")
local r30_1 = r29_1:section("自动&模式", true)
local r31_1 = r29_1:section("传送位置", true)
local r32_1 = r1_1:Tab("监狱人生", "16060333448")
local r33_1 = r32_1:section("整合", true)
local r34_1 = r32_1:section("监狱&主要", false)
local r35_1 = r32_1:section("身份", false)
local r36_1 = r32_1:section("其他", false)
local r37_1 = r32_1:section("传送地点", false)
local r38_1 = r1_1:Tab("战斗勇士", "16060333448")
local r39_1 = r38_1:section("主要", true)
local r40_1 = r1_1:Tab("自然灾害", "16060333448")
local r41_1 = r40_1:section("自然灾害", true)
local r42_1 = r1_1:Tab("Evade", "16060333448")
local r43_1 = r42_1:section("脚本", true)
local r44_1 = r1_1:Tab("新更", "16060333448")
local r45_1 = r44_1:section("新更", true)
local r46_1 = r44_1:section("实用工具", true)
local r47_1 = r1_1:Tab("其他脚本", "16060333448")
local r48_1 = r47_1:section("整合脚本", true)
local r49_1 = r47_1:section("特殊脚本", true)
local r50_1 = r1_1:Tab("视觉", "16060333448")
local r51_1 = r50_1:section("视觉效果", true)
local r52_1 = r50_1:section("光影", true)
local r53_1 = r1_1:Tab("俄亥俄州", "16060333448")
local r54_1 = r53_1:section("自动模式", true)
local r55_1 = r1_1:Tab("FE", "16060333448")
local r56_1 = r55_1:section("FE", true)
local r57_1 = r1_1:Tab("作者通告", "16060333448")
local r58_1 = r57_1:section("公告", true)
local r59_1 = r1_1:Tab("其他注入器", "16060333448")
local r60_1 = r59_1:section("注入器整合", true)
local r61_1 = r1_1:Tab("火箭发射模拟", "16060333448")
local r62_1 = r61_1:section("主要", true)
local r63_1 = r1_1:Tab("超级大力士", "16060333448")
local r64_1 = r63_1:section("主要的", true)
local r65_1 = r63_1:section("其他", true)
local r66_1 = r63_1:section("位置传送", true)
local r67_1 = r1_1:Tab("战争大亨", "16060333448")
local r68_1 = r67_1:section("主要", true)
local r69_1 = r67_1:section("其他", true)
local r70_1 = r67_1:section("传送位置", true)
local r71_1 = r1_1:Tab("巴掌模拟器", "16060333448")
local r72_1 = r71_1:section("整合", true)
local r73_1 = r1_1:Tab("合并滴管", "16060333448")
local r74_1 = r73_1:section("整合", true)
local r75_1 = r1_1:Tab("河北唐县", "16060333448")
local r76_1 = r75_1:section("主要", true)
local r78_1 = identifyexecutor()
r3_1:Label("当前用户名: " .. game.Players.LocalPlayer.Name)
r3_1:Label("当前用户ID:" .. game.Players.LocalPlayer.UserId)
r3_1:Label("当前注入器: " .. r78_1)
r3_1:Label("当前服务器ID: " .. game.GameId)
r4_1:Label("作者 默 fa")
r4_1:Label("作者qq 1826649340")
r4_1:Label("请勿倒卖")
local r83_1 = function()
  -- line: [0, 0] id: 27
  setclipboard("1070137713")
  return
end
r4_1:Button("复制QQ群", r83_1)
local r80_1 = function(r0_246)
  -- line: [0, 0] id: 246
  game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = r0_246
  return
end
local r89_1 = function(r0_283)
  -- line: [0, 0] id: 283
  upval_0(r0_283)
  return
end
r6_1:Slider("行走速度-默认 16", "WalkSpeed", game.Players.LocalPlayer.Character.Humanoid.WalkSpeed, 16, 400, false, r89_1)
local r81_1 = function(r0_171)
  -- line: [0, 0] id: 171
  game.Players.LocalPlayer.Character.Humanoid.JumpPower = r0_171
  return
end
local r90_1 = function(r0_188)
  -- line: [0, 0] id: 188
  upval_0(r0_188)
  return
end
r6_1:Slider("跳跃高度-默认 50", "JumpPower", game.Players.LocalPlayer.Character.Humanoid.JumpPower, 50, 400, false, r90_1)
local r87_1 = function(r0_161)
  -- line: [0, 0] id: 161
  local r2_161 = function()
    -- line: [0, 0] id: 162
    local r0_162 = task.wait()
    if not r0_162 then
      game.Workspace.Gravity = upval_0
    end
    return
  end
  spawn(r2_161)
  return
end
r6_1:Textbox("重力设置", "Gravity", "输入", r87_1)
local r87_1 = function(r0_56)
  -- line: [0, 0] id: 56
  local r2_56 = function()
    -- line: [0, 0] id: 57
    local r0_57 = task.wait()
    if not r0_57 then
      if not upval_0 then
        local r1_57 = Color3.new(1, 1, 1)
        game.Lighting.Ambient = r1_57
      end
      r1_57 = Color3.new(0, 0, 0)
      game.Lighting.Ambient = r1_57
    end
    return
  end
  pcall(r2_56)
  return
end
r6_1:Toggle("夜视", "Light", false, r87_1)
local r82_1 = game:GetService("Players")
r83_1 = game:GetService("Workspace")
local r84_1 = game:GetService("RunService")
local r87_1 = function(r0_127)
  -- line: [0, 0] id: 127
  upval_0 = r0_127
  if not r0_127 then
    local r3_127 = function()
      -- line: [0, 0] id: 128
      local r0_128, r1_128, r2_128 = ipairs(upval_0:GetPlayers())
      if not r4_128.Character then
        local r6_128, r7_128, r8_128 = ipairs(r4_128.Character:GetDescendants())
        local r11_128 = r10_128:IsA("BasePart")
        if not r11_128 then
          r10_128.CanCollide = false
        end
        for r9_128, r10_128 in r6_128 do
        end
        for r3_128, r4_128 in r0_128 do
          return
    end
    local r1_127 = upval_2.Stepped:Connect(r3_127)
    upval_1 = r1_127
  end
  if not upval_1 then
    upval_1:Disconnect()
    upval_1 = nil
  end
  return
end
local r93_1 = function(r0_210)
  -- line: [0, 0] id: 210
  upval_0(r0_210)
  return
end
r6_1:Toggle("穿墙", "NoClip", false, r93_1)
local r91_1 = function()
  -- line: [0, 0] id: 60
  local r0_60 = game:GetService("Players")
  r0_60 = r0_60:GetChildren()
  local r1_60 = game:GetService("RunService")
  local r2_60 = Instance.new("Highlight")
  r2_60.Name = "Highlight"
  local r3_60, r4_60, r5_60 = pairs(r0_60)
end
wait()
if not r7_60.Character then
  local r8_60 = r7_60.Character:FindFirstChild("HumanoidRootPart")
  r8_60 = r8_60:FindFirstChild("Highlight")
  if r8_60 then
    r8_60 = r2_60:Clone()
    r8_60.Adornee = r7_60.Character
    local r9_60 = r7_60.Character:FindFirstChild("HumanoidRootPart")
    r8_60.Parent = r9_60
    r8_60.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    r8_60.Name = "Highlight"
  end
  for r6_60, r7_60 in r3_60 do
    local r5_60 = function(r0_63)
      -- line: [0, 0] id: 63
    end
    wait()
    if not r0_63.Character then
      local r1_63 = r0_63.Character:FindFirstChild("HumanoidRootPart")
      r1_63 = r1_63:FindFirstChild("Highlight")
      if r1_63 then
        r1_63 = upval_0:Clone()
        r1_63.Adornee = r0_63.Character
        local r2_63 = r0_63.Character:FindFirstChild("HumanoidRootPart")
        r1_63.Parent = r2_63
        r1_63.Name = "Highlight"
      end
      return
    end
    game.Players.PlayerAdded:Connect(r5_60)
    local r5_60 = function(r0_62)
      -- line: [0, 0] id: 62
      local r1_62 = r0_62.Character:FindFirstChild("HumanoidRootPart")
      r1_62.Highlight:Destroy()
      return
    end
    game.Players.PlayerRemoving:Connect(r5_60)
    local r5_60 = function()
      -- line: [0, 0] id: 61
      local r0_61, r1_61, r2_61 = pairs(upval_0)
    end
    wait()
    if not r4_61.Character then
      local r5_61 = r4_61.Character:FindFirstChild("HumanoidRootPart")
      r5_61 = r5_61:FindFirstChild("Highlight")
      if r5_61 then
        r5_61 = upval_1:Clone()
        r5_61.Adornee = r4_61.Character
        local r6_61 = r4_61.Character:FindFirstChild("HumanoidRootPart")
        r5_61.Parent = r6_61
        r5_61.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        r5_61.Name = "Highlight"
        task.wait()
      end
      for r3_61, r4_61 in r0_61 do
        return
    end
    r1_60.Heartbeat:Connect(r5_60)
    return
end
r6_1:Button("透视", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 177
  local r0_177 = loadstring(game:HttpGet("https://gist.githubusercontent.com/skid123skidlol/cd0d2dce51b3f20ad1aac941da06a1a1/raw/f58b98cce7d51e53ade94e7bb460e4f24fb7e0ff/%257BFE%257D%2520Invisible%2520Tool%2520(can%2520hold%2520tools)", true))
  r0_177()
  return
end
r6_1:Button("隐身道具", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 105
  local r0_105 = loadstring(game:HttpGet("https://pastebin.com/raw/uw2P2fbY"))
  r0_105()
  return
end
r7_1:Button("最强透视", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 38
  local r0_38 = loadstring(game:HttpGet("https://pastebin.com/raw/0DjWRXBY"))
  r0_38()
  return
end
r7_1:Button("落叶飞行", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 44
  local r0_44 = loadstring(game:HttpGet("https://pastebin.com/raw/zqyDSUWX"))
  r0_44()
  return
end
r7_1:Button("甩人", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 256
  local r0_256 = loadstring(game:HttpGet("https://pastebin.com/raw/9fFu43FF"))
  r0_256()
  return
end
r7_1:Button("反挂机", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 243
  local r0_243 = loadstring(game:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt"))
  r0_243()
  return
end
r7_1:Button("铁拳", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 65
  local r0_65 = loadstring(game:HttpGet("https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt"))
  r0_65()
  return
end
r7_1:Button("键盘", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 2
  local r0_2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui", true))
  r0_2()
  return
end
r7_1:Button("动画中心", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 178
  game.Players.LocalPlayer.Character.Humanoid.Health = 0
  return
end
r7_1:Button("重置-玩家", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 92
  game.Players.LocalPlayer.Character.Humanoid.Health = 99
  wait(1)
  return
end
r7_1:Button("循环-恢复血量", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 232
  local r0_232 = loadstring(game:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))
  r0_232()
  return
end
r7_1:Button("爬墙", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 31
  local r0_31 = game:GetService("Players")
  local r6_31 = r0_31.LocalPlayer:GetMouse()
  local r7_31 = function()
    -- line: [0, 0] id: 34
    local r2_34, r3_34, r4_34 = pairs(upval_0:GetPlayers())
    if r6_34 ~= upval_1 then
      if r6_34.Team ~= upval_1.Team then
        if not r6_34.Character then
          local r7_34 = upval_2(r6_34.Character, "Torso")
          if not r7_34 then
            local r8_34, r9_34 = upval_3(upval_4, r7_34.Position)
            if not r9_34 then
              local r10_34 = upval_5(r8_34.X, r8_34.Y)
              local r11_34 = upval_5(upval_6.X, upval_6.Y)
              if r10_34 - r11_34.Magnitude < math.huge then
              end
            end
          end
        end
      end
    end
    for r5_34, r6_34 in r2_34 do
      return r6_34.Character
  end
  ClosestChar = r7_31
  r7_31 = getrawmetatable(game)
  setreadonly(r7_31, false)
  local r10_31 = function(r0_32, ...)
    -- line: [0, 0] id: 32
    local r2_32 = getnamecallmethod()
    if r2_32 == "FindPartOnRay" then
      local r3_32 = checkcaller()
      if r3_32 then
        local r4_32 = getfenv(0)
        r3_32 = tostring(r4_32.script)
        if r3_32 == "GunInterface" then
          r3_32 = ClosestChar()
          if not r3_32 then
            return r3_32.Torso, r3_32.Torso.Position
          end
        end
      end
    end
    return upval_0()
    return 
  end
  local r9_31 = newcclosure(r10_31)
  r7_31.__namecall = r9_31
  setreadonly(r7_31, true)
  r9_31 = game:GetService("VirtualUser")
  local r12_31 = function()
    -- line: [0, 0] id: 33
    local r2_33 = upval_0:Button2Down(0)
    upval_0:Button2Down(upval_0, r2_33, workspace.CurrentCamera.CFrame)
    wait(1)
    r2_33 = upval_0:Button2Up(0)
    upval_0:Button2Up(upval_0, r2_33, workspace.CurrentCamera.CFrame)
    return
  end
  r0_31.LocalPlayer.Idled:Connect(r12_31)
  return
end
r7_1:Button("子弹追踪", r91_1)
local r91_1 = function()
  -- line: [0, 0] id: 254
  local r0_254 = loadstring(game:HttpGet("https://pastebin.com/raw/63T0fkBm"))
  r0_254()
  return
end
r7_1:Button("飞车", r91_1)
local r93_1 = function(r0_5)
  -- line: [0, 0] id: 5
  if not r0_5 then
    local r1_5 = game:GetService("UserInputService")
    local r3_5 = function()
      -- line: [0, 0] id: 6
      local r0_6 = game:GetService("Players")
      r0_6 = r0_6.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
      r0_6:ChangeState("Jumping")
      return
    end
    r1_5.JumpRequest:connect(r3_5)
  end
  return
end
r7_1:Toggle("无限跳", "IJ", false, r93_1)
r89_1 = Vector3.new(0, 3, 0)
r90_1 = game:GetService("Players")
r91_1 = game:GetService("RunService")
local r92_1 = function(r0_10)
  -- line: [0, 0] id: 10
  if r0_10.Character then
    return
  end
  local r2_10 = r0_10.Character:FindFirstChild("NameLabel")
  if not r2_10 then
    r2_10.TextLabel.Text = r0_10.Name
  end
  local r3_10 = Instance.new("BillboardGui")
  r3_10.Name = "NameLabel"
  local r4_10 = UDim2.new(0, 100, 0, 20)
  r3_10.Size = r4_10
  r3_10.StudsOffset = upval_0
  r3_10.AlwaysOnTop = true
  r3_10.MaxDistance = 100
  r4_10 = Instance.new("TextLabel", r3_10)
  r4_10.Name = "TextLabel"
  r4_10.Text = r0_10.Name
  local r5_10 = UDim2.new(1, 0, 1, 0)
  r4_10.Size = r5_10
  r5_10 = Color3.fromRGB(0, 255, 0)
  r4_10.TextColor3 = r5_10
  r4_10.BackgroundTransparency = 1
  r4_10.Font = Enum.Font.SourceSansBold
  r4_10.TextSize = 14
  r4_10.TextStrokeTransparency = 0.75
  r5_10 = Color3.new(0, 0, 0)
  r4_10.TextStrokeColor3 = r5_10
  r3_10.Parent = r0_10.Character
  return
end
local r93_1 = function(r0_80)
  -- line: [0, 0] id: 80
  local r1_80 = upval_0:GetPlayerFromCharacter(r0_80)
  if not r1_80 then
    upval_1(r1_80)
  end
  return
end
local r94_1 = function(r0_116)
  -- line: [0, 0] id: 116
  local r3_116 = function(r0_117)
    -- line: [0, 0] id: 117
    upval_0(r0_117)
    return
  end
  r0_116.CharacterAdded:Connect(r3_116)
  local r3_116 = function(r0_118)
    -- line: [0, 0] id: 118
    local r1_118 = r0_118:FindFirstChild("NameLabel")
    if not r1_118 then
      r1_118:Destroy()
    end
    return
  end
  r0_116.CharacterRemoving:Connect(r3_116)
  if not r0_116.Character then
    upval_0(r0_116.Character)
  end
  return
end
local r95_1 = function(r0_9)
  -- line: [0, 0] id: 9
  if not r0_9.Character then
    local r2_9 = r0_9.Character:FindFirstChild("NameLabel")
    if not r2_9 then
      r2_9:Destroy()
    end
  end
  return
end
local r101_1 = function(r0_41)
  -- line: [0, 0] id: 41
  if not r0_41 then
    upval_0 = true
    local r1_41, r2_41, r3_41 = ipairs(upval_1:GetPlayers())
    upval_2(r5_41)
    for r4_41, r5_41 in r1_41 do
      upval_1.PlayerAdded:Connect(upval_2)
      upval_1.PlayerRemoving:Connect(upval_3)
      if not upval_1.LocalPlayer then
        if not upval_1.LocalPlayer.Character then
          local r2_41, r3_41, r4_41 = ipairs(upval_1:GetPlayers())
          if not upval_2.Character then
            upval_4(upval_2)
          end
          for r5_41, r6_41 in r2_41 do
          end
        end
        local r4_41 = function()
          -- line: [0, 0] id: 42
          if not upval_0 then
            local r0_42, r1_42, r2_42 = ipairs(upval_1:GetPlayers())
            if not r4_42.Character then
              upval_2(r4_42)
            end
            for r3_42, r4_42 in r0_42 do
            end
            return
        end
        upval_5.Heartbeat:Connect(r4_41)
      end
      upval_0 = false
      local r1_41, r2_41, r3_41 = ipairs(upval_1:GetPlayers())
      upval_3(r5_41)
      for r4_41, r5_41 in r1_41 do
        upval_5:UnbindFromRenderStep("move")
        return
end
r8_1:Toggle("ESP 显示名字", "AMG", false, r101_1)
local r99_1 = function()
  -- line: [0, 0] id: 273
  local r0_273 = loadstring(game:HttpGet("https://raw.githubusercontent.com/krlpl/dfhj/main/%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0.txt"))
  r0_273()
  return
end
r9_1:Button("死亡笔记", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 242
  local r0_242 = game:GetService("CoreGui")
  r0_242["frosty is cute"]:Destroy()
  return
end
r10_1:Button("摧毁UI", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 40
  local r0_40 = loadstring(game:HttpGet("https://raw.githubusercontent.com/cool83birdcarfly02six/Lightux/main/README.md", true))
  r0_40()
  return
end
r12_1:Button("自动刷钱", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 265
  local r0_265 = loadstring(game:HttpGet("https://raw.githubusercontent.com/frencaliber/LuaWareLoader.lw/main/luawareloader.wtf"))
  r0_265()
  return
end
r14_1:Button("伐木大亨2", r99_1)
local r101_1 = function(r0_282)
  -- line: [0, 0] id: 282
  local r1_282 = game:GetService("ReplicatedStorage")
  r1_282.EventsFolder.BoatSelection.UpdateHostBoat:FireServer(r0_282)
  return
end
r16_1:Dropdown("选择船只", "FreeBoat", {
  "未知",
  "未知",
  "摩托艇",
  "摩托艇",
  "独角兽挺",
  "摩托艇",
  "红马林鱼",
  "单栀帆船",
  "拖船",
  "小船摩托艇",
  "摩托艇甜甜圈",
  "马林鱼",
  "管船",
  "渔船",
  "维京船",
  "小木帆船",
  "红顶摩托艇",
  "双体船",
  "战舰",
  "旅游船",
  "鸭子船",
  "派对船",
  "军事潜艇",
  "姜饼蒸汽船",
  "雪橇2022",
  "雪地摩托艇",
  "游轮",
}, r101_1)
local r99_1 = function()
  -- line: [0, 0] id: 165
  local r0_165 = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Misc%20Scripts/sharkbite2.lua", true))
  r0_165()
  return
end
r16_1:Button("自动杀鲨鱼", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 8
  local r0_8 = loadstring(game:HttpGet("https://pastebin.com/raw/MJJSMsYB"))
  r0_8()
  return
end
r18_1:Button("落叶doors", r99_1)
local r101_1 = function(r0_46)
  -- line: [0, 0] id: 46
  isAutoRunning = r0_46
  if not isAutoRunning then
    if not isAutoRunning then
      wait(2)
      local r1_46 = game:GetService("ReplicatedStorage")
      r1_46.rEvents.brawlEvent:FireServer("joinBrawl")
    end
  end
  return
end
r20_1:Toggle("自动比赛", "AR", false, r101_1)
local r101_1 = function(r0_198)
  -- line: [0, 0] id: 198
  local r1_198 = game:GetService("Players")
  if not r0_198 then
    if not r1_198.LocalPlayer.Character then
      local r4_198 = Instance.new("Part", workspace)
      local r5_198 = Vector3.new(500, 20, 530.1)
      r4_198.Size = r5_198
      r5_198 = Vector3.new(0, 100000, 133.15)
      r4_198.Position = r5_198
      r4_198.CanCollide = true
      r4_198.Anchored = true
    end
    if not r0_198 then
      wait()
      if not r1_198.LocalPlayer.Character then
        local r7_198 = Vector3.new(0, 50, 0)
        r1_198.LocalPlayer.Character.HumanoidRootPart.CFrame = r4_198.CFrame + r7_198
        local r5_198, r6_198, r7_198 = ipairs(r1_198.LocalPlayer.Backpack:GetChildren())
        local r10_198 = 50:IsA("Tool")
        if not r10_198 then
          if 50.Name == "Weight" then
            50.Parent = r1_198.LocalPlayer.Character
          end
        end
        for r8_198, r9_198 in r5_198 do
          r1_198.LocalPlayer.muscleEvent:FireServer("rep")
        end
        if not r1_198.LocalPlayer.Character then
          if not r1_198.LocalPlayer.Character.HumanoidRootPart.Position then
            r6_198 = CFrame.new(r1_198.LocalPlayer.Character.HumanoidRootPart.Position)
            r1_198.LocalPlayer.Character.HumanoidRootPart.CFrame = r6_198
          end
        end
        r4_198:Destroy()
      end
    end
    return
end
r20_1:Toggle("自动举哑铃", "ATYL", false, r101_1)
local r101_1 = function(r0_39)
  -- line: [0, 0] id: 39
  local r1_39 = game:GetService("Players")
  if not r0_39 then
    if not r1_39.LocalPlayer.Character then
      local r4_39 = Instance.new("Part", workspace)
      local r5_39 = Vector3.new(500, 20, 530.1)
      r4_39.Size = r5_39
      r5_39 = Vector3.new(0, 100000, 133.15)
      r4_39.Position = r5_39
      r4_39.CanCollide = true
      r4_39.Anchored = true
    end
    if not r0_39 then
      wait()
      if not r1_39.LocalPlayer.Character then
        local r7_39 = Vector3.new(0, 50, 0)
        r1_39.LocalPlayer.Character.HumanoidRootPart.CFrame = r4_39.CFrame + r7_39
        local r5_39, r6_39, r7_39 = ipairs(r1_39.LocalPlayer.Backpack:GetChildren())
        local r10_39 = 50:IsA("Tool")
        if not r10_39 then
          if 50.Name == "Pushups" then
            50.Parent = r1_39.LocalPlayer.Character
          end
        end
        for r8_39, r9_39 in r5_39 do
          r1_39.LocalPlayer.muscleEvent:FireServer("rep")
        end
        if not r1_39.LocalPlayer.Character then
          if not r1_39.LocalPlayer.Character.HumanoidRootPart.Position then
            r6_39 = CFrame.new(r1_39.LocalPlayer.Character.HumanoidRootPart.Position)
            r1_39.LocalPlayer.Character.HumanoidRootPart.CFrame = r6_39
          end
        end
        r4_39:Destroy()
      end
    end
    return
end
r20_1:Toggle("自动俯卧撑", "ATFWC", false, r101_1)
local r101_1 = function(r0_180)
  -- line: [0, 0] id: 180
  if not r0_180 then
    local r1_180 = Instance.new("Part", upval_0)
    local r2_180 = Vector3.new(10, 10, 10)
    r1_180.Size = r2_180
    r2_180 = Vector3.new(0, 100, 0)
    r1_180.Position = r2_180
    r1_180.Anchored = true
    r1_180.CanCollide = false
    if not r0_180 then
      wait(0.1)
      local r3_180 = game:GetService("Workspace")
      local r2_180, r3_180, r4_180 = ipairs(r3_180:GetChildren())
      local r7_180 = r6_180:IsA("Part")
      if not r7_180 then
        if r6_180.Name == "Collectible" then
          r7_180 = game:GetService("Players")
          local r9_180 = Vector3.new(0, 3, 0)
          r7_180.LocalPlayer.Character.HumanoidRootPart.CFrame = r6_180.CFrame + r9_180
          wait(0.5)
          r6_180:Destroy()
        end
      end
      for r5_180, r6_180 in r2_180 do
      end
      r1_180:Destroy()
    end
    return
end
r20_1:Toggle("自动收集物品", "AutoCollect", false, r101_1)
local r101_1 = function(r0_81)
  -- line: [0, 0] id: 81
  if not r0_81 then
    local r1_81 = Instance.new("Part", upval_0)
    local r2_81 = Vector3.new(1, 1, 1)
    r1_81.Size = r2_81
    r2_81 = Vector3.new(0, 100000, 133.15)
    r1_81.Position = r2_81
    r1_81.Anchored = true
    r1_81.CanCollide = false
    if not r0_81 then
      wait()
      r2_81 = game:GetService("Players")
      local r4_81 = Vector3.new(0, 50, 0)
      r2_81.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_81.CFrame + r4_81
      local r3_81 = game:GetService("Players")
      local r2_81, r3_81, r4_81 = ipairs(r3_81.LocalPlayer.Backpack:GetChildren())
      local r7_81 = 50:IsA("Tool")
      if not r7_81 then
        if 50.Name == "Handstands" then
          r7_81 = game:GetService("Players")
          50.Parent = r7_81.LocalPlayer.Character
        end
      end
      for r5_81, r6_81 in r2_81 do
        r2_81 = game:GetService("Players")
        r2_81.LocalPlayer.muscleEvent:FireServer("rep")
      end
      r1_81:Destroy()
    end
    return
end
r20_1:Toggle("自动倒立身体", "ATDL", false, r101_1)
local r101_1 = function(r0_298)
  -- line: [0, 0] id: 298
  if not r0_298 then
    local r1_298 = Instance.new("Part", upval_0)
    local r2_298 = Vector3.new(500, 20, 530.1)
    r1_298.Size = r2_298
    r2_298 = Vector3.new(0, 100000, 133.15)
    r1_298.Position = r2_298
    r1_298.Anchored = true
    r1_298.CanCollide = true
    if not r0_298 then
      wait()
      r2_298 = game:GetService("Players")
      local r4_298 = Vector3.new(0, 50, 0)
      r2_298.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_298.CFrame + r4_298
      local r3_298 = game:GetService("Players")
      local r2_298, r3_298, r4_298 = ipairs(r3_298.LocalPlayer.Backpack:GetChildren())
      if 50.ClassName == "Tool" then
        if 50.Name ~= "Handstands" then
          if 50.Name ~= "Situps" then
            if 50.Name ~= "Pushups" then
              if 50.Name == "Weight" then
              end
            end
          end
          local r7_298 = 50:FindFirstChildOfClass("NumberValue")
          r7_298.Value = 0
        end
        wait()
        r7_298 = game:GetService("Players")
        r7_298 = r7_298.LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
        if not r7_298 then
          r7_298 = game:GetService("Players")
          r7_298 = r7_298.LocalPlayer.Character:WaitForChild("Humanoid")
          r7_298:EquipTool(50)
          r7_298 = game:GetService("Players")
          r7_298.LocalPlayer.muscleEvent:FireServer("rep")
        end
      end
      for r5_298, r6_298 in r2_298 do
      end
      r1_298:Destroy()
    end
    return
end
r20_1:Toggle("自动锻炼", "ATAAA", false, r101_1)
local r101_1 = function(r0_43)
  -- line: [0, 0] id: 43
  if not r0_43 then
    local r1_43 = game:GetService("ReplicatedStorage")
    r1_43.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
    wait()
  end
  return
end
r21_1:Toggle("自动重生", "ATRE", false, r101_1)
local r99_1 = function()
  -- line: [0, 0] id: 96
  local r2_96 = game:GetService("ReplicatedStorage")
  local r1_96, r2_96, r3_96 = pairs(r2_96.chestRewards:GetDescendants())
  if r5_96.Name ~= "Light Karma Chest" then
    if r5_96.Name ~= "Evil Karma Chest" then
      table.insert(r0_96, r5_96.Name)
    end
  end
  for r4_96, r5_96 in r1_96 do
    for r4_96 = 1, #r0_96, 1 do
      wait(2)
      r5_96 = game:GetService("ReplicatedStorage")
      r5_96.rEvents.checkChestRemote:InvokeServer(r0_96["ReplicatedStorage"])
    end
    return
end
r21_1:Button("收集宝石", r99_1)
local r101_1 = function(r0_35)
  -- line: [0, 0] id: 35
  local r1_35 = getgenv()
  r1_35.PPJ10 = r0_35
  r1_35 = getgenv()
  if not r1_35.PPJ10 then
    wait()
    r1_35 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
    r1_35.WalkSpeed = 10
    r1_35 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    local r2_35 = CFrame.new(238.671112, 5.40315914, 387.713165, -0.0160072874, -2.90710176e-008, -0.99987185, -3.3434191e-009, 1, -2.90212157e-008, 0.99987185, 2.87843993e-009, -0.0160072874)
    r1_35.CFrame = r2_35
    r1_35 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    r2_35 = game:GetService("RunService")
    local r3_35 = game:GetService("Players")
    local r5_35 = function()
      -- line: [0, 0] id: 37
      if not upval_0.Character then
        local r0_37 = upval_0.Character:FindFirstChildOfClass("Humanoid")
        if not r0_37 then
          local r3_37 = r0_37:Move(0, -1)
          r0_37:Move(r0_37, r3_37, true)
        end
      end
      return
    end
    r2_35:BindToRenderStep("move", Enum.RenderPriority.Character.Value + 1, r5_35)
  end
  r1_35 = getgenv()
  if r1_35.PPJ10 then
    r1_35 = game:GetService("RunService")
    r2_35 = game:GetService("Players")
    local r4_35 = function()
      -- line: [0, 0] id: 36
      if not upval_0.Character then
        local r0_36 = upval_0.Character:FindFirstChildOfClass("Humanoid")
        if not r0_36 then
          local r3_36 = r0_36:Move(0, -1)
          r0_36:Move(r0_36, r3_36, true)
        end
      end
      return
    end
    r1_35:UnbindFromRenderStep("move")
  end
  return
end
r22_1:Toggle("沙滩跑步机10", "PPJ10", false, r101_1)
local r101_1 = function(r0_68)
  -- line: [0, 0] id: 68
  if 2000 <= game.Players.LocalPlayer.Agility.Value then
    local r1_68 = getgenv()
    r1_68.PPJ2000 = r0_68
    r1_68 = getgenv()
    if not r1_68.PPJ2000 then
      wait()
      r1_68 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
      r1_68.WalkSpeed = 10
      r1_68 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_68 = CFrame.new(-3005.37866, 14.3221855, -464.697876, -0.015773816, -1.38508964e-008, 0.999875605, -5.13225586e-008, 1, 1.30429667e-008, -0.999875605, -5.11104332e-008, -0.015773816)
      r1_68.CFrame = r2_68
      r1_68 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_68 = function()
        -- line: [0, 0] id: 69
        if not game.Players.LocalPlayer.Character then
          local r0_69 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
          if not r0_69 then
            local r3_69 = r0_69:Move(0, -1)
            r0_69:Move(r0_69, r3_69, true)
          end
        end
        return
      end
      local r3_68 = game:GetService("RunService")
      r3_68:BindToRenderStep("move", Enum.RenderPriority.Character.Value + 1, r2_68)
    end
    return
  end
  r1_68 = getgenv()
  if r1_68.PPJ2000 then
    r1_68 = game:GetService("RunService")
    r1_68:UnbindFromRenderStep("move")
  end
  return
end
r22_1:Toggle("健身房跑步机2000", "PPJ2000", false, r101_1)
local r101_1 = function(r0_88)
  -- line: [0, 0] id: 88
  if 2000 <= game.Players.LocalPlayer.Agility.Value then
    local r1_88 = getgenv()
    r1_88.SHPPJ2000 = r0_88
    r1_88 = getgenv()
    if not r1_88.SHPPJ2000 then
      wait()
      r1_88 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
      r1_88.WalkSpeed = 10
      r1_88 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_88 = CFrame.new(2571.23706, 15.6896839, 898.650391, 0.999968231, 2.23868635e-009, -0.00797206629, -1.73198844e-009, 1, 6.35660768e-008, 0.00797206629, -6.3550246e-008, 0.999968231)
      r1_88.CFrame = r2_88
      r1_88 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      r2_88 = game:GetService("RunService")
      local r3_88 = game:GetService("Players")
      local r9_88 = function()
        -- line: [0, 0] id: 90
        if not upval_0.Character then
          local r0_90 = upval_0.Character:WaitForChild("Humanoid")
          if not r0_90 then
            local r3_90 = r0_90:Move(0, -1)
            r0_90:Move(r0_90, r3_90, true)
          end
        end
        return
      end
      r2_88:BindToRenderStep("move", Enum.RenderPriority.Character.Value + 1, r9_88)
    end
  end
  r1_88 = getgenv()
  if r1_88.SHPPJ2000 then
    r1_88 = game:GetService("RunService")
    r2_88 = game:GetService("Players")
    local r8_88 = function()
      -- line: [0, 0] id: 89
      if not upval_0.Character then
        local r0_89 = upval_0.Character:FindFirstChild("Humanoid")
        if not r0_89 then
          local r3_89 = r0_89:Move(0, -1)
          r0_89:Move(r0_89, r3_89, true)
        end
      end
      return
    end
    r1_88:UnbindFromRenderStep("move", Enum.RenderPriority.Character.Value + 1, r8_88)
  end
  return
end
r22_1:Toggle("神话健身房跑步机2000", "SHPPJ2000", false, r101_1)
local r101_1 = function(r0_181)
  -- line: [0, 0] id: 181
  if 3500 <= game.Players.LocalPlayer.Agility.Value then
    local r1_181 = getgenv()
    r1_181.YHPPJ3500 = r0_181
    r1_181 = getgenv()
    if not r1_181.YHPPJ3500 then
      wait()
      r1_181 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
      r1_181.WalkSpeed = 10
      r1_181 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_181 = CFrame.new(-7077.79102, 29.6702118, -1457.59961, -0.0322036594, -3.31122768e-010, 0.99948132, -6.44344267e-009, 1, 1.23684493e-010, -0.99948132, -6.43611742e-009, -0.0322036594)
      r1_181.CFrame = r2_181
      r1_181 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      r2_181 = game:GetService("RunService")
      local r3_181 = game:GetService("Players")
      local r9_181 = function()
        -- line: [0, 0] id: 183
        if not upval_0.Character then
          local r0_183 = upval_0.Character:WaitForChild("Humanoid")
          if not r0_183 then
            local r3_183 = r0_183:Move(0, -1)
            r0_183:Move(r0_183, r3_183, true)
          end
        end
        return
      end
      r2_181:BindToRenderStep("move", Enum.RenderPriority.Character.Value + 1, r9_181)
    end
  end
  r1_181 = getgenv()
  if r1_181.YHPPJ3500 then
    r1_181 = game:GetService("RunService")
    r2_181 = game:GetService("Players")
    local r8_181 = function()
      -- line: [0, 0] id: 182
      if not upval_0.Character then
        local r0_182 = upval_0.Character:FindFirstChild("Humanoid")
        if not r0_182 then
          local r3_182 = r0_182:Move(0, -1)
          r0_182:Move(r0_182, r3_182, true)
        end
      end
      return
    end
    r1_181:UnbindFromRenderStep("move", Enum.RenderPriority.Character.Value + 1, r8_181)
  end
  return
end
r22_1:Toggle("永恒健身房跑步机3500", "YHPPJ3500", false, r101_1)
local r101_1 = function(r0_225)
  -- line: [0, 0] id: 225
  if 3000 <= game.Players.LocalPlayer.Agility.Value then
    local r1_225 = getgenv()
    r1_225.CQPPJ3000 = r0_225
    r1_225 = getgenv()
    if not r1_225.CQPPJ3000 then
      wait()
      r1_225 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
      r1_225.WalkSpeed = 10
      r1_225 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_225 = CFrame.new(4370.82812, 999.358704, -3621.42773, -0.960604727, -8.41949266e-009, -0.27791819, -6.12478646e-009, 1, -9.12496567e-009, 0.27791819, -7.06329528e-009, -0.960604727)
      r1_225.CFrame = r2_225
      r1_225 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      r2_225 = game:GetService("RunService")
      local r3_225 = game:GetService("Players")
      local r9_225 = function()
        -- line: [0, 0] id: 227
        if not upval_0.Character then
          local r0_227 = upval_0.Character:WaitForChild("Humanoid")
          if not r0_227 then
            local r3_227 = r0_227:Move(0, -1)
            r0_227:Move(r0_227, r3_227, true)
          end
        end
        return
      end
      r2_225:BindToRenderStep("move", Enum.RenderPriority.Character.Value + 1, r9_225)
    end
  end
  r1_225 = getgenv()
  if r1_225.CQPPJ3000 then
    r1_225 = game:GetService("RunService")
    r2_225 = game:GetService("Players")
    local r8_225 = function()
      -- line: [0, 0] id: 226
      if not upval_0.Character then
        local r0_226 = upval_0.Character:FindFirstChild("Humanoid")
        if not r0_226 then
          local r3_226 = r0_226:Move(0, -1)
          r0_226:Move(r0_226, r3_226, true)
        end
      end
      return
    end
    r1_225:UnbindFromRenderStep("move", Enum.RenderPriority.Character.Value + 1, r8_225)
  end
  return
end
r22_1:Toggle("传奇健身房跑步机3000", "CQPPJ3000", false, r101_1)
local r101_1 = function(r0_25)
  -- line: [0, 0] id: 25
  local r1_25 = getgenv()
  r1_25.RK0 = r0_25
  r1_25 = getgenv()
  if not r1_25.RK0 then
    wait()
    local r1_25, r2_25, r3_25 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
    local r6_25 = r5_25:IsA("Tool")
    if not r6_25 then
      if r5_25.Name == "Punch" then
        r6_25 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
        r6_25:EquipTool(r5_25)
      end
    end
    for r4_25, r5_25 in r1_25 do
      local r1_25, r2_25, r3_25 = pairs(game.Players.LocalPlayer.Character:GetChildren())
      r6_25 = r5_25:IsA("Tool")
      if not r6_25 then
        if r5_25.Name == "Punch" then
          r5_25:Activate()
        end
      end
      for r4_25, r5_25 in r1_25 do
        r1_25 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        r2_25 = CFrame.new(7.60643005, 4.02632904, 2104.54004, -0.23040159, -8.53662385e-008, -0.973095655, -4.68743764e-008, 1, -7.66279342e-008, 0.973095655, 2.79580536e-008, -0.23040159)
        r1_25.CFrame = r2_25
      end
      r1_25 = getgenv()
      if r1_25.RK0 then
        r1_25 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
        r1_25:UnequipTools()
      end
      return
end
r23_1:Toggle("石头0", "RK0", false, r101_1)
local r101_1 = function(r0_229)
  -- line: [0, 0] id: 229
  if 10 <= game.Players.LocalPlayer.Durability.Value then
    local r1_229 = getgenv()
    r1_229.RK10 = r0_229
    r1_229 = getgenv()
    if not r1_229.RK10 then
      wait()
      local r1_229, r2_229, r3_229 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_229 = r5_229:IsA("Tool")
      if not r6_229 then
        if r5_229.Name == "Punch" then
          r6_229 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_229:EquipTool(r5_229)
        end
      end
      for r4_229, r5_229 in r1_229 do
        local r1_229, r2_229, r3_229 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_229 = r5_229:IsA("Tool")
        if not r6_229 then
          if r5_229.Name == "Punch" then
            r5_229:Activate()
          end
        end
        for r4_229, r5_229 in r1_229 do
          r1_229 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_229 = CFrame.new(-157.680908, 3.72453046, 434.871185, 0.923298299, -1.81774684e-009, -0.384083599, 3.45247031e-009, 1, 3.56670582e-009, 0.384083599, -4.61917082e-009, 0.923298299)
          r1_229.CFrame = r2_229
        end
        r1_229 = getgenv()
        if r1_229.RK10 then
          r1_229 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_229:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头10", "RK10", false, r101_1)
local r101_1 = function(r0_70)
  -- line: [0, 0] id: 70
  if 100 <= game.Players.LocalPlayer.Durability.Value then
    local r1_70 = getgenv()
    r1_70.RK100 = r0_70
    r1_70 = getgenv()
    if not r1_70.RK100 then
      wait()
      local r1_70, r2_70, r3_70 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_70 = r5_70:IsA("Tool")
      if not r6_70 then
        if r5_70.Name == "Punch" then
          r6_70 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_70:EquipTool(r5_70)
        end
      end
      for r4_70, r5_70 in r1_70 do
        local r1_70, r2_70, r3_70 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_70 = r5_70:IsA("Tool")
        if not r6_70 then
          if r5_70.Name == "Punch" then
            r5_70:Activate()
          end
        end
        for r4_70, r5_70 in r1_70 do
          r1_70 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_70 = CFrame.new(162.233673, 3.66615629, -164.686783, -0.921312928, -1.80826774e-007, -0.38882193, -9.13036544e-008, 1, -2.48719346e-007, 0.38882193, -1.93647494e-007, -0.921312928)
          r1_70.CFrame = r2_70
        end
        r1_70 = getgenv()
        if r1_70.RK100 then
          r1_70 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_70:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头100", "RK100", false, r101_1)
local r101_1 = function(r0_207)
  -- line: [0, 0] id: 207
  if 5000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_207 = getgenv()
    r1_207.RK5000 = r0_207
    r1_207 = getgenv()
    if not r1_207.RK5000 then
      wait()
      local r1_207, r2_207, r3_207 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_207 = r5_207:IsA("Tool")
      if not r6_207 then
        if r5_207.Name == "Punch" then
          r6_207 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_207:EquipTool(r5_207)
        end
      end
      for r4_207, r5_207 in r1_207 do
        local r1_207, r2_207, r3_207 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_207 = r5_207:IsA("Tool")
        if not r6_207 then
          if r5_207.Name == "Punch" then
            r5_207:Activate()
          end
        end
        for r4_207, r5_207 in r1_207 do
          r1_207 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_207 = CFrame.new(329.831482, 3.66450214, -618.48407, -0.806075394, -8.67358096e-008, 0.591812849, -1.05715522e-007, 1, 2.57029176e-009, -0.591812849, -6.04919563e-008, -0.806075394)
          r1_207.CFrame = r2_207
        end
        r1_207 = getgenv()
        if r1_207.RK5000 then
          r1_207 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_207:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头5000", "RK5000", false, r101_1)
local r101_1 = function(r0_82)
  -- line: [0, 0] id: 82
  if 150000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_82 = getgenv()
    r1_82.RK150000 = r0_82
    r1_82 = getgenv()
    if not r1_82.RK150000 then
      wait()
      local r1_82, r2_82, r3_82 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_82 = r5_82:IsA("Tool")
      if not r6_82 then
        if r5_82.Name == "Punch" then
          r6_82 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_82:EquipTool(r5_82)
        end
      end
      for r4_82, r5_82 in r1_82 do
        local r1_82, r2_82, r3_82 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_82 = r5_82:IsA("Tool")
        if not r6_82 then
          if r5_82.Name == "Punch" then
            r5_82:Activate()
          end
        end
        for r4_82, r5_82 in r1_82 do
          r1_82 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_82 = CFrame.new(-2566.78076, 3.97019577, -277.503235, -0.923934579, -4.11600105e-008, -0.382550538, -3.38838042e-008, 1, -2.57576183e-008, 0.382550538, -1.08360858e-008, -0.923934579)
          r1_82.CFrame = r2_82
        end
        r1_82 = getgenv()
        if r1_82.RK150000 then
          r1_82 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_82:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头150000", "RK150000", false, r101_1)
local r101_1 = function(r0_205)
  -- line: [0, 0] id: 205
  if 400000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_205 = getgenv()
    r1_205.RK400000 = r0_205
    r1_205 = getgenv()
    if not r1_205.RK400000 then
      wait()
      local r1_205, r2_205, r3_205 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_205 = r5_205:IsA("Tool")
      if not r6_205 then
        if r5_205.Name == "Punch" then
          r6_205 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_205:EquipTool(r5_205)
        end
      end
      for r4_205, r5_205 in r1_205 do
        local r1_205, r2_205, r3_205 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_205 = r5_205:IsA("Tool")
        if not r6_205 then
          if r5_205.Name == "Punch" then
            r5_205:Activate()
          end
        end
        for r4_205, r5_205 in r1_205 do
          r1_205 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_205 = CFrame.new(2155.61743, 3.79830337, 1227.06482, -0.551303148, -9.16796949e-009, -0.834304988, -5.61318245e-008, 1, 2.61027839e-008, 0.834304988, 6.12216127e-008, -0.551303148)
          r1_205.CFrame = r2_205
        end
        r1_205 = getgenv()
        if r1_205.RK400000 then
          r1_205 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_205:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头400000", "RK400000", false, r101_1)
local r101_1 = function(r0_7)
  -- line: [0, 0] id: 7
  if 750000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_7 = getgenv()
    r1_7.RK750000 = r0_7
    r1_7 = getgenv()
    if not r1_7.RK750000 then
      wait()
      local r1_7, r2_7, r3_7 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_7 = r5_7:IsA("Tool")
      if not r6_7 then
        if r5_7.Name == "Punch" then
          r6_7 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_7:EquipTool(r5_7)
        end
      end
      for r4_7, r5_7 in r1_7 do
        local r1_7, r2_7, r3_7 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_7 = r5_7:IsA("Tool")
        if not r6_7 then
          if r5_7.Name == "Punch" then
            r5_7:Activate()
          end
        end
        for r4_7, r5_7 in r1_7 do
          r1_7 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_7 = CFrame.new(-7285.6499, 3.66624784, -1228.27417, 0.857643783, -1.58175091e-008, -0.514244199, -1.22581563e-008, 1, -5.12025977e-008, 0.514244199, 5.02172774e-008, 0.857643783)
          r1_7.CFrame = r2_7
        end
        r1_7 = getgenv()
        if r1_7.RK750000 then
          r1_7 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_7:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头750000", "RK750000", false, r101_1)
local r101_1 = function(r0_15)
  -- line: [0, 0] id: 15
  if 1000000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_15 = getgenv()
    r1_15.RK1M = r0_15
    r1_15 = getgenv()
    if not r1_15.RK1M then
      wait()
      local r1_15, r2_15, r3_15 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_15 = r5_15:IsA("Tool")
      if not r6_15 then
        if r5_15.Name == "Punch" then
          r6_15 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_15:EquipTool(r5_15)
        end
      end
      for r4_15, r5_15 in r1_15 do
        local r1_15, r2_15, r3_15 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_15 = r5_15:IsA("Tool")
        if not r6_15 then
          if r5_15.Name == "Punch" then
            r5_15:Activate()
          end
        end
        for r4_15, r5_15 in r1_15 do
          r1_15 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_15 = CFrame.new(4160.87109, 987.829102, -4136.64502, -0.893115997, 1.25481356e-005, 0.44982639, 5.02490684e-006, 1, -1.79187136e-005, -0.44982639, -1.37431543e-005, -0.893115997)
          r1_15.CFrame = r2_15
        end
        r1_15 = getgenv()
        if r1_15.RK1M then
          r1_15 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_15:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头100万", "RK1M", false, r101_1)
local r101_1 = function(r0_204)
  -- line: [0, 0] id: 204
  if 5000000 <= game.Players.LocalPlayer.Durability.Value then
    local r1_204 = getgenv()
    r1_204.RK5M = r0_204
    r1_204 = getgenv()
    if not r1_204.RK5M then
      wait()
      local r1_204, r2_204, r3_204 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
      local r6_204 = r5_204:IsA("Tool")
      if not r6_204 then
        if r5_204.Name == "Punch" then
          r6_204 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r6_204:EquipTool(r5_204)
        end
      end
      for r4_204, r5_204 in r1_204 do
        local r1_204, r2_204, r3_204 = pairs(game.Players.LocalPlayer.Character:GetChildren())
        r6_204 = r5_204:IsA("Tool")
        if not r6_204 then
          if r5_204.Name == "Punch" then
            r5_204:Activate()
          end
        end
        for r4_204, r5_204 in r1_204 do
          r1_204 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
          r2_204 = CFrame.new(-8957.54395, 5.53625107, -6126.90186, -0.803919137, 6.6065212e-008, 0.594738603, -8.93136143e-009, 1, -1.23155459e-007, -0.594738603, -1.04318865e-007, -0.803919137)
          r1_204.CFrame = r2_204
        end
        r1_204 = getgenv()
        if r1_204.RK5M then
          r1_204 = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
          r1_204:UnequipTools()
        end
      end
      return
end
r23_1:Toggle("石头500万", "RK5M", false, r101_1)
local r101_1 = function(r0_152)
  -- line: [0, 0] id: 152
  if not r0_152 then
    local r1_152 = getgenv()
    r1_152.place = true
    r1_152 = getgenv()
    if not r1_152.place then
      wait()
      r1_152 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
      local r2_152 = CFrame.new(-51.6716728, 32.2157211, 1290.41211, 0.9945544, 1.23613528e-008, -0.104218982, -7.58742402e-009, 1, 4.62031657e-008, 0.104218982, -4.51608102e-008, 0.9945544)
      r1_152.CFrame = r2_152
    end
    r1_152 = getgenv()
    r1_152.place = false
    wait()
    r1_152 = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    r2_152 = CFrame.new(-34.1635208, 3.67689133, 219.640869, 0.599920511, -2.24152163e-009, 0.800059617, 4.46125981e-009, 1, -5.43559087e-010, -0.800059617, 3.89536625e-009, 0.599920511)
    r1_152.CFrame = r2_152
  end
  return
end
r24_1:Toggle("X-安全地方", "TP-PLACE", false, r101_1)
local r99_1 = function()
  -- line: [0, 0] id: 71
  local r1_71 = CFrame.new(7, 3, 108)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_71
  return
end
r24_1:Button("传送到出生点", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 184
  local r1_184 = CFrame.new(-2543, 13, -410)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_184
  return
end
r24_1:Button("传送到冰霜健身房", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 94
  local r1_94 = CFrame.new(2177, 13, 1070)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_94
  return
end
r20_1:Button("传送到神话健身房", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 197
  local r1_197 = CFrame.new(-6686, 13, -1284)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_197
  return
end
r24_1:Button("传送到永恒健身房", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 301
  local r1_301 = CFrame.new(4676, 997, -3915)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_301
  return
end
r24_1:Button("传送到传说健身房", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 245
  local r1_245 = CFrame.new(-8554, 22, -5642)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_245
  return
end
r24_1:Button("传送到肌肉之王健身房", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 170
  local r1_170 = CFrame.new(-39, 10, 1838)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_170
  return
end
r24_1:Button("传送到安全岛", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 138
  local r1_138 = CFrame.new(-2606, -2, 5753)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_138
  return
end
r24_1:Button("传送到幸运抽奖区域", r99_1)
local r99_1 = function()
  -- line: [0, 0] id: 132
  local r0_132 = game:GetService("Players")
  local r1_132 = r0_132.LocalPlayer.Backpack.Punch:FindFirstChildOfClass("NumberValue")
  if not r1_132 then
    if not upval_0 then
      if 0 then
      end
    end
    r1_132.Value = upval_1
  end
  return
end
local r105_1 = function(r0_274)
  -- line: [0, 0] id: 274
  upval_0 = r0_274
  upval_1()
  if not upval_0 then
    upval_2 = true
    if not upval_2 then
      local r1_274 = game.Players:GetPlayers()
      if 0 < #r1_274 then
        local r2_274 = math.random(1, #r1_274)
        if not r1_274[r2_274].Character then
          local r3_274 = r1_274[r2_274].Character:FindFirstChild("Head")
          if not r3_274 then
            local r5_274 = CFrame.new(Vector3.new(r1_274[r2_274].Character.Head.Position.X, r1_274[r2_274].Character.Head.Position.Y, r1_274[r2_274].Character.Head.Position.Z))
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r5_274
          end
        end
      end
      wait(0.2)
    end
    upval_2 = false
  end
  return
end
r25_1:Toggle("挥拳无间隔", "AL", false, r105_1)
local r105_1 = function(r0_104)
  -- line: [0, 0] id: 104
  if not r0_104 then
    _G.loop = true
    if _G.loop == true then
      wait()
      local r1_104 = game:GetService("ReplicatedStorage")
      r1_104.rEvents.rebirthEvent:FireServer("rebirthRequest")
    end
    _G.loop = false
  end
  return
end
r27_1:Toggle("自动重生", "ARS", false, r105_1)
local r103_1 = function()
  -- line: [0, 0] id: 224
  local r0_224 = loadstring(game:HttpGet("https://pastebin.com/raw/T9wTL150"))
  r0_224()
  return
end
r27_1:Button("自动重生和自动刷等级", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 86
  local r0_86 = game:GetService("VirtualUser")
  local r1_86 = game:GetService("Players")
  local r3_86 = function()
    -- line: [0, 0] id: 87
    local r2_87 = upval_0:Button2Down(0)
    upval_0:Button2Down(upval_0, r2_87, workspace.CurrentCamera.CFrame)
    wait(1)
    r2_87 = upval_0:Button2Up(0)
    upval_0:Button2Up(upval_0, r2_87, workspace.CurrentCamera.CFrame)
    return
  end
  r1_86.LocalPlayer.Idled:connect(r3_86)
  return
end
r27_1:Button("反踢出", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 4
  game.Players.LocalPlayer.Character:MoveTo(game.Players.LocalPlayer.Character)
  return
end
r28_1:Button("城市", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 72
  game.Players.LocalPlayer.Character:MoveTo(game.Players.LocalPlayer.Character)
  return
end
r28_1:Button("雪城", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 73
  game.Players.LocalPlayer.Character:MoveTo(game.Players.LocalPlayer.Character)
  return
end
r28_1:Button("岩浆城", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 275
  game.Players.LocalPlayer.Character:MoveTo(game.Players.LocalPlayer.Character)
  return
end
r28_1:Button("公路传奇", r103_1)
local r105_1 = function(r0_163)
  -- line: [0, 0] id: 163
  if v then
    if v then
    end
    local r1_163 = getgenv()
    r1_163.autoswing = r0_163
    r1_163 = getgenv()
    if r1_163.autoswing then
      return
    end
    local r1_163, r2_163, r3_163 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())
    local r6_163 = r5_163:FindFirstChild("ninjitsuGain")
    if not r6_163 then
      game.Players.LocalPlayer.Character.Humanoid:EquipTool(r5_163)
    end
    for r4_163, r5_163 in r1_163 do
      r2_163 = game:GetService("Players")
      r2_163 = r2_163.LocalPlayer.ninjaEvent:FireServer("swingKatana")
      wait()
    end
    return
end
r30_1:Toggle("自动挥舞", "AT", false, r105_1)
local r105_1 = function(r0_18)
  -- line: [0, 0] id: 18
  local r1_18 = getgenv()
  r1_18.autosell = r0_18
  r1_18 = getgenv()
  if r1_18.autosell then
    return
  end
  r1_18 = game:GetService("Workspace")
  r1_18.sellAreaCircles.sellAreaCircle16.circleInner.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
  wait(0.1)
  r1_18 = game:GetService("Workspace")
  local r2_18 = CFrame.new(0, 0, 0)
  r1_18.sellAreaCircles.sellAreaCircle16.circleInner.CFrame = r2_18
  wait(0.1)
  return
end
r30_1:Toggle("自动售卖", "ATSELL", false, r105_1)
local r105_1 = function(r0_240)
  -- line: [0, 0] id: 240
  local r1_240 = getgenv()
  r1_240.autobuyranks = r0_240
  r1_240 = getgenv()
  if r1_240.autobuyranks then
    return
  end
  for r5_240 = 1, #ranks, 1 do
    local r6_240 = game:GetService("Players")
    r6_240.LocalPlayer.ninjaEvent:FireServer("buyRank", ranks[r5_240])
  end
  wait(0.1)
  return
end
r30_1:Toggle("自动购买排名", "ATBP", false, r105_1)
local r105_1 = function(r0_146)
  -- line: [0, 0] id: 146
  local r1_146 = getgenv()
  r1_146.autobuybelts = r0_146
  r1_146 = getgenv()
  if r1_146.autobuybelts then
    return
  end
  local r3_146 = game:GetService("Players")
  r3_146.LocalPlayer.ninjaEvent:FireServer("buyAllBelts", "Inner Peace Island")
  wait(0.5)
  return
end
r30_1:Toggle("自动购买腰带", "ATBYD", false, r105_1)
local r105_1 = function(r0_155)
  -- line: [0, 0] id: 155
  local r1_155 = getgenv()
  r1_155.autobuyskills = r0_155
  r1_155 = getgenv()
  if r1_155.autobuyskills then
    return
  end
  local r3_155 = game:GetService("Players")
  r3_155.LocalPlayer.ninjaEvent:FireServer("buyAllSkills", "Inner Peace Island")
  wait(0.5)
  return
end
r30_1:Toggle("自动购买技能", "ATB", false, r105_1)
local r105_1 = function(r0_102)
  -- line: [0, 0] id: 102
  local r1_102 = getgenv()
  r1_102.autobuy = r0_102
  r1_102 = getgenv()
  if r1_102.autobuy then
    return
  end
  local r3_102 = game:GetService("Players")
  r3_102.LocalPlayer.ninjaEvent:FireServer("buyAllSwords", "Inner Peace Island")
  wait(0.5)
  return
end
r30_1:Toggle("自动购买剑", "ATBS", false, r105_1)
local r103_1 = function()
  -- line: [0, 0] id: 133
  local r1_133, r2_133 = game.workspace.islandUnlockParts:GetChildren()
  if not r4_133 then
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r4_133.islandSignPart.CFrame
    wait(0.5)
  end
  for r3_133, r4_133 in next do
    return
end
r30_1:Button("解锁所有岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 219
  local r1_219 = CFrame.new(25.665502548218, 3.4228405952454, 29.919952392578)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_219
  return
end
r31_1:Button("传送到出生点", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 11
  local r1_11 = CFrame.new(51.172382354736, 766.18078613281, -138.44842529297)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_11
  return
end
r31_1:Button("传送到附魔岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 58
  local r1_58 = CFrame.new(171.97178649902, 4047.380859375, 42.069957733154)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_58
  return
end
r31_1:Button("传送到神秘岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 119
  local r1_119 = CFrame.new(148.83824157715, 5657.1850585938, 73.501487731934)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_119
  return
end
r31_1:Button("传送到太空岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 126
  local r1_126 = CFrame.new(139.28330993652, 9285.18359375, 77.364067077637)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_126
  return
end
r31_1:Button("传送到冻土岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 234
  local r1_234 = CFrame.new(149.34817504883, 13680.037109375, 73.386131286621)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_234
  return
end
r31_1:Button("传送到永恒岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 206
  local r1_206 = CFrame.new(133.37144470215, 17686.328125, 72.003341674805)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_206
  return
end
r31_1:Button("传送到沙暴岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 137
  local r1_137 = CFrame.new(143.1934967041, 24070.021484375, 78.054328918457)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_137
  return
end
r31_1:Button("传送到雷暴岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 185
  local r1_185 = CFrame.new(141.27163696289, 28256.294921875, 69.379028320313)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_185
  return
end
r31_1:Button("传送到远古炼狱岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 164
  local r1_164 = CFrame.new(132.74267578125, 33206.98046875, 57.495574951172)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_164
  return
end
r31_1:Button("传送到午夜暗影岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 201
  local r1_201 = CFrame.new(137.76148986816, 39317.5703125, 61.066398620605)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_201
  return
end
r31_1:Button("传送到神秘灵魂岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 95
  local r1_95 = CFrame.new(137.27201843262, 46010.5546875, 55.941951751709)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_95
  return
end
r31_1:Button("传送到冬季奇迹岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 172
  local r1_172 = CFrame.new(128.32339477539, 52607.765625, 56.694118499756)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_172
  return
end
r31_1:Button("传送到黄金大师岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 270
  local r1_270 = CFrame.new(146.3522644043, 59594.6796875, 77.533004760742)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_270
  return
end
r31_1:Button("传送到龙传奇岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 293
  local r1_293 = CFrame.new(137.33210754395, 66669.1640625, 72.217224121094)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_293
  return
end
r31_1:Button("传送到赛博传奇岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 93
  local r1_93 = CFrame.new(135.48077392578, 70271.15625, 57.023113250732)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_93
  return
end
r31_1:Button("传送到天岚超能岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 294
  local r1_294 = CFrame.new(148.58590698242, 74442.8515625, 69.317771911621)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_294
  return
end
r31_1:Button("传送到混沌传奇岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 296
  local r1_296 = CFrame.new(148.58590698242, 74442.8515625, 69.317771911621)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_296
  return
end
r31_1:Button("传送到混沌传奇岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 300
  local r1_300 = CFrame.new(136.97009277344, 79746.984375, 58.540519714355)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_300
  return
end
r31_1:Button("传送到灵魂融合岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 12
  local r1_12 = CFrame.new(141.697265625, 83198.984375, 72.731071472168)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_12
  return
end
r31_1:Button("传送到黑暗元素岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 175
  local r1_175 = CFrame.new(135.31575012207, 87051.0625, 66.784294128418)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_175
  return
end
r31_1:Button("传送到内心和平岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 64
  local r1_64 = CFrame.new(135.0821685791, 91246.0703125, 69.566925048828)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_64
  return
end
r31_1:Button("传送到炽烈漩涡岛", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 189
  local r1_189 = CFrame.new(86.293823242188, 91245.765625, 120.54232788086)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_189
  return
end
r31_1:Button("传送到35倍金币区域", r103_1)
local r103_1 = function()
  -- line: [0, 0] id: 20
  local r1_20 = CFrame.new(4593.2133789063, 130.87181091309, 1430.2239990234)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_20
  return
end
r31_1:Button("传送到死亡宠物", r103_1)
r33_1:Label("启动有点慢 请耐心等待")
local r103_1 = function()
  -- line: [0, 0] id: 13
  local r0_13 = loadstring(game:HttpGet("https://pastebin.com/raw/1kqcPBDi"))
  r0_13()
  return
end
r33_1:Button("落叶监狱人生", r103_1)
r33_1:Label("杀死光环仅在本地有用!")
local r100_1 = game:GetService("Players")
r101_1 = game:GetService("ReplicatedStorage")
local r105_1 = function()
  -- line: [0, 0] id: 215
  wait(0.1)
  local r0_215, r1_215, r2_215 = ipairs(upval_0:GetPlayers())
  if r4_215 ~= upval_0.LocalPlayer then
    local r6_215 = r4_215.Character:FindFirstChildOfClass("ForceField")
    if r6_215 then
      if 0 < r4_215.Character.Humanoid.Health then
        local r8_215 = r4_215.Character:FindFirstChildOfClass("Humanoid")
        if not r8_215 then
          if 0 < r4_215.Character.Humanoid.Health then
            wait()
            upval_0.LocalPlayer.Character.HumanoidRootPart.CFrame = r4_215.Character.HumanoidRootPart.CFrame
          end
        end
        local r8_215, r9_215, r10_215 = ipairs(upval_0:GetPlayers())
        if r12_215 ~= upval_0.LocalPlayer then
          upval_1.meleeEvent:FireServer(r12_215)
        end
        for r11_215, r12_215 in r8_215 do
        end
      end
    end
    for r3_215, r4_215 in r0_215 do
      return
end
r34_1:Button("杀死所有人", r105_1)
local r105_1 = function()
  -- line: [0, 0] id: 278
  local r0_278 = game:GetService("Players")
  local r1_278 = Instance.new("Tool")
  r1_278.Name = "Sword"
  local r2_278 = Vector3.new(0.1, -1, 0)
  r1_278.GripPos = r2_278
  r2_278 = Instance.new("Part")
  r2_278.Name = "Handle"
  local r3_278 = Vector3.new(0.4, 4, 0.4)
  r2_278.Size = r3_278
  r2_278.Parent = r1_278
  r3_278 = Instance.new("Animation")
  r3_278.AnimationId = "rbxassetid://218504594"
  r3_278.Parent = r1_278
  local r5_278 = r0_278.LocalPlayer.Character.Humanoid:LoadAnimation(r3_278)
  local r10_278 = function()
    -- line: [0, 0] id: 280
    if not upval_0 then
      upval_0 = false
      upval_1:Play()
      wait()
      upval_2 = true
      upval_0 = true
      wait(0.1)
      upval_2 = false
    end
    return
  end
  r1_278.Activated:Connect(r10_278)
  local r10_278 = function(r0_279)
    -- line: [0, 0] id: 279
    if not upval_0 then
      if not r0_279.Parent then
        local r1_279 = r0_279.Parent:FindFirstChildOfClass("Humanoid")
      end
      if not r1_279 then
        local r2_279 = game:GetService("Players")
        r2_279 = r2_279:GetPlayerFromCharacter(r0_279.Parent)
        if not r2_279 then
          if r2_279.Name ~= "RealAnimus" then
            for r6_279 = 1, 10, 1 do
              local r7_279 = game:GetService("ReplicatedStorage")
              r7_279.meleeEvent:FireServer(r2_279)
            end
          end
        end
      end
    end
    return
  end
  r2_278.Touched:Connect(r10_278)
  r1_278.Parent = r0_278.LocalPlayer.Backpack
  return
end
r34_1:Button("手拿剑-秒杀", r105_1)
local r105_1 = function()
  -- line: [0, 0] id: 220
  local r0_220 = loadstring(game:HttpGet("https://pastebin.com/raw/7prijqYH"))
  r0_220()
  return
end
r34_1:Button("变钢铁侠", r105_1)
local r105_1 = function()
  -- line: [0, 0] id: 28
  local r0_28 = loadstring(game:HttpGet("https://pastebin.com/raw/zLe3e4BS"))
  r0_28()
  return
end
r34_1:Button("变车模型", r105_1)
local r105_1 = function()
  -- line: [0, 0] id: 231
  workspace.Remote.TeamEvent:FireServer("Bright blue")
  return
end
r35_1:Button("变成警察", r105_1)
local r105_1 = function()
  -- line: [0, 0] id: 47
  workspace.Remote.TeamEvent:FireServer("Bright orange")
  return
end
r35_1:Button("变成囚犯", r105_1)
local r102_1 = game:GetService("Players")
r103_1 = game:GetService("ReplicatedStorage")
local r104_1 = game:GetService("RunService")
if r102_1.LocalPlayer.Character then
  local r106_1 = r102_1.LocalPlayer["CharacterAdded"]["Wait"]()
end
local r109_1 = function(r0_154)
  -- line: [0, 0] id: 154
  if not r0_154 then
    if upval_0[1] then
      local r1_154 = Instance.new("Part")
      r1_154.Parent = upval_1
      r1_154.Name = "KillAura"
      local r2_154 = Vector3.new(20, 2, 20)
      r1_154.Size = r2_154
      r1_154.Anchored = true
      r1_154.CanCollide = false
      r1_154.Transparency = 0.98
      r2_154 = BrickColor.new("Bright red")
      r1_154.BrickColor = r2_154
      r1_154.Material = Enum.Material.SmoothPlastic
      upval_0[1] = r1_154
    end
    if not upval_0[1] then
      upval_0[1]:Destroy()
      upval_0[1] = nil
    end
  end
  return
end
local r115_1 = function(r0_192)
  -- line: [0, 0] id: 192
  upval_0.KillAura = r0_192
  upval_1(r0_192)
  return
end
r36_1:Toggle("杀死光环", "SSGH", false, r115_1)
local r112_1 = function()
  -- line: [0, 0] id: 271
  if not upval_0.KillAura then
    local r1_271, r2_271, r3_271 = pairs(upval_2:GetPlayers())
    if r5_271 ~= upval_1 then
      if not r5_271.Character then
        local r6_271 = r5_271.Character:FindFirstChildOfClass("Humanoid")
        if not r6_271 then
          if 0 < r6_271.Health then
            if r5_271.Character.HumanoidRootPart.Position - upval_1.Character.HumanoidRootPart.Position.magnitude < 14 then
              local r9_271 = function()
                -- line: [0, 0] id: 272
                upval_0.meleeEvent:FireServer(upval_1)
                return
              end
              task.spawn(r9_271)
            end
          end
        end
      end
    end
    for r4_271, r5_271 in r1_271 do
    end
    return
end
r104_1["Stepped"]["Connect"](r112_1)
local r112_1 = function(r0_212)
  -- line: [0, 0] id: 212
  local r1_212 = r0_212:WaitForChild("Humanoid")
  local r3_212 = function()
    -- line: [0, 0] id: 213
    local r1_213 = upval_1:WaitForChild("HumanoidRootPart")
    local r2_213 = CFrame.new(upval_0.Character.HumanoidRootPart.Position)
    r1_213.CFrame = r2_213
    return
  end
  r1_212.Died:Connect(r3_212)
  return
end
r102_1.LocalPlayer["CharacterAdded"]["Connect"](r112_1)
local r110_1 = function(r0_136, r1_136)
  -- line: [0, 0] id: 136
  local r3_136 = CFrame.new(r1_136)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r3_136
  wait(1.1)
  r3_136 = workspace:WaitForChild("Prison_ITEMS")
  r3_136 = r3_136:WaitForChild("giver")
  r3_136 = r3_136:WaitForChild(r0_136)
  r3_136 = r3_136:WaitForChild("ITEMPICKUP")
  r3_136 = workspace:WaitForChild("Remote")
  r3_136 = r3_136:WaitForChild("ItemHandler")
  r3_136:InvokeServer(r3_136)
  wait(1.1)
  return
end
local r114_1 = function()
  -- line: [0, 0] id: 218
  print("Clicked")
  upval_0("M9")
  upval_0("Remington 870")
  upval_0("AK-47")
  print("Ready")
  return
end
r36_1:Button("获取--所有枪", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 223
  local r1_223 = CFrame.new(847.72613525391, 98.959999084473, 2267.3874511719)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_223
  return
end
r37_1:Button("传送警卫室", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 156
  local r1_156 = CFrame.new(919.25750732422, 98.959999084473, 2379.7416992188)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_156
  return
end
r37_1:Button("传送监狱室内", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 191
  local r1_191 = CFrame.new(-937.58917236328, 93.098762512207, 2063.0319824219)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_191
  return
end
r37_1:Button("传送罪犯复活点", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 199
  local r1_199 = CFrame.new(760.60333251953, 96.969924926758, 2475.4050292969)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_199
  return
end
r37_1:Button("传送监狱室外", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 255
  local r1_255 = CFrame.new(788.57598876953, 97.999923706055, 2455.056640625)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_255
  return
end
r37_1:Button("传送院子", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 78
  local r1_78 = CFrame.new(602.73016357422, 98.200004577637, 2503.5698242188)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_78
  return
end
r37_1:Button("传送警车库", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 21
  local r1_21 = CFrame.new(917.42565917969, 78.698280334473, 2416.18359375)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_21
  return
end
r37_1:Button("传送死人下水道", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 277
  local r1_277 = CFrame.new(921.00592041016, 99.989936828613, 2289.2309570313)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_277
  return
end
r37_1:Button("传送食堂", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 233
  local r0_233 = loadstring(game:HttpGet("https://pastebin.com/raw/DssJhd7Z"))
  r0_233()
  return
end
r39_1:Button("无限体力", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 297
  local r0_297 = loadstring(game:HttpGet("https://pastebin.com/raw/Bc9w49bu"))
  r0_297()
  return
end
r39_1:Button("自动打人", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 281
  local r0_281 = loadstring(game:HttpGet("https://pastebin.com/raw/p80SKVYg"))
  r0_281()
  return
end
r39_1:Button("自动格挡", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 79
  local r0_79 = loadstring(game:HttpGet("https://api.luarmor.net/files/v3/loaders/1d4db6a1b04aaeccf046f7c63fbad31a.lua"))
  r0_79()
  return
end
r39_1:Button("战斗勇士", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 208
  local r1_208 = CFrame.new(-115.828506, 65.4863434, 18.8461514, 0.00697017973, 0.0789371505, -0.996855199, -3.13589936e-007, 0.996879458, 0.0789390653, 0.999975681, -0.000549906865, 0.00694845384)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_208
  return
end
r41_1:Button("传送到地图", r114_1)
local r116_1 = function(r0_45)
  -- line: [0, 0] id: 45
  local r1_45 = wait(1)
  if not r1_45 then
    if not upval_0.Character then
      r1_45 = upval_0.Character:FindFirstChild("SurvivalTag")
    end
    if not r1_45 then
      if not r0_45 then
        if not r2_45[r1_45.Value] then
          Message.Visible = true
          Message.Text = "下一个灾难是：" .. r2_45[r1_45.Value]
        end
        Message.Visible = false
      end
    end
  end
  return
end
r41_1:Toggle("预测灾害", "YCZN", false, r116_1)
local r116_1 = function(r0_85)
  -- line: [0, 0] id: 85
  if not game.Players.LocalPlayer then
    if not game.Players.LocalPlayer.PlayerGui then
      if not game.Players.LocalPlayer.PlayerGui.MainGui then
        local r2_85 = game.Players.LocalPlayer.PlayerGui.MainGui:FindFirstChild("MapVotePage")
        if not r2_85 then
          r2_85.Visible = r0_85
        end
        warn("MapVotePage not found in MainGui")
      end
    end
  end
  warn("MainGui or PlayerGui not found")
  return
end
r41_1:Toggle("地图投票用户界面", "Map Voting UI", false, r116_1)
local r114_1 = function()
  -- line: [0, 0] id: 125
  local r0_125 = loadstring(game:HttpGet("https://raw.githubusercontent.com/9Strew/roblox/main/gamescripts/evade.lua"))
  r0_125()
  return
end
r43_1:Button("Evade脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 268
  local r0_268 = Instance.new("ScreenGui")
  local r1_268 = Instance.new("TextLabel")
  r0_268.Name = "FPSGui"
  r0_268.ResetOnSpawn = false
  r0_268.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  r1_268.Name = "FpsXS"
  local r2_268 = UDim2.new(0, 100, 0, 50)
  r1_268.Size = r2_268
  r2_268 = UDim2.new(0, 10, 0, 10)
  r1_268.Position = r2_268
  r1_268.BackgroundTransparency = 1
  r1_268.Font = Enum.Font.SourceSansBold
  r1_268.TextSize = 20
  r2_268 = Color3.new(1, 1, 1)
  r1_268.TextColor3 = r2_268
  r1_268.Parent = r0_268
  local r3_268 = tick()
  local r4_268 = function()
    -- line: [0, 0] id: 269
    upval_0 = upval_0 + 1
    local r0_269 = tick()
    if 1 <= r0_269 - upval_1 then
      local r1_269 = math.floor(upval_0 / r0_269 - upval_1)
      upval_2.Text = "FPS: " .. r1_269
      upval_0 = 0
      local r2_269 = tick()
      upval_1 = r2_269
    end
    return
  end
  local r5_268 = game:GetService("RunService")
  r5_268.Heartbeat:Connect(r4_268)
  r5_268 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
  r0_268.Parent = r5_268
  return
end
r45_1:Button("显示FPS", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 91
  local r0_91 = loadstring(game:HttpGet("https://pastebin.com/raw/1Gp9c57U"))
  r0_91()
  return
end
r45_1:Button("宙斯自瞄", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 51
  _G.HeadSize = 20
  _G.Disabled = true
  local r0_51 = game:GetService("RunService")
  local r2_51 = function()
    -- line: [0, 0] id: 52
    if not _G.Disabled then
      local r1_52 = game:GetService("Players")
      local r1_52, r2_52 = r1_52:GetPlayers()
      local r6_52 = game:GetService("Players")
      if r4_52.Name ~= r6_52.LocalPlayer.Name then
        local r6_52 = function()
          -- line: [0, 0] id: 53
          local r1_53 = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
          upval_0.Character.HumanoidRootPart.Size = r1_53
          upval_0.Character.HumanoidRootPart.Transparency = 0.7
          r1_53 = BrickColor.new("Bright green")
          upval_0.Character.HumanoidRootPart.BrickColor = r1_53
          upval_0.Character.HumanoidRootPart.Material = "Neon"
          upval_0.Character.HumanoidRootPart.CanCollide = false
          return
        end
        pcall(r6_52)
      end
      for r3_52, r4_52 in next do
      end
      return
  end
  r0_51.RenderStepped:connect(r2_51)
  return
end
r45_1:Button("范围", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 24
  local r0_24 = loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source", true))
  r0_24()
  return
end
r45_1:Button("IY指令", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 216
  local r4_216 = function()
    -- line: [0, 0] id: 217
    return table.unpack(r1_217)
    return 
  end
  local r3_216 = utf8.char(game:HttpGet())
  local r0_216 = loadstring(game:HttpGet(game, r3_216, true))
  r0_216()
  return
end
r45_1:Button("IY指令汉化版", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 121
  local r0_121 = Instance.new("ScreenGui")
  local r1_121 = Instance.new("Frame")
  local r2_121 = Instance.new("TextButton")
  local r3_121 = Instance.new("TextBox")
  local r4_121 = Instance.new("TextLabel")
  local r5_121 = Instance.new("TextLabel")
  r0_121.Name = "SimpleSexGUI"
  r0_121.Parent = game.CoreGui
  r1_121.Name = "FGUI"
  r1_121.Parent = r0_121
  local r6_121 = Color3.new(1, 1, 1)
  r1_121.BackgroundColor3 = r6_121
  r1_121.BorderSizePixel = 1
  r6_121 = UDim2.new(0, 0, 0.667, 0)
  r1_121.Position = r6_121
  r6_121 = UDim2.new(0, 317, 0, 271)
  r1_121.Size = r6_121
  r1_121.Draggable = true
  r5_121.Name = "Title"
  r5_121.Parent = r1_121
  r6_121 = Color3.new(1, 1, 1)
  r5_121.BackgroundColor3 = r6_121
  r5_121.BorderSizePixel = 1
  r6_121 = UDim2.new(0, 0, -0.122, 0)
  r5_121.Position = r6_121
  r6_121 = UDim2.new(0, 317, 0, 33)
  r5_121.Size = r6_121
  r5_121.Visible = true
  r5_121.Font = Enum.Font.SourceSansBold
  r5_121.Text = "一个简单的操b脚本!!"
  r6_121 = Color3.new(0, 0, 0)
  r5_121.TextColor3 = r6_121
  r5_121.TextSize = 20
  r2_121.Name = "Sex"
  r2_121.Parent = r1_121
  r6_121 = Color3.new(1, 1, 1)
  r2_121.BackgroundColor3 = r6_121
  r2_121.BorderSizePixel = 1
  r6_121 = UDim2.new(0.044, 0, 0.229, 0)
  r2_121.Position = r6_121
  r6_121 = UDim2.new(0, 99, 0, 31)
  r2_121.Size = r6_121
  r2_121.Visible = true
  r2_121.Font = Enum.Font.SourceSansBold
  r2_121.Text = "让我们操蛋吧!!"
  r6_121 = Color3.new(0, 0, 0)
  r2_121.TextColor3 = r6_121
  r2_121.TextSize = 20
  r3_121.Name = "VictimTEXT"
  r3_121.Parent = r1_121
  r6_121 = Color3.new(1, 1, 1)
  r3_121.BackgroundColor3 = r6_121
  r3_121.BorderSizePixel = 1
  r6_121 = UDim2.new(0.533, 0, 0.229, 0)
  r3_121.Position = r6_121
  r6_121 = UDim2.new(0, 133, 0, 27)
  r3_121.Size = r6_121
  r3_121.Visible = true
  r3_121.Font = Enum.Font.SourceSansBold
  r3_121.Text = "名字"
  r6_121 = Color3.new(0, 0, 0)
  r3_121.TextColor3 = r6_121
  r3_121.TextSize = 20
  r4_121.Name = "FUCKEMALL"
  r4_121.Parent = r1_121
  r6_121 = Color3.new(1, 1, 1)
  r4_121.BackgroundColor3 = r6_121
  r4_121.BorderSizePixel = 1
  r6_121 = UDim2.new(0.025, 0, 0.856, 0)
  r4_121.Position = r6_121
  r6_121 = UDim2.new(0, 301, 0, 27)
  r4_121.Size = r6_121
  r4_121.Visible = true
  r4_121.Font = Enum.Font.SourceSansBold
  r4_121.Text = "操b和操蛋"
  r6_121 = Color3.new(0, 0, 0)
  r4_121.TextColor3 = r6_121
  r4_121.TextSize = 20
  local r8_121 = function()
    -- line: [0, 0] id: 122
    local r1_122 = Instance.new("Animation")
    r1_122.AnimationId = "rbxassetid://148840371"
    local r4_122 = function()
      -- line: [0, 0] id: 124
      upval_0.Parent.Pants:Destroy()
      return
    end
    pcall(r4_122)
    local r4_122 = function()
      -- line: [0, 0] id: 123
      upval_0.Parent.Shirt:Destroy()
      return
    end
    pcall(r4_122)
    local r3_122 = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(r1_122)
    r3_122:Play()
    r3_122:AdjustSpeed(10)
    if game.Players.LocalPlayer.Character.Humanoid.Parent.Parent ~= nil then
      wait()
      game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players[upval_0.Text].Character.HumanoidRootPart.CFrame
    end
    return
  end
  r2_121.MouseButton1Click:Connect(r8_121)
  return
end
r45_1:Button("操b脚本 重制版", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 258
  local r1_258 = game:GetService("RunService")
  local r2_258 = game:GetService("UserInputService")
  local r3_258 = game:GetService("Players")
  local r5_258 = Drawing.new("Circle")
  r5_258.Visible = true
  r5_258.Thickness = 2
  local r6_258 = Color3.fromRGB(230, 210, 220)
  r5_258.Color = r6_258
  r5_258.Filled = false
  r5_258.Radius = 100
  r5_258.Position = game.Workspace.CurrentCamera.ViewportSize / 2
  local r6_258 = function()
    -- line: [0, 0] id: 262
    upval_1.Position = upval_0.ViewportSize / 2
    return
  end
  local r7_258 = function(r0_259)
    -- line: [0, 0] id: 259
    if r0_259.KeyCode == Enum.KeyCode.Delete then
      upval_0:UnbindFromRenderStep("FOVUpdate")
      upval_1:Remove()
    end
    return
  end
  r2_258.InputBegan:Connect(r7_258)
  local r8_258 = function(r0_263)
    -- line: [0, 0] id: 263
    local r2_263 = CFrame.new(upval_0.CFrame.Position, upval_0.CFrame.Position + r0_263 - upval_0.CFrame.Position.unit)
    upval_0.CFrame = r2_263
    return
  end
  local r9_258 = function(r0_260)
    -- line: [0, 0] id: 260
    local r4_260, r5_260, r6_260 = ipairs(upval_1:GetPlayers())
    if r8_260 ~= upval_1.LocalPlayer then
      if not r8_260.Character then
        local r9_260 = r8_260.Character:FindFirstChild(r0_260)
      end
      if not r9_260 then
        local r10_260, r11_260 = upval_0:WorldToViewportPoint(r9_260.Position)
        local r12_260 = Vector2.new(r10_260.x, r10_260.y)
        if r12_260 - upval_0.ViewportSize / 2.Magnitude < math.huge then
          if not r11_260 then
            if r12_260 - upval_0.ViewportSize / 2.Magnitude < upval_2 then
            end
          end
        end
      end
    end
    for r7_260, r8_260 in r4_260 do
      return r8_260
  end
  local r12_258 = function()
    -- line: [0, 0] id: 261
    upval_0()
    local r0_261 = upval_1("Head")
    if not r0_261 then
      local r1_261 = r0_261.Character:FindFirstChild("Head")
      if not r1_261 then
        upval_2(r0_261.Character.Head.Position)
      end
    end
    return
  end
  r1_258.RenderStepped:Connect(r12_258)
  return
end
r45_1:Button("高级自瞄", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 107
  local r3_107 = game:GetService("RunService")
  local r4_107 = game:GetService("UserInputService")
  local r5_107 = game:GetService("Players")
  local r7_107 = Drawing.new("Circle")
  r7_107.Visible = true
  r7_107.Thickness = 2
  local r8_107 = Color3.fromRGB(0, 255, 0)
  r7_107.Color = r8_107
  r7_107.Filled = false
  r7_107.Radius = 100
  r7_107.Position = game.Workspace.CurrentCamera.ViewportSize / 2
  local r9_107 = r5_107.LocalPlayer:WaitForChild("PlayerGui")
  local r10_107 = Instance.new("ScreenGui")
  r10_107.Name = "FovAdjustGui"
  r10_107.Parent = r9_107
  local r11_107 = Instance.new("Frame")
  r11_107.Name = "MainFrame"
  local r12_107 = Color3.fromRGB(30, 30, 30)
  r11_107.BackgroundColor3 = r12_107
  r12_107 = Color3.fromRGB(128, 0, 128)
  r11_107.BorderColor3 = r12_107
  r11_107.BorderSizePixel = 2
  r12_107 = UDim2.new(0.3, 0, 0.3, 0)
  r11_107.Position = r12_107
  r12_107 = UDim2.new(0.4, 0, 0.4, 0)
  r11_107.Size = r12_107
  r11_107.Active = true
  r11_107.Draggable = true
  r11_107.Parent = r10_107
  r12_107 = Instance.new("TextButton")
  r12_107.Name = "MinimizeButton"
  r12_107.Text = "-"
  local r13_107 = Color3.fromRGB(255, 255, 255)
  r12_107.TextColor3 = r13_107
  r13_107 = Color3.fromRGB(50, 50, 50)
  r12_107.BackgroundColor3 = r13_107
  r13_107 = UDim2.new(0.9, 0, 0, 0)
  r12_107.Position = r13_107
  r13_107 = UDim2.new(0.1, 0, 0.1, 0)
  r12_107.Size = r13_107
  r12_107.Parent = r11_107
  local r16_107 = function()
    -- line: [0, 0] id: 108
    upval_0 = not upval_0
    if not upval_0 then
      local r2_108 = upval_1:TweenSize(0, 0.1, 0)
      upval_1:TweenSize(upval_1, r2_108, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
      upval_2.Text = "+"
    end
    r2_108 = upval_1:TweenSize(0, 0.4, 0)
    upval_1:TweenSize(upval_1, r2_108, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
    upval_2.Text = "-"
    return
  end
  r12_107.MouseButton1Click:Connect(r16_107)
  local r14_107 = Instance.new("TextLabel")
  r14_107.Name = "FovLabel"
  r14_107.Text = "自瞄范围"
  local r15_107 = Color3.fromRGB(255, 255, 255)
  r14_107.TextColor3 = r15_107
  r14_107.BackgroundTransparency = 1
  r15_107 = UDim2.new(0.1, 0, 0.1, 0)
  r14_107.Position = r15_107
  r15_107 = UDim2.new(0.8, 0, 0.2, 0)
  r14_107.Size = r15_107
  r14_107.Parent = r11_107
  r15_107 = Instance.new("TextBox")
  r15_107.Name = "FovSlider"
  r16_107 = tostring(100)
  r15_107.Text = r16_107
  r16_107 = Color3.fromRGB(255, 255, 255)
  r15_107.TextColor3 = r16_107
  r16_107 = Color3.fromRGB(50, 50, 50)
  r15_107.BackgroundColor3 = r16_107
  r16_107 = UDim2.new(0.1, 0, 0.3, 0)
  r15_107.Position = r16_107
  r16_107 = UDim2.new(0.8, 0, 0.2, 0)
  r15_107.Size = r16_107
  r15_107.Parent = r11_107
  r16_107 = Instance.new("TextLabel")
  r16_107.Name = "SmoothnessLabel"
  r16_107.Text = "自瞄平滑度"
  local r17_107 = Color3.fromRGB(255, 255, 255)
  r16_107.TextColor3 = r17_107
  r16_107.BackgroundTransparency = 1
  r17_107 = UDim2.new(0.1, 0, 0.5, 0)
  r16_107.Position = r17_107
  r17_107 = UDim2.new(0.8, 0, 0.2, 0)
  r16_107.Size = r17_107
  r16_107.Parent = r11_107
  r17_107 = Instance.new("TextBox")
  r17_107.Name = "SmoothnessSlider"
  local r18_107 = tostring(10)
  r17_107.Text = r18_107
  r18_107 = Color3.fromRGB(255, 255, 255)
  r17_107.TextColor3 = r18_107
  r18_107 = Color3.fromRGB(50, 50, 50)
  r17_107.BackgroundColor3 = r18_107
  r18_107 = UDim2.new(0.1, 0, 0.7, 0)
  r17_107.Position = r18_107
  r18_107 = UDim2.new(0.8, 0, 0.2, 0)
  r17_107.Size = r18_107
  r17_107.Parent = r11_107
  r18_107 = Instance.new("TextLabel")
  r18_107.Name = "CrosshairDistanceLabel"
  r18_107.Text = "自瞄预判距离"
  local r19_107 = Color3.fromRGB(255, 255, 255)
  r18_107.TextColor3 = r19_107
  r18_107.BackgroundTransparency = 1
  r19_107 = UDim2.new(0.1, 0, 0.9, 0)
  r18_107.Position = r19_107
  r19_107 = UDim2.new(0.8, 0, 0.2, 0)
  r18_107.Size = r19_107
  r18_107.Parent = r11_107
  r19_107 = Instance.new("TextBox")
  r19_107.Name = "CrosshairDistanceSlider"
  local r20_107 = tostring(5)
  r19_107.Text = r20_107
  r20_107 = Color3.fromRGB(255, 255, 255)
  r19_107.TextColor3 = r20_107
  r20_107 = Color3.fromRGB(50, 50, 50)
  r19_107.BackgroundColor3 = r20_107
  r20_107 = UDim2.new(0.1, 0, 1.1, 0)
  r19_107.Position = r20_107
  r20_107 = UDim2.new(0.8, 0, 0.2, 0)
  r19_107.Size = r20_107
  r19_107.Parent = r11_107
  local r21_107 = function()
    -- line: [0, 0] id: 111
    upval_1.Position = upval_0.ViewportSize / 2
    upval_1.Radius = upval_2
    return
  end
  local r22_107 = function(r0_115)
    -- line: [0, 0] id: 115
    if r0_115.KeyCode == Enum.KeyCode.Delete then
      upval_0:UnbindFromRenderStep("FOVUpdate")
      upval_1:Remove()
    end
    return
  end
  r4_107.InputBegan:Connect(r22_107)
  local r23_107 = function(r0_110)
    -- line: [0, 0] id: 110
    local r4_110, r5_110, r6_110 = ipairs(upval_1:GetPlayers())
    if r8_110 ~= upval_1.LocalPlayer then
      if not r8_110.Character then
        local r9_110 = r8_110.Character:FindFirstChild(r0_110)
      end
      if not r9_110 then
        local r10_110, r11_110 = upval_0:WorldToViewportPoint(r9_110.Position)
        local r12_110 = Vector2.new(r10_110.x, r10_110.y)
        if r12_110 - upval_0.ViewportSize / 2.Magnitude < math.huge then
          if not r11_110 then
            if r12_110 - upval_0.ViewportSize / 2.Magnitude < upval_2 then
            end
          end
        end
      end
    end
    for r7_110, r8_110 in r4_110 do
      return r8_110
  end
  local r26_107 = function()
    -- line: [0, 0] id: 113
    upval_0()
    local r0_113 = upval_1("Head")
    if not r0_113 then
      local r1_113 = r0_113.Character:FindFirstChild("Head")
      if not r1_113 then
        local r3_113 = r0_113.Character:FindFirstChild("HumanoidRootPart")
        if 0.1 >= r3_113.Velocity.Magnitude then
          if not false then
          end
          local r6_113 = CFrame.new(upval_4.CFrame.Position, r0_113.Character.Head.Position)
          upval_3 = r6_113
        end
      end
      upval_3 = upval_4.CFrame
      local r2_113 = upval_4.CFrame:Lerp(upval_3, 1 / upval_5)
      upval_4.CFrame = r2_113
      return
  end
  r3_107.RenderStepped:Connect(r26_107)
  local r26_107 = function(r0_109, r1_109)
    -- line: [0, 0] id: 109
    if not r0_109 then
      local r2_109 = tonumber(upval_0.Text)
      if not r2_109 then
        upval_1 = r2_109
      end
      local r4_109 = tostring(upval_1)
      upval_0.Text = r4_109
    end
    return
  end
  r15_107.FocusLost:Connect(r26_107)
  local r26_107 = function(r0_112, r1_112)
    -- line: [0, 0] id: 112
    if not r0_112 then
      local r2_112 = tonumber(upval_0.Text)
      if not r2_112 then
        upval_1 = r2_112
      end
      local r4_112 = tostring(upval_1)
      upval_0.Text = r4_112
    end
    return
  end
  r17_107.FocusLost:Connect(r26_107)
  local r26_107 = function(r0_114, r1_114)
    -- line: [0, 0] id: 114
    if not r0_114 then
      local r2_114 = tonumber(upval_0.Text)
      if not r2_114 then
        upval_1 = r2_114
      end
      local r4_114 = tostring(upval_1)
      upval_0.Text = r4_114
    end
    return
  end
  r19_107.FocusLost:Connect(r26_107)
  return
end
r45_1:Button("自瞄可调", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 196
  local r0_196 = loadstring(game:HttpGet("https://cdn.wearedevs.net/scripts/BTools.txt"))
  r0_196()
  return
end
r46_1:Button("工具包", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 194
  local r1_194 = game:GetObjects("rbxassetid://6695644299")
  local r0_194 = loadstring(r1_194[1].Source)
  r0_194()
  return
end
r46_1:Button("F3X", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 29
  saveinstance()
  return
end
r46_1:Button("保存游戏", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 48
  game:Shutdown()
  return
end
r46_1:Button("离开游戏", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 248
  local r2_248 = function(r0_249)
    -- line: [0, 0] id: 249
    Notify("玩家加入", r0_249.Name .. " 加入了游戏", "rbxassetid://17360377302", 5)
    return
  end
  game.Players.PlayerAdded:Connect(r2_248)
  local r2_248 = function(r0_250)
    -- line: [0, 0] id: 250
    Notify("玩家离开", r0_250.Name .. " 离开了游戏", "rbxassetid://17360377302", 5)
    return
  end
  game.Players.PlayerRemoving:Connect(r2_248)
  return
end
r46_1:Button("用户通知", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 150
  XiaoLing = "小凌中心.Cocoe"
  local r0_150 = loadstring(game:HttpGet("https://raw.githubusercontent.com/flyspeed7/Xiao-Ling-NEO.UI/main/%E2%82%AA%E5%B0%8F%E5%87%8C%E4%B8%AD%E5%BF%83(%E6%96%B0%E7%89%88ui).txt"))
  r0_150 = r0_150("小凌中心")
  r0_150("作者QQ:1211373508")
  return
end
r48_1:Button("小凌中心", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 16
  local r0_16 = loadstring("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/useranewrff/roblox-/main/%E6%9D%A1%E6%AC%BE%E5%8D%8F%E8%AE%AE\"))()\
")
  r0_16()
  return
end
r48_1:Button("导管中心", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 276
  local r0_276 = getgenv()
  r0_276.XC = "作者XC"
  r0_276 = loadstring(game:HttpGet("https://pastebin.com/raw/PAFzYx0F"))
  r0_276()
  return
end
r48_1:Button("XSC卡密x", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 179
  local r0_179 = loadstring(game:HttpGet("https://raw.githubusercontent.com/XiaoYunCN/UWU/main/%E5%85%B6%E4%BB%96%E5%9B%BD%E5%86%85%E8%84%9A%E6%9C%AC/%E6%98%9F%E7%A9%BA%E8%84%9A%E6%9C%AC/MoonSecV3.lua"))
  r0_179()
  return
end
r48_1:Button("星空脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 239
  lin = "作者林"
  lin = "林QQ群 747623342"
  local r0_239 = loadstring(game:HttpGet("https://raw.githubusercontent.com/linnblin/lin/main/lin"))
  r0_239()
  return
end
r48_1:Button("林脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 222
  local r0_222 = loadstring(game:HttpGet("https://raw.githubusercontent.com/dingding123hhh/vvbnn/main/%E4%B8%81%E4%B8%81%E8%84%9A%E6%9C%AC%E9%98%89%E5%89%B2.txt"))
  r0_222()
  return
end
r48_1:Button("丁丁脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 209
  jianke_V4 = "作者_初夏"
  jianke__V4 = "作者QQ1412152634"
  jianke___V4 = "剑客QQ群347724155"
  local r0_209 = loadstring(game:HttpGet("https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia"))
  r0_209()
  return
end
r48_1:Button("剑客V4修复版", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 50
  local r0_50 = loadstring(game:HttpGet("https://raw.githubusercontent.com/XiaoYunCN/LOL/main/%E4%BA%91%E8%84%9A%E6%9C%ACCloud%20script.lua", true))
  r0_50()
  return
end
r48_1:Button("☁云脚本☁", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 238
  local r0_238 = loadstring(game:HttpGet("https://raw.githubusercontent.com/sharksharksharkshark/shark-shark-shark-shark-shark/main/shark-scriptlollol.txt", true))
  r0_238()
  return
end
r48_1:Button("鲨脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 190
  local r0_190 = loadstring(game:HttpGet("https://pastebin.com/raw/M29MuQsP"))
  r0_190()
  return
end
r48_1:Button("河流脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 66
  local r0_66 = loadstring("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/bbamxbbamxbbamx/codespaces-blank/main/%E7%99%BD\"))()")
  r0_66()
  return
end
r48_1:Button("地岩脚本", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 253
  local r0_253 = loadstring(game:HttpGet("https://raw.githubusercontent.com/krlpl/dkdjdj/main/%E6%B7%B7%E6%B7%86.txt"))
  r0_253()
  return
end
r49_1:Button("落叶中心 k1s", r114_1)
local r114_1 = function()
  -- line: [0, 0] id: 176
  local r0_176 = loadstring(game:HttpGet("https://raw.githubusercontent.com/krlpl/Qing-YunX/main/%E6%83%85%E4%BA%91%E6%B7%B7%E6%B7%86.lua"))
  r0_176()
  return
end
r49_1:Button("落叶中心 情云", r114_1)
local r111_1 = function(r0_235)
  -- line: [0, 0] id: 235
  local r5_235 = workspace.CurrentCamera:FindFirstChildOfClass("BlurEffect")
  if not r0_235 then
    if r5_235 then
      local r6_235 = Instance.new("BlurEffect", workspace.CurrentCamera)
    end
    r6_235 = workspace:GetPropertyChangedSignal("CurrentCamera")
    local r8_235 = function()
      -- line: [0, 0] id: 236
      upval_0 = workspace.CurrentCamera
      if not upval_1 then
        if not upval_1.Parent then
          upval_1.Parent = upval_0
        end
      end
      local r0_236 = Instance.new("BlurEffect", upval_0)
      upval_1 = r0_236
      return
    end
    r6_235:Connect(r8_235)
    r6_235 = game:GetService("RunService")
    local r8_235 = function(r0_237)
      -- line: [0, 0] id: 237
      local r3_237 = math.abs(upval_0.CFrame.LookVector - upval_1.Magnitude)
      upval_2.Size = r3_237 * upval_3 * upval_4 / 2
      upval_1 = upval_0.CFrame.LookVector
      return
    end
    r6_235.Heartbeat:Connect(r8_235)
  end
  if not r6_235 then
    r6_235:Destroy()
  end
  return
end
local r117_1 = function(r0_173)
  -- line: [0, 0] id: 173
  upval_0(r0_173)
  return
end
r51_1:Button("动态模糊", "AL", false, r117_1)
local r115_1 = function()
  -- line: [0, 0] id: 228
  local r1_228 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
  local r2_228 = Instance.new("BlurEffect")
  r2_228.Size = 7
  r2_228.Parent = r1_228
  wait(5)
  r2_228:Destroy()
  return
end
r51_1:Button("轻微动态模糊", r115_1)
local r115_1 = function()
  -- line: [0, 0] id: 288
  local r0_288 = game:GetService("PostProcessingService")
  local r1_288 = Instance.new("DepthOfFieldEffect")
  r1_288.FarIntensity = 0.5
  local r2_288 = Vector3.new(10, 0, 0)
  r1_288.FocusDistance = r2_288
  local r2_288 = function()
    -- line: [0, 0] id: 289
    if game.Players.LocalPlayer.Character then
      local r1_289 = game.Players.LocalPlayer.CharacterAdded:Wait()
    end
    local r2_289 = r1_289:WaitForChild("Humanoid")
    local r5_289 = function()
      -- line: [0, 0] id: 291
      upval_0:ClearAll()
      return
    end
    r2_289.Died:Connect(r5_289)
    local r4_289 = game.Workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject")
    local r6_289 = function()
      -- line: [0, 0] id: 290
      if not upval_0.RootPart then
        local r3_290 = Vector3.new(upval_1.CameraSubject.Position - upval_0.RootPart.Position.Magnitude, 0, 0)
        upval_2.FocusDistance = r3_290
        upval_1.DepthOfFieldEffect = upval_2
      end
      return
    end
    r4_289:Connect(r6_289)
    return
  end
  r2_288()
  return
end
r51_1:Button("远处模糊", r115_1)
local r114_1 = function(r0_166)
  -- line: [0, 0] id: 166
  if r0_166.TempImageLabel then
    local r4_166 = Instance.new("ImageLabel")
    r4_166.BackgroundTransparency = 1
    r4_166.Parent = r0_166.Parent
    r0_166.TempImageLabel = r4_166
  end
  r4_166 = UDim2.new(1, 0, 1, 0)
  r4_166.Size = r4_166
  r4_166.Image = r0_166.Image
  local r6_166 = function()
    -- line: [0, 0] id: 168
    local r0_168 = Instance.new("ImageLabel")
    r0_168.BackgroundTransparency = 1
    local r1_168 = UDim2.new(1, 0, 1, 0)
    r0_168.Size = r1_168
    r0_168.Image = upval_0.Image
    r1_168 = Color3.new(1, 1, 1)
    r0_168.ImageColor3 = r1_168
    r0_168.ImageTransparency = 0.5
    r0_168.Parent = game.Workspace
    r1_168 = Instance.new("ImageFilter")
    r1_168.FilterType = Enum.ImageFilterType.GaussianBlur
    r1_168.Radius = upval_1
    r1_168.StandardDeviation = upval_2
    r0_168.ImageFilter = r1_168
    return
  end
  local r7_166 = game:GetService("RunService")
  local r9_166 = function()
    -- line: [0, 0] id: 167
    upval_0()
    return
  end
  r7_166.RenderStepped:Connect(r9_166)
  return
end
local r118_1 = function(r0_292)
  -- line: [0, 0] id: 292
  upval_0(r0_292)
  return
end
r51_1:Button("高斯模糊", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 151
  local r0_151 = loadstring(game:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))
  r0_151()
  return
end
r52_1:Button("光影", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 76
  local r0_76 = loadstring(game:HttpGet("https://pastebin.com/raw/Bkf0BJb3"))
  r0_76()
  return
end
r52_1:Button("RTX高仿", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 26
  local r0_26 = loadstring(game:HttpGet("https://pastebin.com/raw/jHBfJYmS"))
  r0_26()
  return
end
r52_1:Button("超高画质", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 77
  local r0_77 = loadstring(game:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))
  r0_77()
  return
end
r52_1:Button("光影v4", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 101
  local r0_101 = loadstring(game:HttpGet("https://pastebin.com/raw/jHBfJYmS"))
  r0_101()
  return
end
r52_1:Button("光影浅", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 54
  local r0_54 = loadstring(game:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))
  r0_54()
  return
end
r52_1:Button("光影深", r118_1)
function GetItems()
  -- line: [0, 0] id: 19
  local r2_19 = game:GetService("Workspace")
  local r1_19, r2_19, r3_19 = pairs(r2_19.Game.Entities.CashBundle:GetChildren())
  table.insert(r0_19, r5_19)
  for r4_19, r5_19 in r1_19 do
    r2_19 = game:GetService("Workspace")
    local r1_19, r2_19, r3_19 = pairs(r2_19.Game.Entities.ItemPickup:GetChildren())
    table.insert(r0_19, r5_19)
    for r4_19, r5_19 in r1_19 do
      return r0_19
end
function Collect(r0_241)
  -- line: [0, 0] id: 241
  local r1_241 = r0_241:FindFirstChildOfClass("ClickDetector")
  if not r1_241 then
    fireclickdetector(r0_241:FindFirstChildOfClass("ClickDetector"))
  end
  r1_241 = r0_241:FindFirstChildOfClass("Part")
  if not r1_241 then
    r1_241 = r0_241:FindFirstChildOfClass("Part")
    fireclickdetector(r1_241:FindFirstChildOfClass("ClickDetector"))
  end
  return
end
function ItemFarmFunc()
  -- line: [0, 0] id: 148
  if not ItemFarm then
    local r0_148 = task.wait()
    if not r0_148 then
      r0_148 = GetItems()
      local r1_148, r2_148, r3_148 = pairs(r0_148)
      if ItemFarm == false then
      end
      local r7_148 = function()
        -- line: [0, 0] id: 149
        local r1_149 = upval_0:FindFirstChildOfClass("Part")
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_149.CFrame
        task.wait(0.5)
        Collect(upval_0)
        task.wait(0.5)
        return
      end
      pcall(r7_148)
      for r4_148, r5_148 in r1_148 do
      end
    end
    return
end
local r120_1 = function(r0_266)
  -- line: [0, 0] id: 266
  ItemFarm = r0_266
  if not ItemFarm then
    local r2_266 = function()
      -- line: [0, 0] id: 267
      ItemFarmFunc()
      return
    end
    pcall(r2_266)
  end
  return
end
r54_1:Toggle("自动捡垃圾", "SJXJ", false, r120_1)
local r118_1 = function()
  -- line: [0, 0] id: 147
  if not game.Players.LocalPlayer.Character then
    local r0_147 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
  end
  if not r0_147 then
    local r1_147 = CFrame.new(teleportPosition)
    r0_147.CFrame = r1_147
  end
  warn("HumanoidRootPart not found.")
  return
end
r54_1:Button("传送到银行", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 74
  local r1_74 = game:GetObjects("rbxassetid://8127297852")
  local r0_74 = loadstring(r1_74[1].Source)
  r0_74()
  return
end
r56_1:Button("FE C00lgui", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 257
  local r0_257 = loadstring(game:HttpGet("https://pastebin.com/raw/JipYNCht"))
  r0_257()
  return
end
r56_1:Button("FE 1x1x1x1", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 23
  local r0_23 = loadstring(game:HttpGet("https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui"))
  r0_23()
  return
end
r56_1:Button("FE动画中心", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 186
  local r0_186 = loadstring(game:HttpGet("https://pastebin.com/raw/XR4sGcgJ"))
  r0_186()
  return
end
r56_1:Button("FE变玩家", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 120
  local r0_120 = loadstring(game:HttpGet("https://raw.githubusercontent.com/Tescalus/Pendulum-Hubs-Source/main/Pendulum%20Hub%20V5.lua"))
  r0_120()
  return
end
r56_1:Button("FE猫娘R63", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 252
  local r0_252 = loadstring(game:HttpGet("https://pastefy.ga/a7RTi4un/raw"))
  r0_252()
  return
end
r56_1:Button("FE", r118_1)
r58_1:Label("不说什么")
local r118_1 = function()
  -- line: [0, 0] id: 134
  local r0_134 = loadstring(game:HttpGet("https://pastebin.com/raw/tWGxhNq0"))
  r0_134()
  return
end
r60_1:Button("syn", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 55
  local r0_55 = loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/Chillz-s-scripts/main/Synapse-X-Remake.lua"))
  r0_55()
  return
end
r60_1:Button("syn2", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 295
  local r0_295 = loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3"))
  r0_295()
  return
end
r60_1:Button("阿尔宙斯V3", r118_1)
r62_1:Label("请加入服务器")
local r120_1 = function(r0_83)
  -- line: [0, 0] id: 83
  _G.On2 = r0_83
  if not game.Players.LocalPlayer.Character then
    local r2_83 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
  end
  if not r2_83 then
    local r3_83 = CFrame.new(-79.9094696, 19.8263607, 8124.82129, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    r2_83.CFrame = r3_83
    r2_83.Anchored = false
  end
  wait(0.1)
  r3_83 = game:GetService("RunService")
  local r5_83 = function()
    -- line: [0, 0] id: 84
    if not _G.On2 then
      workspace.Gravity = math.huge
      if not upval_0 then
        local r1_84 = CFrame.new(-79.9094696, 19.8263607, 8124.82129, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        upval_0.CFrame = r1_84
        if not _G.Prox then
          fireproximityprompt(_G.Prox, 0)
        end
        workspace.Gravity = 196.2
      end
    end
    return
  end
  r3_83.RenderStepped:Connect(r5_83)
  return
end
r64_1:Toggle("自动锻炼", "AS", false, r120_1)
local r120_1 = function(r0_97)
  -- line: [0, 0] id: 97
  _G.auto = r0_97
  if not _G.auto then
    local r2_97 = function()
      -- line: [0, 0] id: 98
      local r0_98 = game:GetService("CoreGui")
      r0_98.PurchasePromptApp.Enabled = false
      return
    end
    pcall(r2_97)
    task_defer(autoworkout)
  end
  local r2_97 = function()
    -- line: [0, 0] id: 99
    local r0_99 = game:GetService("CoreGui")
    r0_99.PurchasePromptApp.Enabled = true
    return
  end
  pcall(r2_97)
  return
end
r64_1:Toggle("自动强度", "AQQD", false, r120_1)
local r120_1 = function(r0_264)
  -- line: [0, 0] id: 264
  _G.Value = r0_264
  if not _G.value then
    local r1_264 = game:GetService("CoreGui")
    r1_264.PurchasePromptApp.Enabled = false
  end
  _G.Value = value
  r1_264 = game:GetService("CoreGui")
  r1_264.PurchasePromptApp.Enabled = true
  return
end
r64_1:Toggle("删除购买提示", "DBY", false, r120_1)
local r118_1 = function()
  -- line: [0, 0] id: 202
  GetBadges()
  return
end
r65_1:Button("获取所有勋章", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 203
  local r1_203 = CFrame.new(85.869438171387, 11.751949310303, -198.07127380371)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_203
  return
end
r66_1:Button("传送到开始区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 244
  local r1_244 = CFrame.new(93.607475280762, 11.751947402954, -10.266206741333)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_244
  return
end
r66_1:Button("传送到健身区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 103
  local r1_103 = CFrame.new(78.863845825195, 11.751947402954, 228.96903991699)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_103
  return
end
r66_1:Button("传送到食物区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 17
  local r1_17 = CFrame.new(88.998870849609, 11.751949310303, 502.90997314453)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_17
  return
end
r66_1:Button("传送到街机区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 160
  local r1_160 = CFrame.new(85.670776367188, 11.751947402954, 788.59973144531)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_160
  return
end
r66_1:Button("传送到农场区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 100
  local r1_100 = CFrame.new(84.87281036377, 11.841770172119, 1139.7509765625)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_100
  return
end
r66_1:Button("传送到城堡区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 287
  local r1_287 = CFrame.new(92.632270812988, 11.841767311096, 1692.7890625)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_287
  return
end
r66_1:Button("传送到蒸汽朋克区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 135
  local r1_135 = CFrame.new(98.696136474609, 16.015085220337, 2505.2131347656)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_135
  return
end
r66_1:Button("传送到迪斯科区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 106
  local r1_106 = CFrame.new(88.429481506348, 11.841769218445, 3425.9416503906)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_106
  return
end
r66_1:Button("传送到太空区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 187
  local r1_187 = CFrame.new(63.558059692383, 11.841663360596, 4340.69921875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_187
  return
end
r66_1:Button("传送到糖果区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 153
  local r1_153 = CFrame.new(78.009208679199, 11.841663360596, 5226.6020507813)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_153
  return
end
r66_1:Button("送到实验室区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 131
  local r1_131 = CFrame.new(80.260902404785, 12.090268135071, 6016.1655273438)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_131
  return
end
r66_1:Button("传送到热带区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 221
  local r1_221 = CFrame.new(38.475330352783, 25.801530838013, 6937.779296875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_221
  return
end
r66_1:Button("传送到恐龙区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 75
  local r1_75 = CFrame.new(99.818672180176, 12.89099407196, 7901.7475585938)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_75
  return
end
r66_1:Button("传送到复古区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 247
  local r1_247 = CFrame.new(63.472438812256, 11.841662406921, 8983.810546875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_247
  return
end
r66_1:Button("传送到冬季区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 22
  local r1_22 = CFrame.new(105.36250305176, 26.448202133179, 9970.0849609375)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_22
  return
end
r66_1:Button("传送到深海区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 59
  local r1_59 = CFrame.new(68.694145202637, 15.10858631134, 10938.654296875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_59
  return
end
r66_1:Button("传送到狂野西部区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 211
  local r1_211 = CFrame.new(86.751457214355, 11.313281059265, 12130.349609375)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_211
  return
end
r66_1:Button("传送到豪华公寓区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 139
  local r1_139 = CFrame.new(111.25597381592, 11.408829689026, 12945.57421875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_139
  return
end
r66_1:Button("传送到宝剑战斗区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 169
  local r1_169 = CFrame.new(121.14932250977, 11.313281059265, 14034.50390625)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_169
  return
end
r66_1:Button("传送到童话区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 130
  local r1_130 = CFrame.new(108.21423339844, 11.813281059265, 15131.861328125)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_130
  return
end
r66_1:Button("传送到桃花区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 251
  local r1_251 = CFrame.new(135.78338623047, 21.76291847229, 16204.975585938)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_251
  return
end
r66_1:Button("传送到厨房区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 200
  local r1_200 = CFrame.new(47.360866546631, 12.251780509949, 17656.04296875)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_200
  return
end
r66_1:Button("传送到下水道区域", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 140
  assert(Drawing, "missing dependency: 'Drawing'")
  local r0_140 = game:GetService("Players")
  local r1_140 = game:GetService("RunService")
  local r5_140 = Color3.new(0, 0, 0)
  local r6_140 = Color3.new(1, 0, 0)
  local r7_140 = Color3.new(1, 1, 1)
  local r8_140 = Color3.new(0, 0, 0)
  local r9_140 = Color3.new(0, 1, 0)
  local r10_140 = Color3.new(1, 0, 0)
  local r11_140 = Vector2.new(4, 6)
  local r12_140 = function(r0_141, r1_141)
    -- line: [0, 0] id: 141
    local r2_141 = Drawing.new(r0_141)
    local r3_141, r4_141, r5_141 = pairs(r1_141)
    r2_141[r6_141] = r7_141
    for r6_141, r7_141 in r3_141 do
      return r2_141
  end
  local r13_140 = function(r0_143)
    -- line: [0, 0] id: 143
    local r2_143 = math.floor(r0_143.X)
    return Vector2.new()
    return 
  end
  local r14_140 = function(r0_142)
    -- line: [0, 0] id: 142
    local r2_142 = upval_0("Square", {Color = upval_1, Thickness = 3, Filled = false})
    r2_142 = upval_0("Square", {Color = upval_2, Thickness = 1, Filled = false})
    if not syn then
      if RectDynamic then
        if 2 then
        end
      end
    end
    r2_142 = upval_0("Text", {
      Color = upval_3,
      Font = 1,
      Outline = true,
      Center = true,
      Size = 13,
    })
    r2_142 = upval_0("Line", {Thickness = 3, Color = upval_4})
    r2_142 = upval_0("Line", {Thickness = 1})
    upval_5[r0_142] = r1_142
    return
  end
  local r15_140 = function(r0_144)
    -- line: [0, 0] id: 144
    if upval_0[r0_144] then
      return
    end
    local r2_144, r3_144, r4_144 = pairs(upval_0[r0_144])
    r6_144:Remove()
    for r5_144, r6_144 in r2_144 do
      upval_0[r0_144] = nil
      return
  end
  local r16_140 = function()
    -- line: [0, 0] id: 145
    local r1_145 = math.tan(math.rad(upval_0.FieldOfView * 0.5))
    local r2_145, r3_145, r4_145 = pairs(upval_1)
    if not r5_145.Character then
      if not r5_145.Team then
        if r5_145.Team ~= upval_2.Team then
        end
        local r8_145 = r5_145.Character:FindFirstChildOfClass("Humanoid")
        local r9_145 = r5_145.Character:GetPivot()
        local r10_145, r11_145 = upval_0:WorldToViewportPoint(r9_145.Position)
        if not r11_145 then
          local r15_145 = Vector2.new(r10_145.X, r10_145.Y)
          local r18_145 = upval_4(upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3)
          r6_145.boxOutline.Size = r18_145
          r18_145 = upval_4(r15_145 - upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3 * 0.5)
          r6_145.boxOutline.Position = r18_145
          r6_145.box.Size = r6_145.boxOutline.Size
          r6_145.box.Position = r6_145.boxOutline.Position
          r18_145 = string.lower(r5_145.Name)
          r6_145.name.Text = r18_145
          r18_145 = upval_4(r15_145 - Vector2.yAxis * upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3.Y * 0.5 + r6_145.name.TextBounds.Y + 2)
          r6_145.name.Position = r18_145
          if not r8_145 then
            if r8_145.Health then
            end
          end
          r18_145 = upval_5:Lerp(upval_6, 100 / 100)
          local r20_145 = upval_4(r15_145 - upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3 * 0.5)
          r6_145.healthOutline.From = r20_145 - Vector2.xAxis * 5
          local r21_145 = Vector2.new(0.5, -0.5)
          r20_145 = upval_4(r15_145 - upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3 * r21_145)
          r6_145.healthOutline.To = r20_145 - Vector2.xAxis * 5
          r6_145.health.From = r6_145.healthOutline.To
          r20_145 = upval_4(r6_145.healthOutline.To:Lerp(r6_145.healthOutline.From, 100 / 100))
          r6_145.health.To = r20_145
          r6_145.health.Color = r18_145
          r6_145.healthOutline.From = r6_145.healthOutline.From - Vector2.yAxis
          r6_145.healthOutline.To = r6_145.healthOutline.To + Vector2.yAxis
          local r19_145, r20_145, r21_145 = pairs(r6_145)
          r6_145.healthOutline.From.Visible = r11_145
          for r22_145, r23_145 in r19_145 do
          end
          local r12_145, r13_145, r14_145 = pairs(r6_145)
          upval_0.ViewportSize.Y / r1_145 * 2 * r10_145.Z * upval_3 * 0.5.Visible = false
          for r15_145, r16_145 in r12_145 do
          end
        end
        local r8_145, r9_145, r10_145 = pairs(r6_145)
        r12_145.Visible = false
        for r11_145, r12_145 in r8_145 do
          for r5_145, r6_145 in r2_145 do
            return
  end
  r0_140.PlayerAdded:Connect(r14_140)
  r0_140.PlayerRemoving:Connect(r15_140)
  r1_140.RenderStepped:Connect(r16_140)
  local r17_140, r18_140, r19_140 = ipairs(r0_140:GetPlayers())
  if r21_140 ~= r0_140.LocalPlayer then
    r14_140(r21_140)
  end
  for r20_140, r21_140 in r17_140 do
    return
end
r68_1:Button("查看游戏中的所有玩家--包括血量条", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 157
  _G.HeadSize = 130
  _G.Disabled = true
  local r0_157 = game:GetService("RunService")
  local r1_157 = game:GetService("Players")
  local r5_157 = function()
    -- line: [0, 0] id: 158
    if not _G.Disabled then
      local r0_158, r1_158, r2_158 = pairs(upval_0:GetPlayers())
      if r4_158.Name ~= upval_1.Name then
        if not r4_158.Character then
          local r5_158 = r4_158.Character:FindFirstChild("HumanoidRootPart")
          if not r5_158 then
            local r6_158 = function()
              -- line: [0, 0] id: 159
              local r1_159 = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
              upval_0.Character.HumanoidRootPart.Size = r1_159
              upval_0.Character.HumanoidRootPart.Transparency = 0.7
              r1_159 = BrickColor.new("Really blue")
              upval_0.Character.HumanoidRootPart.BrickColor = r1_159
              upval_0.Character.HumanoidRootPart.Material = Enum.Material.Neon
              upval_0.Character.HumanoidRootPart.CanCollide = false
              return
            end
            pcall(r6_158)
          end
        end
      end
      for r3_158, r4_158 in r0_158 do
      end
      return
  end
  r0_157.RenderStepped:Connect(r5_157)
  return
end
r68_1:Button("范围", r118_1)
local r120_1 = function(r0_230)
  -- line: [0, 0] id: 230
  local r3_230 = game:GetService("Players")
  if not r2_230[r0_230] then
    if not workspace.Tycoon.TycoonFloor[r2_230[r0_230]] then
      r3_230.LocalPlayer.Character:MoveTo(workspace.Tycoon.TycoonFloor[r2_230[r0_230]].Position)
    end
  end
  warn("无效的基地位置：" .. r0_230)
  return
end
r69_1:Dropdown("基地传送", "基地传送", {
  "阿尔法",
  "布拉沃",
  "查理",
  "德尔塔",
  "埃科",
  "福克斯特罗特",
  "高尔夫",
  "酒店",
  "基洛",
  "利马",
  "欧米茄",
  "罗密欧",
  "塞拉",
  "探戈",
  "维克多",
  "祖鲁",
}, r120_1)
r69_1:Label("执行前开一枪")
local r118_1 = function()
  -- line: [0, 0] id: 284
  local r2_284 = function(r0_285)
    -- line: [0, 0] id: 285
    if not r0_285 then
      r0_285.Ammo = 1e+015
      r0_285.Mode = "Auto"
      r0_285.FireModes.Auto = true
      r0_285.FireRate = 1e+016
      r0_285.DamageMultiplier = 1000000000
      r0_285.Distance = 1000000000
      r0_285.VRecoil = r1_285
      r0_285.HRecoil = r1_285
      r0_285.RecoilPunch = 0
      r0_285.VPunchBase = 0
      r0_285.HPunchBase = 0
      r0_285.DPunchBase = 0
      r0_285.MinRecoilPower = 0
      r0_285.MaxRecoilPower = 0
      r0_285.BSpeed = 100000000
      r0_285.BDrop = 0
      r0_285.MinSpread = 0
      r0_285.MaxSpread = 0
    end
    return
  end
  local r3_284, r4_284, r5_284 = ipairs(game.Players.LocalPlayer.Backpack:GetChildren())
  local r8_284 = r7_284:FindFirstChild("ACS_Modulo")
  if not r8_284 then
    r8_284 = r7_284.ACS_Modulo:FindFirstChild("Variaveis")
    if not r8_284 then
      r8_284 = r7_284.ACS_Modulo.Variaveis:FindFirstChild("Settings")
    end
  end
  if not r8_284 then
    local r9_284, r10_284 = pcall(require, r8_284)
    if not r9_284 then
      r2_284(r10_284)
    end
    local r13_284 = tostring(r10_284)
    warn("Failed to modify gun: " .. r13_284)
  end
  for r6_284, r7_284 in r3_284 do
    return
end
r69_1:Button("修改--[无限子弹]", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 195
  local r2_195, r3_195, r4_195 = ipairs(workspace["Game Systems"]:GetDescendants())
  local r7_195 = r6_195:IsA("Model")
  if not r7_195 then
    r7_195 = r6_195.Name:match("^Airdrop_")
    if not r7_195 then
      game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r6_195.PrimaryPart.CFrame
    end
  end
  for r5_195, r6_195 in r2_195 do
    return
end
r70_1:Button("传送到空投", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 129
  local r0_129 = game:GetService("Players")
  if not r0_129.LocalPlayer then
    local r2_129 = r0_129.LocalPlayer:FindFirstChild("leaderstats")
    if not r2_129 then
      r2_129 = r0_129.LocalPlayer.leaderstats:FindFirstChild("Team")
      if not r2_129 then
        local r3_129 = workspace:FindFirstChild("Tycoon")
        if not r3_129 then
          local r4_129 = r3_129:FindFirstChild("Tycoons")
          if not r4_129 then
            local r5_129 = r4_129:FindFirstChild(r4_129)
            if not r5_129 then
              local r6_129 = r5_129:FindFirstChild("Essentials")
              if not r6_129 then
                local r7_129 = r6_129:FindFirstChild("Spawn")
                if not r7_129 then
                  if not r0_129.LocalPlayer.Character then
                    local r9_129 = r0_129.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if not r9_129 then
                      local r10_129 = CFrame.new(r7_129.Position)
                      r0_129.LocalPlayer.Character.HumanoidRootPart.CFrame = r10_129
                    end
                  end
                  warn("Character or HumanoidRootPart not found.")
                end
                warn("Spawn part not found in Essentials.")
              end
              warn("Essentials not found in team base.")
            end
            local r8_129 = tostring(r0_129.LocalPlayer.leaderstats.Team.Value)
            warn("Team base not found for team value: " .. r8_129)
          end
          warn("Tycoons folder not found in Tycoon.")
        end
        warn("Tycoon folder not found in workspace.")
      end
    end
  end
  warn("Player's leaderstats or Team not found.")
  return
end
r70_1:Button("传送自己的基地", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 3
  local r2_3, r3_3, r4_3 = ipairs(workspace.Tycoon.Tycoons:GetChildren())
  local r7_3 = r6_3:FindFirstChild("Owner")
  if not r7_3 then
    if r6_3.Owner.Value == lp then
    end
  end
  for r5_3, r6_3 in r2_3 do
    r2_3 = tostring(workspace["Game Systems"].CapturePoint["Captured Team"].Value)
    if r2_3 ~= r6_3.Name then
    end
    r2_3 = game:GetService("RunService")
    r2_3.Stepped:wait()
    r3_3 = CFrame.new(70.7639999, 44.887001, 189)
    r4_3 = Vector3.new(0, 5, 0)
    tp(r3_3 + r4_3)
    r2_3 = tostring(workspace["Game Systems"].CapturePoint["Captured Team"].Value)
    if r2_3 == r6_3.Name then
    end
    wait(12)
    tp(lp.Character.HumanoidRootPart.CFrame)
    return
end
r70_1:Button("直接占领--旗帜", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 286
  local r1_286 = CFrame.new(73.220329284668, 47.999988555908, 191.06993103027)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_286
  return
end
r70_1:Button("传送旗帜", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 193
  local r1_193 = CFrame.new(-9.7486524581909, 48.662540435791, 700.22454833984)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_193
  return
end
r70_1:Button("传送油桶1", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 30
  local r1_30 = CFrame.new(76.482437133789, 105.25657653809, -2062.3896484375)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_30
  return
end
r70_1:Button("传送油桶2", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 214
  local r1_214 = CFrame.new(-28.840208053589, 49.340400695801, -416.99215698242)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_214
  return
end
r70_1:Button("传送油桶3", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 299
  local r1_299 = CFrame.new(69.483901977539, 105.25657653809, 3434.9033203125)
  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = r1_299
  return
end
r70_1:Button("传送油桶4", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 49
  local r0_49 = loadstring(game:HttpGet("https://pastebin.com/raw/iM89xGLG"))
  r0_49()
  return
end
r72_1:Button("落叶巴掌模拟", r118_1)
local r118_1 = function()
  -- line: [0, 0] id: 174
  local r0_174 = loadstring(game:HttpGet("https://pastebin.com/raw/uEa57kC3"))
  r0_174()
  return
end
r74_1:Button("落叶合并滴管", r118_1)
r76_1:Label("请加入服务器")
return
