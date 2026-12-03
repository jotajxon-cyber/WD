-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

local httpService, players, stats, players2, userInputService2, tweenService, runService,
  httpService2, coreGui, lighting, replicatedStorage, v114, localPlayer2, v115, playerGui,
  nexVoidHub, touchEnabled2, v143, v144, v145, v146, mobileCrosshair, pcCursor, v168, k,
  mainFrame, animeBackground, frame, openButton, v200, v201, v202, v203, searchContainer,
  textBox2, centerContainer, sidebar, contentArea, frame4, frame5, frame8, textButton2,
  uiStroke5, textButton3, v217, textButton4, instance7, v250, v251, v252, v257, v653, v692,
  textSize, v697, v703, v734, v735, v736, v737, v738, v739, menuConfigCard, textBox4, frame42,
  textButton20, textButton21, textButton22, textButton23, textButton24, v1001, v1002

do
  do
  end

  httpService = (game:GetService("HttpService"))

  do
  end

  players = game:GetService("Players")

  do
  end

  stats = (game:GetService("Stats"))

  do
  end

  local marketplaceService = (game:GetService("MarketplaceService"))

  do
  end

  local userInputService = game:GetService("UserInputService")
  local localPlayer = players.LocalPlayer
  local v1 = "SysData_" .. localPlayer.UserId .. ".txt"
  local v2 = 1

  local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
    v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39,
    v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57,
    v58, v59

  pcall(function()
    do
    end

    local v60 = isfile and isfile(v1)

    if v60 then
      local v61
      v61 = readfile(v1)

      local v62
      v62 = string.match(v61, "%d+")

      if v62 then
        v2 = (tonumber(v62)) + 1
      end
    end

    if writefile then
      writefile(v1, "SysCore_" .. (tostring(v2)))
    end

    return
  end)

  do
  end

  do
  end

  do
  end

  local touchEnabled = userInputService.TouchEnabled and not userInputService.MouseEnabled
      and "Mobile"
    or "PC"

  local v63 = touchEnabled

  do
  end

  do
  end

  local v64 = v2 == 1 and "Sim" or "Nao"
  local v65 = v64
  local hwid = "Unknown"

  pcall(function()
    if gethwid then
      hwid = (gethwid())
    end

    return
  end)

  local exec = "Unknown"

  pcall(function()
    if identifyexecutor then
      exec = (identifyexecutor())
    else
      if getexecutorname then
        exec = (getexecutorname())
      end
    end

    return
  end)

  local name = game.Name

  local imageUrl = "https://www.roblox.com/headshot-thumbnail/image?userId="
    .. localPlayer.UserId .. "&width=420&height=420&format=png"

  local function f1(p1, p2)
    local v66 = p1
    local v67 = p2

    do
    end

    local v68 = syn and syn.request
    local v69 = v68
    local v70, v71, v72, v73

    if not v68 then
      do
      end

      local v74
      v74 = http and http.request

      local v75
      v75 = v74

      if not v74 then
        local httpRequest
        httpRequest = http_request

        local v76
        v76 = httpRequest

        if not httpRequest then
          do
          end

          do
          end

          do
          end

          v76 = fluxus and fluxus.request or request
        end

        v75 = v76
      end

      v69 = v75
    end

    local v77 = v69

    if not v77 then
      return
    else
      pcall(function()
        local v78 = httpService

        v77({
          Url = "https://nexvoid-logs.onrender.com/api/" .. p1,
          Method = "POST",
          Headers = { ["Content-Type"] = "application/json" },
          Body = (httpService:JSONEncode(p2)),
        })

        return
      end)

      return
    end
  end

  local function f2()
    local v79 = 0

    pcall(function()
      local v80 = localPlayer
      v79 = (math.floor((localPlayer:GetNetworkPing()) * 1000))
      return
    end)

    local v81 = workspace
    local v82 = math.floor(v81:GetRealPhysicsFPS())
    local v83 = stats
    local v84 = math.floor(stats:GetTotalMemoryUsageMb())

    return {
      UserId = (tostring(localPlayer.UserId)),
      Name = localPlayer.Name,
      Age = (tostring(localPlayer.AccountAge)),
      NewUser = v64,
      Ping = (tostring(v79)),
      FPS = (tostring(v82)),
      Ram = (tostring(v84)),
      Device = touchEnabled,
      Execs = (tostring(v2)),
      Game = name,
      PlaceId = (tostring(game.PlaceId)),
      Exec = exec,
      HWID = hwid,
      AvatarUrl = imageUrl,
    }
  end

  task.spawn(function()
    do
    end

    local v85 = syn and syn.request
    local v86 = v85
    local v87, v88, v89, v90

    if not v85 then
      do
      end

      local v91
      v91 = http and http.request

      local v92
      v92 = v91

      if not v91 then
        local httpRequest2
        httpRequest2 = http_request

        local v93
        v93 = httpRequest2

        if not httpRequest2 then
          do
          end

          do
          end

          do
          end

          v93 = fluxus and fluxus.request or request
        end

        v92 = v93
      end

      v86 = v92
    end

    local v94 = v86

    if v94 then
      pcall(function()
        local v95 = httpService

        local jsonDecode = httpService:JSONDecode((v94({
          Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
            .. localPlayer.UserId .. "&size=420x420&format=Png&isCircular=false",
          Method = "GET",
        })).Body)

        local v96 = jsonDecode
        local v97, v98

        if jsonDecode then
          local data
          data = jsonDecode.data

          local imageUrl2
          imageUrl2 = data

          if data then
            do
            end

            do
            end

            imageUrl2 = jsonDecode.data[1] and jsonDecode.data[1].imageUrl
          end

          v96 = imageUrl2
        end

        if v96 then
          imageUrl = jsonDecode.data[1].imageUrl
        end

        return
      end)
    end

    while (task.wait(15)) do
      f1("ping", f2())
    end

    return
  end)

  do
  end

  players.PlayerRemoving:Connect(function(player)
    if player == localPlayer then
      f1("disconnect", { UserId = (tostring(localPlayer.UserId)) })
    end

    return
  end)

  function _G.NexVoidLog(p3, p4, p5)
    local v99 = p3
    local v100 = p5
    local v101 = tostring(p4)
    local v102, v103, v104, v105, v106

    if p3 == "Toggle" then
      do
      end

      local v107
      v107 = p5 and "Ativou" or "Desativou"

      local v108
      v108 = v107

      do
      end

      local v109
      v109 = p5 and "+" or "-"

      local v110
      v110 = v109

      v104 = string.format("%s %s %s", v109, v107, v101)
    else
      if p3 == "Button" then
        v104 = string.format("+ Clicou %s", v101)
      else
        local v111
        v111 = p3 == "Slider"

        local v112
        v112 = v111

        if not v111 then
          do
          end

          do
          end

          v112 = p3 == "Input" or p3 == "Dropdown"
        end

        if v112 then
          v104 = string.format("+ Alterou %s ➔ %s", v101, tostring(p5))
        else
          v104 = string.format("+ Interagiu %s", v101)
        end
      end
    end

    local v113 = (f2())
    v113.Action = v104

    task.spawn(function()
      f1("log", v113)
      return
    end)

    return
  end
end

_G.ActionLog = _G.NexVoidLog

do
end

players2 = (game:GetService("Players"))

do
end

userInputService2 = (game:GetService("UserInputService"))

do
end

tweenService = (game:GetService("TweenService"))

do
end

runService = (game:GetService("RunService"))

do
end

httpService2 = (game:GetService("HttpService"))

do
end

coreGui = (game:GetService("CoreGui"))

do
end

lighting = (game:GetService("Lighting"))

do
end

replicatedStorage = (game:GetService("ReplicatedStorage"))

do
end

game:GetService("VirtualInputManager")

do
end

v114 = (game:GetService("Workspace"))
localPlayer2 = players2.LocalPlayer

if not localPlayer2 then
  repeat
    task.wait()
  until players2.LocalPlayer

  localPlayer2 = players2.LocalPlayer
end

v115 = { ToggleKey = "K" }

pcall(function()
  do
  end

  do
  end

  if makefolder and not (isfolder("NexVoidConfigs")) then
    makefolder("NexVoidConfigs")
  end

  return
end)

local function f3(p6)
  local v116 = p6

  pcall(function()
    if not (isfolder("NexVoidConfigs")) then
      makefolder("NexVoidConfigs")
    end

    if writefile then
      writefile("NexVoidConfigs/NVBackground.txt", tostring(p6))
    end

    return
  end)

  return
end

local v117 = f3
local tweenInfo = (TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out))
local tweenInfo2 = (TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In))

local function f4(p7, p8, p9)
  local v118 = p8
  local v119 = p7
  local v120 = p9
  local v121 = p9 or "NexVoid V2.8"
  local v122 = v121
  local v123 = localPlayer2
  local v124 = p8 or 4
  local waitForChild = v123:WaitForChild("PlayerGui", 5)
  local v125, v126, instance

  if not waitForChild then
    return
  else
    local nexVoidNotifyGui
    nexVoidNotifyGui = waitForChild:FindFirstChild("NexVoidNotifyGui")

    if not nexVoidNotifyGui then
      local nexVoidNotifyGui2
      nexVoidNotifyGui2 = Instance.new("ScreenGui", waitForChild)
      nexVoidNotifyGui2.Name = "NexVoidNotifyGui"
      nexVoidNotifyGui2.ResetOnSpawn = false
      nexVoidNotifyGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

      nexVoidNotifyGui = nexVoidNotifyGui2
    end

    instance = (Instance.new("ImageLabel", nexVoidNotifyGui))
    instance.Size = UDim2.new(0, 240, 0, 65)
    instance.AnchorPoint = Vector2.new(1, 1)
    instance.Position = UDim2.new(1, 300, 1, -25)
    instance.BackgroundTransparency = 1
    instance.Image = "rbxassetid://98380525204267"
    instance.ScaleType = Enum.ScaleType.Crop
    instance.BorderSizePixel = 0
    instance.ZIndex = 1000

    ;(Instance.new("UICorner", instance)).CornerRadius = UDim.new(0, 6)

    local instance2
    instance2 = Instance.new("UIStroke", instance)
    instance2.Color = Color3.fromRGB(40, 40, 40)
    instance2.Thickness = 1

    local instance3
    instance3 = Instance.new("TextLabel", instance)
    instance3.Size = UDim2.new(1, -30, 0, 20)
    instance3.Position = UDim2.new(0, 15, 0, 10)
    instance3.BackgroundTransparency = 1
    instance3.Font = Enum.Font.GothamBold
    instance3.Text = v121
    instance3.TextSize = 14
    instance3.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance3.TextXAlignment = Enum.TextXAlignment.Left
    instance3.ZIndex = 1001

    local instance4
    instance4 = Instance.new("TextLabel", instance)
    instance4.Size = UDim2.new(1, -30, 0, 16)
    instance4.Position = UDim2.new(0, 15, 0, 32)
    instance4.BackgroundTransparency = 1
    instance4.Font = Enum.Font.Gotham
    instance4.Text = p7
    instance4.TextSize = 12
    instance4.TextColor3 = Color3.fromRGB(170, 170, 170)
    instance4.TextXAlignment = Enum.TextXAlignment.Left
    instance4.RichText = true
    instance4.ZIndex = 1001

    local instance5
    instance5 = Instance.new("Frame", instance)
    instance5.Size = UDim2.new(1, 0, 0, 3)
    instance5.Position = UDim2.new(0, 0, 1, -3)
    instance5.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    instance5.BorderSizePixel = 0
    instance5.ZIndex = 1001

    local instance6
    instance6 = Instance.new("Frame", instance5)
    instance6.Size = UDim2.new(1, 0, 1, 0)
    instance6.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
    instance6.BorderSizePixel = 0
    instance6.ZIndex = 1002

    local v127
    v127 = tweenService

    do
    end

    ;(tweenService:Create(instance, tweenInfo, { Position = (UDim2.new(1, -20, 1, -25)) })):Play()

    local v128
    v128 = tweenService

    do
    end

    ;(tweenService:Create(instance6, (TweenInfo.new(v124, Enum.EasingStyle.Linear)), {
      Size = (UDim2.new(0, 0, 1, 0)),
    })):Play()

    task.delay(v124, function()
      local v129 = tweenService

      local create = tweenService:Create(instance, tweenInfo2, {
        Position = (UDim2.new(1, 300, 1, -25)),
      })

      create:Play()

      task.wait(0.35)
      local v130 = instance
      instance:Destroy()
      return
    end)

    return
  end
end

do
  task.spawn(function()
    f4(
      "Welcome, <b><font color='rgb(255,255,255)'>" .. localPlayer2.Name .. "</font></b>.", 5,
      "NexVoid V2.8"
    )

    return
  end)

  do
  end

  local v131, v132 = pcall(function() return gethui() end)

  do
  end

  if v131 and v132 then
    playerGui = v132
  else
    local v133, v134
    v134, v133 = pcall(function() return (getgenv()).gethui() end)

    do
    end

    if v134 and v133 then
      playerGui = v133
    else
      local v135, v136

      v136, v135 = pcall(function()
        do
        end

        return game:GetService("CoreGui")
      end)

      do
      end

      if v136 and v135 then
        playerGui = v135
      else
        do
        end

        playerGui = (localPlayer2:WaitForChild("PlayerGui"))
      end
    end
  end

  pcall(function()
    local playerGui2 = localPlayer2.PlayerGui
    local v137, v138, v139

    if (playerGui2:FindFirstChild("NexVoidHub")) then
      do
      end

      localPlayer2.PlayerGui.NexVoidHub:Destroy()
    end

    do
    end

    if (playerGui:FindFirstChild("NexVoidHub")) then
      do
      end

      playerGui.NexVoidHub:Destroy()
    end

    return
  end)

  nexVoidHub = (Instance.new("ScreenGui"))
  nexVoidHub.Name = "NexVoidHub"
  nexVoidHub.Parent = playerGui
  nexVoidHub.ResetOnSpawn = false
  nexVoidHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
end

do
  nexVoidHub.IgnoreGuiInset = true
  nexVoidHub.DisplayOrder = 10000
  nexVoidHub.Enabled = true

  do
  end

  touchEnabled2 = userInputService2.TouchEnabled and not userInputService2.MouseEnabled
  local v140 = touchEnabled2
  local v141 = touchEnabled2

  local udim = touchEnabled2
  udim = touchEnabled2 and UDim2.new(0, 520, 0, 365)

  local v142 = udim

  do
  end

  v143 = {
    MainSize = udim or UDim2.new(0, 600, 0, 420),
    SidebarWidth = touchEnabled2 and 130 or 150,
    FooterHeight = 18,
    BtnHeight = touchEnabled2 and 24 or 28,
    ListPadding = (UDim.new(0, 2)),
    FontSize = touchEnabled2 and 10 or 12,
    IconSize = touchEnabled2 and 13 or 16,
  }
end

v144 = {
  ItemHeightNew = 30,
  ItemHeightOld = 35,
  PlayerCardHeight = 45,
  ItemPadding = (UDim.new(0, 4)),
}

v145 = {
  FrameColor = (Color3.fromRGB(12, 12, 12)),
  ContentColor = (Color3.fromRGB(20, 20, 20)),
  ItemColor = (Color3.fromRGB(30, 30, 30)),
  ItemStroke = (Color3.fromRGB(60, 60, 60)),
  SwitchOff = (Color3.fromRGB(40, 40, 40)),
  Accent = (Color3.fromRGB(240, 240, 240)),
  AccentDark = (Color3.fromRGB(160, 160, 160)),
  Text = (Color3.fromRGB(255, 255, 255)),
  TextDark = (Color3.fromRGB(150, 150, 150)),
  Font = Enum.Font.GothamBold,
  CloseRed = (Color3.fromRGB(100, 100, 100)),
}

v146 = {
  OnlyBeast = false,
  HideNames = false,
  BeastHighlight = (Color3.fromRGB(0, 255, 255)),
  Survivor = (Color3.fromRGB(0, 255, 0)),
  Beast = (Color3.fromRGB(255, 0, 0)),
  Pod = (Color3.fromRGB(0, 255, 255)),
  TracerThickness = 1.5,
  OutlineSurvivor = (Color3.fromRGB(0, 0, 0)),
  OutlineBeast = (Color3.fromRGB(0, 0, 0)),
  OutlineComp = (Color3.fromRGB(0, 0, 0)),
  OutlinePod = (Color3.fromRGB(0, 0, 0)),
  OutlineDoor = (Color3.fromRGB(0, 0, 0)),
}

local v147 = 24
local v148 = false

mobileCrosshair = (Instance.new("ImageLabel"))
mobileCrosshair.Name = "MobileCrosshair"
mobileCrosshair.Size = UDim2.new(0, v147, 0, v147)
mobileCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
mobileCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
mobileCrosshair.BackgroundTransparency = 1
mobileCrosshair.Visible = false
mobileCrosshair.ZIndex = 99
mobileCrosshair.Parent = nexVoidHub

pcCursor = (Instance.new("ImageLabel"))
pcCursor.Name = "PCCursor"
pcCursor.Size = UDim2.new(0, v147, 0, v147)
pcCursor.AnchorPoint = Vector2.new(0.5, 0.5)
pcCursor.BackgroundTransparency = 1
pcCursor.Visible = false
pcCursor.ZIndex = 10000
pcCursor.Parent = nexVoidHub

local function f5(p10)
  v148 = p10
  return
end

local function f6(p11)
  local v149 = p11
  v147 = p11
  mobileCrosshair.Size = UDim2.new(0, p11, 0, p11)
  pcCursor.Size = UDim2.new(0, p11, 0, p11)
  return
end

do
  local v150 = f5

  do
  end

  runService.RenderStepped:Connect(function()
    local v151, v152

    if v148 then
      userInputService2.MouseIconEnabled = false

      local v153
      v153 = userInputService2

      local getMouseLocation
      getMouseLocation = userInputService2:GetMouseLocation()

      pcCursor.Position = UDim2.new(0, getMouseLocation.X, 0, getMouseLocation.Y)
    else
      do
      end

      do
      end

      if userInputService2.MouseIconEnabled == false and not v148 then
        userInputService2.MouseIconEnabled = true
      end
    end

    return
  end)
end

local function f7(p12, p13, p14, p15)
  local v154 = p14
  local v155 = p12
  local v156 = p15
  local v157 = p13
  local uiGradient = p12:FindFirstChildOfClass("UIGradient")
  local v158 = uiGradient

  do
  end

  local uiGradient2 = uiGradient or Instance.new("UIGradient")

  uiGradient2.Color = ColorSequence.new({
    (ColorSequenceKeypoint.new(0, p13)), ColorSequenceKeypoint.new(1, p14),
  })

  uiGradient2.Rotation = p15 or 45
  uiGradient2.Parent = p12

  return uiGradient2
end

local v159 = {}

local function f8(p16)
  local v160 = p16

  local uiGradient3 = Instance.new("UIGradient")

  uiGradient3.Color = ColorSequence.new({
    (ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 120, 120))),
    (ColorSequenceKeypoint.new(0.35, Color3.fromRGB(170, 170, 170))),
    (ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255))),
    (ColorSequenceKeypoint.new(0.65, Color3.fromRGB(170, 170, 170))),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 120, 120)),
  })

  uiGradient3.Rotation = 20
  uiGradient3.Parent = p16

  table.insert(v159, uiGradient3)
  return uiGradient3
end

do
end

runService.RenderStepped:Connect(function()
  local v161 = (tick()) * 0.6 % 2 - 1
  local v162

  for i = #v159, 1, -1 do
    local v163
    v163 = v159[i]

    do
    end

    if v163 and v163.Parent then
      v163.Offset = Vector2.new(v161, 0)
    else
      table.remove(v159, i)
    end
  end

  return
end)

local function f9()
  local nexVoidConfigsDefaultConfigTxt = "config_1"

  pcall(function()
    do
    end

    do
    end

    if isfile and isfile("NexVoidConfigs/default_config.txt") then
      nexVoidConfigsDefaultConfigTxt = (readfile("NexVoidConfigs/default_config.txt"))
    end

    return
  end)

  return nexVoidConfigsDefaultConfigTxt
end

local function f10(p17)
  local v164 = Enum.Font[p17]

  if v164 then
    v145.Font = v164

    local v165
    v165 = nexVoidHub

    for index, value in ipairs(nexVoidHub:GetDescendants()) do
      local textLabel
      textLabel = value:IsA("TextLabel")

      local textBox
      textBox = textLabel

      if not textLabel then
        local textButton
        textButton = value:IsA("TextButton")

        local v166
        v166 = textButton

        do
        end

        textBox = textButton or value:IsA("TextBox")
      end

      if textBox then
        value.Font = v164
      end
    end
  end

  return
end

do
  local v167 = f9
  v168 = f9()
  local v169 = f10

  do
  end

  do
  end

  k = Enum.KeyCode.K or Enum.KeyCode.K
end

local function f11(p18)
  local v170 = p18
  v115.ToggleKey = k.Name

  pcall(function()
    if not (isfolder("NexVoidConfigs")) then
      makefolder("NexVoidConfigs")
    end

    if writefile then
      local v171
      v171 = httpService2
      writefile("NexVoidConfigs" .. "/" .. p18 .. ".json", httpService2:JSONEncode(v115))
    end

    return
  end)

  return
end

local function f12(p19)
  return
end

local v172 = f11

local function f13()
  pcall(function()
    do
    end

    do
    end

    if delfolder and isfolder("NexVoidConfigs") then
      delfolder("NexVoidConfigs")
    end

    return
  end)

  v115 = { ToggleKey = "K" }
  k = Enum.KeyCode.K
  return
end

do
  local v173 = f12
  local v174 = f13
end

local function f14(p20, p21)
  local v175 = p21
  local v176 = p20
  local inputBegan = p20.InputBegan
  local v177, v178, v179, v180, position, position2

  inputBegan:Connect(function(p22)
    local v181 = p22

    do
    end

    do
    end

    if p22.UserInputType == Enum.UserInputType.MouseButton1
      or p22.UserInputType == Enum.UserInputType.Touch then
      v180 = true
      position = p22.Position
      position2 = p21.Position
    end

    return
  end)

  do
  end

  local v182

  p20.InputChanged:Connect(function(input)
    local v183 = input

    do
    end

    do
    end

    if input.UserInputType == Enum.UserInputType.MouseMovement
      or input.UserInputType == Enum.UserInputType.Touch then
      v182 = input
    end

    return
  end)

  do
  end

  userInputService2.InputChanged:Connect(function(input2)
    local v184 = input2

    do
    end

    local v185 = input2 == v182 and v180

    if v185 then
      local v186
      v186 = input2.Position - position

      p21.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v186.X, position2.Y.Scale,
        position2.Y.Offset + v186.Y
      )
    end

    return
  end)

  do
  end

  p20.InputEnded:Connect(function(input3)
    local v187 = input3

    do
    end

    do
    end

    if input3.UserInputType == Enum.UserInputType.MouseButton1
      or input3.UserInputType == Enum.UserInputType.Touch then
      v180 = false
    end

    return
  end)

  return
end

mainFrame = (Instance.new("Frame"))
mainFrame.Name = "MainFrame"
mainFrame.Size = v143.MainSize
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.BackgroundColor3 = v145.FrameColor
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = false
mainFrame.ClipsDescendants = true
mainFrame.Visible = true
mainFrame.Parent = nexVoidHub

do
  local firstPersonFix = Instance.new("TextButton")
  firstPersonFix.Name = "FirstPersonFix"
  firstPersonFix.Size = UDim2.new(1, 0, 1, 0)
  firstPersonFix.BackgroundTransparency = 1
  firstPersonFix.ZIndex = -99
  firstPersonFix.Text = ""
  firstPersonFix.Modal = true
  firstPersonFix.Parent = mainFrame

  local uiStroke = Instance.new("UIStroke")
  uiStroke.Parent = mainFrame
  uiStroke.Thickness = 1.5
  uiStroke.Transparency = 0.2

  f7(uiStroke, v145.Accent, (Color3.fromRGB(20, 20, 20)), -45)
end

do
  animeBackground = (Instance.new("ImageLabel"))
  animeBackground.Name = "AnimeBackground"
  animeBackground.Size = UDim2.new(1, 0, 1, 0)
  animeBackground.Image = "rbxassetid://79344922826816"
  animeBackground.ScaleType = Enum.ScaleType.Crop
  animeBackground.BackgroundTransparency = 1
  animeBackground.ZIndex = 1
  animeBackground.Parent = mainFrame

  local darkOverlay = Instance.new("Frame")
  darkOverlay.Name = "DarkOverlay"
  darkOverlay.Size = UDim2.new(1, 0, 1, 0)
  darkOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
  darkOverlay.BackgroundTransparency = 0.65
  darkOverlay.ZIndex = 2
  darkOverlay.Parent = mainFrame
end

do
  frame = (Instance.new("Frame"))
  frame.Size = UDim2.new(1, 0, 0, 40)
  frame.BackgroundColor3 = Color3.new(0, 0, 0)
  frame.BackgroundTransparency = 0.5
  frame.BorderSizePixel = 0
  frame.ZIndex = 3
  frame.Parent = mainFrame

  f14(frame, mainFrame)

  local frame2 = Instance.new("Frame")
  frame2.Size = UDim2.new(1, 0, 0, 1)
  frame2.Position = UDim2.new(0, 0, 1, 0)
  frame2.BorderSizePixel = 0
  frame2.Parent = frame

  f7(frame2, (Color3.new(0, 0, 0)), v145.Accent, 0)
end

do
  local titleLabel = Instance.new("TextLabel")
  titleLabel.Name = "TitleLabel"
  titleLabel.Text = "Nex<font color='rgb(150,150,150)'>Void V2.8</font>"
  titleLabel.RichText = true
  titleLabel.Size = UDim2.new(0, 180, 1, 0)
  titleLabel.BackgroundTransparency = 1
  titleLabel.Font = v145.Font
  titleLabel.TextSize = touchEnabled2 and 14 or 16
  titleLabel.TextColor3 = v145.Text
  titleLabel.TextXAlignment = Enum.TextXAlignment.Left
  titleLabel.Position = UDim2.new(0, 45, 0, 0)
  titleLabel.ZIndex = 4
  titleLabel.Parent = frame
end

openButton = (Instance.new("ImageButton"))
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 45, 0, 45)
openButton.AnchorPoint = Vector2.new(0, 0)
openButton.Position = UDim2.new(0, 15, 0, 60)
openButton.BackgroundColor3 = v145.FrameColor
openButton.Image = "rbxassetid://92493482879185"
openButton.Visible = false
openButton.Active = true
openButton.Draggable = true
openButton.Parent = nexVoidHub

;(Instance.new("UICorner", openButton)).CornerRadius = UDim.new(0, 4)

do
  local uiStroke2 = Instance.new("UIStroke")
  uiStroke2.Color = v145.Accent
  uiStroke2.Thickness = 1.5
  uiStroke2.Parent = openButton

  f7(uiStroke2, v145.Accent, (Color3.fromRGB(50, 50, 50)), 45)
  f14(openButton, openButton)

  local function f15(p23, p24, p25, p26)
    local v188 = p23
    local v189 = p25
    local v190 = p24
    local v191 = p26
    local v192, v193, v194, v195, v196, v197, v198, v199, imageButton, frame3, imageLabel

    if p26 then
      imageButton = (Instance.new("ImageButton"))
      imageButton.Image = "rbxassetid://" .. p24
      imageButton.ScaleType = Enum.ScaleType.Fit
      imageButton.ImageTransparency = 1

      imageLabel = (Instance.new("ImageLabel"))
      imageLabel.Size = UDim2.new(0, 14, 0, 14)
      imageLabel.Position = UDim2.new(0.5, -7, 0.5, -7)
      imageLabel.BackgroundTransparency = 1
      imageLabel.Image = "rbxassetid://" .. p24
      imageLabel.ImageColor3 = v145.TextDark
      imageLabel.ScaleType = Enum.ScaleType.Fit
      imageLabel.ZIndex = 4
      imageLabel.Parent = imageButton

      do
      end

      imageButton.MouseEnter:Connect(function()
        imageLabel.ImageColor3 = v145.Accent
        return
      end)

      do
      end

      imageButton.MouseLeave:Connect(function()
        imageLabel.ImageColor3 = v145.TextDark
        return
      end)
    else
      imageButton = (Instance.new("TextButton"))
      imageButton.Text = p24
      imageButton.Font = Enum.Font.GothamBlack
      imageButton.TextSize = 14
      imageButton.TextColor3 = v145.TextDark

      if p24 == "-" then
        imageButton.Text = ""

        frame3 = (Instance.new("Frame"))
        frame3.Size = UDim2.new(0, 10, 0, 2)
        frame3.Position = UDim2.new(0.5, -5, 0.5, 0)
        frame3.BackgroundColor3 = v145.TextDark
        frame3.BorderSizePixel = 0
        frame3.ZIndex = 4
        frame3.Parent = imageButton

        do
        end

        imageButton.MouseEnter:Connect(function()
          frame3.BackgroundColor3 = v145.Accent
          return
        end)

        do
        end

        imageButton.MouseLeave:Connect(function()
          frame3.BackgroundColor3 = v145.TextDark
          return
        end)
      else
        if p23 == "Language" then
          do
          end

          imageButton.MouseEnter:Connect(function()
            imageButton.TextColor3 = v145.Accent
            return
          end)

          do
          end

          imageButton.MouseLeave:Connect(function()
            imageButton.TextColor3 = v145.TextDark
            return
          end)
        else
          do
          end

          imageButton.MouseEnter:Connect(function()
            imageButton.TextColor3 = v145.CloseRed
            return
          end)

          do
          end

          imageButton.MouseLeave:Connect(function()
            imageButton.TextColor3 = v145.TextDark
            return
          end)
        end
      end
    end

    imageButton.Name = p23
    imageButton.Parent = frame
    imageButton.BackgroundTransparency = 1
    imageButton.ZIndex = 4
    imageButton.Position = UDim2.new(1, -(35 * p25), 0, 0)
    imageButton.Size = UDim2.new(0, 35, 1, 0)

    return imageButton
  end

  v200 = f15("Close", "X", 1, false)
  v201 = f15("Minimize", "-", 2, false)
  v202 = f15("Info", "5832745500", 3, true)
  v203 = (f15("Language", "EN", 4, false))
  searchContainer = Instance.new("Frame")
end

searchContainer.Name = "SearchContainer"
searchContainer.Size = UDim2.new(0, touchEnabled2 and 90 or 110, 0, 24)
searchContainer.Position = UDim2.new(1, touchEnabled2 and -140 or -155, 0.5, 0)
searchContainer.AnchorPoint = Vector2.new(1, 0.5)
searchContainer.BackgroundColor3 = Color3.new(0, 0, 0)
searchContainer.BackgroundTransparency = 0.45
searchContainer.BorderSizePixel = 0
searchContainer.ClipsDescendants = true
searchContainer.ZIndex = 4
searchContainer.Parent = frame

;(Instance.new("UICorner", searchContainer)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", searchContainer)).Color = Color3.fromRGB(40, 40, 40)

do
  local imageLabel2 = Instance.new("ImageLabel")
  imageLabel2.Size = UDim2.new(0, 12, 0, 12)
  imageLabel2.Position = UDim2.new(0, 8, 0.5, -6)
  imageLabel2.BackgroundTransparency = 1
  imageLabel2.Image = "rbxassetid://104986431790017"
  imageLabel2.ImageColor3 = v145.TextDark
  imageLabel2.ZIndex = 5
  imageLabel2.Parent = searchContainer

  textBox2 = (Instance.new("TextBox"))
  textBox2.Size = UDim2.new(1, -26, 1, 0)
  textBox2.Position = UDim2.new(0, 24, 0, 0)
  textBox2.BackgroundTransparency = 1
end

textBox2.Text = ""
textBox2.PlaceholderText = "Search..."
textBox2.TextColor3 = v145.Text
textBox2.PlaceholderColor3 = v145.TextDark
textBox2.Font = v145.Font
textBox2.TextSize = 10
textBox2.TextXAlignment = Enum.TextXAlignment.Left
textBox2.ClearTextOnFocus = false
textBox2.ZIndex = 5
textBox2.Parent = searchContainer

centerContainer = Instance.new("Frame")
centerContainer.Name = "CenterContainer"
centerContainer.Size = UDim2.new(1, 0, 1, -(40 + v143.FooterHeight))
centerContainer.Position = UDim2.new(0, 0, 0, 40)
centerContainer.BackgroundTransparency = 1
centerContainer.ZIndex = 3
centerContainer.Parent = mainFrame

sidebar = (Instance.new("Frame"))
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, v143.SidebarWidth, 1, 0)
sidebar.BackgroundColor3 = Color3.new(0, 0, 0)
sidebar.BackgroundTransparency = 0.6
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 3

do
  sidebar.Parent = centerContainer

  local uiListLayout = Instance.new("UIListLayout")
  uiListLayout.Padding = v143.ListPadding
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Parent = sidebar

  local uiPadding = Instance.new("UIPadding")
  uiPadding.PaddingTop = UDim.new(0, 5)
  uiPadding.PaddingBottom = UDim.new(0, 5)
  uiPadding.Parent = sidebar

  contentArea = (Instance.new("Frame"))
  contentArea.Name = "ContentArea"
  contentArea.Size = UDim2.new(1, -v143.SidebarWidth, 1, 0)
end

contentArea.Position = UDim2.new(0, v143.SidebarWidth, 0, 0)
contentArea.BackgroundColor3 = Color3.new(0, 0, 0)
contentArea.BackgroundTransparency = 0.7
contentArea.BorderSizePixel = 0
contentArea.ZIndex = 3
contentArea.Parent = centerContainer

frame4 = Instance.new("Frame")
frame4.Size = UDim2.new(1, 0, 0, v143.FooterHeight)
frame4.Position = UDim2.new(0, 0, 1, -v143.FooterHeight)
frame4.BackgroundColor3 = Color3.new(0, 0, 0)
frame4.BackgroundTransparency = 0.5
frame4.BorderSizePixel = 0

do
  frame4.ZIndex = 5
  frame4.Parent = mainFrame

  local textLabel2 = Instance.new("TextLabel")
  textLabel2.RichText = true
  textLabel2.Text = "Discord: <font color='rgb(200,200,200)'>.gg/uxPjBvxPY6</font>"
  textLabel2.Size = UDim2.new(1, -10, 1, 0)
  textLabel2.Position = UDim2.new(0, 10, 0, 0)
  textLabel2.BackgroundTransparency = 1
  textLabel2.TextColor3 = v145.Text
  textLabel2.Font = v145.Font
  textLabel2.TextSize = 10
  textLabel2.TextXAlignment = Enum.TextXAlignment.Left
  textLabel2.ZIndex = 6
  textLabel2.Parent = frame4
end

do
  local textLabel3 = Instance.new("TextLabel")
  textLabel3.RichText = true

  local v204 = touchEnabled2

  do
  end

  do
  end

  textLabel3.Text = "NexVoid V2.8 <font color='rgb(200,200,200)'>"
    .. (touchEnabled2 and "Mobile" or "PC") .. "</font> | Thank you for using NexVoid."

  textLabel3.Size = UDim2.new(1, -10, 1, 0)
  textLabel3.Position = UDim2.new(0, 0, 0, 0)
  textLabel3.BackgroundTransparency = 1
  textLabel3.TextColor3 = v145.Text
  textLabel3.Font = v145.Font
  textLabel3.TextSize = 10
  textLabel3.TextXAlignment = Enum.TextXAlignment.Right
  textLabel3.ZIndex = 6
  textLabel3.Parent = frame4
end

frame5 = (Instance.new("Frame"))
frame5.Size = UDim2.new(1, 0, 1, 0)
frame5.BackgroundColor3 = Color3.new(0, 0, 0)
frame5.BackgroundTransparency = 0.5
frame5.Visible = false
frame5.ZIndex = 10
frame5.Parent = mainFrame

local function f16(p27)
  local frame6 = Instance.new("Frame")
  frame6.Size = UDim2.new(0, 300, 0, p27)
  frame6.AnchorPoint = Vector2.new(0.5, 0.5)
  frame6.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame6.BackgroundColor3 = Color3.new(0, 0, 0)
  frame6.BackgroundTransparency = 0.15
  frame6.BorderSizePixel = 0
  frame6.ZIndex = 11
  frame6.Visible = false
  frame6.Parent = frame5

  local uiStroke3 = Instance.new("UIStroke")
  uiStroke3.Color = Color3.fromRGB(40, 40, 40)
  uiStroke3.Parent = frame6

  local frame7 = Instance.new("Frame")
  frame7.Size = UDim2.new(1, 0, 0, 2)
  frame7.BackgroundColor3 = v145.Accent
  frame7.BorderSizePixel = 0
  frame7.ZIndex = 12
  frame7.Parent = frame6

  f7(frame7, v145.Accent, v145.AccentDark, 0)
  return frame6
end

do
  frame8 = (Instance.new("Frame"))
  frame8.Size = UDim2.new(0, 310, 0, 165)
  frame8.AnchorPoint = Vector2.new(0.5, 0.5)
  frame8.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame8.BackgroundColor3 = Color3.new(0, 0, 0)
  frame8.BackgroundTransparency = 0.15
  frame8.BorderSizePixel = 0
  frame8.ZIndex = 11
  frame8.Visible = false
  frame8.Parent = frame5

  ;(Instance.new("UICorner", frame8)).CornerRadius = UDim.new(0, 10)

  local uiStroke4 = Instance.new("UIStroke")
  uiStroke4.Color = Color3.fromRGB(40, 40, 40)
  uiStroke4.Thickness = 1.5
  uiStroke4.Parent = frame8
end

do
  local frame9 = Instance.new("Frame")
  frame9.Size = UDim2.new(1, 0, 0, 4)
  frame9.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
  frame9.BorderSizePixel = 0
  frame9.ZIndex = 12
  frame9.Parent = frame8

  ;(Instance.new("UICorner", frame9)).CornerRadius = UDim.new(0, 10)

  local frame10 = Instance.new("Frame")
  frame10.Size = UDim2.new(1, 0, 0, 2)
  frame10.Position = UDim2.new(0, 0, 1, -2)
  frame10.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
  frame10.BorderSizePixel = 0
  frame10.ZIndex = 12
  frame10.Parent = frame9

  f7(frame9, (Color3.fromRGB(255, 80, 80)), (Color3.fromRGB(150, 20, 20)), 0)
end

do
  local textLabel4 = Instance.new("TextLabel")
  textLabel4.Size = UDim2.new(1, 0, 0, 40)
  textLabel4.Position = UDim2.new(0, 0, 0, 15)
  textLabel4.BackgroundTransparency = 1
  textLabel4.Text = "Exit NexVoidHub"
  textLabel4:SetAttribute("OriginalText", "Exit NexVoidHub")
  textLabel4.Font = Enum.Font.GothamBlack
  textLabel4.TextSize = 18
  textLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel4.ZIndex = 12
  textLabel4.Parent = frame8

  local textLabel5 = Instance.new("TextLabel")
  textLabel5.Size = UDim2.new(1, -40, 0, 40)
  textLabel5.Position = UDim2.new(0, 20, 0, 50)
  textLabel5.BackgroundTransparency = 1
  textLabel5.Text = "Are you sure you want to close the script? You will need to re-execute to open it again."

  textLabel5:SetAttribute(
    "OriginalText",
    "Are you sure you want to close the script? You will need to re-execute to open it again."
  )

  textLabel5.Font = Enum.Font.Gotham
  textLabel5.TextSize = 12
  textLabel5.TextColor3 = Color3.fromRGB(180, 180, 180)
  textLabel5.TextWrapped = true
  textLabel5.ZIndex = 12
  textLabel5.Parent = frame8
end

do
  textButton2 = (Instance.new("TextButton"))
  textButton2.Size = UDim2.new(0.42, 0, 0, 36)
  textButton2.Position = UDim2.new(0.06, 0, 0, 110)
  textButton2.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton2.BackgroundTransparency = 0.45
  textButton2.Text = "Cancel"

  local v205 = textButton2

  textButton2:SetAttribute("OriginalText", "Cancel")
  textButton2.Font = Enum.Font.GothamBold
  textButton2.TextSize = 13
  textButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
  textButton2.ZIndex = 12
end

do
  textButton2.Parent = frame8
  ;(Instance.new("UICorner", textButton2)).CornerRadius = UDim.new(0, 6)

  uiStroke5 = (Instance.new("UIStroke"))
  uiStroke5.Color = Color3.fromRGB(40, 40, 40)
  uiStroke5.Thickness = 1
  uiStroke5.Parent = textButton2

  textButton3 = (Instance.new("TextButton"))
  textButton3.Size = UDim2.new(0.42, 0, 0, 36)
  textButton3.Position = UDim2.new(0.52, 0, 0, 110)
  textButton3.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
  textButton3.Text = "Yes, Exit"

  local v206 = textButton3
end

do
  textButton3:SetAttribute("OriginalText", "Yes, Exit")
  textButton3.Font = Enum.Font.GothamBold
  textButton3.TextSize = 13
  textButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
  textButton3.ZIndex = 12
  textButton3.Parent = frame8

  ;(Instance.new("UICorner", textButton3)).CornerRadius = UDim.new(0, 6)

  local uiStroke6 = Instance.new("UIStroke")
  uiStroke6.Color = Color3.fromRGB(100, 20, 20)
  uiStroke6.Thickness = 1
  uiStroke6.Parent = textButton3

  f7(textButton3, (Color3.fromRGB(255, 60, 60)), (Color3.fromRGB(180, 20, 20)), 90)
end

do
end

textButton2.MouseEnter:Connect(function()
  local v207 = tweenService

  local create2 = tweenService:Create(textButton2, (TweenInfo.new(0.2)), {
    BackgroundColor3 = (Color3.fromRGB(40, 40, 40)),
  })

  local v208
  create2:Play()
  local v209 = tweenService

  do
  end

  ;(tweenService:Create(uiStroke5, (TweenInfo.new(0.2)), {
    Color = (Color3.fromRGB(100, 100, 100)),
  })):Play()

  return
end)

do
end

textButton2.MouseLeave:Connect(function()
  local v210 = tweenService

  local create3 = tweenService:Create(textButton2, (TweenInfo.new(0.2)), {
    BackgroundColor3 = (Color3.new(0, 0, 0)),
  })

  local v211
  create3:Play()
  local v212 = tweenService

  do
  end

  ;(tweenService:Create(uiStroke5, (TweenInfo.new(0.2)), { Color = (Color3.fromRGB(40, 40, 40)) })):Play()
  return
end)

do
end

textButton3.MouseEnter:Connect(function()
  local v213 = tweenService

  do
  end

  ;(tweenService:Create(textButton3, (TweenInfo.new(0.2)), {
    BackgroundColor3 = (Color3.fromRGB(255, 60, 60)),
  })):Play()

  return
end)

do
end

textButton3.MouseLeave:Connect(function()
  local v214 = tweenService

  do
  end

  ;(tweenService:Create(textButton3, (TweenInfo.new(0.2)), {
    BackgroundColor3 = (Color3.fromRGB(220, 40, 40)),
  })):Play()

  return
end)

do
end

textButton2.MouseButton1Click:Connect(function()
  local v215 = tweenService

  do
  end

  ;(tweenService:Create(
    frame8, (TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)),
    { Size = (UDim2.new(0, 0, 0, 0)) }
  )):Play()

  task.delay(0.2, function()
    frame5.Visible = false
    frame8.Visible = false
    return
  end)

  return
end)

do
end

textButton3.MouseButton1Click:Connect(function()
  local v216 = nexVoidHub
  nexVoidHub:Destroy()
  return
end)

do
  v217 = (f16(350))

  local textLabel6 = Instance.new("TextLabel")
  textLabel6.Parent = v217
  textLabel6.Text = "SCRIPT INFO"
  textLabel6:SetAttribute("OriginalText", "SCRIPT INFO")
  textLabel6.Size = UDim2.new(1, 0, 0, 35)
  textLabel6.TextColor3 = v145.Accent
  textLabel6.BackgroundTransparency = 1
  textLabel6.Font = v145.Font
  textLabel6.TextSize = 14

  textButton4 = Instance.new("TextButton")
  textButton4.Parent = v217
end

textButton4.Text = "Close"
textButton4:SetAttribute("OriginalText", "Close")
textButton4.Size = UDim2.new(0, 260, 0, 30)
textButton4.Position = UDim2.new(0, 20, 1, -40)
textButton4.BackgroundColor3 = Color3.new(0, 0, 0)
textButton4.BackgroundTransparency = 0.45
textButton4.TextColor3 = v145.TextDark

;(Instance.new("UICorner", textButton4)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", textButton4)).Color = Color3.fromRGB(40, 40, 40)

instance7 = (Instance.new("ScrollingFrame", v217))
instance7.Size = UDim2.new(1, 0, 1, -85)
instance7.Position = UDim2.new(0, 0, 0, 35)

do
  instance7.BackgroundTransparency = 1
  instance7.BorderSizePixel = 0
  instance7.ScrollBarThickness = 2
  instance7.ScrollBarImageColor3 = v145.Accent

  local instance8 = Instance.new("UIListLayout", instance7)
  instance8.Padding = UDim.new(0, 10)
  instance8.HorizontalAlignment = Enum.HorizontalAlignment.Center

  do
  end

  v200.MouseButton1Click:Connect(function()
    local v218
    frame5.Visible = true

    frame8.Size = UDim2.new(0, 0, 0, 0)
    frame8.Visible = true

    local v219 = tweenService

    do
    end

    ;(tweenService:Create(
      frame8, (TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)),
      { Size = (UDim2.new(0, 310, 0, 165)) }
    )):Play()

    v217.Visible = false
    return
  end)

  do
  end

  v202.MouseButton1Click:Connect(function()
    frame5.Visible = true
    v217.Visible = true
    frame8.Visible = false
    return
  end)

  do
  end
end

do
  textButton4.MouseButton1Click:Connect(function()
    frame5.Visible = false
    v217.Visible = false
    return
  end)

  local v220 = 1
  local v221 = { "EN", "PT", "ES" }

  do
  end

  v203.MouseButton1Click:Connect(function()
    v220 = v220 + 1

    if v220 > #v221 then
      v220 = 1
    end

    local v222 = v221[v220]
    v203.Text = v222

    task.spawn(function()
      local v223, v224, v225

      local v226, v227 = pcall(function()
        do
        end

        return (loadstring(game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Translation2.8")))()
      end)

      do
      end

      if v226 and v227 then
        do
        end

        do
        end

        if (type(v227)) == "table" and v227.Translate then
          v227.Translate(nexVoidHub, v222)
        else
          if (type(v227)) == "function" then
            v227(nexVoidHub, v222)
          end
        end
      end

      return
    end)

    return
  end)

  local v228 = textBox2

  do
  end

  ;(textBox2:GetPropertyChangedSignal("Text")):Connect(function()
    do
    end

    local lower = textBox2.Text:lower()
    local v229 = contentArea

    local v230, v231, v232, v233, v234, v235, v236, v237, v238, v239, textLabel7, textButton5,
      v240, v241, v242, text, v243, v244

    for key, value2 in pairs(contentArea:GetChildren()) do
      if (value2:IsA("ScrollingFrame")) then
        if not (value2:GetAttribute("OldStyle")) then
          for key2, value3 in pairs(value2:GetChildren()) do
            local frame11
            frame11 = value3:IsA("Frame")

            local v245
            v245 = frame11

            if frame11 then
              do
              end

              do
              end

              v245 = value3.Name == "LeftCol" or value3.Name == "RightCol"
            end

            if v245 then
              for key3, value4 in pairs(value3:GetChildren()) do
                local frame12
                frame12 = value4:IsA("Frame")

                local categoryBox
                categoryBox = frame12

                if frame12 then
                  do
                  end

                  categoryBox = value4.Name:match("^CategoryBox_")
                end

                if categoryBox then
                  local v246
                  v246 = false

                  for key4, value5 in pairs(value4:GetChildren()) do
                    local frame13
                    frame13 = value5:IsA("Frame")

                    local v247
                    v247 = frame13

                    do
                    end

                    if frame13 or value5:IsA("TextButton") then
                      if value5.Name == "HeaderContainer" then
                      else
                        textLabel7 = value5:FindFirstChildWhichIsA("TextLabel")
                        textButton5 = textLabel7

                        if not textLabel7 then
                          do
                          end

                          do
                          end

                          textButton5 = (value5:IsA("TextButton")) and value5 or nil
                        end

                        v242 = textButton5

                        text = v242
                        text = v242 and v242.Text

                        v243 = text

                        do
                        end

                        do
                        end

                        if (((text or ""):lower()):find(lower)) then
                          value5.Visible = true
                          v246 = true
                        else
                          if lower ~= "" then
                            value5.Visible = false
                          end
                        end
                      end
                    else
                    end
                  end

                  do
                  end

                  do
                  end

                  if lower ~= "" and not v246 then
                    value4.Visible = false
                  else
                    value4.Visible = true
                  end
                end
              end
            end
          end
        else
          for key5, value6 in pairs(value2:GetChildren()) do
            local frame14
            frame14 = value6:IsA("Frame")

            local v248
            v248 = frame14

            do
            end

            if frame14 or value6:IsA("TextButton") then
              local textLabel8
              textLabel8 = value6:FindFirstChildWhichIsA("TextLabel")

              local textButton6
              textButton6 = textLabel8

              if not textLabel8 then
                do
                end

                do
                end

                textButton6 = (value6:IsA("TextButton")) and value6 or nil
              end

              do
              end

              do
              end

              do
              end

              if (((textButton6 and textButton6.Text or ""):lower()):find(lower)) then
                value6.Visible = true
              else
                if lower ~= "" then
                  value6.Visible = false
                end
              end
            end
          end
        end
      end
    end

    return
  end)

  do
  end

  userInputService2.InputBegan:Connect(function(input4, p28)
    local v249 = input4

    do
    end

    do
    end

    if not p28 and input4.KeyCode == k then
      if mainFrame.Visible then
        mainFrame.Visible = false
        openButton.Visible = false
      else
        mainFrame.Visible = true
        openButton.Visible = false
      end
    end

    return
  end)

  do
  end

  v201.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    openButton.Visible = true
    return
  end)
end

do
end

openButton.MouseButton1Click:Connect(function()
  mainFrame.Visible = true
  openButton.Visible = false
  return
end)

v250 = {}

do
end

v250.CurrentSections = {}
v250.Registry = {}

do
end

v251 = {}
v252 = {}

do
end

local function f17(p29)
  local v253 = p29
  local v254, v255

  if (p29:GetAttribute("OldStyle")) then
    local v256
    v256 = v252[p29]

    if v256 then
      return v256
    else
      return p29
    end
  else
    if v250.CurrentSections[p29] then
      return v250.CurrentSections[p29]
    else
      do
      end

      do
      end

      return (p29:FindFirstChild("LeftCol")) or p29
    end
  end
end

v257 = {}

local function f18(p30)
  local v258 = "NexVoidConfigs" .. "/" .. p30 .. ".json"

  pcall(function()
    local v259 = isfile
    local v260 = v259
    local v261, v262, v263, v264

    if v259 then
      do
      end

      do
      end

      v260 = (isfile(v258)) and readfile
    end

    if v260 then
      local v265
      v265 = readfile(v258)

      if v265 then
        local v266
        v266 = httpService2

        local jsonDecode2
        jsonDecode2 = httpService2:JSONDecode(v265)

        if (type(jsonDecode2)) == "table" then
          for key6, value7 in pairs(jsonDecode2) do
            do
            end

            do
            end

            if key6 == "SettingsPage_UI Background"
              or key6 == "SettingsPage_Custom Background ID" then
            else
              v115[key6] = value7

              if v250.Registry[key6] then
                pcall(v250.Registry[key6].Set, value7)
              end
            end
          end
        end
      end
    end

    return
  end)

  return
end

do
  local v267 = f17

  do
  end

  local v268 = f18
  f18(v168)
end

local function f19(p31, p32, p33, p34)
  local v269 = p34
  local v270 = p31
  local v271 = p32
  local v272 = p33
  local scrollingFrame = (Instance.new("ScrollingFrame"))
  local v273

  scrollingFrame.Name = p32 .. "Page"
  scrollingFrame.Size = UDim2.new(1, -20, 1, -10)
  scrollingFrame.Position = UDim2.new(0, 10, 0, 5)
  scrollingFrame.BackgroundTransparency = 1
  scrollingFrame.BorderSizePixel = 0
  scrollingFrame.ScrollBarThickness = 2
  scrollingFrame.ScrollBarImageColor3 = v145.Accent
  scrollingFrame.ScrollBarImageTransparency = 0
  scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
  scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
  scrollingFrame.Visible = false
  scrollingFrame.Parent = contentArea

  local v274 = scrollingFrame
  scrollingFrame:SetAttribute("OldStyle", p34 == true)

  if not p34 then
    local uiListLayout2
    uiListLayout2 = Instance.new("UIListLayout")
    uiListLayout2.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout2.Padding = UDim.new(0, 12)
    uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout2.Parent = scrollingFrame

    local uiPadding2
    uiPadding2 = Instance.new("UIPadding")
    uiPadding2.PaddingBottom = UDim.new(0, 10)
    uiPadding2.Parent = scrollingFrame

    local leftCol
    leftCol = Instance.new("Frame")
    leftCol.Name = "LeftCol"
    leftCol.Size = UDim2.new(0.5, -6, 0, 0)
    leftCol.AutomaticSize = Enum.AutomaticSize.Y
    leftCol.BackgroundTransparency = 1
    leftCol.Parent = scrollingFrame

    local uiListLayout3
    uiListLayout3 = Instance.new("UIListLayout")
    uiListLayout3.Padding = UDim.new(0, 10)
    uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout3.Parent = leftCol

    local rightCol
    rightCol = Instance.new("Frame")
    rightCol.Name = "RightCol"
    rightCol.Size = UDim2.new(0.5, -6, 0, 0)
    rightCol.AutomaticSize = Enum.AutomaticSize.Y
    rightCol.BackgroundTransparency = 1
    rightCol.Parent = scrollingFrame

    local uiListLayout4
    uiListLayout4 = Instance.new("UIListLayout")
    uiListLayout4.Padding = UDim.new(0, 10)
    uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout4.Parent = rightCol

    local sectionCount
    sectionCount = Instance.new("IntValue")
    sectionCount.Name = "SectionCount"
    sectionCount.Value = 0
    sectionCount.Parent = scrollingFrame
  else
    local uiListLayout5
    uiListLayout5 = Instance.new("UIListLayout")
    uiListLayout5.Padding = v144.ItemPadding
    uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout5.Parent = scrollingFrame

    local uiPadding3
    uiPadding3 = Instance.new("UIPadding")
    uiPadding3.PaddingBottom = UDim.new(0, 10)
    uiPadding3.Parent = scrollingFrame
  end

  local textButton7 = Instance.new("TextButton")
  textButton7.Size = UDim2.new(1, 0, 0, v143.BtnHeight)
  textButton7.BackgroundTransparency = 1
  textButton7.Text = ""
  textButton7.Parent = sidebar

  local frame15 = (Instance.new("Frame"))
  frame15.Size = UDim2.new(0, 3, 0.7, 0)
  frame15.Position = UDim2.new(0, 0, 0.15, 0)
  frame15.BackgroundColor3 = v145.Accent
  frame15.BackgroundTransparency = 1
  frame15.BorderSizePixel = 0
  frame15.Parent = textButton7

  f7(frame15, v145.Accent, v145.AccentDark, 90)

  local imageLabel3 = (Instance.new("ImageLabel"))
  imageLabel3.Image = "rbxassetid://" .. p31
  imageLabel3.Size = UDim2.new(0, v143.IconSize, 0, v143.IconSize)
  imageLabel3.Position = UDim2.new(0, 12, 0.5, -(v143.IconSize / 2))
  imageLabel3.BackgroundTransparency = 1
  imageLabel3.ScaleType = Enum.ScaleType.Fit
  imageLabel3.ImageColor3 = Color3.fromRGB(255, 255, 255)
  imageLabel3.ImageTransparency = 0.2
  imageLabel3.Parent = textButton7

  local textLabel9 = (Instance.new("TextLabel"))
  textLabel9.Text = p32

  local v275 = textLabel9

  textLabel9:SetAttribute("OriginalText", p32)
  textLabel9.Size = UDim2.new(0, 100, 1, 0)
  textLabel9.Position = UDim2.new(0, 34, 0, 0)
  textLabel9.BackgroundTransparency = 1
  textLabel9.Font = v145.Font
  textLabel9.TextSize = v143.FontSize
  textLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel9.TextTransparency = 0.2
  textLabel9.TextXAlignment = Enum.TextXAlignment.Left
  textLabel9.Parent = textButton7

  f8(textLabel9)

  do
  end

  textButton7.MouseButton1Click:Connect(function()
    for key7, value8 in pairs(v251) do
      value8.Page.Visible = false
      value8.Indicator.BackgroundTransparency = 1
      value8.Label.TextTransparency = 0.2
      value8.Icon.ImageTransparency = 0.2
    end

    scrollingFrame.Visible = true
    frame15.BackgroundTransparency = 0
    textLabel9.TextTransparency = 0
    imageLabel3.ImageTransparency = 0
    return
  end)

  table.insert(v251, {
    Page = scrollingFrame,
    Indicator = frame15,
    Label = textLabel9,
    Icon = imageLabel3,
  })

  if p33 then
    task.spawn(function()
      pcall(function()
        p33(scrollingFrame)
        return
      end)

      return
    end)
  end

  return scrollingFrame
end

function v250:CreateSection(p35, p36, p37)
  local v276 = p36
  local v277 = p35
  local v278 = p37
  local v279, v280, v281, leftCol2, v282, textLabel10, frame16

  if (p35:GetAttribute("OldStyle")) then
    local frame17
    frame17 = Instance.new("Frame")
    frame17.Size = UDim2.new(1, -2, 0, 25)
    frame17.Position = UDim2.new(0, 1, 0, 0)
    frame17.BackgroundTransparency = 1
    frame17.Parent = p35

    textLabel10 = (Instance.new("TextLabel"))
    textLabel10.Size = UDim2.new(1, 0, 1, 0)
    textLabel10.BackgroundTransparency = 1
    textLabel10.Text = p36

    local v283
    v283 = textLabel10

    textLabel10:SetAttribute("OriginalText", p36)
    textLabel10.Font = v145.Font
    textLabel10.TextSize = 13
    textLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel10.TextXAlignment = Enum.TextXAlignment.Left
    textLabel10.Parent = frame17

    f8(textLabel10)

    frame16 = (Instance.new("Frame"))
    frame16.Size = UDim2.new(1, -(textLabel10.TextBounds.X + 16), 0, 1)
    frame16.Position = UDim2.new(0, textLabel10.TextBounds.X + 8, 0.5, 0)
    frame16.BackgroundColor3 = v145.ItemStroke
    frame16.BorderSizePixel = 0
    frame16.Parent = frame17

    f7(frame16, v145.Accent, (Color3.new(0, 0, 0)), 0)

    local v284
    v284 = textLabel10

    do
    end

    ;(textLabel10:GetPropertyChangedSignal("TextBounds")):Connect(function()
      frame16.Size = UDim2.new(1, -(textLabel10.TextBounds.X + 16), 0, 1)
      frame16.Position = UDim2.new(0, textLabel10.TextBounds.X + 8, 0.5, 0)
      return
    end)
  else
    if p37 == "Left" then
      leftCol2 = p35.LeftCol
    else
      if p37 == "Right" then
        leftCol2 = p35.RightCol
      else
        p35.SectionCount.Value = p35.SectionCount.Value + 1

        do
        end

        do
        end

        do
        end

        leftCol2 = p35.SectionCount.Value % 2 == 1 and p35.LeftCol or p35.RightCol
      end
    end

    local frame18
    frame18 = Instance.new("Frame")
    frame18.Name = "CategoryBox_" .. p36
    frame18.Size = UDim2.new(1, -2, 0, 0)
    frame18.Position = UDim2.new(0, 1, 0, 0)
    frame18.AutomaticSize = Enum.AutomaticSize.Y
    frame18.BackgroundColor3 = Color3.new(0, 0, 0)
    frame18.BackgroundTransparency = 0.45
    frame18.BorderSizePixel = 0
    frame18.Parent = leftCol2

    ;(Instance.new("UICorner", frame18)).CornerRadius = UDim.new(0, 6)

    local uiStroke7
    uiStroke7 = Instance.new("UIStroke")
    uiStroke7.Color = Color3.fromRGB(40, 40, 40)
    uiStroke7.Thickness = 1
    uiStroke7.Parent = frame18

    local uiListLayout6
    uiListLayout6 = Instance.new("UIListLayout")
    uiListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout6.Padding = v144.ItemPadding
    uiListLayout6.Parent = frame18

    local uiPadding4
    uiPadding4 = Instance.new("UIPadding")
    uiPadding4.PaddingTop = UDim.new(0, 8)
    uiPadding4.PaddingBottom = UDim.new(0, 8)
    uiPadding4.PaddingLeft = UDim.new(0, 10)
    uiPadding4.PaddingRight = UDim.new(0, 10)
    uiPadding4.Parent = frame18

    local headerContainer
    headerContainer = Instance.new("Frame")
    headerContainer.Name = "HeaderContainer"
    headerContainer.Size = UDim2.new(1, 0, 0, 20)
    headerContainer.BackgroundTransparency = 1
    headerContainer.Parent = frame18

    local textLabel11
    textLabel11 = Instance.new("TextLabel")
    textLabel11.Size = UDim2.new(1, 0, 1, 0)
    textLabel11.BackgroundTransparency = 1
    textLabel11.Text = p36
    textLabel11:SetAttribute("OriginalText", p36)
    textLabel11.Font = v145.Font
    textLabel11.TextSize = 12
    textLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.Parent = headerContainer

    v250.CurrentSections[p35] = frame18
  end

  return
end

function v250:CreateButton(p38, p39, p40)
  local v285 = p38
  local v286 = p39
  local oldStyle = p38:GetAttribute("OldStyle")
  local v287 = oldStyle
  local v288 = f17
  local parent = f17(p38)
  local v289, v290, v291

  do
  end

  local itemHeightOld = oldStyle and v144.ItemHeightOld or v144.ItemHeightNew
  local v292 = itemHeightOld

  local textButton8 = Instance.new("TextButton")
  textButton8.Size = UDim2.new(1, oldStyle and -2 or 0, 0, itemHeightOld)
  textButton8.Position = UDim2.new(0, oldStyle and 1 or 0, 0, 0)
  textButton8.Text = ""
  textButton8.Parent = parent

  local textLabel12 = (Instance.new("TextLabel"))
  textLabel12.Size = UDim2.new(1, -10, 1, 0)
  textLabel12.Position = UDim2.new(0, 5, 0, 0)
  textLabel12.BackgroundTransparency = 1
  textLabel12.Text = p39

  local v293 = textLabel12

  textLabel12:SetAttribute("OriginalText", p39)
  textLabel12.Font = v145.Font
  textLabel12.TextXAlignment = Enum.TextXAlignment.Left
  textLabel12.TextScaled = true

  local instance9 = Instance.new("UITextSizeConstraint", textLabel12)
  instance9.MinTextSize = 7

  textLabel12.Parent = textButton8

  if oldStyle then
    textButton8.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton8.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", textButton8)).CornerRadius = UDim.new(0, 6)

    local uiStroke8
    uiStroke8 = Instance.new("UIStroke")
    uiStroke8.Color = Color3.fromRGB(40, 40, 40)
    uiStroke8.Thickness = 1
    uiStroke8.Parent = textButton8

    textLabel12.Position = UDim2.new(0, 10, 0, 0)
    instance9.MaxTextSize = 12
    textLabel12.TextColor3 = v145.Text
  else
    textButton8.BackgroundTransparency = 1
    instance9.MaxTextSize = 11
    textLabel12.TextColor3 = v145.TextDark
  end

  do
  end

  textButton8.MouseButton1Click:Connect(function()
    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Button", p39)
        return
      end)
    end

    return
  end)

  if not oldStyle then
    do
    end

    textButton8.MouseEnter:Connect(function()
      local v294 = tweenService

      do
      end

      ;(tweenService:Create(textLabel12, (TweenInfo.new(0.2)), { TextColor3 = v145.Accent })):Play()
      return
    end)

    do
    end

    textButton8.MouseLeave:Connect(function()
      local v295 = tweenService

      do
      end

      ;(tweenService:Create(textLabel12, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      return
    end)
  end

  return
end

function v250:CreateToggle(p41, p42, p43, p44)
  local v296 = p41
  local v297 = p42
  local v298 = p43
  local v299 = p44
  local oldStyle2 = (p41:GetAttribute("OldStyle"))
  local v300 = f17
  local parent2 = f17(p41)
  local v301 = oldStyle2

  do
  end

  local itemHeightOld2 = oldStyle2 and v144.ItemHeightOld or v144.ItemHeightNew
  local v302 = itemHeightOld2
  local v303 = p41.Name .. "_" .. p42
  local v304 = v115[v303]
  local v305

  if v304 == nil then
    v304 = p43 or false
  end

  v115[v303] = v304

  local textButton9 = Instance.new("TextButton")
  textButton9.Size = UDim2.new(1, oldStyle2 and -2 or 0, 0, itemHeightOld2)
  textButton9.Position = UDim2.new(0, oldStyle2 and 1 or 0, 0, 0)
  textButton9.Text = ""
  textButton9.Parent = parent2

  local textLabel13 = (Instance.new("TextLabel"))
  textLabel13.Size = UDim2.new(1, -40, 1, 0)
  textLabel13.BackgroundTransparency = 1
  textLabel13.Text = p42

  local v306 = textLabel13

  textLabel13:SetAttribute("OriginalText", p42)
  textLabel13.Font = v145.Font
  textLabel13.TextXAlignment = Enum.TextXAlignment.Left
  textLabel13.TextScaled = true

  local instance10 = Instance.new("UITextSizeConstraint", textLabel13)
  instance10.MinTextSize = 7

  textLabel13.Parent = textButton9

  if oldStyle2 then
    textButton9.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton9.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", textButton9)).CornerRadius = UDim.new(0, 6)

    local uiStroke9
    uiStroke9 = Instance.new("UIStroke")
    uiStroke9.Color = Color3.fromRGB(40, 40, 40)
    uiStroke9.Thickness = 1
    uiStroke9.Parent = textButton9

    textLabel13.Position = UDim2.new(0, 12, 0, 0)
    instance10.MaxTextSize = 12
    textLabel13.TextColor3 = v145.Text
  else
    textButton9.BackgroundTransparency = 1
    textLabel13.Position = UDim2.new(0, 5, 0, 0)
    instance10.MaxTextSize = 11
    textLabel13.TextColor3 = v145.TextDark
  end

  local v307 = 30
  local v308 = 12
  local v309 = 14

  if oldStyle2 then
    v307 = 34
    v308 = 14
    v309 = 18
  end

  local frame19 = (Instance.new("Frame"))
  frame19.Size = UDim2.new(0, v307, 0, v309)

  local v310 = frame19
  local v311 = oldStyle2

  local udim2 = oldStyle2
  udim2 = oldStyle2 and UDim2.new(1, -46, 0.5, -9)

  local v312 = udim2

  do
  end

  frame19.Position = udim2 or UDim2.new(1, -30, 0.5, -7)
  frame19.BackgroundColor3 = v145.SwitchOff
  frame19.Parent = textButton9

  ;(Instance.new("UICorner", frame19)).CornerRadius = UDim.new(1, 0)
  local v313 = (f7(frame19, v145.SwitchOff, v145.SwitchOff, 90))

  local frame20 = (Instance.new("Frame"))
  frame20.Size = UDim2.new(0, v308, 0, v308)

  local v314 = frame20
  local v315 = oldStyle2

  local udim3 = oldStyle2
  udim3 = oldStyle2 and UDim2.new(0, 2, 0.5, -7)

  local v316 = udim3

  do
  end

  frame20.Position = udim3 or UDim2.new(0, 1, 0.5, -6)
  frame20.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
  frame20.Parent = frame19

  ;(Instance.new("UICorner", frame20)).CornerRadius = UDim.new(1, 0)

  local function f20(p45)
    local v317 = p45
    local v318 = oldStyle2
    local udim4 = oldStyle2
    local v319, v320, v321, v322, v323, v324
    udim4 = oldStyle2 and UDim2.new(1, -16, 0.5, -7)

    local udim5 = udim4
    udim5 = udim4 or UDim2.new(1, -13, 0.5, -6)

    local v325 = oldStyle2
    local position3 = udim5

    local udim6 = oldStyle2
    udim6 = oldStyle2 and UDim2.new(0, 2, 0.5, -7)

    local v326 = udim6

    do
    end

    local udim7 = udim6 or UDim2.new(0, 1, 0.5, -6)

    if v304 then
      local v327
      v327 = tweenService

      do
      end

      ;(tweenService:Create(frame19, (TweenInfo.new(0.2)), { BackgroundColor3 = v145.Accent })):Play()

      v313.Color = ColorSequence.new({
        (ColorSequenceKeypoint.new(0, v145.Accent)),
        ColorSequenceKeypoint.new(1, v145.AccentDark),
      })

      local v328
      v328 = tweenService

      do
      end

      ;(tweenService:Create(frame20, (TweenInfo.new(0.2)), {
        Position = position3,
        BackgroundColor3 = (Color3.new(0, 0, 0)),
      })):Play()

      if not oldStyle2 then
        local v329
        v329 = tweenService

        do
        end

        ;(tweenService:Create(textLabel13, (TweenInfo.new(0.2)), { TextColor3 = v145.Text })):Play()
      end
    else
      local v330
      v330 = tweenService

      do
      end

      ;(tweenService:Create(frame19, (TweenInfo.new(0.2)), { BackgroundColor3 = v145.SwitchOff })):Play()

      v313.Color = ColorSequence.new({
        (ColorSequenceKeypoint.new(0, v145.SwitchOff)),
        ColorSequenceKeypoint.new(1, v145.SwitchOff),
      })

      local v331
      v331 = tweenService

      do
      end

      ;(tweenService:Create(frame20, (TweenInfo.new(0.2)), {
        Position = udim7,
        BackgroundColor3 = (Color3.fromRGB(150, 150, 150)),
      })):Play()

      if not oldStyle2 then
        local v332
        v332 = tweenService

        do
        end

        ;(tweenService:Create(textLabel13, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      end
    end

    if p45 then
      pcall(p44, v304)
    end

    return
  end

  local function f21(p46)
    v304 = p46
    v115[v303] = v304
    f20(true)
    return
  end

  do
  end

  textButton9.MouseButton1Click:Connect(function()
    v304 = not v304
    f21(v304)

    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Toggle", p42, v304)
        return
      end)
    end

    return
  end)

  v250.Registry[v303] = { Type = "Toggle", Set = f21, Default = p43 or false }

  if v304 then
    task.spawn(function()
      pcall(p44, v304)
      return
    end)
  end

  f20(false)
  return { Set = f21 }
end

function v250.CreateToggleKeybind(p47, p48, p49, p50, p51, p52)
  local v333 = p51
  local v334 = p48
  local v335 = p49
  local v336 = p50
  local v337 = p52
  local oldStyle3 = (p48:GetAttribute("OldStyle"))
  local v338 = f17
  local parent3 = f17(p48)
  local v339 = oldStyle3

  do
  end

  local itemHeightOld3 = oldStyle3 and v144.ItemHeightOld or v144.ItemHeightNew
  local v340 = itemHeightOld3
  local v341 = p48.Name .. "_" .. p49 .. "_State"
  local v342 = p48.Name .. "_" .. p49 .. "_Key"
  local v343 = v115[v341]
  local v344, v345, v346, v347, v348, v349, v350, v351, v352, v353, v354

  if v343 == nil then
    v343 = p50 or false
  end

  v115[v341] = v343
  local v355 = v115[v342]

  if v355 == nil then
    do
    end

    v355 = p51 or "None"
  end

  v115[v342] = v355

  local textButton10 = Instance.new("TextButton")
  textButton10.Size = UDim2.new(1, oldStyle3 and -2 or 0, 0, itemHeightOld3)
  textButton10.Position = UDim2.new(0, oldStyle3 and 1 or 0, 0, 0)
  textButton10.Text = ""
  textButton10.Parent = parent3

  local textLabel14 = (Instance.new("TextLabel"))
  textLabel14.Size = UDim2.new(1, -110, 1, 0)
  textLabel14.BackgroundTransparency = 1
  textLabel14.Text = p49

  local v356 = textLabel14

  textLabel14:SetAttribute("OriginalText", p49)
  textLabel14.Font = v145.Font
  textLabel14.TextXAlignment = Enum.TextXAlignment.Left
  textLabel14.TextScaled = true

  local instance11 = Instance.new("UITextSizeConstraint", textLabel14)
  instance11.MinTextSize = 7

  textLabel14.Parent = textButton10

  if oldStyle3 then
    textButton10.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton10.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", textButton10)).CornerRadius = UDim.new(0, 6)

    local uiStroke10
    uiStroke10 = Instance.new("UIStroke")
    uiStroke10.Color = Color3.fromRGB(40, 40, 40)
    uiStroke10.Thickness = 1
    uiStroke10.Parent = textButton10

    textLabel14.Position = UDim2.new(0, 12, 0, 0)
    instance11.MaxTextSize = 12
    textLabel14.TextColor3 = v145.Text
  else
    textButton10.BackgroundTransparency = 1
    textLabel14.Position = UDim2.new(0, 5, 0, 0)
    instance11.MaxTextSize = 11
    textLabel14.TextColor3 = v145.TextDark
  end

  local textButton11 = (Instance.new("TextButton"))
  local v357 = textButton11
  local v358 = oldStyle3

  local udim8 = oldStyle3
  udim8 = oldStyle3 and UDim2.new(0, 45, 0, 20)

  local v359 = udim8

  do
  end

  textButton11.Size = udim8 or UDim2.new(0, 32, 0, 16)
  local v360 = textButton11
  local v361 = oldStyle3

  local udim9 = oldStyle3
  udim9 = oldStyle3 and UDim2.new(1, -100, 0.5, -10)

  local v362 = udim9

  do
  end

  textButton11.Position = udim9 or UDim2.new(1, -66, 0.5, -8)
  textButton11.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton11.BackgroundTransparency = 0.45

  local v363 = textButton11
  local v364 = v355 == "None"
  local v365 = v364

  if v364 then
    local v366
    v366 = oldStyle3

    do
    end

    do
    end

    v365 = oldStyle3 and "Set Key" or "Key"
  end

  do
  end

  textButton11.Text = v365 or v355
  textButton11.TextColor3 = v145.TextDark
  textButton11.Font = Enum.Font.Gotham
  textButton11.TextSize = 10
  textButton11.Parent = textButton10

  ;(Instance.new("UICorner", textButton11)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", textButton11)).Color = Color3.fromRGB(40, 40, 40)

  local textButton12 = Instance.new("TextButton")
  local v367 = oldStyle3

  local udim10 = oldStyle3
  udim10 = oldStyle3 and UDim2.new(0, 40, 0, 20)

  local v368 = udim10

  do
  end

  textButton12.Size = udim10 or UDim2.new(0, 26, 0, 16)
  local v369 = oldStyle3

  local udim11 = oldStyle3
  udim11 = oldStyle3 and UDim2.new(1, -148, 0.5, -10)

  local v370 = udim11

  do
  end

  textButton12.Position = udim11 or UDim2.new(1, -96, 0.5, -8)
  textButton12.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton12.BackgroundTransparency = 0.45

  local v371 = oldStyle3

  do
  end

  do
  end

  textButton12.Text = oldStyle3 and "Reset" or "Del"
  textButton12.TextColor3 = v145.CloseRed
  textButton12.Font = Enum.Font.Gotham
  textButton12.TextSize = 10
  textButton12.Parent = textButton10

  ;(Instance.new("UICorner", textButton12)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", textButton12)).Color = Color3.fromRGB(40, 40, 40)

  local v372 = 12
  local v373 = 30
  local v374 = 14

  if oldStyle3 then
    v373 = 34
    v372 = 14
    v374 = 18
  end

  local frame21 = (Instance.new("Frame"))
  frame21.Size = UDim2.new(0, v373, 0, v374)

  local v375 = frame21
  local v376 = oldStyle3

  local udim12 = oldStyle3
  udim12 = oldStyle3 and UDim2.new(1, -46, 0.5, -9)

  local v377 = udim12

  do
  end

  frame21.Position = udim12 or UDim2.new(1, -30, 0.5, -7)
  frame21.BackgroundColor3 = v145.SwitchOff
  frame21.Parent = textButton10

  ;(Instance.new("UICorner", frame21)).CornerRadius = UDim.new(1, 0)
  local v378 = (f7(frame21, v145.SwitchOff, v145.SwitchOff, 90))

  local frame22 = (Instance.new("Frame"))
  frame22.Size = UDim2.new(0, v372, 0, v372)

  local v379 = frame22
  local v380 = oldStyle3

  local udim13 = oldStyle3
  udim13 = oldStyle3 and UDim2.new(0, 2, 0.5, -7)

  local v381 = udim13

  do
  end

  frame22.Position = udim13 or UDim2.new(0, 1, 0.5, -6)
  frame22.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
  frame22.Parent = frame21

  ;(Instance.new("UICorner", frame22)).CornerRadius = UDim.new(1, 0)

  do
  end

  local f22

  local function f23(p53)
    v343 = p53
    v115[v341] = v343
    f22(true)
    return
  end

  f22 = function(p54)
    local v382 = oldStyle3
    local udim14 = oldStyle3
    local v383 = p54
    local v384, v385, v386, v387, v388, v389
    udim14 = oldStyle3 and UDim2.new(1, -16, 0.5, -7)

    local udim15 = udim14
    udim15 = udim14 or UDim2.new(1, -13, 0.5, -6)

    local v390 = oldStyle3
    local udim16 = oldStyle3
    local position4 = udim15
    udim16 = oldStyle3 and UDim2.new(0, 2, 0.5, -7)
    local v391 = udim16

    do
    end

    local udim17 = udim16 or UDim2.new(0, 1, 0.5, -6)

    if v343 then
      local v392
      v392 = tweenService

      do
      end

      ;(tweenService:Create(frame21, (TweenInfo.new(0.2)), { BackgroundColor3 = v145.Accent })):Play()

      v378.Color = ColorSequence.new({
        (ColorSequenceKeypoint.new(0, v145.Accent)),
        ColorSequenceKeypoint.new(1, v145.AccentDark),
      })

      local v393
      v393 = tweenService

      do
      end

      ;(tweenService:Create(frame22, (TweenInfo.new(0.2)), {
        Position = position4,
        BackgroundColor3 = (Color3.new(0, 0, 0)),
      })):Play()

      if not oldStyle3 then
        local v394
        v394 = tweenService

        do
        end

        ;(tweenService:Create(textLabel14, (TweenInfo.new(0.2)), { TextColor3 = v145.Text })):Play()
      end
    else
      local v395
      v395 = tweenService

      do
      end

      ;(tweenService:Create(frame21, (TweenInfo.new(0.2)), { BackgroundColor3 = v145.SwitchOff })):Play()

      v378.Color = ColorSequence.new({
        (ColorSequenceKeypoint.new(0, v145.SwitchOff)),
        ColorSequenceKeypoint.new(1, v145.SwitchOff),
      })

      local v396
      v396 = tweenService

      do
      end

      ;(tweenService:Create(frame22, (TweenInfo.new(0.2)), {
        Position = udim17,
        BackgroundColor3 = (Color3.fromRGB(150, 150, 150)),
      })):Play()

      if not oldStyle3 then
        local v397
        v397 = tweenService

        do
        end

        ;(tweenService:Create(textLabel14, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      end
    end

    if p54 then
      pcall(p52, v343)
    end

    return
  end

  local v398 = f23

  local function f24(p55)
    local v399 = p55
    local v400 = p55
    local v401, v402, v403
    v355 = p55
    v115[v342] = p55
    local v404 = textButton11
    local v405 = p55 == "None"
    local v406 = v405

    if v405 then
      local v407
      v407 = oldStyle3

      do
      end

      do
      end

      v406 = oldStyle3 and "Set Key" or "Key"
    end

    do
    end

    textButton11.Text = v406 or p55
    return
  end

  do
  end

  textButton10.MouseButton1Click:Connect(function()
    v343 = not v343
    f23(v343)

    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Toggle", p49, v343)
        return
      end)
    end

    return
  end)

  do
  end

  textButton12.MouseButton1Click:Connect(function()
    f24("None")
    return
  end)

  do
  end

  textButton11.MouseButton1Click:Connect(function()
    local v408
    textButton11.Text = "..."

    do
    end

    local connect

    connect = (userInputService2.InputBegan:Connect(function(input5)
      local v409 = input5
      local v410, v411, v412

      if input5.UserInputType == Enum.UserInputType.Keyboard then
        do
        end

        do
        end

        if input5.KeyCode == Enum.KeyCode.Escape or input5.KeyCode == Enum.KeyCode.Backspace then
          f24("None")
        else
          f24(input5.KeyCode.Name)
        end

        if connect then
          do
          end

          connect:Disconnect()
        end
      end

      return
    end))

    return
  end)

  do
  end

  userInputService2.InputBegan:Connect(function(input6, p56)
    local v413 = input6
    local v414, v415

    if not p56 then
      local v416
      v416 = v115[v342]

      local v417
      v417 = v416

      if v416 then
        do
        end

        do
        end

        v417 = v416 ~= "None" and input6.KeyCode.Name == v416
      end

      if v417 then
        v343 = not v343
        f23(v343)

        if _G.NexVoidLog then
          task.spawn(function()
            _G.NexVoidLog("Toggle", p49 .. " (Keybind)", v343)
            return
          end)
        end
      end
    end

    return
  end)

  v250.Registry[v341] = { Type = "ToggleKeybindState", Set = f23, Default = p50 or false }
  local registry = v250.Registry
  local v418 = v342
  local v419 = f24

  do
  end

  registry[v342] = { Type = "ToggleKeybindKey", Set = f24, Default = p51 or "None" }

  if v343 then
    task.spawn(function()
      pcall(p52, v343)
      return
    end)
  end

  f22(false)
  return { Set = f23 }
end

do
end

function v250:CreateSlider(p57, p58, p59, p60, p61, p62)
  local v420 = p61
  local v421 = p58
  local v422 = p59
  local v423 = p57
  local v424 = p60
  local v425 = p62
  local oldStyle4 = p57:GetAttribute("OldStyle")
  local v426 = oldStyle4
  local v427 = f17
  local parent4 = f17(p57)
  local v428, v429, v430

  do
  end

  local itemHeightOld4 = oldStyle4 and v144.ItemHeightOld or v144.ItemHeightNew + 5
  local v431 = itemHeightOld4
  local v432 = p57.Name .. "_" .. p58
  local v433 = v115[v432]

  if v433 == nil then
    v433 = p61
  end

  v433 = (math.clamp(v433, p59, p60))
  v115[v432] = v433

  local frame23 = Instance.new("Frame")
  frame23.Size = UDim2.new(1, oldStyle4 and -2 or 0, 0, itemHeightOld4)
  frame23.Position = UDim2.new(0, oldStyle4 and 1 or 0, 0, 0)
  frame23.Parent = parent4

  local textLabel15 = Instance.new("TextLabel")
  textLabel15.BackgroundTransparency = 1
  textLabel15.Text = p58
  textLabel15:SetAttribute("OriginalText", p58)
  textLabel15.Font = v145.Font
  textLabel15.TextSize = 11
  textLabel15.TextXAlignment = Enum.TextXAlignment.Left
  textLabel15.TextScaled = true

  local instance12 = Instance.new("UITextSizeConstraint", textLabel15)
  instance12.MinTextSize = 7

  textLabel15.Parent = frame23

  local textLabel16 = (Instance.new("TextLabel"))
  textLabel16.Size = UDim2.new(0, 40, 0, 20)
  textLabel16.AnchorPoint = Vector2.new(1, 0)
  textLabel16.BackgroundTransparency = 1
  textLabel16.Text = tostring(v433)
  textLabel16.Font = v145.Font
  textLabel16.TextSize = 11
  textLabel16.TextXAlignment = Enum.TextXAlignment.Right
  textLabel16.Parent = frame23

  if oldStyle4 then
    frame23.BackgroundColor3 = Color3.new(0, 0, 0)
    frame23.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", frame23)).CornerRadius = UDim.new(0, 6)

    local instance13
    instance13 = Instance.new("UIStroke", frame23)
    instance13.Color = Color3.fromRGB(40, 40, 40)
    instance13.Thickness = 1

    textLabel15.Size = UDim2.new(1, -45, 0, 20)
    textLabel15.Position = UDim2.new(0, 10, 0, 2)

    instance12.MaxTextSize = 12
    textLabel15.TextColor3 = v145.Text

    textLabel16.Position = UDim2.new(1, -10, 0, 2)
    textLabel16.TextColor3 = v145.TextDark
  else
    frame23.BackgroundTransparency = 1

    textLabel15.Size = UDim2.new(1, -45, 0, 20)
    textLabel15.Position = UDim2.new(0, 5, 0, 2)

    instance12.MaxTextSize = 11
    textLabel15.TextColor3 = v145.TextDark

    textLabel16.Position = UDim2.new(1, -5, 0, 2)
    textLabel16.TextColor3 = v145.Text
  end

  local frame24 = (Instance.new("Frame"))
  local v434 = frame24

  local udim18 = oldStyle4
  udim18 = oldStyle4 and UDim2.new(1, -20, 0, 8)

  local v435 = udim18

  do
  end

  frame24.Size = udim18 or UDim2.new(1, -10, 0, 8)
  local v436 = frame24

  local udim19 = oldStyle4
  udim19 = oldStyle4 and UDim2.new(0, 10, 0, 25)

  local v437 = udim19

  do
  end

  frame24.Position = udim19 or UDim2.new(0, 5, 0, 25)
  frame24.BackgroundColor3 = v145.SwitchOff
  frame24.BorderSizePixel = 0
  frame24.Parent = frame23

  ;(Instance.new("UICorner", frame24)).CornerRadius = UDim.new(1, 0)

  local frame25 = (Instance.new("Frame"))
  frame25.Size = UDim2.new((v433 - p59) / (p60 - p59), 0, 1, 0)
  frame25.BackgroundColor3 = v145.Accent
  frame25.BorderSizePixel = 0
  frame25.Parent = frame24

  ;(Instance.new("UICorner", frame25)).CornerRadius = UDim.new(1, 0)
  f7(frame25, v145.Accent, v145.AccentDark, 0)

  local textButton13 = Instance.new("TextButton")
  textButton13.Size = UDim2.new(1, 0, 1, 0)
  textButton13.BackgroundTransparency = 1
  textButton13.Text = ""
  textButton13.Parent = frame24

  local v438 = false

  local function f25(p63)
    local v439
    v433 = (math.clamp(p63, p59, p60))
    local v440 = tweenService

    do
    end

    ;(tweenService:Create(frame25, (TweenInfo.new(0.2)), {
      Size = (UDim2.new((v433 - p59) / (p60 - p59), 0, 1, 0)),
    })):Play()

    textLabel16.Text = tostring(v433)
    v115[v432] = v433
    pcall(p62, v433)
    return
  end

  local function f26(p64)
    local v441 = math.clamp((p64.Position.X - frame24.AbsolutePosition.X)
      / frame24.AbsoluteSize.X, 0, 1)

    local udim20 = UDim2.new(v441, 0, 1, 0)
    f25((math.floor(p59 + (p60 - p59) * udim20.X.Scale)))
    return
  end

  do
  end

  textButton13.InputBegan:Connect(function(input7)
    local v442 = input7

    do
    end

    do
    end

    if input7.UserInputType == Enum.UserInputType.MouseButton1
      or input7.UserInputType == Enum.UserInputType.Touch then
      v438 = true
      f26(input7)
    end

    return
  end)

  do
  end

  userInputService2.InputEnded:Connect(function(input8)
    local v443 = input8

    do
    end

    do
    end

    if input8.UserInputType == Enum.UserInputType.MouseButton1
      or input8.UserInputType == Enum.UserInputType.Touch then
      if v438 then
        v438 = false

        if _G.NexVoidLog then
          task.spawn(function()
            _G.NexVoidLog("Slider", p58, v433)
            return
          end)
        end
      end
    end

    return
  end)

  do
  end

  userInputService2.InputChanged:Connect(function(input9)
    local v444 = input9
    local v445 = v438
    local v446 = v445
    local v447, v448

    if v445 then
      do
      end

      do
      end

      v446 = input9.UserInputType == Enum.UserInputType.MouseMovement
        or input9.UserInputType == Enum.UserInputType.Touch
    end

    if v446 then
      f26(input9)
    end

    return
  end)

  v250.Registry[v432] = { Type = "Slider", Set = f25, Default = p61 }

  task.spawn(function()
    pcall(p62, v433)
    return
  end)

  return { Set = f25 }
end

function v250:CreateInput(p65, p66, p67, p68)
  local v449 = p67
  local v450 = p65
  local v451 = p66
  local v452 = p68
  local oldStyle5 = p65:GetAttribute("OldStyle")
  local v453 = f17
  local v454 = oldStyle5
  local parent5 = f17(p65)
  local v455

  do
  end

  local itemHeightOld5 = oldStyle5 and v144.ItemHeightOld or v144.ItemHeightNew
  local v456 = itemHeightOld5
  local v457 = p65.Name .. "_" .. p66
  local v458 = v115[v457]

  if v458 == nil then
    v458 = p67
  end

  v115[v457] = v458

  local frame26 = Instance.new("Frame")
  frame26.Size = UDim2.new(1, oldStyle5 and -2 or 0, 0, itemHeightOld5)
  frame26.Position = UDim2.new(0, oldStyle5 and 1 or 0, 0, 0)
  frame26.Parent = parent5

  local textLabel17 = Instance.new("TextLabel")
  textLabel17.BackgroundTransparency = 1
  textLabel17.Text = p66
  textLabel17:SetAttribute("OriginalText", p66)
  textLabel17.Font = v145.Font
  textLabel17.TextXAlignment = Enum.TextXAlignment.Left
  textLabel17.TextScaled = true

  local instance14 = Instance.new("UITextSizeConstraint", textLabel17)
  instance14.MinTextSize = 7

  textLabel17.Parent = frame26

  local textBox3 = (Instance.new("TextBox"))
  textBox3.BackgroundColor3 = v145.SwitchOff
  textBox3.Text = tostring(v458)
  textBox3.TextColor3 = v145.Text
  textBox3.Font = v145.Font
  textBox3.TextSize = 12
  textBox3.TextScaled = false
  textBox3.ClipsDescendants = true
  textBox3.Parent = frame26

  ;(Instance.new("UICorner", textBox3)).CornerRadius = UDim.new(0, 4)
  local v459 = v257[p65]

  if oldStyle5 then
    if v459 then
      frame26.BackgroundTransparency = 1

      textBox3.BackgroundColor3 = Color3.new(0, 0, 0)
      textBox3.BackgroundTransparency = 0.45

      local instance15
      instance15 = Instance.new("UIStroke", textBox3)
      instance15.Color = Color3.fromRGB(40, 40, 40)
      instance15.Thickness = 1
    else
      frame26.BackgroundColor3 = Color3.new(0, 0, 0)
      frame26.BackgroundTransparency = 0.45

      ;(Instance.new("UICorner", frame26)).CornerRadius = UDim.new(0, 6)

      local instance16
      instance16 = Instance.new("UIStroke", frame26)
      instance16.Color = Color3.fromRGB(40, 40, 40)
      instance16.Thickness = 1
    end

    textLabel17.Size = UDim2.new(1, -90, 1, 0)
    textLabel17.Position = UDim2.new(0, 10, 0, 0)

    instance14.MaxTextSize = 12
    textLabel17.TextColor3 = v145.Text

    textBox3.Size = UDim2.new(0, 70, 0, 26)
    textBox3.Position = UDim2.new(1, -80, 0.5, -13)
  else
    frame26.BackgroundTransparency = 1

    textLabel17.Size = UDim2.new(1, -75, 1, 0)
    textLabel17.Position = UDim2.new(0, 5, 0, 0)

    instance14.MaxTextSize = 11
    textLabel17.TextColor3 = v145.TextDark

    textBox3.Size = UDim2.new(0, 60, 0, 24)
    textBox3.Position = UDim2.new(1, -65, 0.5, -12)
  end

  local function f27(p69)
    local v460 = p69
    v458 = p69
    textBox3.Text = tostring(p69)
    v115[v457] = p69
    pcall(p68, p69)
    return
  end

  do
  end

  textBox3.FocusLost:Connect(function()
    local v461 = tonumber(textBox3.Text)
    local text2 = v461
    local v462, v463, v464

    if not v461 then
      do
      end

      do
      end

      do
      end

      text2 = textBox3.Text ~= "" and textBox3.Text or v458
    end

    local v465 = text2
    f27(v465)

    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Input", p66, tostring(v465))
        return
      end)
    end

    return
  end)

  v250.Registry[v457] = { Type = "Input", Set = f27, Default = p67 }

  task.spawn(function()
    pcall(p68, v458)
    return
  end)

  return { Set = f27 }
end

function v250:CreateDropdown(p70, p71, p72, p73, p74)
  local v466 = p71
  local v467 = p73
  local v468 = p72
  local v469 = p70
  local v470 = p74
  local oldStyle6 = (p70:GetAttribute("OldStyle"))
  local v471 = f17
  local parent6 = f17(p70)
  local v472 = oldStyle6

  do
  end

  local itemHeightOld6 = oldStyle6 and v144.ItemHeightOld or v144.ItemHeightNew
  local v473 = itemHeightOld6
  local v474 = p70.Name .. "_" .. p71
  local v475 = v115[v474]
  local v476 = v475
  local v477, v478, v479, v480, v481

  if not v475 then
    do
    end

    v476 = p73 or p72[1]
  end

  local v482 = v476
  v115[v474] = v482

  local frame27 = (Instance.new("Frame"))
  frame27.Size = UDim2.new(1, oldStyle6 and -2 or 0, 0, itemHeightOld6)
  frame27.Position = UDim2.new(0, oldStyle6 and 1 or 0, 0, 0)
  frame27.ClipsDescendants = true
  frame27.Parent = parent6

  local textButton14 = Instance.new("TextButton")
  textButton14.Size = UDim2.new(1, 0, 0, itemHeightOld6)
  textButton14.BackgroundTransparency = 1
  textButton14.Text = ""
  textButton14.Parent = frame27

  local textLabel18 = (Instance.new("TextLabel"))
  textLabel18.BackgroundTransparency = 1
  textLabel18.Text = p71 .. ": " .. (tostring(v482))

  local v483 = textLabel18

  textLabel18:SetAttribute("OriginalText", p71)
  textLabel18.Font = v145.Font
  textLabel18.TextXAlignment = Enum.TextXAlignment.Left
  textLabel18.TextScaled = true

  local instance17 = Instance.new("UITextSizeConstraint", textLabel18)
  instance17.MinTextSize = 7

  textLabel18.Parent = textButton14
  local v484 = v257[p70]

  if oldStyle6 then
    if v484 then
      frame27.BackgroundTransparency = 1
    else
      frame27.BackgroundColor3 = Color3.new(0, 0, 0)
      frame27.BackgroundTransparency = 0.45

      ;(Instance.new("UICorner", frame27)).CornerRadius = UDim.new(0, 6)

      local instance18
      instance18 = Instance.new("UIStroke", frame27)
      instance18.Color = Color3.fromRGB(40, 40, 40)
      instance18.Thickness = 1
    end

    textLabel18.Size = UDim2.new(1, -40, 1, 0)
    textLabel18.Position = UDim2.new(0, 15, 0, 0)

    instance17.MaxTextSize = 12
    textLabel18.TextColor3 = v145.Text
  else
    frame27.BackgroundTransparency = 1

    textLabel18.Size = UDim2.new(1, -25, 1, 0)
    textLabel18.Position = UDim2.new(0, 5, 0, 0)

    instance17.MaxTextSize = 11
    textLabel18.TextColor3 = v145.TextDark
  end

  if not oldStyle6 then
    do
    end

    textButton14.MouseEnter:Connect(function()
      local v485 = tweenService

      do
      end

      ;(tweenService:Create(textLabel18, (TweenInfo.new(0.2)), { TextColor3 = v145.Accent })):Play()
      return
    end)

    do
    end

    textButton14.MouseLeave:Connect(function()
      local v486 = tweenService

      do
      end

      ;(tweenService:Create(textLabel18, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      return
    end)
  end

  local textLabel19 = (Instance.new("TextLabel"))
  textLabel19.Size = UDim2.new(0, 20, 0, 20)

  local v487 = textLabel19
  local v488 = oldStyle6

  local udim21 = oldStyle6
  udim21 = oldStyle6 and UDim2.new(1, -30, 0.5, -10)

  local v489 = udim21

  do
  end

  textLabel19.Position = udim21 or UDim2.new(1, -20, 0.5, -10)
  textLabel19.BackgroundTransparency = 1
  textLabel19.Text = "▼"
  textLabel19.TextColor3 = v145.TextDark
  textLabel19.Font = Enum.Font.Gotham
  textLabel19.TextSize = 12
  textLabel19.Parent = textButton14

  local frame28 = Instance.new("Frame")
  frame28.Size = UDim2.new(1, 0, 1, -itemHeightOld6)
  frame28.Position = UDim2.new(0, 0, 0, itemHeightOld6)
  frame28.BackgroundColor3 = Color3.new(0, 0, 0)
  frame28.BackgroundTransparency = 0.45
  frame28.BorderSizePixel = 0
  frame28.Parent = frame27

  local frame29 = Instance.new("Frame")
  frame29.Size = UDim2.new(0, 2, 1, 0)
  frame29.Position = UDim2.new(1, -2, 0, 0)
  frame29.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  frame29.BorderSizePixel = 0
  frame29.ZIndex = 5
  frame29.Parent = frame28

  local scrollingFrame2 = (Instance.new("ScrollingFrame"))
  scrollingFrame2.Size = UDim2.new(1, -4, 1, 0)
  scrollingFrame2.Position = UDim2.new(0, 0, 0, 0)
  scrollingFrame2.BackgroundTransparency = 1
  scrollingFrame2.BorderSizePixel = 0
  scrollingFrame2.ScrollBarThickness = 2
  scrollingFrame2.ScrollBarImageColor3 = v145.Accent
  scrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
  scrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame2.Parent = frame28

  local uiListLayout7 = Instance.new("UIListLayout")
  uiListLayout7.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout7.Parent = scrollingFrame2

  local v490 = false

  local function f28(p75)
    local v491 = p75
    local v492
    v482 = p75
    v115[v474] = v482
    local v493 = textLabel18

    if (textLabel18:GetAttribute("OriginalText")) then
      do
      end

      textLabel18.Text = (string.split(textLabel18.Text, ": "))[1] .. ": " .. (tostring(v482))
    else
      textLabel18.Text = p71 .. ": " .. (tostring(v482))
    end

    local v494 = scrollingFrame2

    for key8, value9 in pairs(scrollingFrame2:GetChildren()) do
      if (value9:IsA("TextButton")) then
        if value9.Text == (tostring(p75)) then
          value9.TextColor3 = v145.Text
          value9.Font = Enum.Font.GothamBold
        else
          value9.TextColor3 = v145.TextDark
          value9.Font = Enum.Font.Gotham
        end
      end
    end

    pcall(p74, v482)
    return
  end

  do
  end

  textButton14.MouseButton1Click:Connect(function()
    local v495, v496, v497, v498
    v490 = not v490

    if v490 then
      local v499
      v499 = tweenService

      do
      end

      ;(tweenService:Create(frame27, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)), {
        Size = (UDim2.new(1, oldStyle6 and -2 or 0, 0, math.min(
          itemHeightOld6 + #p72 * (oldStyle6 and 30 or 26), oldStyle6 and 180 or 160
        ))),
      })):Play()

      textLabel19.Text = "▲"

      local v500
      v500 = tweenService

      do
      end

      ;(tweenService:Create(textLabel19, (TweenInfo.new(0.3)), { TextColor3 = v145.Accent })):Play()
    else
      local v501
      v501 = tweenService

      do
      end

      ;(tweenService:Create(
        frame27, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)),
        { Size = (UDim2.new(1, oldStyle6 and -2 or 0, 0, itemHeightOld6)) }
      )):Play()

      textLabel19.Text = "▼"

      local v502
      v502 = tweenService

      do
      end

      ;(tweenService:Create(textLabel19, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()
    end

    return
  end)

  local function f29(p76)
    local v503 = p76
    local textButton15 = (Instance.new("TextButton"))
    local v504 = textButton15
    local v505, v506, v507, v508, v509, v510, v511, v512, v513

    textButton15.Size = UDim2.new(1, 0, 0, oldStyle6 and 30 or 26)
    textButton15.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton15.BackgroundTransparency = 1
    textButton15.Text = tostring(p76)

    local v514 = textButton15

    do
    end

    do
    end

    do
    end

    textButton15.TextColor3 = v482 == p76 and v145.Text or v145.TextDark
    local v515 = textButton15

    do
    end

    do
    end

    do
    end

    textButton15.Font = v482 == p76 and Enum.Font.GothamBold or Enum.Font.Gotham
    textButton15.TextSize = 11
    textButton15.TextXAlignment = Enum.TextXAlignment.Center
    textButton15.Parent = scrollingFrame2

    local frame30 = Instance.new("Frame")
    frame30.Size = UDim2.new(1, -20, 0, 1)
    frame30.Position = UDim2.new(0, 10, 1, -1)
    frame30.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame30.BorderSizePixel = 0
    frame30.Parent = textButton15

    do
    end

    textButton15.MouseEnter:Connect(function()
      local v516

      if v482 ~= p76 then
        local v517
        v517 = tweenService

        do
        end

        ;(tweenService:Create(textButton15, (TweenInfo.new(0.2)), { TextColor3 = v145.Text })):Play()
      end

      return
    end)

    do
    end

    textButton15.MouseLeave:Connect(function()
      local v518

      if v482 ~= p76 then
        local v519
        v519 = tweenService

        do
        end

        ;(tweenService:Create(textButton15, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      end

      return
    end)

    do
    end

    textButton15.MouseButton1Click:Connect(function()
      local v520, v521
      f28(p76)
      v490 = false
      local v522 = tweenService

      do
      end

      ;(tweenService:Create(
        frame27, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)),
        { Size = (UDim2.new(1, oldStyle6 and -2 or 0, 0, itemHeightOld6)) }
      )):Play()

      textLabel19.Text = "▼"
      local v523 = tweenService

      do
      end

      ;(tweenService:Create(textLabel19, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()

      if _G.NexVoidLog then
        task.spawn(function()
          _G.NexVoidLog("Dropdown", p71, tostring(p76))
          return
        end)
      end

      return
    end)

    return
  end

  for index2, value10 in ipairs(p72) do
    f29(value10)
  end

  local registry2 = v250.Registry
  local v524 = v474
  local v525 = f28

  do
  end

  registry2[v474] = { Type = "Dropdown", Set = f28, Default = p73 or p72[1] }

  task.spawn(function()
    pcall(p74, v482)
    return
  end)

  return { Set = f28 }
end

function v250.CreatePlayerDropdown(p77, p78, p79, p80, p81)
  local v526 = p80
  local v527 = p78
  local v528 = p79
  local v529 = p81
  local oldStyle7 = (p78:GetAttribute("OldStyle"))
  local v530 = f17
  local parent7 = f17(p78)
  local v531 = oldStyle7

  do
  end

  local itemHeightOld7 = oldStyle7 and v144.ItemHeightOld or v144.ItemHeightNew
  local v532 = itemHeightOld7
  local v533 = p78.Name .. "_" .. p79
  local v534 = v115[v533]
  local v535 = v534
  local v536, v537, v538, v539, v540

  if not v534 then
    do
    end

    v535 = p80 or "Select Player"
  end

  local v541 = v535
  v115[v533] = v541

  local frame31 = (Instance.new("Frame"))
  frame31.Size = UDim2.new(1, oldStyle7 and -2 or 0, 0, itemHeightOld7)
  frame31.Position = UDim2.new(0, oldStyle7 and 1 or 0, 0, 0)
  frame31.ClipsDescendants = true
  frame31.Parent = parent7

  local textButton16 = Instance.new("TextButton")
  textButton16.Size = UDim2.new(1, 0, 0, itemHeightOld7)
  textButton16.BackgroundTransparency = 1
  textButton16.Text = ""
  textButton16.Parent = frame31

  local textLabel20 = (Instance.new("TextLabel"))
  textLabel20.BackgroundTransparency = 1
  textLabel20.Text = p79 .. ": " .. (tostring(v541))

  local v542 = textLabel20

  textLabel20:SetAttribute("OriginalText", p79)
  textLabel20.Font = v145.Font
  textLabel20.TextXAlignment = Enum.TextXAlignment.Left
  textLabel20.TextScaled = true

  local instance19 = Instance.new("UITextSizeConstraint", textLabel20)
  instance19.MinTextSize = 7

  textLabel20.Parent = textButton16

  if oldStyle7 then
    frame31.BackgroundColor3 = Color3.new(0, 0, 0)
    frame31.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", frame31)).CornerRadius = UDim.new(0, 6)

    local instance20
    instance20 = Instance.new("UIStroke", frame31)
    instance20.Color = Color3.fromRGB(40, 40, 40)
    instance20.Thickness = 1

    textLabel20.Size = UDim2.new(1, -40, 1, 0)
    textLabel20.Position = UDim2.new(0, 15, 0, 0)

    instance19.MaxTextSize = 12
    textLabel20.TextColor3 = v145.Text
  else
    frame31.BackgroundTransparency = 1

    textLabel20.Size = UDim2.new(1, -40, 1, 0)
    textLabel20.Position = UDim2.new(0, 5, 0, 0)

    instance19.MaxTextSize = 11
    textLabel20.TextColor3 = v145.TextDark
  end

  if not oldStyle7 then
    do
    end

    textButton16.MouseEnter:Connect(function()
      local v543 = tweenService

      do
      end

      ;(tweenService:Create(textLabel20, (TweenInfo.new(0.3)), { TextColor3 = v145.Accent })):Play()
      return
    end)

    do
    end

    textButton16.MouseLeave:Connect(function()
      local v544 = tweenService

      do
      end

      ;(tweenService:Create(textLabel20, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()
      return
    end)
  end

  local textLabel21 = (Instance.new("TextLabel"))
  textLabel21.Size = UDim2.new(0, 20, 0, 20)

  local v545 = textLabel21
  local v546 = oldStyle7

  local udim22 = oldStyle7
  udim22 = oldStyle7 and UDim2.new(1, -30, 0.5, -10)

  local v547 = udim22

  do
  end

  textLabel21.Position = udim22 or UDim2.new(1, -25, 0.5, -10)
  textLabel21.BackgroundTransparency = 1
  textLabel21.Text = "▼"
  textLabel21.TextColor3 = v145.TextDark
  textLabel21.Font = Enum.Font.Gotham
  textLabel21.TextSize = 12
  textLabel21.Parent = textButton16

  local frame32 = Instance.new("Frame")
  frame32.Size = UDim2.new(1, 0, 1, -itemHeightOld7)
  frame32.Position = UDim2.new(0, 0, 0, itemHeightOld7)
  frame32.BackgroundColor3 = Color3.new(0, 0, 0)
  frame32.BackgroundTransparency = 0.45
  frame32.BorderSizePixel = 0
  frame32.Parent = frame31

  local frame33 = Instance.new("Frame")
  frame33.Size = UDim2.new(0, 2, 1, 0)
  frame33.Position = UDim2.new(1, -2, 0, 0)
  frame33.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  frame33.BorderSizePixel = 0
  frame33.ZIndex = 5
  frame33.Parent = frame32

  local scrollingFrame3 = (Instance.new("ScrollingFrame"))
  scrollingFrame3.Size = UDim2.new(1, -4, 1, 0)
  scrollingFrame3.Position = UDim2.new(0, 0, 0, 0)
  scrollingFrame3.BackgroundTransparency = 1
  scrollingFrame3.BorderSizePixel = 0
  scrollingFrame3.ScrollBarThickness = 2
  scrollingFrame3.ScrollBarImageColor3 = v145.Accent
  scrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
  scrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame3.Parent = frame32

  local uiListLayout8 = Instance.new("UIListLayout")
  uiListLayout8.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout8.Parent = scrollingFrame3

  local v548 = false

  local function f30(p82)
    local v549
    v541 = p82
    v115[v533] = v541
    local v550 = textLabel20

    if (textLabel20:GetAttribute("OriginalText")) then
      do
      end

      textLabel20.Text = (string.split(textLabel20.Text, ": "))[1] .. ": " .. (tostring(v541))
    else
      textLabel20.Text = p79 .. ": " .. (tostring(v541))
    end

    pcall(p81, v541)
    return
  end

  local function f31(p83)
    local v551 = p83
    local textButton17 = (Instance.new("TextButton"))
    local v552 = textButton17
    local v553, v554, v555, v556, v557, v558, v559, v560, v561

    textButton17.Size = UDim2.new(1, 0, 0, oldStyle7 and 30 or 26)
    textButton17.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton17.BackgroundTransparency = 1
    textButton17.Text = tostring(p83)

    local v562 = textButton17

    do
    end

    do
    end

    do
    end

    textButton17.TextColor3 = v541 == p83 and v145.Text or v145.TextDark
    local v563 = textButton17

    do
    end

    do
    end

    do
    end

    textButton17.Font = v541 == p83 and Enum.Font.GothamBold or Enum.Font.Gotham
    textButton17.TextSize = 11
    textButton17.TextXAlignment = Enum.TextXAlignment.Center
    textButton17.Parent = scrollingFrame3

    local frame34 = Instance.new("Frame")
    frame34.Size = UDim2.new(1, -20, 0, 1)
    frame34.Position = UDim2.new(0, 10, 1, -1)
    frame34.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame34.BorderSizePixel = 0
    frame34.Parent = textButton17

    do
    end

    textButton17.MouseEnter:Connect(function()
      local v564

      if v541 ~= p83 then
        local v565
        v565 = tweenService

        do
        end

        ;(tweenService:Create(textButton17, (TweenInfo.new(0.2)), { TextColor3 = v145.Text })):Play()
      end

      return
    end)

    do
    end

    textButton17.MouseLeave:Connect(function()
      local v566

      if v541 ~= p83 then
        local v567
        v567 = tweenService

        do
        end

        ;(tweenService:Create(textButton17, (TweenInfo.new(0.2)), { TextColor3 = v145.TextDark })):Play()
      end

      return
    end)

    do
    end

    textButton17.MouseButton1Click:Connect(function()
      local v568, v569
      f30(p83)
      v548 = false
      local v570 = tweenService

      do
      end

      ;(tweenService:Create(
        frame31, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)),
        { Size = (UDim2.new(1, oldStyle7 and -2 or 0, 0, itemHeightOld7)) }
      )):Play()

      textLabel21.Text = "▼"
      local v571 = tweenService

      do
      end

      ;(tweenService:Create(textLabel21, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()

      if _G.NexVoidLog then
        task.spawn(function()
          _G.NexVoidLog("Dropdown", p79, tostring(p83))
          return
        end)
      end

      return
    end)

    return
  end

  do
  end

  textButton16.MouseButton1Click:Connect(function()
    local v572, v573, v574, v575
    v548 = not v548

    if v548 then
      local v576
      v576 = scrollingFrame3

      for index3, value11 in ipairs(scrollingFrame3:GetChildren()) do
        if (value11:IsA("TextButton")) then
          value11:Destroy()
        end
      end

      local v577
      v577 = players2

      local v578
      v578 = 0

      for index4, value12 in ipairs((players2:GetPlayers())) do
        if value12 ~= localPlayer2 then
          f31(value12.Name)
          v578 = v578 + 1
        end
      end

      local v579
      v579 = oldStyle7 and 30 or 26

      local v580
      v580 = math.min(itemHeightOld7 + v578 * v579, oldStyle7 and 180 or 160)

      if v580 == itemHeightOld7 then
        v580 = itemHeightOld7 + v579
      end

      local v581
      v581 = tweenService

      do
      end

      ;(tweenService:Create(
        frame31, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)),
        { Size = (UDim2.new(1, oldStyle7 and -2 or 0, 0, v580)) }
      )):Play()

      textLabel21.Text = "▲"

      local v582
      v582 = tweenService

      do
      end

      ;(tweenService:Create(textLabel21, (TweenInfo.new(0.3)), { TextColor3 = v145.Accent })):Play()
    else
      local v583
      v583 = tweenService

      do
      end

      ;(tweenService:Create(
        frame31, (TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)),
        { Size = (UDim2.new(1, oldStyle7 and -2 or 0, 0, itemHeightOld7)) }
      )):Play()

      textLabel21.Text = "▼"

      local v584
      v584 = tweenService

      do
      end

      ;(tweenService:Create(textLabel21, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()
    end

    return
  end)

  local registry3 = v250.Registry
  local v585 = v533
  local v586 = f30

  do
  end

  registry3[v533] = { Type = "PlayerDropdown", Set = f30, Default = p80 or "Select Player" }

  task.spawn(function()
    pcall(p81, v541)
    return
  end)

  return { Set = f30 }
end

function v250:CreateColorPicker(p84, p85, p86, p87)
  local v587 = p86
  local v588 = p84
  local v589 = p85
  local v590 = p87
  local v591 = p84
  local oldStyle8 = (p84:GetAttribute("OldStyle"))
  local v592 = f17
  local v593 = oldStyle8
  local parent8 = f17(p84)

  do
  end

  local itemHeightOld8 = oldStyle8 and v144.ItemHeightOld or v144.ItemHeightNew
  local v594 = itemHeightOld8
  local v595 = p84.Name .. "_" .. p85
  local color = v115[v595]
  local v596, v597, v598, v599, v600, v601, v602, v603, v604

  if color then
    if (type(color)) == "string" then
      color = (Color3.fromHex(color))
    end
  else
    color = p86
  end

  do
  end

  v115[v595] = color:ToHex()

  local frame35 = (Instance.new("Frame"))
  frame35.Size = UDim2.new(1, oldStyle8 and -2 or 0, 0, itemHeightOld8)
  frame35.Position = UDim2.new(0, oldStyle8 and 1 or 0, 0, 0)
  frame35.ClipsDescendants = true
  frame35.Parent = parent8

  local textButton18 = Instance.new("TextButton")
  textButton18.Size = UDim2.new(1, 0, 0, itemHeightOld8)
  textButton18.BackgroundTransparency = 1
  textButton18.Text = ""
  textButton18.Parent = frame35

  local textLabel22 = (Instance.new("TextLabel"))
  textLabel22.BackgroundTransparency = 1
  textLabel22.Text = p85

  local v605 = textLabel22

  textLabel22:SetAttribute("OriginalText", p85)
  textLabel22.Font = v145.Font
  textLabel22.TextXAlignment = Enum.TextXAlignment.Left
  textLabel22.TextScaled = true

  local instance21 = Instance.new("UITextSizeConstraint", textLabel22)
  instance21.MinTextSize = 7

  textLabel22.Parent = textButton18

  if oldStyle8 then
    frame35.BackgroundColor3 = Color3.new(0, 0, 0)
    frame35.BackgroundTransparency = 0.45

    ;(Instance.new("UICorner", frame35)).CornerRadius = UDim.new(0, 6)

    local instance22
    instance22 = Instance.new("UIStroke", frame35)
    instance22.Color = Color3.fromRGB(40, 40, 40)
    instance22.Thickness = 1

    textLabel22.Size = UDim2.new(1, -40, 1, 0)
    textLabel22.Position = UDim2.new(0, 10, 0, 0)

    instance21.MaxTextSize = 12
    textLabel22.TextColor3 = v145.Text
  else
    frame35.BackgroundTransparency = 1

    textLabel22.Size = UDim2.new(1, -40, 1, 0)
    textLabel22.Position = UDim2.new(0, 5, 0, 0)

    instance21.MaxTextSize = 11
    textLabel22.TextColor3 = v145.TextDark
  end

  if not oldStyle8 then
    do
    end

    textButton18.MouseEnter:Connect(function()
      local v606 = tweenService

      do
      end

      ;(tweenService:Create(textLabel22, (TweenInfo.new(0.3)), { TextColor3 = v145.Accent })):Play()
      return
    end)

    do
    end

    textButton18.MouseLeave:Connect(function()
      local v607 = tweenService

      do
      end

      ;(tweenService:Create(textLabel22, (TweenInfo.new(0.3)), { TextColor3 = v145.TextDark })):Play()
      return
    end)
  end

  local frame36 = (Instance.new("Frame"))
  local v608 = frame36
  local v609 = oldStyle8

  local udim23 = oldStyle8
  udim23 = oldStyle8 and UDim2.new(0, 24, 0, 24)

  local v610 = udim23

  do
  end

  frame36.Size = udim23 or UDim2.new(0, 24, 0, 20)
  local v611 = frame36
  local v612 = oldStyle8

  local udim24 = oldStyle8
  udim24 = oldStyle8 and UDim2.new(1, -34, 0.5, -12)

  local v613 = udim24

  do
  end

  frame36.Position = udim24 or UDim2.new(1, -29, 0.5, -10)
  frame36.BackgroundColor3 = color
  frame36.Parent = textButton18

  ;(Instance.new("UICorner", frame36)).CornerRadius = UDim.new(0, 4)

  local frame37 = Instance.new("Frame")
  frame37.Size = UDim2.new(1, 0, 0, 110)
  frame37.Position = UDim2.new(0, 0, 0, itemHeightOld8)
  frame37.BackgroundTransparency = 1
  frame37.Parent = frame35

  local imageButton2 = (Instance.new("ImageButton"))
  local v614 = imageButton2
  local v615 = oldStyle8

  local udim25 = oldStyle8
  udim25 = oldStyle8 and UDim2.new(0, 150, 0, 90)

  local v616 = udim25

  do
  end

  imageButton2.Size = udim25 or UDim2.new(0, 140, 0, 90)
  imageButton2.Position = UDim2.new(0, 10, 0, 10)
  imageButton2.AutoButtonColor = false
  imageButton2.Parent = frame37

  local imageLabel4 = Instance.new("ImageLabel")
  imageLabel4.Size = UDim2.new(1, 0, 1, 0)
  imageLabel4.BackgroundTransparency = 1
  imageLabel4.Image = "rbxassetid://4155801252"
  imageLabel4.Parent = imageButton2

  local frame38 = (Instance.new("Frame"))
  frame38.Size = UDim2.new(0, 6, 0, 6)
  frame38.BackgroundColor3 = Color3.new(1, 1, 1)
  frame38.AnchorPoint = Vector2.new(0.5, 0.5)
  frame38.Parent = imageButton2

  ;(Instance.new("UICorner", frame38)).CornerRadius = UDim.new(1, 0)

  local imageButton3 = (Instance.new("ImageButton"))
  imageButton3.Size = UDim2.new(0, 20, 0, 90)

  local v617 = imageButton3
  local v618 = oldStyle8

  local udim26 = oldStyle8
  udim26 = oldStyle8 and UDim2.new(0, 170, 0, 10)

  local v619 = udim26

  do
  end

  imageButton3.Position = udim26 or UDim2.new(0, 160, 0, 10)
  imageButton3.AutoButtonColor = false
  imageButton3.BackgroundColor3 = Color3.new(1, 1, 1)
  imageButton3.Parent = frame37

  local uiGradient4 = Instance.new("UIGradient")

  uiGradient4.Color = ColorSequence.new({
    (ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0))),
    (ColorSequenceKeypoint.new(0.167, Color3.fromRGB(255, 255, 0))),
    (ColorSequenceKeypoint.new(0.333, Color3.fromRGB(0, 255, 0))),
    (ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255))),
    (ColorSequenceKeypoint.new(0.667, Color3.fromRGB(0, 0, 255))),
    (ColorSequenceKeypoint.new(0.833, Color3.fromRGB(255, 0, 255))),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
  })

  uiGradient4.Rotation = 90
  uiGradient4.Parent = imageButton3

  local frame39 = (Instance.new("Frame"))
  frame39.Size = UDim2.new(1, 0, 0, 2)
  frame39.BackgroundColor3 = Color3.new(1, 1, 1)
  frame39.AnchorPoint = Vector2.new(0, 0.5)
  frame39.Parent = imageButton3

  do
  end

  local v620, v621, v622 = color:ToHSV()
  local v623 = v621
  local v624 = v622

  local function f32()
    local color2 = Color3.fromHSV(v620, v623, v624)
    color = color2
    frame36.BackgroundColor3 = color2
    imageButton2.BackgroundColor3 = Color3.fromHSV(v620, 1, 1)
    v115[v595] = color2:ToHex()
    pcall(p87, color2)
    return
  end

  local v625 = false
  local v626 = false

  local function f33(p88)
    local color3 = p88

    if (type(color3)) == "string" then
      color3 = Color3.fromHex(color3)
    end

    color = color3
    frame36.BackgroundColor3 = color3
    imageButton2.BackgroundColor3 = Color3.fromHSV(color3:ToHSV())
    local v627, v628
    v620, v628, v627 = color3:ToHSV()
    v623 = v628
    v624 = v627
    frame39.Position = UDim2.new(0, 0, (math.clamp(1 - v620, 0, 1)), 0)
    frame38.Position = UDim2.new((math.clamp(v623, 0, 1)), 0, (math.clamp(1 - v624, 0, 1)), 0)
    v115[v595] = color3:ToHex()
    pcall(p87, color3)
    return
  end

  local v629 = f32

  do
  end

  local f34

  local function f35(p89)
    v620 = 1 - (math.clamp(
      (p89.Position.Y - imageButton3.AbsolutePosition.Y) / imageButton3.AbsoluteSize.Y, 0, 1
    ))

    f34()
    return
  end

  f34 = function()
    frame39.Position = UDim2.new(0, 0, (math.clamp(1 - v620, 0, 1)), 0)
    frame38.Position = UDim2.new((math.clamp(v623, 0, 1)), 0, (math.clamp(1 - v624, 0, 1)), 0)
    f32()
    return
  end

  f34()

  local function f36(p90)
    local v630 = p90

    local v631 = math.clamp((p90.Position.X - imageButton2.AbsolutePosition.X)
      / imageButton2.AbsoluteSize.X, 0, 1)

    do
    end

    local clamp = math.clamp

    do
    end

    local y = p90.Position.Y
    local v632 = imageButton2

    do
    end

    local y2 = imageButton2.AbsolutePosition.Y
    local v633 = imageButton2

    do
    end

    local y3 = imageButton2.AbsoluteSize.Y
    local v634 = clamp((y - y2) / y3, 0, 1)
    v623 = v631
    v624 = 1 - v634
    f34()
    return
  end

  local v635 = f35

  do
  end

  imageButton2.InputBegan:Connect(function(input10)
    local v636 = input10

    do
    end

    local v637 = input10.UserInputType == Enum.UserInputType.MouseButton1
      or input10.UserInputType == Enum.UserInputType.Touch

    if v637 then
      v625 = true

      local v638
      v638 = p84

      local scrollingFrame4
      scrollingFrame4 = p84

      if p84 then
        local v639
        v639 = p84
        scrollingFrame4 = p84:IsA("ScrollingFrame")
      end

      if scrollingFrame4 then
        p84.ScrollingEnabled = false
      end

      f36(input10)
    end

    return
  end)

  do
  end

  imageButton3.InputBegan:Connect(function(input11)
    local v640 = input11

    do
    end

    local v641 = input11.UserInputType == Enum.UserInputType.MouseButton1
      or input11.UserInputType == Enum.UserInputType.Touch

    if v641 then
      v626 = true

      local v642
      v642 = p84

      local scrollingFrame5
      scrollingFrame5 = p84

      if p84 then
        local v643
        v643 = p84
        scrollingFrame5 = p84:IsA("ScrollingFrame")
      end

      if scrollingFrame5 then
        p84.ScrollingEnabled = false
      end

      f35(input11)
    end

    return
  end)

  do
  end

  userInputService2.InputEnded:Connect(function(input12)
    local v644 = input12

    do
    end

    local v645 = input12.UserInputType == Enum.UserInputType.MouseButton1
      or input12.UserInputType == Enum.UserInputType.Touch

    local v646, v647

    if v645 then
      do
      end

      do
      end

      if v625 or v626 then
        if _G.NexVoidLog then
          task.spawn(function()
            local v648 = color
            _G.NexVoidLog("Input", p85, "#" .. (v648:ToHex()))
            return
          end)
        end
      end

      v625 = false
      v626 = false

      local v649
      v649 = p84

      local scrollingFrame6
      scrollingFrame6 = p84

      if p84 then
        local v650
        v650 = p84
        scrollingFrame6 = p84:IsA("ScrollingFrame")
      end

      if scrollingFrame6 then
        p84.ScrollingEnabled = true
      end
    end

    return
  end)

  do
  end

  userInputService2.InputChanged:Connect(function(input13)
    local v651 = input13

    do
    end

    do
    end

    if input13.UserInputType == Enum.UserInputType.MouseMovement
      or input13.UserInputType == Enum.UserInputType.Touch then
      if v625 then
        f36(input13)
      else
        if v626 then
          f35(input13)
        end
      end
    end

    return
  end)

  local v652 = false

  do
  end

  textButton18.MouseButton1Click:Connect(function()
    v652 = not v652

    if v652 then
      frame35.Size = UDim2.new(1, oldStyle8 and -2 or 0, 0, itemHeightOld8 + 110)
    else
      frame35.Size = UDim2.new(1, oldStyle8 and -2 or 0, 0, itemHeightOld8)
    end

    return
  end)

  v250.Registry[v595] = { Type = "ColorPicker", Set = f33, Default = p86 }

  task.spawn(function()
    pcall(p87, color)
    return
  end)

  return { Set = f33 }
end

do
end

do
end

do
end

do
end

v653 = f19("89172331085803", "Highlight")

f19("16475825226", "Visual", function(p91)
  local v654 = p91
  local v655

  local v656, v657 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Visual2.8")
  end)

  do
  end

  if v656 and v657 then
    ((loadstring(v657))())({
      Library = v250,
      Page = p91,
      Workspace = v114,
      Players = players2,
      LocalPlayer = localPlayer2,
      RunService = runService,
      CoreGui = coreGui,
      Theme = v145,
      UserConfigs = v115,
      SendNotification = f4,
      isMobile = touchEnabled2,
    })
  end

  return
end)

f19("117215481109731", "Progress", function(p92)
  local v658 = p92

  local v659, v660 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Progress2.8")
  end)

  local v661 = v659
  local v662 = v660

  do
  end

  if v659 and v660 then
    ((loadstring(v660))())({
      Library = v250,
      Page = p92,
      Players = players2,
      LocalPlayer = localPlayer2,
      Workspace = v114,
      CoreGui = coreGui,
      ReplicatedStorage = replicatedStorage,
      RunService = runService,
      TweenService = tweenService,
      Theme = v145,
      SendNotification = f4,
    })
  end

  return
end)

f19("12623720992", "Textures", function(p93)
  local v663 = p93
  local v664

  local v665, v666 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Textures2.8")
  end)

  do
  end

  if v665 and v666 then
    ((loadstring(v666))())({
      Library = v250,
      Page = p93,
      Workspace = v114,
      Players = players2,
      LocalPlayer = localPlayer2,
      RunService = runService,
      TweenService = tweenService,
      UserInputService = userInputService2,
      Theme = v145,
      UserConfigs = v115,
      GetParentTarget = f17,
      isMobile = touchEnabled2,
      ContentConfig = v144,
      UpdateCursorSizes = f6,
      SetPCCursorActive = f5,
      MobileCrosshair = mobileCrosshair,
      PCSoftwareCursor = pcCursor,
    })
  end

  return
end)

f19("12684119225", "Auto Farm", function(p94)
  local v667, v668 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Autofarm2.8")
  end)

  local v669 = p94
  local v670 = v667
  local v671 = v668

  do
  end

  if v667 and v668 then
    ((loadstring(v668))())({
      Library = v250,
      Page = p94,
      Players = players2,
      LocalPlayer = localPlayer2,
      Workspace = v114,
      ReplicatedStorage = replicatedStorage,
      SendNotification = f4,
    })
  end

  return
end)

f19("106546587226077", "Fog", function(p95)
  local v672 = p95
  local v673

  local v674, v675 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Fog2.8")
  end)

  do
  end

  if v674 and v675 then
    ((loadstring(v675))())({
      Library = v250,
      Page = p95,
      Lighting = lighting,
      RunService = runService,
      SendNotification = f4,
    })
  end

  return
end)

f19("13288142767", "Sounds", function(p96)
  local v676 = p96
  local v677

  local v678, v679 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Sounds2.8")
  end)

  do
  end

  if v678 and v679 then
    ((loadstring(v679))())({
      Library = v250,
      Page = p96,
      Players = players2,
      LocalPlayer = localPlayer2,
      Workspace = v114,
      TweenService = tweenService,
      Theme = v145,
      UserConfigs = v115,
      GetParentTarget = f17,
    })
  end

  return
end, true)

f19("7485051715", "Advanced", function(p97)
  local v680 = p97
  local v681

  local v682, v683 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Advanced2.8")
  end)

  do
  end

  if v682 and v683 then
    ((loadstring(v683))())({
      Library = v250,
      Page = p97,
      Workspace = v114,
      Players = players2,
      LocalPlayer = localPlayer2,
      RunService = runService,
      UserInputService = userInputService2,
      ReplicatedStorage = replicatedStorage,
      CoreGui = coreGui,
    })
  end

  return
end)

f19("11656483170", "Visual Skins", function(p98)
  local v684 = p98
  local v685

  local v686, v687 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/VisualSkins2.8")
  end)

  do
  end

  if v686 and v687 then
    ((loadstring(v687))())({
      Library = v250,
      Page = p98,
      Workspace = v114,
      Players = players2,
      LocalPlayer = localPlayer2,
      RunService = runService,
      TweenService = tweenService,
      Theme = v145,
      SendNotification = f4,
      ModalOverlay = frame5,
      ApplyGradient = f7,
    })
  end

  return
end, true)

f19("12689978575", "Teleport", function(p99)
  local v688

  local v689, v690 = pcall(function()
    do
    end

    return game:HttpGet("https://raw.githubusercontent.com/1D4vid/Nex2.8/refs/heads/main/Teleport2.8")
  end)

  local v691 = p99

  do
  end

  if v689 and v690 then
    ((loadstring(v690))())({
      Library = v250,
      Page = p99,
      Workspace = v114,
      Players = players2,
      LocalPlayer = localPlayer2,
      ScreenGui = nexVoidHub,
      SendNotification = f4,
      UserInputService = userInputService2,
    })
  end

  return
end)

v692 = f19("11293977610", "Settings", nil, true)

local v693 = {
  Hammer = true,
  ["Gemstone Hammer"] = true,
  ["Iron Hammer"] = true,
  Mallet = true,
}

local function f37(p100)
  local v694 = p100
  local backpack, team, v695

  if not p100 then
    return false
  else
    local character
    character = p100.Character

    if character then
      if (character:FindFirstChild("BeastPowers")) then
        return true
      else
        for key9 in pairs(v693) do
          if (character:FindFirstChild(key9)) then
            return true
          end
        end

        backpack = p100:FindFirstChild("Backpack")

        if backpack then
          for key10 in pairs(v693) do
            if (backpack:FindFirstChild(key10)) then
              return true
            end
          end

          team = p100.Team
          v695 = team

          do
          end

          if team and p100.Team.Name == "Beast" then
            return true
          else
            return false
          end
        else
          team = p100.Team
          v695 = team

          do
          end

          if team and p100.Team.Name == "Beast" then
            return true
          else
            return false
          end
        end
      end
    else
      backpack = p100:FindFirstChild("Backpack")

      if backpack then
        for key10 in pairs(v693) do
          if (backpack:FindFirstChild(key10)) then
            return true
          end
        end

        team = p100.Team
        v695 = team

        do
        end

        if team and p100.Team.Name == "Beast" then
          return true
        else
          return false
        end
      else
        team = p100.Team
        v695 = team

        do
        end

        if team and p100.Team.Name == "Beast" then
          return true
        else
          return false
        end
      end
    end
  end
end

do
  textSize = touchEnabled2 and 10 or 14
  local v696 = f37
  v697 = (setmetatable({}, { __mode = "k" }))
end

local function f38(p101)
  local v698 = p101

  if not p101 then
    return false
  else
    local tool
    tool = p101:FindFirstChildOfClass("Tool")

    local v699
    v699 = tool

    do
    end

    if tool or p101:FindFirstChild("Hammer") then
      return true
    else
      return false
    end
  end
end

local function f39(p102)
  local v700 = p102
  local v701, highlight

  if p102 == localPlayer2 then
    return
  else
    highlight = (Instance.new("Highlight"))
    highlight.FillTransparency = 1
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    if not (pcall(function()
      highlight.Parent = coreGui
      return
    end)) then
      pcall(function()
        do
        end

        highlight.Parent = localPlayer2:WaitForChild("PlayerGui")
        return
      end)
    end

    v697[p102] = highlight

    do
    end

    p102.CharacterAdded:Connect(function(character2)
      highlight.Adornee = character2
      return
    end)

    if p102.Character then
      highlight.Adornee = p102.Character
    end

    return
  end
end

local v702 = false
v703 = "Torso"
local v704 = {}

local function f40(p103)
  local v705 = p103
  local v706 = p103

  if p103 then
    local humanoidRootPart
    humanoidRootPart = p103:FindFirstChild("HumanoidRootPart")

    local upperTorso
    upperTorso = humanoidRootPart

    if not humanoidRootPart then
      local torso
      torso = p103:FindFirstChild("Torso")

      local v707
      v707 = torso

      do
      end

      upperTorso = torso or p103:FindFirstChild("UpperTorso")
    end

    v706 = upperTorso
  end

  return v706
end

local function f41(p104)
  local v708 = p104
  local v709 = p104
  local v710

  do
  end

  local humanoid = p104 and p104:FindFirstChildOfClass("Humanoid")

  do
  end

  return humanoid and humanoid.Health > 0
end

do
  local v711 = f40
  local v712 = f41
end

local connect2

local function f42(p105)
  local v713 = p105
  local v714, v715, v716
  v702 = p105

  if p105 then
    local v717
    v717 = players2

    for index5, value13 in ipairs(players2:GetPlayers()) do
      do
      end

      do
      end

      if value13 ~= localPlayer2 and not v704[value13] then
        local line
        line = Drawing.new("Line")
        line.Thickness = v146.TracerThickness
        line.Transparency = 1
        line.Visible = false

        v704[value13] = line
      end
    end

    if not connect2 then
      do
      end

      connect2 = (runService.RenderStepped:Connect(function()
        local v718, v719, v720, v721, v722, v723

        if not v702 then
          return
        else
          local viewportSize
          viewportSize = workspace.CurrentCamera.ViewportSize

          local vector
          vector = Vector2.new(viewportSize.X / 2, viewportSize.Y)

          if v703 == "Topo" then
            vector = Vector2.new(viewportSize.X / 2, 0)
          else
            if v703 == "Inferior" then
              vector = Vector2.new(viewportSize.X / 2, viewportSize.Y)
            else
              if v703 == "Torso" then
                local character3
                character3 = localPlayer2.Character

                local v724
                v724 = f40(character3)

                local v725
                v725 = v724

                do
                end

                if v724 and f41(character3) then
                  local position5
                  position5 = v724.Position

                  do
                  end

                  local v726
                  v726 = { workspace.CurrentCamera:WorldToViewportPoint(position5) }

                  local worldToViewportPoint
                  worldToViewportPoint = v726[1]

                  if not v726[2] then
                    do
                    end

                    worldToViewportPoint = workspace.CurrentCamera:WorldToViewportPoint(position5
                      + workspace.CurrentCamera.CFrame.LookVector * 2)
                  end

                  vector = Vector2.new(worldToViewportPoint.X, worldToViewportPoint.Y)
                end
              end
            end
          end

          for key11, value14 in pairs(v704) do
            local character4
            character4 = key11.Character

            local v727
            v727 = f40(character4)

            local v728
            v728 = v727

            do
            end

            if v727 and f41(character4) then
              do
              end

              local v729
              v729 = { workspace.CurrentCamera:WorldToViewportPoint(v727.Position) }

              local v730
              v730 = v729[1]

              if v729[2] then
                value14.From = vector
                value14.To = Vector2.new(v730.X, v730.Y)

                do
                end

                do
                end

                do
                end

                value14.Color = (f37(key11)) and v146.Beast or v146.Survivor
                value14.Thickness = v146.TracerThickness
                value14.Visible = true
              else
                value14.Visible = false
              end
            else
              if value14 then
                value14.Visible = false
              end
            end
          end

          return
        end
      end))
    end
  else
    for key12, value15 in pairs(v704) do
      if value15 then
        value15.Visible = false
      end
    end
  end

  return
end

do
end

players2.PlayerAdded:Connect(function(player2)
  local v731 = player2

  if player2 ~= localPlayer2 then
    local line2
    line2 = Drawing.new("Line")
    line2.Thickness = v146.TracerThickness
    line2.Transparency = 1
    line2.Visible = false

    v704[player2] = line2
  end

  return
end)

do
end

players2.PlayerRemoving:Connect(function(player3)
  local v732 = player3
  local v733

  if v704[player3] then
    do
    end

    v704[player3]:Remove()
    v704[player3] = nil
  end

  return
end)

v734 = {}
v735 = (setmetatable({}, { __mode = "v" }))
v736 = false
v737 = false
v738 = false
v739 = false
local v740 = {}
local v741 = {}

local function f43(p106)
  local v742 = p106
  local v743 = v740[p106]

  if v743 then
    for index6, value16 in ipairs(v743) do
      value16.Visible = false
      value16:Remove()
    end

    v740[p106] = nil
  end

  return
end

local function f44(p107)
  local v744 = p107
  local v745 = v741[p107]

  if v745 then
    for index7, value17 in ipairs(v745) do
      value17.Visible = false
      value17:Remove()
    end

    v741[p107] = nil
  end

  return
end

local v746 = {
  R6 = {
    { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
    { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
  },
  R15 = {
    { "UpperTorso", "Head" }, { "UpperTorso", "LowerTorso" }, { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" }, { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
  },
}

local function f45(p108)
  local v747 = p108
  local v748

  if not p108 then
    return
  else
    local roleESP
    roleESP = p108:FindFirstChild("RoleESP")

    if roleESP then
      roleESP:Destroy()
    end

    local head
    head = p108:FindFirstChild("Head")

    local v749
    v749 = head

    do
    end

    if head and head:FindFirstChild("NameESP") then
      do
      end

      head.NameESP:Destroy()
    end

    return
  end
end

local v750 = f43

local function f46(p109, p110)
  local v751 = p110
  local v752 = p109
  local head2 = p110:FindFirstChild("Head")
  local v753, v754, v755

  if not head2 then
    return
  else
    local nameESP
    nameESP = head2:FindFirstChild("NameESP")

    if not nameESP then
      nameESP = Instance.new("BillboardGui")
      nameESP.Name = "NameESP"
      nameESP.Adornee = head2
      nameESP.AlwaysOnTop = true
      nameESP.LightInfluence = 0
      nameESP.MaxDistance = 500
      nameESP.Size = UDim2.new(0, 100, 0, 20)
      nameESP.StudsOffset = Vector3.new(0, 2, 0)
      nameESP.Parent = head2

      local label
      label = Instance.new("TextLabel")
      label.Name = "Label"
      label.Size = UDim2.new(1, 0, 1, 0)
      label.BackgroundTransparency = 1
      label.Font = v145.Font
      label.TextSize = textSize
      label.TextStrokeTransparency = 0
      label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      label.Parent = nameESP
    end

    nameESP.Enabled = not v146.HideNames

    if nameESP.Enabled then
      local label2
      label2 = nameESP:FindFirstChild("Label")

      if label2 then
        label2.Text = p109.Name

        do
        end

        do
        end

        do
        end

        label2.TextColor3 = (f37(p109)) and v146.Beast or v146.Survivor
      end
    end

    return
  end
end

local v756 = f44

local function f47(p111)
  do
  end

  local findFirstChild = playerGui:FindFirstChild(p111.Name .. "_CharmsESP")

  if findFirstChild then
    findFirstChild:Destroy()
  end

  return
end

do
  local v757 = f46
  local v758 = f45
end

local function f48(p112)
  local v759 = p112
  local v760, v761, v762, v763, v764, v765

  if p112 == localPlayer2 then
    return
  else
    local character5
    character5 = p112.Character

    if not character5 then
      return
    else
      if not v736 then
        f45(character5)
        return
      else
        local v766
        v766 = f37(p112)

        do
        end

        do
        end

        if v146.OnlyBeast and not v766 then
          f45(character5)
          return
        else
          local roleESP2
          roleESP2 = character5:FindFirstChild("RoleESP")

          if not roleESP2 then
            roleESP2 = Instance.new("Highlight")
            roleESP2.Name = "RoleESP"
            roleESP2.Adornee = character5
            roleESP2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            roleESP2.Parent = character5
          end

          do
          end

          do
          end

          roleESP2.OutlineColor = v766 and v146.OutlineBeast or v146.OutlineSurvivor
          roleESP2.OutlineTransparency = 0
          roleESP2.FillTransparency = 0.5

          do
          end

          do
          end

          roleESP2.FillColor = v766 and v146.Beast or v146.Survivor
          f46(p112, character5)
          return
        end
      end
    end
  end
end

local function f49(p113)
  local v767 = p113
  local v768, v769, v770, v771, v772

  if p113 == localPlayer2 then
    return
  else
    f47(p113)

    do
    end

    do
    end

    if not v737 or not p113.Character then
      return
    else
      local character6
      character6 = p113.Character

      local v773
      v773 = f40(character6)

      local v774
      v774 = v773

      do
      end

      do
      end

      if v773 and (character6:FindFirstChildOfClass("Humanoid")) then
        local folder
        folder = Instance.new("Folder")
        folder.Name = p113.Name .. "_CharmsESP"
        folder.Parent = playerGui

        do
        end

        do
        end

        local beast
        beast = (f37(p113)) and v146.Beast or v146.Survivor

        local v775
        v775 = beast

        for key13, value18 in pairs(character6:GetChildren()) do
          if (value18:IsA("BasePart")) then
            local boxHandleAdornment
            boxHandleAdornment = Instance.new("BoxHandleAdornment")
            boxHandleAdornment.Name = p113.Name
            boxHandleAdornment.Parent = folder
            boxHandleAdornment.Adornee = value18
            boxHandleAdornment.AlwaysOnTop = true
            boxHandleAdornment.ZIndex = 10
            boxHandleAdornment.Size = value18.Size
            boxHandleAdornment.Transparency = 0.3
            boxHandleAdornment.Color3 = beast
          end
        end
      end

      return
    end
  end
end

local function f50()
  local v776 = players2

  for index8, value19 in ipairs(players2:GetPlayers()) do
    if value19 ~= localPlayer2 then
      pcall(f48, value19)
    end
  end

  return
end

do
  local v777 = f49

  local function f51(p114)
    local v778 = p114
    local v779

    if p114 == localPlayer2 then
      return
    else

      local function f52(p115)
        local v780 = p115
        local v781, v782, v783
        task.wait(0.2)

        do
        end

        if p115 and p115.Parent then
          f48(p114)

          if v737 then
            f49(p114)
          end

          do
          end

          p115.ChildAdded:Connect(function(child)
            local v784 = child

            do
            end

            do
            end

            if child.Name == "BeastPowers" or child.Name == "Hammer" then
              task.wait(0.1)
              f48(p114)
            end

            return
          end)

          do
          end

          p115.ChildRemoved:Connect(function(child2)
            local v785 = child2

            do
            end

            do
            end

            if child2.Name == "BeastPowers" or child2.Name == "Hammer" then
              task.wait(0.1)
              f48(p114)
            end

            return
          end)
        end

        return
      end

      do
      end

      p114.CharacterAdded:Connect(f52)

      if p114.Character then
        f52(p114.Character)
      end

      return
    end
  end

  local v786 = players2

  for index9, value20 in ipairs(players2:GetPlayers()) do
    f51(value20)
  end

  do
  end

  players2.PlayerAdded:Connect(f51)

  do
  end

  runService.RenderStepped:Connect(function()
    do
    end

    local v787 = v739 or v738
    local v788, v789, v790, v791, v792, v793, v794, v795, v796, v797, v798, v799, v800

    if not v787 then
      return
    else
      local v801
      v801 = players2

      for index10, value21 in ipairs(players2:GetPlayers()) do
        if value21 == localPlayer2 then
        else
          local character7
          character7 = value21.Character

          local v802
          v802 = character7

          do
          end

          local humanoidRootPart2
          humanoidRootPart2 = character7 and character7:FindFirstChild("HumanoidRootPart")

          local humanoid2
          humanoid2 = character7
          humanoid2 = character7 and character7:FindFirstChildOfClass("Humanoid")

          local v803
          v803 = v739

          local v804
          v804 = humanoid2

          local v805
          v805 = v803

          if v803 then
            local v806
            v806 = humanoidRootPart2

            if humanoidRootPart2 then
              do
              end

              v806 = v804 and v804.Health > 0
            end

            v805 = v806
          end

          if v805 then
            local v807
            v807 = v740[value21]

            if not v807 then
              v807 = {}

              for j = 1, 12 do
                local line3
                line3 = Drawing.new("Line")
                line3.Thickness = v146.TracerThickness
                line3.Transparency = 1

                v807[j] = line3
              end

              v740[value21] = v807
            end

            local cframe
            cframe = humanoidRootPart2.CFrame

            local v808
            v808 = (Vector3.new(4, 6, 4)) / 2

            local v809
            v809 = false

            local v810
            v810 = {}

            for index11, value22 in ipairs({
              cframe * (CFrame.new(-v808.X, v808.Y, -v808.Z)),
              cframe * (CFrame.new(v808.X, v808.Y, -v808.Z)),
              cframe * (CFrame.new(v808.X, v808.Y, v808.Z)),
              cframe * (CFrame.new(-v808.X, v808.Y, v808.Z)),
              cframe * (CFrame.new(-v808.X, -v808.Y, -v808.Z)),
              cframe * (CFrame.new(v808.X, -v808.Y, -v808.Z)),
              cframe * (CFrame.new(v808.X, -v808.Y, v808.Z)),
              cframe * (CFrame.new(-v808.X, -v808.Y, v808.Z)),
            }) do
              do
              end

              local v811, v812
              v811, v812 = workspace.CurrentCamera:WorldToViewportPoint(value22.Position)

              v810[index11] = Vector2.new(v811.X, v811.Y)

              if v812 then
                v809 = true
              end
            end

            if v809 then
              do
              end

              do
              end

              local beast2
              beast2 = (f37(value21)) and v146.Beast or v146.Survivor

              for index12, value23 in ipairs({
                { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 },
                { 1, 5 }, { 2, 6 }, { 3, 7 }, { 4, 8 },
              }) do
                local v813
                v813 = v807[index12]
                v813.From = v810[value23[1]]
                v813.To = v810[value23[2]]
                v813.Color = beast2
                v813.Visible = true
              end
            else
              f43(value21)
            end
          else
            f43(value21)
          end

          local v814
          v814 = v738

          local v815
          v815 = v814

          if v814 then
            do
            end

            v815 = v804 and v804.Health > 0
          end

          if v815 then
            do
            end

            do
            end

            local v816
            v816 = v804.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6"

            local v817
            v817 = v741[value21]

            if not v817 then
              v817 = {}

              for m = 1, #v746[v816] do
                local line4
                line4 = Drawing.new("Line")
                line4.Thickness = 1.5
                line4.Transparency = 1

                v817[m] = line4
              end

              v741[value21] = v817
            end

            do
            end

            do
            end

            local beast3
            beast3 = (f37(value21)) and v146.Beast or v146.Survivor

            for index13, value24 in ipairs(v746[v816]) do
              local findFirstChild2
              findFirstChild2 = character7:FindFirstChild(value24[1])

              local findFirstChild3
              findFirstChild3 = character7:FindFirstChild(value24[2])

              local v818
              v818 = v817[index13]

              do
              end

              if findFirstChild2 and findFirstChild3 then
                do
                end

                local v819, v820
                v820, v819 = workspace.CurrentCamera:WorldToViewportPoint(findFirstChild2.Position)

                do
                end

                local v821, v822
                v822, v821 = workspace.CurrentCamera:WorldToViewportPoint(findFirstChild3.Position)

                do
                end

                if v819 or v821 then
                  v818.From = Vector2.new(v820.X, v820.Y)
                  v818.To = Vector2.new(v822.X, v822.Y)
                  v818.Color = beast3
                  v818.Visible = true
                else
                  v818.Visible = false
                end
              else
                if v818 then
                  v818.Visible = false
                end
              end
            end
          else
            f44(value21)
          end
        end
      end

      return
    end
  end)

  do
  end

  players2.PlayerRemoving:Connect(function(player4)
    local v823 = player4
    f43(player4)
    f44(player4)
    f47(player4)
    return
  end)

  local v824 = v250
  v250:CreateSection(v653, "ESP Features", "Left")
end

do
  local v825 = v250

  v250:CreateToggle(v653, "Esp Players", false, function(p116)
    v736 = p116
    f50()
    return
  end)

  local v826 = v250
  local v827, connect3

  v250:CreateToggle(v653, "Esp outline", false, function(p117)
    local v828 = p117
    local v829, v830

    if p117 then
      local v831
      v831 = players2

      for index14, value25 in ipairs(players2:GetPlayers()) do
        f39(value25)
      end

      do
      end

      connect3 = (players2.PlayerAdded:Connect(function(player5)
        f39(player5)
        return
      end))

      v827 = (task.spawn(function()
        while true do
          local v832
          v832 = p117

          local v833
          v833 = p117

          do
          end

          if p117 and task.wait(0.3) then
            for key14, value26 in pairs(v697) do
              local v834
              v834 = f38(key14.Character)

              local color4
              color4 = v834
              color4 = v834 and Color3.new(1, 0, 0)

              local v835
              v835 = color4

              do
              end

              value26.OutlineColor = color4 or Color3.new(1, 1, 1)
            end
          else
            break
          end
        end

        return
      end))
    else
      if connect3 then
        do
        end

        connect3:Disconnect()
        connect3 = nil
      end

      if v827 then
        task.cancel(v827)
      end

      for key15, value27 in pairs(v697) do
        if value27 then
          value27:Destroy()
        end
      end

      table.clear(v697)
    end

    return
  end)

  local v836 = v250

  v250:CreateToggle(v653, "Beast Highlight", false, function(p118)
    local v837 = p118
    local v838, v839, f53

    if p118 then
      function f53(p119)
        local v840 = p119
        local waitForChild2, f54

        if not p119 then
          return
        else
          local v841
          v841 = p119

          waitForChild2 = (p119:WaitForChild("Head", 5))

          if not waitForChild2 then
            return
          else
            function f54()
              if not p118 then
                return
              else
                local v842
                v842 = p119

                local beastPowers
                beastPowers = p119:FindFirstChild("BeastPowers")

                local v843
                v843 = waitForChild2

                local beastGlow
                beastGlow = waitForChild2:FindFirstChild("BeastGlow")

                if beastPowers then
                  if not beastGlow then
                    local beastGlow2
                    beastGlow2 = Instance.new("PointLight")
                    beastGlow2.Name = "BeastGlow"
                    beastGlow2.Color = v146.BeastHighlight
                    beastGlow2.Brightness = 8
                    beastGlow2.Range = 25
                    beastGlow2.Parent = waitForChild2

                    table.insert(v735, beastGlow2)
                  else
                    beastGlow.Brightness = 8
                    beastGlow.Range = 25
                  end
                else
                  if beastGlow then
                    beastGlow:Destroy()
                  end
                end

                return
              end
            end

            f54()

            local childAdded
            childAdded = p119.ChildAdded

            table.insert(v734, childAdded:Connect(function(p120)
              if p120.Name == "BeastPowers" then
                f54()
              end

              return
            end))

            local childRemoved
            childRemoved = p119.ChildRemoved

            table.insert(v734, childRemoved:Connect(function(p121)
              if p121.Name == "BeastPowers" then
                f54()
              end

              return
            end))

            return
          end
        end
      end

      local playerAdded
      playerAdded = players2.PlayerAdded

      table.insert(v734, playerAdded:Connect(function(p122)
        local v844 = p122
        local characterAdded = p122.CharacterAdded
        table.insert(v734, characterAdded:Connect(f53))

        if p122.Character then
          f53(p122.Character)
        end

        return
      end))

      local v845
      v845 = players2

      for key16, value28 in pairs(players2:GetPlayers()) do
        if value28.Character then
          f53(value28.Character)
        end

        local characterAdded2
        characterAdded2 = value28.CharacterAdded

        table.insert(v734, characterAdded2:Connect(f53))
      end
    else
      for index15, value29 in ipairs(v734) do
      end

      table.clear(v734)

      for key17, value30 in pairs(v735) do
      end

      table.clear(v735)

      local v846
      v846 = players2

      for key18, value31 in pairs(players2:GetPlayers()) do
        local character8
        character8 = value31.Character

        local head3
        head3 = character8

        if character8 then
          do
          end

          head3 = value31.Character:FindFirstChild("Head")
        end

        if head3 then
          do
          end

          local beastGlow3
          beastGlow3 = value31.Character.Head:FindFirstChild("BeastGlow")

          if beastGlow3 then
            beastGlow3:Destroy()
          end
        end
      end
    end

    return
  end)

  local function f55()
    do
    end

    for index16, value32 in ipairs(workspace:GetDescendants()) do
      if value32.Name == "CompESP" then
        value32:Destroy()
      end
    end

    return
  end

  local v847 = f55
  local v848 = v250
  local connect4

  v250:CreateToggle(v653, "Esp Computers", false, function(p123)
    local v849, v850, v851, color5, color6, color7, f56, f57

    if p123 then
      color5 = (Color3.fromRGB(0, 170, 255))
      color6 = (Color3.fromRGB(0, 255, 0))
      color7 = (Color3.fromRGB(255, 0, 0))

      function f56(p124, p125)
        local v852 = p125
        local color8 = p124.Color

        do
        end

        local v853 = color8.R > color8.G and color8.R > color8.B
        local v854, v855

        if v853 then
          p125.FillColor = color7
        else
          do
          end

          do
          end

          if color8.G > color8.B and color8.G > color8.R then
            p125.FillColor = color6
          else
            p125.FillColor = color5
          end
        end

        p125.OutlineColor = v146.OutlineComp
        return
      end

      function f57(p126)
        local v856 = p126
        local v857 = p126

        if (p126:FindFirstChild("CompESP")) then
          return
        else
          task.spawn(function()
            local v858 = p126
            local screen = p126:FindFirstChild("Screen")
            local waitForChild3 = screen
            local v859

            if not screen then
              local v860
              v860 = p126
              waitForChild3 = p126:WaitForChild("Screen", 5)
            end

            local v861 = waitForChild3
            local v862 = v861
            local basePart = v861

            if v861 then
              local v863
              v863 = v861
              basePart = v861:IsA("BasePart")
            end

            local v864, compESP

            if basePart then
              local v865
              v865 = p126

              if (p126:FindFirstChild("CompESP")) then
                return
              else
                compESP = (Instance.new("Highlight"))
                compESP.Name = "CompESP"
                compESP.Adornee = p126
                compESP.Parent = p126
                compESP.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                compESP.OutlineColor = v146.OutlineComp
                compESP.OutlineTransparency = 0
                compESP.FillTransparency = 0.5

                f56(v861, compESP)
                v864 = v861

                do
                end

                ;(v861:GetPropertyChangedSignal("Color")):Connect(function()
                  if compESP.Parent then
                    f56(v861, compESP)
                  end

                  return
                end)

                return
              end
            else
              return
            end
          end)

          return
        end
      end


      local function f58(p127)
        local v866 = p127
        local v867 = p127.Name == "ComputerTable"
        local v868 = v867
        local v869, v870

        do
        end

        if v867 and p127:IsA("Model") then
          f57(p127)
        else
          local v871
          v871 = p127.Name == "Screen"

          local parent9
          parent9 = v871

          if v871 then
            do
            end

            do
            end

            parent9 = p127.Parent and p127.Parent.Name == "ComputerTable"
          end

          if parent9 then
            f57(p127.Parent)
          end
        end

        return
      end

      do
      end

      for key19, value33 in pairs(workspace:GetDescendants()) do
        f58(value33)
      end

      do
      end

      connect4 = (workspace.DescendantAdded:Connect(f58))
    else
      if connect4 then
        do
        end

        connect4:Disconnect()
        connect4 = nil
      end

      f55()
    end

    return
  end)
end

do
  local v872 = {}
  local v873 = v250
  local connect5, v874

  v250:CreateToggle(v653, "Esp Doors", false, function(p128)
    local v875 = p128
    local v876, v877, f59, v878, color9, fillColor, f60

    if p128 then
      color9 = (Color3.fromRGB(0, 255, 0))

      local color10
      color10 = Color3.fromRGB(255, 0, 0)

      function f59(p129)
        local v879 = p129

        if not (p129:FindFirstChild("DoorESP_FTF")) then
          local doorESPFTF
          doorESPFTF = Instance.new("Highlight")
          doorESPFTF.Name = "DoorESP_FTF"
          doorESPFTF.Adornee = p129
          doorESPFTF.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          doorESPFTF.FillTransparency = 0.5
          doorESPFTF.OutlineTransparency = 0.2
          doorESPFTF.FillColor = fillColor
          doorESPFTF.OutlineColor = v146.OutlineDoor
          doorESPFTF.Parent = p129

          return doorESPFTF
        else
          return p129:FindFirstChild("DoorESP_FTF")
        end
      end

      fillColor = color10

      local v880
      v880 = f59

      function f60(p130, p131)
        local v881 = p131
        local v882 = p130
        local v883, v884, v885, v886, v887

        if (p130:IsA("BasePart")) then
          do
          end

          local door
          door = p130.Name:match("Door")

          local v888
          v888 = door

          if not door then
            local v889
            v889 = p130.Name == "Part"

            local v890
            v890 = v889

            if not v889 then
              do
              end

              do
              end

              v890 = p130.Name == "Left" or p130.Name == "Right"
            end

            v888 = v890
          end

          if v888 then
            local v891
            v891 = p130.Size.Y > 3

            local v892
            v892 = v891

            if v891 then
              do
              end

              local v893
              v893 = not (p130.Name:match("Frame"))

              local v894
              v894 = v893

              if v893 then
                do
                end

                v894 = not (p130.Name:match("Wall"))
              end

              v892 = v894
            end

            if v892 then
              if not v872[p130] then
                v872[p130] = { esp = (f59(p131)), model = p131, initialCFrame = p130.CFrame }
              end
            end
          end
        end

        return
      end


      local function f61(p132)
        local v895 = p132
        local v896 = p132
        local model = p132:IsA("Model")
        local v897 = model
        local v898, v899, v900

        if model then
          local v901
          v901 = p132.Name == "SingleDoor"

          local v902
          v902 = v901

          if not v901 then
            do
            end

            do
            end

            v902 = p132.Name == "DoubleDoor" or p132.Name == "SlidingDoor"
          end

          v897 = v902
        end

        if v897 then
          local v903
          v903 = p132

          for index17, value34 in ipairs(p132:GetDescendants()) do
            f60(value34, p132)
          end

          do
          end

          p132.DescendantAdded:Connect(function(descendant)
            f60(descendant, p132)
            return
          end)
        end

        return
      end

      local v904
      v904 = v114

      for index18, value35 in ipairs(v114:GetDescendants()) do
        f61(value35)
      end

      do
      end

      connect5 = (v114.DescendantAdded:Connect(f61))

      v874 = (task.spawn(function()
        local v905, v906, v907, v908, v909, v910, v911, v912, v913, v914

        while (task.wait(0.1)) do
          if not p128 then
            break
          else
            for key20, value36 in pairs(v872) do
              local v915
              v915 = key20

              if key20 then
                local parent10
                parent10 = key20.Parent

                local v916
                v916 = parent10

                if parent10 then
                  local model2
                  model2 = value36.model

                  local esp
                  esp = model2

                  if model2 then
                    do
                    end

                    do
                    end

                    esp = value36.model.Parent and value36.esp
                  end

                  v916 = esp
                end

                v915 = v916
              end

              if v915 then
                local cframe2
                cframe2 = key20.CFrame

                local magnitude
                magnitude = (cframe2.Position - value36.initialCFrame.Position).Magnitude

                do
                end

                local dot
                dot = cframe2.LookVector:Dot(value36.initialCFrame.LookVector)

                if key20.CanCollide == true then
                  do
                  end

                  do
                  end

                  if dot < 0.9 or magnitude > 0.5 then
                    value36.initialCFrame = cframe2
                  end
                end

                local v917
                v917 = false

                local v918
                v918 = not key20.CanCollide

                local v919
                v919 = v918

                if not v918 then
                  local v920
                  v920 = dot < 0.85

                  local v921
                  v921 = v920

                  if not v920 then
                    do
                    end

                    do
                    end

                    v921 = magnitude > 0.5 or key20.Transparency > 0.8
                  end

                  v919 = v921
                end

                if v919 then
                  v917 = true
                end

                if v917 then
                  value36.esp.FillColor = color9
                else
                  value36.esp.FillColor = fillColor
                end

                value36.esp.OutlineColor = v146.OutlineDoor
              else
                do
                end

                do
                end

                if value36.esp and not value36.model.Parent then
                  do
                  end

                  value36.esp:Destroy()
                end

                v872[key20] = nil
              end
            end
          end
        end

        return
      end))
    else
      if connect5 then
        do
        end

        connect5:Disconnect()
        connect5 = nil
      end

      if v874 then
        task.cancel(v874)
        v874 = nil
      end

      for key21, value37 in pairs(v872) do
        if value37.esp then
          do
          end

          value37.esp:Destroy()
        end
      end

      table.clear(v872)
    end

    return
  end)

  local function f62()
    do
    end

    for index19, value38 in ipairs(workspace:GetDescendants()) do
      if value38.Name == "PodESP" then
        value38:Destroy()
      end
    end

    return
  end

  local v922 = v250
  local connect6

  v250:CreateToggle(v653, "Esp Freezepods", false, function(p133)
    local v923, v924, v925

    if p133 then

      local function f63(p134)
        local v926 = p134
        local v927 = p134.Name == "FreezePod"
        local v928 = v927

        do
        end

        local podESP

        if v927 and p134:IsA("Model") then
          if (p134:FindFirstChild("PodESP")) then
            return
          else
            podESP = Instance.new("Highlight")
            podESP.Name = "PodESP"
            podESP.Adornee = p134
            podESP.Parent = p134
            podESP.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            podESP.OutlineColor = v146.OutlinePod
            podESP.OutlineTransparency = 0
            podESP.FillTransparency = 0.5
            podESP.FillColor = v146.Pod

            return
          end
        else
          return
        end
      end

      do
      end

      for key22, value39 in pairs(workspace:GetDescendants()) do
        f63(value39)
      end

      do
      end

      connect6 = (workspace.DescendantAdded:Connect(f63))
    else
      if connect6 then
        do
        end

        connect6:Disconnect()
        connect6 = nil
      end

      f62()
    end

    return
  end)

  local v929 = v250
  v250:CreateSection(v653, "Outline Customization", "Left")
  local v930 = v250

  v250:CreateColorPicker(v653, "Survivor Outline", (Color3.fromRGB(0, 0, 0)), function(outlineSurvivor)
    v146.OutlineSurvivor = outlineSurvivor
    f50()
    return
  end)
end

do
  local v931 = v250

  v250:CreateColorPicker(v653, "Beast Outline", (Color3.fromRGB(0, 0, 0)), function(outlineBeast)
    v146.OutlineBeast = outlineBeast
    f50()
    return
  end)

  local v932 = v250

  v250:CreateColorPicker(v653, "Computer Outline", (Color3.fromRGB(0, 0, 0)), function(p135)
    local v933 = p135
    local v934
    v146.OutlineComp = p135

    do
    end

    for key23, value40 in pairs(workspace:GetDescendants()) do
      local v935
      v935 = value40.Name == "CompESP"

      local v936
      v936 = v935

      do
      end

      if v935 and value40:IsA("Highlight") then
        value40.OutlineColor = p135
      end
    end

    return
  end)

  local v937 = v250

  v250:CreateColorPicker(v653, "Freezepod Outline", (Color3.fromRGB(0, 0, 0)), function(p136)
    local v938 = p136
    local v939
    v146.OutlinePod = p136

    do
    end

    for key24, value41 in pairs(workspace:GetDescendants()) do
      local v940
      v940 = value41.Name == "PodESP"

      local v941
      v941 = v940

      do
      end

      if v940 and value41:IsA("Highlight") then
        value41.OutlineColor = p136
      end
    end

    return
  end)

  local v942 = v250

  v250:CreateColorPicker(v653, "Door Outline", (Color3.fromRGB(0, 0, 0)), function(outlineDoor)
    v146.OutlineDoor = outlineDoor
    return
  end)

  local v943 = v250
  v250:CreateSection(v653, "Others ESPs", "Right")
  local v944 = v250

  v250:CreateToggle(v653, "Charms", false, function(p137)
    local v945 = p137
    v737 = p137

    if not p137 then
      local v946
      v946 = players2

      for index20, value42 in ipairs(players2:GetPlayers()) do
        f47(value42)
      end
    else
      local v947
      v947 = players2

      for index21, value43 in ipairs(players2:GetPlayers()) do
        f49(value43)
      end
    end

    return
  end)
end

do
  local v948 = v250

  v250:CreateToggle(v653, "Skeleton", false, function(p138)
    local v949 = p138
    v738 = p138

    if not p138 then
      local v950
      v950 = players2

      for index22, value44 in ipairs(players2:GetPlayers()) do
        f44(value44)
      end
    end

    return
  end)

  local v951 = v250

  v250:CreateToggle(v653, "Box 3D", false, function(p139)
    local v952 = p139
    v739 = p139

    if not p139 then
      local v953
      v953 = players2

      for index23, value45 in ipairs(players2:GetPlayers()) do
        f43(value45)
      end
    end

    return
  end)

  local v954 = v250

  v250:CreateToggle(v653, "Esp Tracer Line", false, function(p140)
    f42(p140)
    return
  end)

  local v955 = v250

  v250:CreateDropdown(v653, "Tracer Origin", { "Inferior", "Topo", "Torso" }, "Torso", function(p141)
    v703 = p141
    return
  end)

  local v956 = v250

  v250:CreateSlider(v653, "Tracer Thickness", 1, 5, 1, function(tracerThickness)
    v146.TracerThickness = tracerThickness
    return
  end)

  local v957 = v250
  v250:CreateSection(v653, "Color Customization", "Right")
end

do
  local v958 = v250

  v250:CreateColorPicker(v653, "Beast highlight Color", (Color3.fromRGB(0, 255, 255)), function(p142)
    local v959 = p142
    local v960, v961
    v146.BeastHighlight = p142
    local v962 = players2

    for key25, value46 in pairs(players2:GetPlayers()) do
      local character9
      character9 = value46.Character

      local head4
      head4 = character9

      if character9 then
        do
        end

        head4 = value46.Character:FindFirstChild("Head")
      end

      if head4 then
        do
        end

        local beastGlow4
        beastGlow4 = value46.Character.Head:FindFirstChild("BeastGlow")

        if beastGlow4 then
          beastGlow4.Color = p142
        end
      end
    end

    return
  end)

  local v963 = v250

  v250:CreateColorPicker(v653, "Survivor Fill Color", (Color3.fromRGB(0, 255, 0)), function(survivor)
    v146.Survivor = survivor
    f50()
    return
  end)

  local v964 = v250

  v250:CreateColorPicker(v653, "Beast Fill Color", (Color3.fromRGB(255, 0, 0)), function(beast4)
    v146.Beast = beast4
    f50()
    return
  end)

  local v965 = v250

  v250:CreateColorPicker(v653, "Freezepod Fill Color", (Color3.fromRGB(0, 255, 255)), function(p143)
    local v966 = p143
    local v967
    v146.Pod = p143

    do
    end

    for key26, value47 in pairs(workspace:GetDescendants()) do
      local v968
      v968 = value47.Name == "PodESP"

      local v969
      v969 = v968

      do
      end

      if v968 and value47:IsA("Highlight") then
        value47.FillColor = p143
      end
    end

    return
  end)

  local v970 = v250
  v250:CreateSection(v692, "Menu Configuration")

  menuConfigCard = Instance.new("Frame")
  menuConfigCard.Name = "MenuConfigCard"
end

do
  menuConfigCard.Size = UDim2.new(1, -2, 0, 0)
  menuConfigCard.Position = UDim2.new(0, 1, 0, 0)
  menuConfigCard.AutomaticSize = Enum.AutomaticSize.Y
  menuConfigCard.BackgroundColor3 = Color3.new(0, 0, 0)
  menuConfigCard.BackgroundTransparency = 0.45
  menuConfigCard.Parent = v692

  ;(Instance.new("UICorner", menuConfigCard)).CornerRadius = UDim.new(0, 6)

  local instance23 = Instance.new("UIStroke", menuConfigCard)
  instance23.Color = Color3.fromRGB(40, 40, 40)
  instance23.Thickness = 1

  local instance24 = Instance.new("UIListLayout", menuConfigCard)
  instance24.SortOrder = Enum.SortOrder.LayoutOrder
  instance24.Padding = UDim.new(0, 5)
end

do
  local instance25 = Instance.new("UIPadding", menuConfigCard)
  instance25.PaddingTop = UDim.new(0, 8)
  instance25.PaddingBottom = UDim.new(0, 8)
  instance25.PaddingLeft = UDim.new(0, 8)
  instance25.PaddingRight = UDim.new(0, 8)

  local frame40 = Instance.new("Frame")
  frame40.Size = UDim2.new(1, 0, 0, 40)
  frame40.BackgroundTransparency = 1
  frame40.BorderSizePixel = 0
  frame40.Parent = menuConfigCard

  local textLabel23 = Instance.new("TextLabel")
  textLabel23.Text = "Menu Keybind:"
  textLabel23.Font = v145.Font
  textLabel23.TextSize = 12
  textLabel23.TextColor3 = v145.Text
  textLabel23.Size = UDim2.new(0, 100, 1, 0)
  textLabel23.Position = UDim2.new(0, 10, 0, 0)
  textLabel23.BackgroundTransparency = 1
  textLabel23.TextXAlignment = Enum.TextXAlignment.Left
  textLabel23.Parent = frame40

  local textButton19 = (Instance.new("TextButton"))
  textButton19.Parent = frame40
  textButton19.Text = k.Name
  textButton19.Size = UDim2.new(0, 60, 0, 22)
  textButton19.Position = UDim2.new(1, -70, 0.5, -11)
  textButton19.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton19.BackgroundTransparency = 0.45
  textButton19.TextColor3 = v145.Accent

  ;(Instance.new("UICorner", textButton19)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", textButton19)).Color = Color3.fromRGB(40, 40, 40)

  do
  end

  textButton19.MouseButton1Click:Connect(function()
    local v971
    textButton19.Text = "..."

    do
    end

    local connect7

    connect7 = (userInputService2.InputBegan:Connect(function(input14)
      local v972 = input14
      local v973

      if input14.UserInputType == Enum.UserInputType.Keyboard then
        k = input14.KeyCode
        v115.ToggleKey = k.Name
        textButton19.Text = k.Name

        if connect7 then
          do
          end

          connect7:Disconnect()
        end
      end

      return
    end))

    return
  end)
end

do
  v252[v692] = menuConfigCard
  v257[v692] = true
  local v974 = v250

  v250:CreateDropdown(v692, "UI Font", {
    "Gotham", "GothamBold", "GothamBlack", "Arial", "SourceSans", "Roboto", "Ubuntu",
  }, "GothamBold", function(p144)
    f10(p144)
    return
  end)

  local v975 = {}

  for n = 1, 20 do
    table.insert(v975, "Style " .. n)
  end

  local v976 = {
    ["Style 1"] = "105845499282486",
    ["Style 2"] = "114069451307148",
    ["Style 3"] = "108123278079389",
    ["Style 4"] = "90248504018396",
    ["Style 5"] = "114882550697198",
    ["Style 6"] = "118901066962859",
    ["Style 7"] = "120737804163326",
    ["Style 8"] = "135816072013623",
    ["Style 9"] = "101888826843453",
    ["Style 10"] = "115811448103037",
    ["Style 11"] = "76056831313603",
    ["Style 12"] = "130105578161516",
    ["Style 13"] = "122718631186610",
    ["Style 14"] = "96100996991088",
    ["Style 15"] = "101623042672375",
    ["Style 16"] = "79344922826816",
    ["Style 17"] = "95846716377862",
    ["Style 18"] = "122999488593861",
    ["Style 19"] = "78655516870667",
    ["Style 20"] = "77247981769460",
  }

  for key27, value48 in pairs(v976) do
  end

  local v977 = v250

  v250:CreateDropdown(v692, "UI Background", v975, "Style 16", function(p145)
    local v978 = v976[p145]

    do
    end

    if v978 and v978 ~= "" then
      animeBackground.Image = "rbxassetid://" .. v978
      f3(v978)
    end

    return
  end)

  local v979 = v250

  v250:CreateInput(v692, "Custom Background ID", "", function(p146)
    local v980 = p146
    local v981 = p146 and p146 ~= ""

    if v981 then
      local v982
      v982 = string.match(p146, "%d+")

      if v982 then
        animeBackground.Image = "rbxassetid://" .. v982
        f3(v982)
      else
        animeBackground.Image = p146
      end
    end

    return
  end)
end

do
  v252[v692] = nil
  v257[v692] = nil
  local v983 = v250
  v250:CreateSection(v692, "External Scripts")
  local v984 = v250

  v250:CreateButton(v692, "Infinite Yield", function()
    do
    end

    ;(loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")))()
    return
  end)

  local v985 = v250

  v250:CreateButton(v692, "YouTube Music", function()
    do
    end

    ;(loadstring(game:HttpGet(
      "https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/YoutubeMusicPlayer.lua",
      true
    )))()

    return
  end)

  local v986 = v250
  v250:CreateSection(v692, "Configuration Management")

  local textLabel24 = Instance.new("TextLabel")
  textLabel24.Text = "Config Name:"
  textLabel24.Font = Enum.Font.GothamBold
  textLabel24.TextSize = 12
  textLabel24.TextColor3 = v145.Text
  textLabel24.Size = UDim2.new(1, -10, 0, 20)
  textLabel24.BackgroundTransparency = 1
  textLabel24.TextXAlignment = Enum.TextXAlignment.Left
  textLabel24.Parent = v692
end

do
  local frame41 = Instance.new("Frame")
  frame41.Size = UDim2.new(1, -2, 0, 30)
  frame41.Position = UDim2.new(0, 1, 0, 0)
  frame41.BackgroundColor3 = Color3.new(0, 0, 0)
  frame41.BackgroundTransparency = 0.45
  frame41.BorderSizePixel = 0
  frame41.Parent = v692

  ;(Instance.new("UICorner", frame41)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", frame41)).Color = Color3.fromRGB(40, 40, 40)

  textBox4 = (Instance.new("TextBox"))
  textBox4.Size = UDim2.new(1, -20, 1, 0)
  textBox4.Position = UDim2.new(0, 10, 0, 0)
  textBox4.BackgroundTransparency = 1
  textBox4.Text = v168
  textBox4.PlaceholderText = "Type config name..."
  textBox4.TextColor3 = v145.Text
  textBox4.Font = Enum.Font.Gotham
  textBox4.TextSize = 12
  textBox4.TextXAlignment = Enum.TextXAlignment.Left
  textBox4.ClearTextOnFocus = false
  textBox4.Parent = frame41
end

frame42 = Instance.new("Frame")
frame42.Size = UDim2.new(1, 0, 0, 60)
frame42.BackgroundTransparency = 1
frame42.Parent = v692

textButton20 = Instance.new("TextButton")
textButton20.Size = UDim2.new(0.32, 0, 0, 30)
textButton20.Position = UDim2.new(0, 0, 0, 0)
textButton20.BackgroundColor3 = Color3.new(0, 0, 0)
textButton20.BackgroundTransparency = 0.45
textButton20.Text = "Save Config"
textButton20.Font = Enum.Font.GothamBold
textButton20.TextSize = 11
textButton20.TextColor3 = v145.Text
textButton20.Parent = frame42

;(Instance.new("UICorner", textButton20)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", textButton20)).Color = Color3.fromRGB(40, 40, 40)

textButton21 = Instance.new("TextButton")
textButton21.Size = UDim2.new(0.32, 0, 0, 30)
textButton21.Position = UDim2.new(0.34, 0, 0, 0)
textButton21.BackgroundColor3 = Color3.new(0, 0, 0)
textButton21.BackgroundTransparency = 0.45
textButton21.Text = "Load Config"
textButton21.Font = Enum.Font.GothamBold
textButton21.TextSize = 11
textButton21.TextColor3 = v145.Text
textButton21.Parent = frame42

;(Instance.new("UICorner", textButton21)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", textButton21)).Color = Color3.fromRGB(40, 40, 40)

textButton22 = Instance.new("TextButton")
textButton22.Size = UDim2.new(0.32, 0, 0, 30)
textButton22.Position = UDim2.new(0.68, 0, 0, 0)
textButton22.BackgroundColor3 = Color3.new(0, 0, 0)
textButton22.BackgroundTransparency = 0.45
textButton22.Text = "Set as Default"
textButton22.Font = Enum.Font.GothamBold
textButton22.TextSize = 11
textButton22.TextColor3 = v145.Text
textButton22.Parent = frame42

;(Instance.new("UICorner", textButton22)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", textButton22)).Color = Color3.fromRGB(40, 40, 40)

textButton23 = Instance.new("TextButton")
textButton23.Size = UDim2.new(0.48, 0, 0, 25)
textButton23.Position = UDim2.new(0, 0, 0, 35)
textButton23.BackgroundColor3 = Color3.new(0, 0, 0)
textButton23.BackgroundTransparency = 0.45
textButton23.Text = "Reset to Default"
textButton23.Font = Enum.Font.GothamBold
textButton23.TextSize = 11
textButton23.TextColor3 = Color3.fromRGB(255, 255, 255)
textButton23.Parent = frame42

;(Instance.new("UICorner", textButton23)).CornerRadius = UDim.new(0, 4)
;(Instance.new("UIStroke", textButton23)).Color = Color3.fromRGB(40, 40, 40)

textButton24 = Instance.new("TextButton")
textButton24.Size = UDim2.new(0.48, 0, 0, 25)
textButton24.Position = UDim2.new(0.52, 0, 0, 35)
textButton24.BackgroundColor3 = Color3.new(0, 0, 0)
textButton24.BackgroundTransparency = 0.45
textButton24.Text = "Delet Config"
textButton24.Font = Enum.Font.GothamBold
textButton24.TextSize = 11

do
  textButton24.TextColor3 = Color3.fromRGB(255, 255, 255)
  textButton24.Parent = frame42

  ;(Instance.new("UICorner", textButton24)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", textButton24)).Color = Color3.fromRGB(40, 40, 40)

  local textLabel25 = Instance.new("TextLabel")
  textLabel25.Text = "Available Configs:"
  textLabel25.Font = Enum.Font.GothamBold
  textLabel25.TextSize = 12
  textLabel25.TextColor3 = v145.Text
  textLabel25.Size = UDim2.new(1, -10, 0, 30)
  textLabel25.BackgroundTransparency = 1
  textLabel25.TextXAlignment = Enum.TextXAlignment.Left
  textLabel25.Parent = v692
end

do
  local scrollingFrame7 = (Instance.new("ScrollingFrame"))
  scrollingFrame7.Size = UDim2.new(1, -2, 0, 100)
  scrollingFrame7.Position = UDim2.new(0, 1, 0, 0)
  scrollingFrame7.BackgroundColor3 = Color3.new(0, 0, 0)
  scrollingFrame7.BackgroundTransparency = 0.45
  scrollingFrame7.BorderSizePixel = 0
  scrollingFrame7.ScrollBarThickness = 2
  scrollingFrame7.ScrollBarImageColor3 = v145.Accent
  scrollingFrame7.Parent = v692

  ;(Instance.new("UICorner", scrollingFrame7)).CornerRadius = UDim.new(0, 4)
  ;(Instance.new("UIStroke", scrollingFrame7)).Color = Color3.fromRGB(40, 40, 40)

  local uiListLayout9 = Instance.new("UIListLayout")
  uiListLayout9.Padding = UDim.new(0, 5)
  uiListLayout9.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout9.Parent = scrollingFrame7

  local uiPadding5 = Instance.new("UIPadding")
  uiPadding5.PaddingTop = UDim.new(0, 5)
  uiPadding5.PaddingLeft = UDim.new(0, 10)
  uiPadding5.PaddingBottom = UDim.new(0, 5)
  uiPadding5.Parent = scrollingFrame7

  local function f64()
    local v987 = scrollingFrame7

    for index24, value49 in ipairs(scrollingFrame7:GetChildren()) do
      if (value49:IsA("TextButton")) then
        value49:Destroy()
      end
    end

    local v988 = (f9())

    pcall(function()
      do
      end

      local nexVoidConfigs = listfiles and isfolder("NexVoidConfigs")
      local v989, v990, v991

      if nexVoidConfigs then
        for index25, value50 in ipairs((listfiles("NexVoidConfigs"))) do
          if (value50:match("%.json$")) then
            local json = (value50:match("([^/\\]+)%.json$"))

            if json then
              local textButton25 = (Instance.new("TextButton"))
              textButton25.Size = UDim2.new(1, -10, 0, 20)
              textButton25.BackgroundTransparency = 1
              textButton25.Font = Enum.Font.GothamBold
              textButton25.TextSize = 12
              textButton25.TextColor3 = Color3.fromRGB(200, 200, 200)
              textButton25.TextXAlignment = Enum.TextXAlignment.Left

              if json == v988 then
                textButton25.Text = json .. " (default config)"
              else
                textButton25.Text = json
              end

              textButton25.Parent = scrollingFrame7

              do
              end

              textButton25.MouseButton1Click:Connect(function()
                textBox4.Text = json
                return
              end)

              do
              end

              textButton25.MouseEnter:Connect(function()
                textButton25.TextColor3 = Color3.fromRGB(255, 255, 255)
                return
              end)

              do
              end

              textButton25.MouseLeave:Connect(function()
                textButton25.TextColor3 = Color3.fromRGB(200, 200, 200)
                return
              end)
            end
          end
        end
      end

      return
    end)

    local count = 0
    local v992 = scrollingFrame7

    for index26, value51 in ipairs(scrollingFrame7:GetChildren()) do
      if (value51:IsA("TextButton")) then
        count = count + 1
      end
    end

    scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, count * 25)
    return
  end

  f64()

  do
  end

  textButton20.MouseButton1Click:Connect(function()
    local text3 = textBox4.Text

    if text3 == "" then
      text3 = "config_1"
    end

    local v993 = "NexVoidConfigs" .. "/" .. text3 .. ".json"
    local v994 = false

    pcall(function()
      do
      end

      do
      end

      if isfile and isfile(v993) then
        v994 = true
      end

      return
    end)

    if v994 then
      f4("A configuration with this name already exists!", 4)
      return
    else
      f11(text3)
      f64()
      f4("Config '" .. text3 .. "' Saved!", 3)

      if _G.NexVoidLog then
        task.spawn(function()
          _G.NexVoidLog("Button", "Saved Config: " .. text3)
          return
        end)
      end

      return
    end
  end)

  do
  end

  textButton21.MouseButton1Click:Connect(function()
    local text4 = textBox4.Text

    if text4 == "" then
      text4 = "config_1"
    end

    f18(text4)
    f64()
    f4("Config '" .. text4 .. "' Loaded!", 3)

    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Button", "Loaded Config: " .. text4)
        return
      end)
    end

    return
  end)

  do
  end

  textButton22.MouseButton1Click:Connect(function()
    local text5 = textBox4.Text

    if text5 == "" then
      text5 = "config_1"
    end

    f12(text5)
    f64()
    f4("Default config set to '" .. text5 .. "'", 3)
    return
  end)

  do
  end

  textButton24.MouseButton1Click:Connect(function()
    f64()
    return
  end)

  do
  end

  textButton23.MouseButton1Click:Connect(function()
    f13()
    f64()
    textBox4.Text = "config_1"

    for key28, value52 in pairs(v250.Registry) do
    end

    f4("Configs Reset! Please re-execute script for clean state.", 4)

    if _G.NexVoidLog then
      task.spawn(function()
        _G.NexVoidLog("Button", "Reset All Configs")
        return
      end)
    end

    return
  end)
end

do
  local function f65(p147, p148)
    local v995 = p147
    local v996 = p148

    local frame43 = Instance.new("Frame")
    frame43.Size = UDim2.new(1, -15, 0, 40 + #p148 * 25)
    frame43.BackgroundColor3 = Color3.new(0, 0, 0)
    frame43.BackgroundTransparency = 0.45
    frame43.BorderSizePixel = 0

    ;(Instance.new("UICorner", frame43)).CornerRadius = UDim.new(0, 6)

    local instance26 = Instance.new("UIStroke", frame43)
    instance26.Color = Color3.fromRGB(40, 40, 40)
    instance26.Thickness = 1

    local instance27 = Instance.new("TextLabel", frame43)
    instance27.Size = UDim2.new(1, -30, 0, 30)
    instance27.Position = UDim2.new(0, 20, 0, 0)
    instance27.BackgroundTransparency = 1
    instance27.Text = p147
    instance27.Font = Enum.Font.GothamBlack
    instance27.TextSize = 12
    instance27.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance27.TextXAlignment = Enum.TextXAlignment.Left

    local instance28 = Instance.new("Frame", frame43)
    instance28.Size = UDim2.new(0, 3, 0, 14)
    instance28.Position = UDim2.new(0, 10, 0, 8)
    instance28.BackgroundColor3 = v145.Accent
    instance28.BorderSizePixel = 0

    ;(Instance.new("UICorner", instance28)).CornerRadius = UDim.new(1, 0)

    local instance29 = Instance.new("Frame", frame43)
    instance29.Size = UDim2.new(1, -20, 0, 1)
    instance29.Position = UDim2.new(0, 10, 0, 30)
    instance29.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    instance29.BorderSizePixel = 0

    local v997 = {}

    for index27, value53 in ipairs(p148) do
      local textLabel26
      textLabel26 = Instance.new("TextLabel")
      textLabel26.Size = UDim2.new(1, -20, 0, 20)
      textLabel26.Position = UDim2.new(0, 15, 0, 35 + (index27 - 1) * 25)
      textLabel26.BackgroundTransparency = 1
      textLabel26.RichText = true
      textLabel26.Text = value53.Default
      textLabel26.Font = Enum.Font.Gotham
      textLabel26.TextSize = 12
      textLabel26.TextColor3 = v145.Text
      textLabel26.TextXAlignment = Enum.TextXAlignment.Left
      textLabel26.Parent = frame43

      if value53.Id then
        v997[value53.Id] = textLabel26
      end
    end

    return frame43, v997
  end

  local v998 = {
    f65("CREDITS", {
      {
        Default = "<b>NexVoid Creator Discord:</b> <font color='rgb(150,150,150)'> @davidnaoxita.</font>",
      },
      {
        Default = "<b>NexVoid Testers:</b> <font color='rgb(150,150,150)'>kayquenaoxita, Valtzinx e V1kxz</font>",
      },
      {
        Default = "<b>NexVoid Contributor:</b> <font color='rgb(150,150,150)'>kayquenaoxita</font>",
      },
    }),
  }

  v998[1].Parent = instance7

  local v999 = { Id = "FPS", Default = "<b>FPS:</b> <font color='rgb(150,150,150)'>...</font>" }

  local v1000 = {
    Id = "Ping",
    Default = "<b>Ping:</b> <font color='rgb(150,150,150)'>... ms</font>",
  }

  do
  end

  do
  end

  do
  end

  v1001, v1002 = f65("PLAYER INFO", {
    v999, v1000,
    {
      Id = "Exec",
      Default = "<b>Executor:</b> <font color='rgb(150,150,150)'>"
        .. (identifyexecutor and identifyexecutor() or "Unknown") .. "</font>",
    },
  })

  v1001.Parent = instance7

  local v1003, v1004 = f65("SERVER INFO", {
    {
      Id = "Region",
      Default = "<b>Region:</b> <font color='rgb(150,150,150)'>Fetching...</font>",
    },
    { Id = "Players", Default = "<b>Players:</b> <font color='rgb(150,150,150)'>...</font>" },
    {
      Id = "Max",
      Default = "<b>Max Players:</b> <font color='rgb(150,150,150)'>"
        .. (tostring(players2.MaxPlayers)) .. "</font>",
    },
  })

  v1003.Parent = instance7

  local textLabel27 = Instance.new("TextLabel")
  textLabel27.Size = UDim2.new(1, -15, 0, 20)
  textLabel27.BackgroundTransparency = 1
  textLabel27.Text = "Thank you for using Nexvoid."
  textLabel27.Font = Enum.Font.Gotham
  textLabel27.TextSize = 11
  textLabel27.TextColor3 = Color3.fromRGB(150, 150, 150)
  textLabel27.TextXAlignment = Enum.TextXAlignment.Center
  textLabel27.Parent = instance7

  local textLabel28 = Instance.new("TextLabel")
  textLabel28.Size = UDim2.new(1, -15, 0, 20)
  textLabel28.BackgroundTransparency = 1
  textLabel28.Text = "NexVoid is a free script, don't pay for it."
  textLabel28.Font = Enum.Font.Gotham
  textLabel28.TextSize = 11
  textLabel28.TextColor3 = Color3.fromRGB(150, 150, 150)
  textLabel28.TextXAlignment = Enum.TextXAlignment.Center
  textLabel28.Parent = instance7

  local v1005 = 0
  local v1006 = (tick())

  task.spawn(function()
    local v1007

    local v1008, v1009 = pcall(function()
      local v1010 = httpService2

      do
      end

      return httpService2:JSONDecode(game:HttpGet("http://ip-api.com/json/"))
    end)

    local countryCode = "Unknown"
    local countryCode2 = v1008

    if v1008 then
      do
      end

      countryCode2 = v1009 and v1009.countryCode
    end

    if countryCode2 then
      countryCode = v1009.countryCode
    end

    if v1004.Region then
      v1004.Region.Text = "<b>Region:</b> <font color='rgb(150,150,150)'>" .. countryCode
        .. "</font>"
    end

    return
  end)

  do
  end

  runService.RenderStepped:Connect(function()
    v1005 = v1005 + 1
    local v1011 = tick()
    local v1012

    if v1011 - v1006 >= 1 then
      local v1013
      v1013 = v1005

      v1005 = 0
      v1006 = v1011

      if v1002.FPS then
        v1002.FPS.Text = "<b>FPS:</b> <font color='rgb(150,150,150)'>" .. (tostring(v1013))
          .. "</font>"
      end

      v1012 = 0

      pcall(function()
        do
        end

        local dataPing = (game:GetService("Stats")).Network.ServerStatsItem["Data Ping"]
        v1012 = (math.floor(dataPing:GetValue()))
        return
      end)

      if v1002.Ping then
        v1002.Ping.Text = "<b>Ping:</b> <font color='rgb(150,150,150)'>" .. (tostring(v1012))
          .. " ms</font>"
      end

      if v1004.Players then
        local v1014
        v1014 = players2

        v1004.Players.Text = "<b>Players:</b> <font color='rgb(150,150,150)'>"
          .. (tostring(#(players2:GetPlayers()))) .. "</font>"
      end
    end

    return
  end)
end

if v251[1] then
  v251[1].Page.Visible = true
  v251[1].Indicator.BackgroundTransparency = 0
  v251[1].Label.TextTransparency = 0
  v251[1].Icon.ImageTransparency = 0
end

task.spawn(function()
  task.wait(0.5)
  local v1015 = 0
  local v1016 = instance7

  for index28, value54 in ipairs(instance7:GetChildren()) do
    local frame44
    frame44 = value54:IsA("Frame")

    local v1017
    v1017 = frame44

    do
    end

    if frame44 or value54:IsA("TextLabel") then
      v1015 = v1015 + value54.AbsoluteSize.Y + 10
    end
  end

  instance7.CanvasSize = UDim2.new(0, 0, 0, v1015)
  return
end)

nexVoidHub.Enabled = true
mainFrame.Visible = true
openButton.Visible = false
return
