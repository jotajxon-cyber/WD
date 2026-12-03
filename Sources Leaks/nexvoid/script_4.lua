-- This file was generated https://discord.gg/FkvN8UrXzt

do
end

return function(p1)
  local v1 = p1
  local library = p1.Library
  local page = p1.Page
  local players = p1.Players
  local localPlayer = p1.LocalPlayer
  local workspace = p1.Workspace
  local coreGui = p1.CoreGui
  local replicatedStorage = p1.ReplicatedStorage

  do
  end

  local runService = (game:GetService("RunService"))
  local tweenService = p1.TweenService

  do
  end

  local userInputService = game:GetService("UserInputService")
  local new = Vector3.new
  local new2 = UDim2.new
  local fromRGB = Color3.fromRGB
  local floor = math.floor
  local sqrt = math.sqrt
  local clock = os.clock
  local format = string.format
  local find = string.find
  local insert = table.insert
  local clear = table.clear
  local spawn = task.spawn
  local wait = task.wait
  local v2 = pcall
  local v3 = ipairs
  local v4 = pairs
  local v5 = typeof

  do
  end

  local touchEnabled = userInputService.TouchEnabled and not userInputService.MouseEnabled
  local v6 = touchEnabled
  local v7 = players
  local getPlayers = (players:GetPlayers())
  local v8 = {}
  local v9 = {}
  local v10 = {}
  local overlapParams = (OverlapParams.new())
  local v11, v12, v13, v14
  overlapParams.FilterType = Enum.RaycastFilterType.Include

  local function f1()
    clear(v8)

    for i = 1, #getPlayers do
      local character
      character = getPlayers[i].Character

      if character then
        insert(v8, character)
      end
    end

    overlapParams.FilterDescendantsInstances = v8
    return
  end

  do
  end

  insert(v9, players.PlayerAdded:Connect(function(player)
    local v15 = player
    local v16 = players
    local v17
    getPlayers = (players:GetPlayers())
    f1()

    do
    end

    player.CharacterAdded:Connect(function()
      wait(0.1)
      f1()
      return
    end)

    return
  end))

  do
  end

  insert(v9, players.PlayerRemoving:Connect(function(player2)
    local v18 = players
    getPlayers = (players:GetPlayers())
    local v19 = player2
    f1()

    if speedCache then
      speedCache[player2] = nil
    end

    return
  end))

  for v20, v21 in v3(getPlayers) do
    do
    end

    v21.CharacterAdded:Connect(function()
      wait(0.1)
      f1()
      return
    end)
  end

  f1()
  local v22 = false
  local v23 = false
  local v24 = 0
  local v25 = false
  local v26 = {}
  local v27 = "Default"
  local v28 = {}
  local v29 = {}
  local v30 = {}
  local v31 = false
  local v32 = false
  local v33 = {}
  local v34 = {}
  local v35 = false
  local v36 = {}
  local v37 = {}
  local v38 = 0.7
  local v39 = {}
  local v40 = 0
  local color = (Color3.fromRGB(133, 88, 0))
  local color2 = (Color3.fromRGB(133, 88, 0))
  local v41 = {}
  local v42 = {}
  local v43 = {}
  local v44 = false
  local color3 = (Color3.fromRGB(255, 0, 0))
  local color4 = (Color3.fromRGB(34, 255, 0))
  local v45 = {}
  local v46 = {}
  local v47 = {}
  local v48 = "Head"

  do
  end

  local waitForChild, waitForChild2

  spawn(function()
    local v49 = replicatedStorage
    waitForChild = (replicatedStorage:WaitForChild("IsGameActive", 5))
    local v50 = replicatedStorage
    waitForChild2 = (replicatedStorage:WaitForChild("CurrentMap", 5))
    return
  end)

  local function f2(p2, p3)
    local v51 = p3
    local v52 = p2
    local v53

    if not p2 then
      return nil, new(0, 0, 0)
    else
      if p3 == "Head" then
        return (p2:FindFirstChild("Head")), new(0, 3, 0)
      else
        if p3 == "Torso" then
          local upperTorso
          upperTorso = p2:FindFirstChild("UpperTorso")

          local humanoidRootPart
          humanoidRootPart = upperTorso

          if not upperTorso then
            local torso
            torso = p2:FindFirstChild("Torso")

            local v54
            v54 = torso

            do
            end

            humanoidRootPart = torso or p2:FindFirstChild("HumanoidRootPart")
          end

          do
          end

          return humanoidRootPart, new(0, 3, 0)
        else
          return (p2:FindFirstChild("HumanoidRootPart")), new(0, -3.2, 0)
        end
      end
    end
  end

  local function f3(p4, p5)
    local v55 = p5
    local v56 = p4

    do
    end

    local screen = (p4:FindFirstChild("Screen")) or p4.PrimaryPart
    local v57 = screen

    if not screen then
      return false
    else
      local position
      position = screen.Position

      local v58
      v58 = p5 * p5

      for j = 1, #getPlayers do
        local character2
        character2 = getPlayers[j].Character

        local v59
        v59 = character2

        do
        end

        local humanoidRootPart2
        humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart2 then
          local position2
          position2 = humanoidRootPart2.Position

          local v60
          v60 = position2.X - position.X

          local v61
          v61 = position2.Y - position.Y

          local v62
          v62 = position2.Z - position.Z

          if v60 * v60 + v61 * v61 + v62 * v62 < v58 then
            return true
          else
          end
        else
        end
      end

      return false
    end
  end

  local function f4(p6)
    local v63 = p6

    if v27 == "Default" then
      local progressBar
      progressBar = Instance.new("BillboardGui")
      progressBar.Name = "ProgressBar"
      progressBar.Adornee = p6
      progressBar.Size = UDim2.new(0, 120, 0, 12)
      progressBar.StudsOffset = Vector3.new(0, 4.2, 0)
      progressBar.AlwaysOnTop = true

      local bgBar
      bgBar = Instance.new("Frame")
      bgBar.Name = "BgBar"
      bgBar.Size = UDim2.new(1, 0, 1, 0)
      bgBar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
      bgBar.BorderSizePixel = 0
      bgBar.Parent = progressBar

      local bar
      bar = Instance.new("Frame")
      bar.Name = "Bar"
      bar.Size = UDim2.new(0, 0, 1, 0)
      bar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
      bar.BorderSizePixel = 0
      bar.Parent = bgBar

      local progressText
      progressText = Instance.new("TextLabel")
      progressText.Name = "ProgressText"
      progressText.Size = UDim2.new(1, 0, 1, 0)
      progressText.BackgroundTransparency = 1
      progressText.TextColor3 = Color3.fromRGB(255, 255, 255)
      progressText.TextStrokeTransparency = 0
      progressText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      progressText.TextScaled = true
      progressText.Font = Enum.Font.SciFi
      progressText.Text = "0.0%"
      progressText.Parent = bgBar

      progressBar.Parent = p6
      return progressBar, bar, progressText
    else
      if v27 == "Style 1" then
        local progressBar2
        progressBar2 = Instance.new("BillboardGui")
        progressBar2.Name = "ProgressBar"
        progressBar2.Adornee = p6
        progressBar2.Size = UDim2.new(0, 110, 0, 30)
        progressBar2.StudsOffset = Vector3.new(0, 4.5, 0)
        progressBar2.AlwaysOnTop = true

        local progressText2
        progressText2 = Instance.new("TextLabel")
        progressText2.Name = "ProgressText"
        progressText2.Size = UDim2.new(1, 0, 0, 20)
        progressText2.BackgroundTransparency = 1
        progressText2.TextColor3 = Color3.fromRGB(255, 255, 255)
        progressText2.TextStrokeTransparency = 0
        progressText2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        progressText2.Font = Enum.Font.GothamBold
        progressText2.TextSize = 16
        progressText2.Text = "0%"
        progressText2.Parent = progressBar2

        local backgroundBar
        backgroundBar = Instance.new("Frame")
        backgroundBar.Name = "BackgroundBar"
        backgroundBar.Size = UDim2.new(1, 0, 0, 6)
        backgroundBar.Position = UDim2.new(0, 0, 1, -6)
        backgroundBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        backgroundBar.BorderSizePixel = 1
        backgroundBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
        backgroundBar.Parent = progressBar2

        local bar2
        bar2 = Instance.new("Frame")
        bar2.Name = "Bar"
        bar2.Size = UDim2.new(0, 0, 1, 0)
        bar2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        bar2.BorderSizePixel = 0
        bar2.Parent = backgroundBar

        progressBar2.Parent = p6
        return progressBar2, bar2, progressText2
      else
        local progressBar3
        progressBar3 = Instance.new("BillboardGui")
        progressBar3.Name = "ProgressBar"
        progressBar3.Adornee = p6
        progressBar3.Size = UDim2.new(0, 80, 0, 26)
        progressBar3.StudsOffset = Vector3.new(0, 2.5, 0)
        progressBar3.AlwaysOnTop = true

        local bgBar2
        bgBar2 = Instance.new("Frame")
        bgBar2.Name = "BgBar"
        bgBar2.Size = UDim2.new(1, 0, 1, 0)
        bgBar2.BackgroundTransparency = 1
        bgBar2.BorderSizePixel = 0
        bgBar2.Parent = progressBar3

        local progressText3
        progressText3 = Instance.new("TextLabel")
        progressText3.Name = "ProgressText"
        progressText3.Size = UDim2.new(1, 0, 0, 14)
        progressText3.Position = UDim2.new(0, 0, 0, 0)
        progressText3.BackgroundTransparency = 1
        progressText3.TextColor3 = Color3.fromRGB(255, 255, 255)
        progressText3.TextSize = 12
        progressText3.Font = Enum.Font.GothamBold
        progressText3.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        progressText3.TextStrokeTransparency = 0
        progressText3.Text = "0.0%"
        progressText3.Parent = bgBar2

        local track
        track = Instance.new("Frame")
        track.Name = "Track"
        track.Size = UDim2.new(0, 70, 0, 6)
        track.Position = UDim2.new(0.5, -35, 0, 16)
        track.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        track.BorderSizePixel = 0
        track.Parent = bgBar2

        local uiCorner
        uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(0, 2)
        uiCorner.Parent = track

        local uiStroke
        uiStroke = Instance.new("UIStroke")
        uiStroke.Thickness = 1
        uiStroke.Color = Color3.fromRGB(0, 0, 0)
        uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        uiStroke.Parent = track

        local bar3
        bar3 = Instance.new("Frame")
        bar3.Name = "Bar"
        bar3.Size = UDim2.new(0, 0, 1, 0)
        bar3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        bar3.BorderSizePixel = 0
        bar3.Parent = track

        local uiCorner2
        uiCorner2 = Instance.new("UICorner")
        uiCorner2.CornerRadius = UDim.new(0, 2)
        uiCorner2.Parent = bar3

        progressBar3.Parent = p6
        return progressBar3, bar3, progressText3
      end
    end
  end

  local function f5(p7)
    local v64 = p7

    do
    end

    local v65 = not p7 or not p7.Parent
    local v66, v67, v68, screen2, v69, v70, v71, v72, connect

    if v65 then
      return
    else
      local v73
      v73 = p7

      if (p7:FindFirstChild("ProgressBar")) then
        return
      else
        local v74
        v74, v68, v66 = f4(p7)

        local v75
        v75 = v66

        local v76
        v76 = p7

        screen2 = (p7:FindFirstChild("Screen"))
        v69 = v28[p7]

        if not v69 then
          v69 = {}

          local v77
          v77 = p7

          local getChildren
          getChildren = p7:GetChildren()

          for k = 1, #getChildren do
            local v78
            v78 = getChildren[k]

            local basePart
            basePart = v78:IsA("BasePart")

            local v79
            v79 = basePart

            do
            end

            if basePart and find(v78.Name, "ComputerTrigger") then
              insert(v69, v78)
            end
          end

          v28[p7] = v69
        end

        v70 = 0
        v71 = -1
        v72 = 0
        connect = nil

        do
        end

        connect = (runService.Heartbeat:Connect(function(delta)
          local v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91
          v72 = v72 + delta
          local color5, v92

          if v72 < 0.1 then
            return
          else
            v72 = 0

            local v93
            v93 = not p7

            local v94
            v94 = v93

            if not v93 then
              local v95
              v95 = not p7.Parent

              local v96
              v96 = v95

              if not v95 then
                do
                end

                do
                end

                v96 = not v68 or not v66
              end

              v94 = v96
            end

            if v94 then
              do
              end

              connect:Disconnect()
              return
            else
              local v97
              v97 = false

              local v98
              v98 = screen2

              do
              end

              if screen2 and screen2.Parent then
                do
                end

                do
                end

                if screen2.Color.G > screen2.Color.R and screen2.Color.G > screen2.Color.B then
                  v97 = true
                end
              end

              if v97 then
                v70 = 1
              else
                local v99
                v99 = 0

                if (f3(p7, 15)) then
                  if #v8 > 0 then
                    for m = 1, #v69 do
                      local v100 = v69[m]

                      local v101
                      v101 = v100

                      local parent
                      parent = v100

                      if v100 then
                        local v102
                        v102 = v100

                        do
                        end

                        do
                        end

                        parent = (v100:IsA("BasePart")) and v100.Parent
                      end

                      if parent then
                        local v103, v104

                        v103, v104 = v2(function()
                          local v105 = workspace
                          return workspace:GetPartsInPart(v100, overlapParams)
                        end)

                        do
                        end

                        if v103 and v104 then
                          for n = 1, #v104 do
                            local v106
                            v106 = players

                            local getPlayerFromCharacter
                            getPlayerFromCharacter = players:GetPlayerFromCharacter(v104[n].Parent)

                            if getPlayerFromCharacter then
                              local tempPlayerStatsModule
                              tempPlayerStatsModule = getPlayerFromCharacter:FindFirstChild("TempPlayerStatsModule")

                              if tempPlayerStatsModule then
                                local ragdoll
                                ragdoll = tempPlayerStatsModule:FindFirstChild("Ragdoll")

                                local actionProgress
                                actionProgress = tempPlayerStatsModule:FindFirstChild("ActionProgress")

                                local v107
                                v107 = ragdoll

                                if ragdoll then
                                  do
                                  end

                                  do
                                  end

                                  v107 = (v5(ragdoll.Value)) == "boolean" and not ragdoll.Value
                                end

                                if v107 then
                                  local v108
                                  v108 = actionProgress

                                  do
                                  end

                                  if actionProgress and (v5(actionProgress.Value)) == "number" then
                                    v99 = math.max(v99, actionProgress.Value)
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end

                v70 = (math.max(v70, v99))
              end

              if v70 ~= v71 then
                v71 = v70

                local v109
                v109 = tweenService

                do
                end

                ;(tweenService:Create(v68, (TweenInfo.new(
                  0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out
                )), { Size = (UDim2.new(v70, 0, 1, 0)) })):Play()
              end

              local color6
              color6 = Color3.fromRGB(255, 255, 255)

              Color3.fromRGB(255, 255, 255)

              if v27 == "Default" then
                if v70 >= 1 then
                  color5 = Color3.fromRGB(0, 255, 0)
                  v92 = "COMPLETED"
                else
                  color5 = Color3.fromRGB(255, 255, 255)
                  v92 = format("%.1f%%", (floor(v70 * 200 + 0.1)) / 2)
                end
              else
                if v27 == "Style 1" then
                  if v70 >= 0.99 then
                    color5 = Color3.fromRGB(0, 255, 100)
                    color6 = Color3.fromRGB(0, 255, 100)
                    v92 = "DONE"
                  else
                    color5 = Color3.fromRGB(255, 255, 255)
                    color6 = Color3.fromRGB(255, 255, 255)
                    v92 = format("%d%%", floor(v70 * 100))
                  end
                else
                  if v70 >= 1 then
                    color5 = Color3.fromRGB(0, 180, 255)
                    color6 = Color3.fromRGB(0, 180, 255)
                    v92 = "COMPLETED"
                  else
                    color5 = Color3.fromRGB(0, 180, 255)
                    color6 = Color3.fromRGB(255, 255, 255)
                    v92 = format("%.1f%%", (floor(v70 * 200 + 0.1)) / 2)
                  end
                end
              end

              if v66.Text ~= v92 then
                v66.Text = v92
              end

              if v66.TextColor3 ~= color6 then
                v66.TextColor3 = color6
              end

              if v68.BackgroundColor3 ~= color5 then
                v68.BackgroundColor3 = color5
              end

              return
            end
          end
        end))

        table.insert(v26, connect)
        return
      end
    end
  end

  library:CreateSection(page, "Action Timers")
  local v110

  library:CreateToggle(page, "Computer Progress", false, function(p8)
    local v111 = p8
    v22 = p8

    if p8 then
      v110 = (task.spawn(function()
        local v112

        while v22 do
          local v113
          v113 = replicatedStorage

          local currentMap
          currentMap = replicatedStorage:FindFirstChild("CurrentMap")

          do
          end

          if currentMap and currentMap.Value ~= "" then
            local v114
            v114 = workspace

            local findFirstChild
            findFirstChild = workspace:FindFirstChild(tostring(currentMap.Value))

            if findFirstChild then
              for v115, v116 in v3(findFirstChild:GetChildren()) do
                if v116.Name == "ComputerTable" then
                  f5(v116)
                end
              end
            end
          end

          task.wait(1.5)
        end

        return
      end))
    else
      if v110 then
        task.cancel(v110)
        v110 = nil
      end

      for v117, v118 in v3(v26) do
      end

      table.clear(v26)

      local v119
      v119 = workspace

      for v120, v121 in v3(workspace:GetDescendants()) do
        local v122
        v122 = v121.Name == "ProgressBar"

        local v123
        v123 = v122

        do
        end

        if v122 and v121:IsA("BillboardGui") then
          v121:Destroy()
        end
      end
    end

    return
  end)

  local connect2, connect3

  library:CreateToggle(page, "Door Progress", false, function(p9)
    local v124 = p9
    local v125, v126, v127, v128
    doorProgressActive = p9
    local f6, f7, f8, f9, f10, f11, f12, f13, f14

    if p9 then
      function f6()
        do
        end

        do
        end

        return waitForChild2 and waitForChild2.Value
      end

      function f7(p10)
        local v129 = p10

        if (p10:IsA("Model")) then
          local primaryPart
          primaryPart = p10.PrimaryPart

          if primaryPart then
            return primaryPart.Position
          else
            local getPivot
            getPivot = p10:GetPivot()

            if getPivot then
              return getPivot.Position
            else
              ::L13140590::
              return Vector3.new(0, 0, 0)
            end
          end
        else
          if (p10:IsA("BasePart")) then
            return p10.Position
          else
            goto L13140590
          end
        end
      end

      function f8(p11)
        local v130 = p11
        local v131 = 64
        local v132

        for v133, v134 in v4(v37) do
          local position3
          position3 = v134.Position

          if position3 then
            local v135
            v135 = p11.X - position3.X

            local v136
            v136 = p11.Y - position3.Y

            local v137
            v137 = p11.Z - position3.Z

            local v138
            v138 = v135 * v135 + v136 * v136 + v137 * v137

            if v138 < v131 then
              v132 = v133
              v131 = v138
            end
          end
        end

        if v132 then
          return v132, sqrt(v131)
        else
          return nil, nil
        end
      end

      function f9(p12)
        local v139 = p12
        local doorTrigger = p12:FindFirstChild("DoorTrigger")

        if doorTrigger then
          local actionSign
          actionSign = doorTrigger:FindFirstChild("ActionSign")

          if actionSign then
            return actionSign.Value ~= 11
          else
            ::L277627::
            return true
          end
        else
          goto L277627
        end
      end

      function f10(p13)
        local v140 = p13
        local script = p13:IsA("Script")
        local moduleScript = script

        if not script then
          local localScript
          localScript = p13:IsA("LocalScript")

          local v141
          v141 = localScript

          do
          end

          moduleScript = localScript or p13:IsA("ModuleScript")
        end

        if moduleScript then
          return false
        else
          local model
          model = p13:IsA("Model")

          local v142
          v142 = model

          do
          end

          if not (model or p13:IsA("BasePart")) then
            return false
          else
            return true
          end
        end
      end

      function f11(p14)
        local v143 = p14
        local billboardGui = p14:FindFirstChild("BillboardGui")

        if billboardGui then
          billboardGui:Destroy()
        end

        local billboardGui2 = Instance.new("BillboardGui")
        billboardGui2.Name = "BillboardGui"
        billboardGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        billboardGui2.Active = true
        billboardGui2.AlwaysOnTop = true
        billboardGui2.LightInfluence = 1
        billboardGui2.Size = UDim2.new(10, 0, 10, 0)
        billboardGui2.StudsOffset = Vector3.new(0, 0, 0)
        billboardGui2.Enabled = true
        billboardGui2.MaxDistance = 150
        billboardGui2.Parent = p14

        local progressBox = Instance.new("TextLabel")
        progressBox.Name = "ProgressBox"
        progressBox.AnchorPoint = Vector2.new(0.5, 0)
        progressBox.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
        progressBox.BackgroundTransparency = 0.4
        progressBox.BorderSizePixel = 0
        progressBox.Position = UDim2.new(0.5, 0, 0.6, 0)
        progressBox.Size = UDim2.new(v38, 0, v38 * 0.114, 0)
        progressBox.SizeConstraint = Enum.SizeConstraint.RelativeYY
        progressBox.Text = ""
        progressBox.Parent = billboardGui2

        local progressFill = Instance.new("TextLabel")
        progressFill.Name = "ProgressFill"
        progressFill.BackgroundColor3 = color2
        progressFill.BackgroundTransparency = 0.1
        progressFill.BorderSizePixel = 0
        progressFill.Size = UDim2.new(0, 0, 1, 0)
        progressFill.ZIndex = 2
        progressFill.Text = ""
        progressFill.Parent = progressBox

        local percentageBox = Instance.new("TextLabel")
        percentageBox.Name = "PercentageBox"
        percentageBox.AnchorPoint = Vector2.new(0.5, 0)
        percentageBox.BackgroundTransparency = 1
        percentageBox.Position = UDim2.new(0.5, 0, 0.45, 0)
        percentageBox.Size = UDim2.new(0.7, 0, 0.1, 0)
        percentageBox.SizeConstraint = Enum.SizeConstraint.RelativeYY
        percentageBox.Text = "0.0%"
        percentageBox.TextColor3 = color
        percentageBox.TextScaled = true
        percentageBox.Parent = billboardGui2

        local playerNameLabel = Instance.new("TextLabel")
        playerNameLabel.Name = "PlayerNameLabel"
        playerNameLabel.AnchorPoint = Vector2.new(0.5, 0)
        playerNameLabel.BackgroundTransparency = 1
        playerNameLabel.Position = UDim2.new(0.5, 0, 0.3, 0)
        playerNameLabel.Size = UDim2.new(0.7, 0, 0.12, 0)
        playerNameLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
        playerNameLabel.Text = ""
        playerNameLabel.TextColor3 = color
        playerNameLabel.TextScaled = true
        playerNameLabel.TextStrokeTransparency = 0.5
        playerNameLabel.Parent = billboardGui2

        return
      end

      function f12(p15, p16, p17)
        local v144 = p15
        local v145 = p16
        local billboardGui3 = p15:FindFirstChild("BillboardGui")
        local v146, v147, v148, v149, v150

        if not billboardGui3 then
          return
        else
          local progressBox2
          progressBox2 = billboardGui3:FindFirstChild("ProgressBox")

          local v151
          v151 = progressBox2

          do
          end

          local progressFill2
          progressFill2 = progressBox2 and progressBox2:FindFirstChild("ProgressFill")

          local percentageBox2
          percentageBox2 = billboardGui3:FindFirstChild("PercentageBox")

          local v152
          v152 = not progressBox2

          local v153
          v153 = v152

          local playerNameLabel2
          playerNameLabel2 = billboardGui3:FindFirstChild("PlayerNameLabel")

          if not v152 then
            do
            end

            do
            end

            v153 = not progressFill2 or not percentageBox2
          end

          if v153 then
            return
          else
            local v154
            v154 = math.clamp(p16 or 0, 0, 1)

            local v155
            v155 = format("%.1f%%", v154 * 100)

            if percentageBox2.Text ~= v155 then
              percentageBox2.Text = v155
            end

            do
            end

            do
            end

            if playerNameLabel2 and v37[p15] then
              if playerNameLabel2.Text ~= "" then
                playerNameLabel2.Text = ""
              end
            end

            if percentageBox2.TextColor3 ~= color then
              percentageBox2.TextColor3 = color
            end

            do
            end

            if playerNameLabel2 and playerNameLabel2.TextColor3 ~= color then
              playerNameLabel2.TextColor3 = color
            end

            if progressFill2.BackgroundColor3 ~= color2 then
              progressFill2.BackgroundColor3 = color2
            end

            local v156
            v156 = new2(v154, 0, 1, 0)

            if progressFill2.Size ~= v156 then
              progressFill2.Size = v156
            end

            return
          end
        end
      end

      function f13()
        local v157

        for v158, v159 in v4(v37) do
          do
          end

          if v158 and v158.Parent then
            local v160
            v160 = f9(v158)

            if v159.playerName == "" then
              local v161
              v161 = v160 and 0 or 1

              if v159.progress ~= v161 then
                v159.progress = v161
                v159.timeRemaining = nil
                f12(v158, v161, nil)
              end
            end
          end
        end

        return
      end

      function f14()
        local v162, v163, v164, v165

        table.clear(v36)
        table.clear(v37)

        local v166 = f6()
        local findFirstChild2 = v166

        if v166 then
          local v167
          v167 = workspace
          findFirstChild2 = workspace:FindFirstChild(tostring(v166))
        end

        local v168 = findFirstChild2

        if v168 then
          for v169, v170 in v4(v168:GetDescendants()) do
            do
            end

            local lower
            lower = v170.Name:lower()

            do
            end

            do
            end

            do
            end

            if (lower == "singledoor" or lower == "doubledoor") and f10(v170) then
              table.insert(v36, v170)

              v37[v170] = {
                progress = 0,
                playerName = "",
                lastProgress = 0,
                lastUpdateTime = (os.clock()),
                timeRemaining = nil,
                Position = (f7(v170)),
              }

              f11(v170)
              f12(v170, 0, nil)
            end
          end
        end

        return
      end

      f14()

      do
      end

      connect2 = (runService.Heartbeat:Connect(function(delta2)
        local v171, v172, v173, v174, v175, v176, v177, v178, v179, v180
        v40 = v40 + delta2
        local v181

        if v40 < 0.05 then
          return
        else
          local v182
          v182 = {}

          v40 = 0

          local v183
          v183 = players

          local getPlayers2
          getPlayers2 = players:GetPlayers()

          for i6 = 1, #getPlayers2 do
            local v184
            v184 = getPlayers2[i6]

            local character3
            character3 = v184.Character

            if character3 then
              local v185
              v185 = v39[v184]

              do
              end

              do
              end

              if not v185 or v185.Stats.Parent ~= v184 then
                local tempPlayerStatsModule2
                tempPlayerStatsModule2 = v184:FindFirstChild("TempPlayerStatsModule")

                local actionProgress2
                actionProgress2 = tempPlayerStatsModule2

                actionProgress2 = tempPlayerStatsModule2
                  and tempPlayerStatsModule2:FindFirstChild("ActionProgress")

                local v186
                v186 = tempPlayerStatsModule2

                do
                end

                v185 = {
                  Stats = tempPlayerStatsModule2,
                  ProgressVal = actionProgress2,
                  RagdollVal = tempPlayerStatsModule2
                    and tempPlayerStatsModule2:FindFirstChild("Ragdoll"),
                }

                v39[v184] = v185
              end

              local progressVal
              progressVal = v185.ProgressVal

              local ragdollVal
              ragdollVal = v185.RagdollVal

              do
              end

              local value
              value = progressVal and progressVal.Value or 0

              local v187
              v187 = value > 0

              local v188
              v188 = v187

              if v187 then
                do
                end

                v188 = not (ragdollVal and ragdollVal.Value)
              end

              if v188 then
                local humanoidRootPart3
                humanoidRootPart3 = character3:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart3 then
                  local v189, v190
                  v189, v190 = f8(humanoidRootPart3.Position)

                  if v189 then
                    local v191
                    v191 = v37[v189]

                    if v191 then
                      local v192
                      v192 = value > 0

                      local v193
                      v193 = v192

                      if v192 then
                        do
                        end

                        do
                        end

                        v193 = v191.progress < 1 or v191.progress > 0
                      end

                      if v193 then
                        local v194
                        v194 = os.clock()

                        local v195
                        v195 = value - v191.lastProgress

                        local v196
                        v196 = v194 - v191.lastUpdateTime

                        do
                        end

                        do
                        end

                        if v195 > 0 and v196 > 0 then
                          v181 = (1 - value) / (v195 / v196)
                        else
                          v181 = (1 - value) * 1.5
                        end

                        v191.progress = value
                        v191.playerName = v184.Name
                        v191.timeRemaining = v181
                        v191.lastProgress = value
                        v191.lastUpdateTime = v194

                        f12(v189, value, v181)
                        v182[v189] = true
                      end
                    end
                  end
                end
              end
            end
          end

          for v197, v198 in v4(v37) do
            if not v182[v197] then
              if v198.playerName ~= "" then
                v198.playerName = ""
                f12(v197, v198.progress, nil)
              end

              local v199
              v199 = f9(v197)

              local v200
              v200 = v199

              if v199 then
                do
                end

                do
                end

                v200 = v198.progress > 0 and v198.progress < 1
              end

              if v200 then
                v198.progress = 0
                v198.timeRemaining = nil
                f12(v197, 0, nil)
              else
                if not (f9(v197)) then
                  v198.progress = 1
                  f12(v197, 1, nil)
                end
              end
            end
          end

          f13()
          return
        end
      end))

      if waitForChild2 then
        do
        end

        connect3 = (waitForChild2.Changed:Connect(function()
          task.wait(2)
          f14()
          return
        end))
      end
    else
      if connect2 then
        do
        end

        connect2:Disconnect()
        connect2 = nil
      end

      if connect3 then
        do
        end

        connect3:Disconnect()
        connect3 = nil
      end

      table.clear(v36)
      table.clear(v37)
      table.clear(v39)
    end

    return
  end)

  local v201, connect4, v202

  library:CreateToggle(page, "ExitDoor Progress", false, function(p18)
    local v203 = p18
    local v204, v205, v206, v207, v208, v209, v210, v211, v212
    v23 = p18
    local f15, ftfExitDoorESPPremium, f16

    if p18 then
      do
      end

      do
      end

      local v213
      v213 = (v2(function() return coreGui end)) and coreGui

      local playerGui
      playerGui = v213

      if not v213 then
        local v214
        v214 = localPlayer
        playerGui = localPlayer:WaitForChild("PlayerGui")
      end

      local v215
      v215 = playerGui

      if (v215:FindFirstChild("FTF_ExitDoorESP_Premium")) then
        do
        end

        v215.FTF_ExitDoorESP_Premium:Destroy()
      end

      ftfExitDoorESPPremium = (Instance.new("Folder"))
      ftfExitDoorESPPremium.Name = "FTF_ExitDoorESP_Premium"
      ftfExitDoorESPPremium.Parent = v215

      function f16(p19)
        local v216 = p19
        local findFirstChild3 = v30[p19]

        do
        end

        local v217 = not findFirstChild3 or not findFirstChild3.Parent
        local v218

        if v217 then
          do
          end

          findFirstChild3 = (p19:FindFirstChild("ActionProgress", true))

          local v219
          v219 = findFirstChild3

          do
          end

          if findFirstChild3 and findFirstChild3:IsA("NumberValue") then
            v30[p19] = findFirstChild3
          else
            v30[p19] = nil
          end
        end

        if findFirstChild3 then
          return findFirstChild3.Value
        else
          return 0
        end
      end

      local playerRemoving
      playerRemoving = players.PlayerRemoving

      do
      end

      local connect5

      connect5 = playerRemoving:Connect(function(p20)
        v30[p20] = nil
        return
      end)

      function f15(p21)
        local v220 = p21
        local v221, v222

        if v29[p21] then
          return
        else
          local primaryPart2
          primaryPart2 = p21.PrimaryPart

          if not primaryPart2 then
            local getDescendants
            getDescendants = p21:GetDescendants()

            for i7 = 1, #getDescendants do
              local v223
              v223 = getDescendants[i7]

              do
              end

              do
              end

              if (v223:IsA("BasePart")) and v223.Transparency < 1 then
                primaryPart2 = v223
                break
              end
            end

            if not primaryPart2 then
              primaryPart2 = p21:FindFirstChildWhichIsA("BasePart")
            end
          end

          if not primaryPart2 then
            return
          else
            local v224
            v224 = {}

            local v225
            v225 = {}

            local getDescendants2
            getDescendants2 = p21:GetDescendants()

            for i8 = 1, #getDescendants2 do
              local v226
              v226 = getDescendants2[i8]

              if (v226:IsA("BasePart")) then
                table.insert(v224, v226)

                local v227
                v227 = string.lower(v226.Name)

                local v228
                v228 = string.find(v227, "light", 1, true)

                local v229
                v229 = v228

                do
                end

                if v228 or string.find(v227, "screen", 1, true) then
                  table.insert(v225, v226)
                end
              end
            end

            local ui
            ui = Instance.new("BillboardGui")
            ui.Name = "UI"
            ui.Size = UDim2.new(0, 140, 0, 45)
            ui.StudsOffset = Vector3.new(0, 5, 0)
            ui.AlwaysOnTop = true
            ui.Adornee = primaryPart2

            local text
            text = Instance.new("TextLabel")
            text.Name = "Text"
            text.Size = UDim2.new(1, 0, 0.6, 0)
            text.Position = UDim2.new(0, 0, 0, 0)
            text.BackgroundTransparency = 1
            text.Text = "EXIT"
            text.TextColor3 = Color3.fromRGB(255, 255, 255)
            text.Font = Enum.Font.GothamBlack
            text.TextSize = 13
            text.TextStrokeTransparency = 0
            text.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            text.Parent = ui

            local barBg
            barBg = Instance.new("Frame")
            barBg.Name = "BarBg"
            barBg.Size = UDim2.new(0.8, 0, 0, 6)
            barBg.Position = UDim2.new(0.1, 0, 0.7, 0)
            barBg.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            barBg.BackgroundTransparency = 0.4
            barBg.BorderSizePixel = 0
            barBg.Parent = ui

            local uiCorner3
            uiCorner3 = Instance.new("UICorner")
            uiCorner3.CornerRadius = UDim.new(1, 0)
            uiCorner3.Parent = barBg

            local uiStroke2
            uiStroke2 = Instance.new("UIStroke")
            uiStroke2.Color = Color3.fromRGB(0, 0, 0)
            uiStroke2.Thickness = 1.2
            uiStroke2.Transparency = 0.2
            uiStroke2.Parent = barBg

            local fill
            fill = Instance.new("Frame")
            fill.Name = "Fill"
            fill.Size = UDim2.new(0, 0, 1, 0)
            fill.BackgroundColor3 = Color3.fromRGB(255, 160, 20)
            fill.BorderSizePixel = 0
            fill.Parent = barBg

            local uiCorner4
            uiCorner4 = Instance.new("UICorner")
            uiCorner4.CornerRadius = UDim.new(1, 0)
            uiCorner4.Parent = fill

            ui.Parent = ftfExitDoorESPPremium

            v29[p21] = {
              UI = ui,
              Progress = 0,
              Completed = false,
              MainPart = primaryPart2,
              DoorParts = v224,
              LightParts = v225,
              TextElement = text,
              FillElement = fill,
            }

            return
          end
        end
      end

      v202 = connect5

      local v230
      v230 = f15

      local function f17()
        local v231 = replicatedStorage
        local currentMap2 = replicatedStorage:FindFirstChild("CurrentMap")
        local findFirstChild4 = currentMap2
        local v232

        if currentMap2 then
          local v233
          v233 = workspace
          findFirstChild4 = workspace:FindFirstChild(tostring(currentMap2.Value))
        end

        do
        end

        local v234 = findFirstChild4 or workspace
        local v235 = v234
        local getChildren2 = v234:GetChildren()

        for i9 = 1, #getChildren2 do
          local v236
          v236 = getChildren2[i9]

          local v237
          v237 = v236.Name == "ExitDoor"

          local v238
          v238 = v237

          do
          end

          if v237 and v236:IsA("Model") then
            f15(v236)
          end
        end

        local getDescendants3 = v234:GetDescendants()

        for i10 = 1, #getDescendants3 do
          local v239
          v239 = getDescendants3[i10]

          local v240
          v240 = v239.Name == "ExitDoor"

          local v241
          v241 = v240

          do
          end

          if v240 and v239:IsA("Model") then
            f15(v239)
          end
        end

        return
      end

      f17()

      do
      end

      connect4 = (workspace.DescendantAdded:Connect(function(descendant)
        local v242 = descendant
        local v243 = descendant.Name == "ExitDoor"
        local model2 = v243

        if v243 then
          local v244
          v244 = descendant
          model2 = descendant:IsA("Model")
        end

        if model2 then
          task.defer(function()
            f15(descendant)
            return
          end)
        end

        return
      end))

      v201 = (task.spawn(function()
        local v245, v246, v247, v248, v249, v250, v251

        while v23 do
          local v252
          v252 = {}

          local v253
          v253 = players

          local getPlayers3
          getPlayers3 = players:GetPlayers()

          for i11 = 1, #getPlayers3 do
            local v254
            v254 = getPlayers3[i11]

            local character4
            character4 = v254.Character

            local v255
            v255 = character4

            do
            end

            local humanoidRootPart4
            humanoidRootPart4 = character4 and character4:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart4 then
              local v256
              v256 = false

              local tempPlayerStatsModule3
              tempPlayerStatsModule3 = v254:FindFirstChild("TempPlayerStatsModule")

              if tempPlayerStatsModule3 then
                local ragdoll2
                ragdoll2 = tempPlayerStatsModule3:FindFirstChild("Ragdoll")

                local boolValue
                boolValue = ragdoll2

                if ragdoll2 then
                  do
                  end

                  do
                  end

                  boolValue = (ragdoll2:IsA("BoolValue")) and ragdoll2.Value == true
                end

                if boolValue then
                  v256 = true
                end
              end

              if not v256 then
                local v257
                v257 = f16(v254)

                if v257 > 0 then
                  local position4
                  position4 = humanoidRootPart4.Position

                  local v258
                  v258 = nil

                  local v259
                  v259 = 25

                  for v260, v261 in v4(v29) do
                    if v260.Parent then
                      local doorParts
                      doorParts = v261.DoorParts

                      for i12 = 1, #doorParts do
                        local v262
                        v262 = doorParts[i12]

                        if v262.Parent then
                          local position5
                          position5 = v262.Position

                          local v263
                          v263 = position5.X - position4.X

                          local v264
                          v264 = position5.Y - position4.Y

                          local v265
                          v265 = position5.Z - position4.Z

                          local v266
                          v266 = v263 * v263 + v264 * v264 + v265 * v265

                          if v266 < v259 then
                            v258 = v260
                            v259 = v266
                          end
                        end
                      end
                    end
                  end

                  if v258 then
                    v252[v258] = v257
                  end
                end
              end
            end
          end

          for v267, v268 in v4(v29) do
            if not v267.Parent then
              if v268.UI then
                do
                end

                v268.UI:Destroy()
              end

              v29[v267] = nil
            else
              do
              end

              do
              end

              if not v268.MainPart or not v268.MainPart.Parent then
                local v269
                v269 = nil

                local getDescendants4
                getDescendants4 = v267:GetDescendants()

                for i13 = 1, #getDescendants4 do
                  local v270
                  v270 = getDescendants4[i13]

                  do
                  end

                  do
                  end

                  if (v270:IsA("BasePart")) and v270.Name ~= "Trigger" then
                    v269 = v270
                    break
                  end
                end

                if v269 then
                  v268.MainPart = v269
                  v268.UI.Adornee = v269
                end
              end

              if not v268.Completed then
                local v271
                v271 = false

                local lightParts
                lightParts = v268.LightParts

                for i14 = 1, #lightParts do
                  local v272
                  v272 = lightParts[i14]

                  local parent2
                  parent2 = v272.Parent

                  local v273
                  v273 = parent2

                  do
                  end

                  if parent2
                    and string.find((string.lower(v272.BrickColor.Name)), "green", 1, true) then
                    v271 = true
                    break
                  end
                end

                if v271 then
                  v268.Completed = true
                  v268.Progress = 1
                else
                  if v252[v267] then
                    v268.Progress = v252[v267]
                  else
                    v268.Progress = 0
                  end
                end

                if v268.Progress >= 0.99 then
                  v268.Completed = true
                  v268.Progress = 1
                end
              end

              if v268.Completed then
                v268.FillElement.Size = UDim2.new(1, 0, 1, 0)

                if v268.FillElement.BackgroundColor3 ~= (Color3.fromRGB(40, 255, 80)) then
                  v268.FillElement.BackgroundColor3 = Color3.fromRGB(40, 255, 80)
                end

                if v268.TextElement.Text ~= "DOOR OPENED!" then
                  v268.TextElement.Text = "DOOR OPENED!"
                end

                if v268.TextElement.TextColor3 ~= (Color3.fromRGB(40, 255, 80)) then
                  v268.TextElement.TextColor3 = Color3.fromRGB(40, 255, 80)
                end
              else
                v268.FillElement.Size = UDim2.new(v268.Progress, 0, 1, 0)

                if v268.FillElement.BackgroundColor3 ~= (Color3.fromRGB(255, 160, 20)) then
                  v268.FillElement.BackgroundColor3 = Color3.fromRGB(255, 160, 20)
                end

                local v274
                v274 = v268.Progress > 0

                local v275
                v275 = v274

                do
                end

                local v276

                v276 = v274 and "OPENING: " .. (math.floor(v268.Progress * 100)) .. "%"
                  or "EXIT"

                if v268.TextElement.Text ~= v276 then
                  v268.TextElement.Text = v276
                end

                if v268.TextElement.TextColor3 ~= (Color3.fromRGB(255, 255, 255)) then
                  v268.TextElement.TextColor3 = Color3.fromRGB(255, 255, 255)
                end
              end
            end
          end

          task.wait(0.12)
        end

        return
      end))
    else
      if v202 then
        do
        end

        v202:Disconnect()
        v202 = nil
      end

      if connect4 then
        do
        end

        connect4:Disconnect()
        connect4 = nil
      end

      if v201 then
        task.cancel(v201)
        v201 = nil
      end

      do
      end

      local v277
      v277 = (v2(function() return coreGui end)) and coreGui

      local playerGui2
      playerGui2 = v277

      if not v277 then
        local v278
        v278 = localPlayer
        playerGui2 = localPlayer:WaitForChild("PlayerGui")
      end

      if (playerGui2:FindFirstChild("FTF_ExitDoorESP_Premium")) then
        do
        end

        playerGui2.FTF_ExitDoorESP_Premium:Destroy()
      end

      table.clear(v29)
      table.clear(v30)
    end

    return
  end)

  local connect6, connect7, speedListGui, listFrame

  library:CreateToggle(page, "WalkSpeed Detector", false, function(p22)
    local v279 = p22
    local v280, v281, v282, v283, v284, v285
    v31 = p22

    if p22 then
      do
      end

      connect7 = (players.PlayerRemoving:Connect(function(player3)
        local v286 = player3
        local v287

        if v34[player3] then
          v34[player3] = nil
        end

        if v33[player3] then
          do
          end

          v33[player3]:Destroy()
          v33[player3] = nil
        end

        return
      end))

      if not connect6 then
        do
        end

        connect6 = (runService.RenderStepped:Connect(function()
          local v288, v289, v290, v291, v292, v293, v294, v295, v296, v297, v298, v299,
            speedText, v300, v301, v302, v303, v304

          if not v31 then
            return
          else
            local v305
            v305 = players

            local getPlayers4
            getPlayers4 = players:GetPlayers()

            local v306
            v306 = false

            for i15 = 1, #getPlayers4 do
              do
              end

              if (getPlayers4[i15]:FindFirstChild("TempPlayerStatsModule", true)) then
                v306 = true
                break
              end
            end

            if v32 then
              if not speedListGui then
                do
                end

                local v307
                v307 = (v2(function() return coreGui end)) and coreGui

                local playerGui3
                playerGui3 = v307

                if not v307 then
                  local v308
                  v308 = localPlayer
                  playerGui3 = localPlayer:WaitForChild("PlayerGui")
                end

                local parent3
                parent3 = playerGui3

                speedListGui = (Instance.new("ScreenGui"))
                speedListGui.Name = "SpeedListGui"
                speedListGui.ResetOnSpawn = false

                listFrame = (Instance.new("Frame"))
                listFrame.Name = "ListFrame"
                listFrame.BackgroundTransparency = 1
                listFrame.Position = UDim2.new(0, 25, 0.65, 0)
                listFrame.Size = UDim2.new(0, 280, 0.3, 0)
                listFrame.Parent = speedListGui

                local uiListLayout
                uiListLayout = Instance.new("UIListLayout")
                uiListLayout.SortOrder = Enum.SortOrder.Name
                uiListLayout.Padding = UDim.new(0, 5)
                uiListLayout.Parent = listFrame

                speedListGui.Parent = parent3
              end

              if not speedListGui.Enabled then
                speedListGui.Enabled = true
              end
            else
              do
              end

              do
              end

              if speedListGui and speedListGui.Enabled then
                speedListGui.Enabled = false
              end
            end

            for i16 = 1, #getPlayers4 do
              local v309
              v309 = getPlayers4[i16]

              local character5
              character5 = v309.Character

              local v310
              v310 = v34[v309]

              local root
              root = v310 and v310.Root

              local humanoid
              humanoid = v310 and v310.Humanoid

              local head
              head = v310 and v310.Head

              local v311
              v311 = not v310

              local v312
              v312 = v311

              if not v311 then
                local v313
                v313 = v310.Char ~= character5

                local v314
                v314 = v313

                if not v313 then
                  local v315
                  v315 = not root

                  local v316
                  v316 = v315

                  if not v315 then
                    do
                    end

                    do
                    end

                    v316 = not humanoid or not head
                  end

                  v314 = v316
                end

                v312 = v314
              end

              if v312 then
                local v317
                v317 = character5

                do
                end

                root = character5 and character5:FindFirstChild("HumanoidRootPart")

                local humanoid2
                humanoid2 = character5
                humanoid2 = character5 and character5:FindFirstChildOfClass("Humanoid")

                local v318
                v318 = character5

                humanoid = humanoid2

                do
                end

                head = character5 and character5:FindFirstChild("Head")

                v34[v309] = {
                  Char = character5,
                  Root = root,
                  Humanoid = humanoid,
                  Head = head,
                }
              end

              local v319
              v319 = true

              if v306 then
                if not (v309:FindFirstChild("TempPlayerStatsModule", true)) then
                  v319 = false
                end
              end

              local v320
              v320 = v319

              if v319 then
                local v321
                v321 = root

                if root then
                  do
                  end

                  v321 = humanoid and humanoid.Health > 0
                end

                v320 = v321
              end

              if v320 then
                local v322
                v322 = "0.0"

                if humanoid.MoveDirection.Magnitude > 0 then
                  local assemblyLinearVelocity
                  assemblyLinearVelocity = root.AssemblyLinearVelocity

                  local v323

                  v323 = assemblyLinearVelocity.X * assemblyLinearVelocity.X
                    + assemblyLinearVelocity.Z * assemblyLinearVelocity.Z

                  if v323 > 0.05 then
                    v322 = format("%.1f", sqrt(v323))
                  end
                end

                if v32 then
                  local speedTag
                  speedTag = character5:FindFirstChild("SpeedTag")

                  do
                  end

                  if speedTag and speedTag.Enabled then
                    speedTag.Enabled = false
                  end

                  local textLabel
                  textLabel = v33[v309]

                  do
                  end

                  do
                  end

                  if not textLabel or not textLabel.Parent then
                    textLabel = Instance.new("TextLabel")
                    textLabel.Name = v309.Name
                    textLabel.Size = UDim2.new(1, 0, 0, 24)
                    textLabel.BackgroundTransparency = 1
                    textLabel.Font = Enum.Font.GothamBold
                    textLabel.TextSize = 16
                    textLabel.TextXAlignment = Enum.TextXAlignment.Left
                    textLabel.TextStrokeTransparency = 0.65
                    textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    textLabel.Parent = listFrame

                    v33[v309] = textLabel
                  end

                  if not textLabel.Visible then
                    textLabel.Visible = true
                  end

                  local v324
                  v324 = v309.Name .. ": " .. v322

                  if textLabel.Text ~= v324 then
                    textLabel.Text = v324
                  end
                else
                  do
                  end

                  do
                  end

                  if v33[v309] and v33[v309].Visible then
                    v33[v309].Visible = false
                  end

                  local speedTag2
                  speedTag2 = character5:FindFirstChild("SpeedTag")

                  if not speedTag2 then
                    speedTag2 = Instance.new("BillboardGui")
                    speedTag2.Name = "SpeedTag"
                    speedTag2.Adornee = head
                    speedTag2.Size = UDim2.new(0, 60, 0, 20)
                    speedTag2.StudsOffset = new(0, 2.5, 0)
                    speedTag2.AlwaysOnTop = true

                    speedText = Instance.new("TextLabel")
                    speedText.Name = "SpeedText"
                    speedText.Size = UDim2.new(1, 0, 1, 0)
                    speedText.BackgroundTransparency = 1
                    speedText.TextSize = 18
                    speedText.Font = Enum.Font.Code
                    speedText.TextStrokeTransparency = 0
                    speedText.TextStrokeColor3 = Color3.new(0, 0, 0)
                    speedText.TextColor3 = Color3.new(1, 1, 1)
                    speedText.Parent = speedTag2

                    speedTag2.Parent = character5
                  else
                    speedText = speedTag2:FindFirstChild("SpeedText")
                  end

                  do
                  end

                  if speedTag2 and not speedTag2.Enabled then
                    speedTag2.Enabled = true
                  end

                  do
                  end

                  if speedText and speedText.Text ~= v322 then
                    speedText.Text = v322
                  end
                end
              else
                do
                end

                do
                end

                if v33[v309] and v33[v309].Visible then
                  v33[v309].Visible = false
                end

                local speedTag3
                speedTag3 = character5
                speedTag3 = character5 and character5:FindFirstChild("SpeedTag")

                do
                end

                if speedTag3 and speedTag3.Enabled then
                  speedTag3.Enabled = false
                end
              end
            end

            return
          end
        end))
      end
    else
      if connect6 then
        do
        end

        connect6:Disconnect()
        connect6 = nil
      end

      if speedListGui then
        do
        end

        speedListGui:Destroy()
        speedListGui = nil
      end

      if connect7 then
        do
        end

        connect7:Disconnect()
        connect7 = nil
      end

      table.clear(v33)
      table.clear(v34)

      local v325
      v325 = players

      local getPlayers5
      getPlayers5 = players:GetPlayers()

      for i17 = 1, #getPlayers5 do
        local character6
        character6 = getPlayers5[i17].Character

        local v326
        v326 = character6

        do
        end

        if character6 and character6:FindFirstChild("SpeedTag") then
          do
          end

          character6.SpeedTag:Destroy()
        end
      end
    end

    return
  end)

  local connect8, connect9, connect10

  library:CreateToggle(page, "Wallhop Counter", false, function(p23)
    local v327, v328, v329, v330, v331, v332, v333, comboLabel, uiStroke3, timerLabel,
      uiStroke4, v334, f18, f19, f20, f21, v335, v336, f22

    if p23 then
      local v337
      v337 = coreGui

      if (coreGui:FindFirstChild("WallhopCounterUI")) then
        do
        end

        coreGui.WallhopCounterUI:Destroy()
      end

      local wallhopCounterUI
      wallhopCounterUI = Instance.new("ScreenGui")
      wallhopCounterUI.Name = "WallhopCounterUI"
      wallhopCounterUI.DisplayOrder = 1000

      comboLabel = (Instance.new("TextLabel"))
      comboLabel.Name = "ComboLabel"
      comboLabel.Size = UDim2.new(0, 200, 0, 40)
      comboLabel.Position = UDim2.new(0.85, 0, 0.6, 0)
      comboLabel.AnchorPoint = Vector2.new(0.5, 0.5)
      comboLabel.BackgroundTransparency = 1
      comboLabel.Font = Enum.Font.GothamBlack
      comboLabel.TextSize = 28
      comboLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
      comboLabel.TextTransparency = 1
      comboLabel.Text = "Wallhops: 0"
      comboLabel.Parent = wallhopCounterUI

      uiStroke3 = (Instance.new("UIStroke"))
      uiStroke3.Color = Color3.fromRGB(0, 0, 0)
      uiStroke3.Thickness = 2.5
      uiStroke3.Transparency = 1
      uiStroke3.Parent = comboLabel

      timerLabel = (Instance.new("TextLabel"))
      timerLabel.Name = "TimerLabel"
      timerLabel.Size = UDim2.new(1, 0, 0, 20)
      timerLabel.Position = UDim2.new(0.5, 0, 1, 0)
      timerLabel.AnchorPoint = Vector2.new(0.5, 0)
      timerLabel.BackgroundTransparency = 1
      timerLabel.Font = Enum.Font.GothamBold
      timerLabel.TextSize = 18
      timerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
      timerLabel.TextTransparency = 1
      timerLabel.Text = "0.0s"
      timerLabel.Parent = comboLabel

      uiStroke4 = (Instance.new("UIStroke"))
      uiStroke4.Color = Color3.fromRGB(0, 0, 0)
      uiStroke4.Thickness = 2
      uiStroke4.Transparency = 1
      uiStroke4.Parent = timerLabel

      wallhopCounterUI.Parent = coreGui
      v334 = false

      function f18()
        local v338, v339, v340, v341

        if not v334 then
          v334 = true

          local v342
          v342 = tweenService

          do
          end

          ;(tweenService:Create(comboLabel, (TweenInfo.new(0.15)), { TextTransparency = 0 })):Play()

          local v343
          v343 = tweenService

          do
          end

          ;(tweenService:Create(uiStroke3, (TweenInfo.new(0.15)), { Transparency = 0 })):Play()

          local v344
          v344 = tweenService

          do
          end

          ;(tweenService:Create(timerLabel, (TweenInfo.new(0.15)), { TextTransparency = 0 })):Play()

          local v345
          v345 = tweenService

          do
          end

          ;(tweenService:Create(uiStroke4, (TweenInfo.new(0.15)), { Transparency = 0 })):Play()
        end

        return
      end

      function f19()
        local v346, v347, v348, v349

        if v334 then
          v334 = false

          local v350
          v350 = tweenService

          do
          end

          ;(tweenService:Create(comboLabel, (TweenInfo.new(0.3)), { TextTransparency = 1 })):Play()

          local v351
          v351 = tweenService

          do
          end

          ;(tweenService:Create(uiStroke3, (TweenInfo.new(0.3)), { Transparency = 1 })):Play()

          local v352
          v352 = tweenService

          do
          end

          ;(tweenService:Create(timerLabel, (TweenInfo.new(0.3)), { TextTransparency = 1 })):Play()

          local v353
          v353 = tweenService

          do
          end

          ;(tweenService:Create(uiStroke4, (TweenInfo.new(0.3)), { Transparency = 1 })):Play()
        end

        return
      end

      function f20()
        local v354
        comboLabel.TextSize = 38
        local v355 = tweenService

        do
        end

        ;(tweenService:Create(comboLabel, (TweenInfo.new(0.2, Enum.EasingStyle.Bounce)), {
          TextSize = 28,
        })):Play()

        return
      end

      function f21(p24)
        local v356 = 255
        local v357 = p24
        local v358 = p24 >= 3
        local v359 = 255
        local v360 = 255
        local v361 = v358 and p24 <= 4
        local v362, v363, v364, v365

        if v361 then
          v359 = 255
          v356 = 0
          v360 = 215
        else
          do
          end

          do
          end

          if p24 >= 5 and p24 <= 6 then
            v360 = 100
            v356 = 0
            v359 = 255
          else
            if p24 >= 7 then
              v356 = 0
              v359 = 255
              v360 = 0
            end
          end
        end

        local textColor3 = fromRGB(v359, v360, v356)
        local v366 = tweenService

        do
        end

        ;(tweenService:Create(comboLabel, (TweenInfo.new(0.15)), { TextColor3 = textColor3 })):Play()
        local v367 = tweenService

        do
        end

        ;(tweenService:Create(timerLabel, (TweenInfo.new(0.15)), { TextColor3 = textColor3 })):Play()
        return
      end

      v335 = 0
      v336 = 0

      do
      end

      connect10 = (runService.RenderStepped:Connect(function()
        if v335 > 0 then
          local v368
          v368 = os.clock()
          timerLabel.Text = string.format("%.1fs", v368 - v336)
        end

        return
      end))

      function f22(p25)
        local v369 = p25
        local waitForChild3 = (p25:WaitForChild("Humanoid", 3))
        local waitForChild4 = (p25:WaitForChild("HumanoidRootPart", 3))

        do
        end

        local v370 = not waitForChild3 or not waitForChild4
        local v371, raycastParams

        if v370 then
          return
        else
          raycastParams = (RaycastParams.new())
          raycastParams.FilterDescendantsInstances = { p25 }
          raycastParams.FilterType = Enum.RaycastFilterType.Exclude

          do
          end

          connect8 = (waitForChild3.StateChanged:Connect(function(p26, p27)
            local v372 = p27
            local v373 = p26

            if p27 == Enum.HumanoidStateType.Jumping then
              if p26 == Enum.HumanoidStateType.Climbing then
                return
              else
                local v374
                v374 = workspace

                if not (workspace:Blockcast(
                  (CFrame.new(waitForChild4.Position)), (Vector3.new(1.2, 0.1, 1.2)),
                  (Vector3.new(0, -4.5, 0)), raycastParams
                )) then
                  if v335 == 0 then
                    v336 = (os.clock())
                  end

                  v335 = v335 + 1
                  comboLabel.Text = "Wallhops: " .. v335
                  f21(v335)
                  f20()
                  f18()
                else
                  v335 = 0
                  f19()
                end

                return
              end
            else
              if p27 == Enum.HumanoidStateType.Landed then
                task.delay(0.15, function()
                  v2(function()
                    local v375 = waitForChild3
                    local getState = waitForChild3:GetState()

                    do
                    end

                    do
                    end

                    if getState == Enum.HumanoidStateType.Running
                      or getState == Enum.HumanoidStateType.RunningNoPhysics then
                      if v335 > 0 then
                        v335 = 0
                        f19()
                      end
                    end

                    return
                  end)

                  return
                end)
              end
            end
          end))

          return
        end
      end

      if localPlayer.Character then
        f22(localPlayer.Character)
      end

      do
      end

      connect9 = (localPlayer.CharacterAdded:Connect(function(character7)
        local v376 = character7
        v335 = 0
        f19()
        f22(character7)
        return
      end))
    else
      if connect8 then
        do
        end

        connect8:Disconnect()
        connect8 = nil
      end

      if connect9 then
        do
        end

        connect9:Disconnect()
        connect9 = nil
      end

      if connect10 then
        do
        end

        connect10:Disconnect()
        connect10 = nil
      end

      local v377
      v377 = coreGui

      if (coreGui:FindFirstChild("WallhopCounterUI")) then
        do
        end

        coreGui.WallhopCounterUI:Destroy()
      end
    end

    return
  end)

  library:CreateSection(page, "Beast Indicators")

  library:CreateToggle(page, "GetUp Timer", false, function(p28)
    local v378 = p28
    local v379, v380, v381, v382, v383
    getupActive = p28
    local f23, f24, f25, f26, f27, f28, f29

    if p28 then
      function f23(p29)
        local v384 = p29

        local ragdollCountdown = Instance.new("BillboardGui")
        ragdollCountdown.Name = "RagdollCountdown"
        ragdollCountdown.AlwaysOnTop = true
        ragdollCountdown.Size = UDim2.new(3, 0, 1, 0)
        ragdollCountdown.StudsOffset = Vector3.new(0, 3, 0)
        ragdollCountdown.Enabled = not v44
        ragdollCountdown.Parent = p29

        local countdownLabel = Instance.new("TextLabel")
        countdownLabel.Name = "CountdownLabel"
        countdownLabel.Size = UDim2.new(1, 0, 1, 0)
        countdownLabel.BackgroundTransparency = 1
        countdownLabel.TextScaled = true
        countdownLabel.TextColor3 = color3
        countdownLabel.TextStrokeTransparency = 0
        countdownLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        countdownLabel.Text = ""
        countdownLabel.Parent = ragdollCountdown

        return ragdollCountdown, countdownLabel
      end

      function f24(p30)
        local v385 = p30
        local ragdollCountdown2 = p30:FindFirstChild("RagdollCountdown")

        if ragdollCountdown2 then
          ragdollCountdown2:Destroy()
        end

        return
      end

      function f25()
        for v386, v387 in v3(v43) do
          local v388
          v388 = v42[v387]

          if v388 then
            local frame
            frame = v388.frame
            frame.Position = UDim2.new(1, 0, 0.94 - (v386 - 1) * 0.1, 0)
            frame.AnchorPoint = Vector2.new(1, 1)
          end
        end

        return
      end

      function f26(p31)
        local v389 = p31
        local v390

        if v42[p31] then
          do
          end

          v42[p31].screenGui:Destroy()
          v42[p31] = nil

          f25()
        end

        return
      end

      function f27(p32, p33)
        local v391 = p33
        local v392 = p32
        local v393, v394, v395

        if not v42[p32] then
          local ragdollUI
          ragdollUI = Instance.new("ScreenGui")
          ragdollUI.Name = "RagdollUI"

          local v396
          v396 = localPlayer

          local playerGui4
          playerGui4 = localPlayer:FindFirstChild("PlayerGui")

          local playerGui5
          playerGui5 = playerGui4

          if not playerGui4 then
            local v397
            v397 = localPlayer
            playerGui5 = localPlayer:WaitForChild("PlayerGui")
          end

          ragdollUI.Parent = playerGui5

          local frame2
          frame2 = Instance.new("Frame")
          frame2.Size = UDim2.new(0.15, 0, 0.08, 0)
          frame2.BackgroundTransparency = 1
          frame2.Parent = ragdollUI

          local playerNameLabel3
          playerNameLabel3 = Instance.new("TextLabel")
          playerNameLabel3.Name = "PlayerNameLabel"
          playerNameLabel3.Size = UDim2.new(1, 0, 0.5, 0)
          playerNameLabel3.Position = UDim2.new(0, 0, 0, 0)
          playerNameLabel3.BackgroundTransparency = 1
          playerNameLabel3.TextScaled = true
          playerNameLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
          playerNameLabel3.TextStrokeTransparency = 0
          playerNameLabel3.TextStrokeColor3 = Color3.new(0, 0, 0)
          playerNameLabel3.Text = p32.Name
          playerNameLabel3.Parent = frame2

          local timerLabel2
          timerLabel2 = Instance.new("TextLabel")
          timerLabel2.Name = "TimerLabel"
          timerLabel2.Size = UDim2.new(1, 0, 0.5, 0)
          timerLabel2.Position = UDim2.new(0, 0, 0.5, 0)
          timerLabel2.BackgroundTransparency = 1
          timerLabel2.TextScaled = true
          timerLabel2.TextColor3 = color3
          timerLabel2.TextStrokeTransparency = 0
          timerLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
          timerLabel2.Text = ""
          timerLabel2.Parent = frame2

          v42[p32] = {
            screenGui = ragdollUI,
            frame = frame2,
            timerLabel = timerLabel2,
            nameLabel = playerNameLabel3,
          }

          f25()
        end

        local v398 = v42[p32]
        local timerLabel3 = v398.timerLabel
        local v399 = (1 - p33) * 28
        v398.nameLabel.Text = p32.Name
        timerLabel3.Text = string.format("%.3f", v399)

        do
        end

        do
        end

        do
        end

        timerLabel3.TextColor3 = v399 <= 0.5 and color4 or color3
        return
      end

      function f28(p34, p35, p36)
        local v400 = p34
        local v401 = p35
        local v402 = p36
        local character8 = p34.Character
        local wait2 = character8
        local v403, v404, v405

        if not character8 then
          do
          end

          wait2 = p34.CharacterAdded:Wait()
        end

        local v406 = wait2
        local v407 = v406
        local head2 = (v406:FindFirstChild("Head"))
        local v408, v409

        if not head2 then
          return
        else
          f24(head2)

          local v410
          v410, v408 = f23(head2)

          if v41[p34] then
            do
            end

            v41[p34]:Disconnect()
          end

          v409 = 0

          do
          end

          v41[p34] = runService.PreRender:Connect(function()
            local v411 = not p34
            local v412 = v411
            local v413, v414, v415, v416, v417, v418, v419, v420

            if not v411 then
              local v421
              v421 = not p34.Parent

              local v422
              v422 = v421

              if not v421 then
                local v423
                v423 = not v406

                local v424
                v424 = v423

                if not v423 then
                  local v425
                  v425 = not v406.Parent

                  local v426
                  v426 = v425

                  if not v425 then
                    local v427
                    v427 = not head2

                    local v428
                    v428 = v427

                    if not v427 then
                      local v429
                      v429 = not head2.Parent

                      local v430
                      v430 = v429

                      if not v429 then
                        local v431
                        v431 = not p35

                        local v432
                        v432 = v431

                        if not v431 then
                          local v433
                          v433 = not p35.Parent

                          local v434
                          v434 = v433

                          if not v433 then
                            do
                            end

                            do
                            end

                            v434 = not p36 or not p36.Parent
                          end

                          v432 = v434
                        end

                        v430 = v432
                      end

                      v428 = v430
                    end

                    v426 = v428
                  end

                  v424 = v426
                end

                v422 = v424
              end

              v412 = v422
            end

            if v412 then
              f24(head2)
              f26(p34)

              if v41[p34] then
                do
                end

                v41[p34]:Disconnect()
              end

              v41[p34] = nil
              return
            else
              if not p35.Value then
                f24(head2)
                f26(p34)

                if v41[p34] then
                  do
                  end

                  v41[p34]:Disconnect()
                end

                v41[p34] = nil
                return
              else
                local v435
                v435 = (1 - p36.Value) * 28

                if v435 < 0 then
                  f24(head2)
                  f26(p34)

                  if v41[p34] then
                    do
                    end

                    v41[p34]:Disconnect()
                  end

                  v41[p34] = nil
                else
                  local v436
                  v436 = clock()

                  if v436 - v409 >= 0.033 then
                    local v437
                    v437 = v436

                    v409 = v436
                    v408.Text = format("%.3f", v435)

                    local v438
                    v438 = v408

                    do
                    end

                    do
                    end

                    do
                    end

                    v408.TextColor3 = v435 <= 0.5 and color4 or color3
                    f27(p34, p36.Value)
                  end
                end

                return
              end
            end
          end)

          return
        end
      end

      function f29(p37)
        local v439 = p37
        local v440 = p37
        local waitForChild5 = p37:WaitForChild("TempPlayerStatsModule", 10)
        local v441, v442, v443, waitForChild6, waitForChild7

        if not waitForChild5 then
          return
        else
          waitForChild6 = (waitForChild5:WaitForChild("Ragdoll", 10))
          waitForChild7 = (waitForChild5:WaitForChild("ActionProgress", 10))

          do
          end

          do
          end

          if not waitForChild6 or not waitForChild7 then
            return
          else
            if waitForChild6.Value then
              f28(p37, waitForChild6, waitForChild7)

              if not (table.find(v43, p37)) then
                table.insert(v43, p37)
              end

              f25()
            end

            local changed
            changed = waitForChild6.Changed

            do
            end

            changed:Connect(function()
              local v444

              if waitForChild6.Value then
                f28(p37, waitForChild6, waitForChild7)

                if not (table.find(v43, p37)) then
                  table.insert(v43, p37)
                end

                f25()
              else
                local character9
                character9 = p37.Character

                if character9 then
                  f24(character9:FindFirstChild("Head"))
                end

                f26(p37)

                local v445
                v445 = table.find(v43, p37)

                if v445 then
                  table.remove(v43, v445)
                end

                f25()

                if v41[p37] then
                  do
                  end

                  v41[p37]:Disconnect()
                  v41[p37] = nil
                end
              end

              return
            end)

            return
          end
        end
      end

      local v446
      v446 = players

      for v447, v448 in v3(players:GetPlayers()) do
        f29(v448)
      end

      local playerAdded
      playerAdded = players.PlayerAdded

      do
      end

      playerAdded:Connect(function(p38)
        local v449 = p38

        do
        end

        p38.CharacterAdded:Connect(function()
          task.wait(1)

          if getupActive then
            f29(p38)
          end

          return
        end)

        return
      end)

      local playerRemoving2
      playerRemoving2 = players.PlayerRemoving

      do
      end

      playerRemoving2:Connect(function(p39)
        local v450 = p39
        local v451
        f26(p39)

        if v41[p39] then
          do
          end

          v41[p39]:Disconnect()
          v41[p39] = nil
        end

        local v452 = table.find(v43, p39)

        if v452 then
          table.remove(v43, v452)
        end

        f25()
        return
      end)
    else
      for v453, v454 in v4(v41) do
        if v454 then
          v454:Disconnect()
        end
      end

      for v455, v456 in v4(v42) do
        do
        end

        if v456 and v456.screenGui then
          do
          end

          v456.screenGui:Destroy()
        end
      end

      local v457
      v457 = players

      for v458, v459 in v3(players:GetPlayers()) do
        if v459.Character then
          do
          end

          local head3
          head3 = v459.Character:FindFirstChild("Head")

          if head3 then
            local ragdollCountdown3
            ragdollCountdown3 = head3:FindFirstChild("RagdollCountdown")

            if ragdollCountdown3 then
              ragdollCountdown3:Destroy()
            end
          end
        end
      end

      table.clear(v41)
      table.clear(v42)
      table.clear(v43)
    end

    return
  end)

  local v460, v461, mainFrame, statusText, v462

  library:CreateToggle(page, "Beast Power Timer", false, function(p40)
    local v463 = p40
    local v464, v465, v466, v467

    if p40 then
      local function f30()
        local v468, v469 = v2(function() return coreGui end)
        local v470 = v469

        if v468 then
          return v469
        else
          local v471
          v471 = localPlayer
          return localPlayer:WaitForChild("PlayerGui")
        end
      end

      local v472
      v472 = f30()

      if (v472:FindFirstChild("BeastTextHUD")) then
        do
        end

        v472.BeastTextHUD:Destroy()
      end

      local beastTextHUD
      beastTextHUD = Instance.new("ScreenGui")
      beastTextHUD.Name = "BeastTextHUD"
      beastTextHUD.IgnoreGuiInset = true
      beastTextHUD.ResetOnSpawn = false

      mainFrame = (Instance.new("Frame"))
      mainFrame.Name = "MainFrame"
      mainFrame.AnchorPoint = Vector2.new(0.5, 1)
      mainFrame.Position = UDim2.new(0.5, 0, 0.85, 0)
      mainFrame.Size = UDim2.new(0, 0, 0, 30)
      mainFrame.AutomaticSize = Enum.AutomaticSize.X
      mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      mainFrame.BackgroundTransparency = 0.5
      mainFrame.BorderSizePixel = 0
      mainFrame.Visible = false
      mainFrame.Parent = beastTextHUD

      local uiCorner5
      uiCorner5 = Instance.new("UICorner")
      uiCorner5.CornerRadius = UDim.new(0, 6)
      uiCorner5.Parent = mainFrame

      local uiPadding
      uiPadding = Instance.new("UIPadding")
      uiPadding.PaddingLeft = UDim.new(0, 10)
      uiPadding.PaddingRight = UDim.new(0, 10)
      uiPadding.Parent = mainFrame

      statusText = (Instance.new("TextLabel"))
      statusText.Name = "StatusText"
      statusText.Size = UDim2.new(0, 0, 1, 0)
      statusText.AutomaticSize = Enum.AutomaticSize.X
      statusText.BackgroundTransparency = 1
      statusText.Text = "Loading..."
      statusText.TextColor3 = Color3.fromRGB(255, 255, 255)
      statusText.Font = Enum.Font.GothamBold
      statusText.TextSize = 18
      statusText.TextXAlignment = Enum.TextXAlignment.Center
      statusText.Parent = mainFrame

      beastTextHUD.Parent = v472
      v462 = nil
      v24 = 0
      v25 = false

      v460 = (task.spawn(function()
        while p40 do
          local v473
          v473 = #getPlayers

          local findFirstChildOfClass
          findFirstChildOfClass = nil

          for i18 = 1, v473 do
            local character10
            character10 = getPlayers[i18].Character

            if character10 then
              local beastPowers
              beastPowers = character10:FindFirstChild("BeastPowers")

              if beastPowers then
                findFirstChildOfClass = beastPowers:FindFirstChildOfClass("NumberValue", true)

                if findFirstChildOfClass then
                  break
                else
                  ::L1044435::
                  ::L15597064::
                end
              else
                goto L1044435
              end
            else
              goto L15597064
            end
          end

          v462 = findFirstChildOfClass
          task.wait(0.5)
        end

        return
      end))

      v461 = (task.spawn(function()
        local v474, v475, v476, v477, color7

        while p40 do
          do
          end

          do
          end

          if v462 and v462.Parent then
            if not mainFrame.Visible then
              mainFrame.Visible = true
            end

            local v478
            v478 = math.clamp(v462.Value, 0, 1)

            local v479
            v479 = math.floor(v478 * 100)

            Color3.fromRGB(255, 255, 255)

            if v479 >= 100 then
              v477 = "BeastPower is Full"
            else
              v477 = "BeastPower Back In: " .. v479 .. "%"
            end

            if v478 < v24 then
              v25 = true
            else
              if v478 > v24 then
                v25 = false
              end
            end

            v24 = v478

            if v25 then
              color7 = Color3.fromRGB(255, 255, 255)
            else
              if v478 >= 0.99 then
                color7 = Color3.fromRGB(50, 255, 50)
              else
                if v478 >= 0.8 then
                  color7 = Color3.fromRGB(255, 50, 50)
                else
                  color7 = Color3.fromRGB(255, 255, 255)
                end
              end
            end

            if statusText.Text ~= v477 then
              statusText.Text = v477
            end

            if statusText.TextColor3 ~= color7 then
              statusText.TextColor3 = color7
            end
          else
            local v480
            v480 = mainFrame

            do
            end

            if mainFrame and mainFrame.Visible then
              mainFrame.Visible = false
            end

            v24 = 0
            v25 = false
          end

          task.wait(0.1)
        end

        return
      end))
    else
      if v460 then
        task.cancel(v460)
        v460 = nil
      end

      if v461 then
        task.cancel(v461)
        v461 = nil
      end

      do
      end

      do
      end

      if mainFrame and mainFrame.Parent then
        do
        end

        mainFrame.Parent:Destroy()
      end
    end

    return
  end)

  local v481

  library:CreateToggle(page, "Beast Power Timer V2", false, function(p41)
    local function f31(p42)
      local character11 = p42.Character

      if character11 then
        local humanoidRootPart5
        humanoidRootPart5 = character11:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart5 then
          local beastPowerBillboard
          beastPowerBillboard = humanoidRootPart5:FindFirstChild("BeastPowerBillboard")

          if not beastPowerBillboard then
            beastPowerBillboard = Instance.new("BillboardGui")
            beastPowerBillboard.Name = "BeastPowerBillboard"
            beastPowerBillboard.Size = UDim2.new(2, 0, 1, 0)
            beastPowerBillboard.StudsOffset = Vector3.new(0, 3, 0)
            beastPowerBillboard.AlwaysOnTop = true
            beastPowerBillboard.MaxDistance = math.huge
            beastPowerBillboard.LightInfluence = 1

            local beastPowerLabel
            beastPowerLabel = Instance.new("TextLabel")
            beastPowerLabel.Name = "BeastPowerLabel"
            beastPowerLabel.Size = UDim2.new(1, 0, 1, 0)
            beastPowerLabel.BackgroundTransparency = 1
            beastPowerLabel.Font = Enum.Font.Arcade
            beastPowerLabel.TextSize = 20
            beastPowerLabel.Text = ""
            beastPowerLabel.TextStrokeTransparency = 0.5
            beastPowerLabel.TextColor3 = Color3.new(1, 1, 1)
            beastPowerLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
            beastPowerLabel.Parent = beastPowerBillboard

            beastPowerBillboard.Parent = humanoidRootPart5
          end

          return beastPowerBillboard.BeastPowerLabel
        else
          ::L8402407::
          return nil
        end
      else
        goto L8402407
      end
    end

    local v482 = p41
    local v483 = f31
    local v484, v485

    if p41 then
      v481 = (task.spawn(function()
        local v486

        while p41 do
          for i19 = 1, #getPlayers do
            local v487
            v487 = getPlayers[i19]

            if v487 ~= localPlayer then
              local v488
              v488 = f31(v487)

              if v488 then
                local character12
                character12 = v487.Character

                local beastPowers2
                beastPowers2 = character12

                if character12 then
                  do
                  end

                  beastPowers2 = v487.Character:FindFirstChild("BeastPowers")
                end

                local v489
                v489 = beastPowers2

                if v489 then
                  local numberValue
                  numberValue = v489:FindFirstChildOfClass("NumberValue")

                  if numberValue then
                    local v490
                    v490 = (tostring((math.round(numberValue.Value * 100)))) .. "%"

                    if v488.Text ~= v490 then
                      v488.Text = v490
                    end
                  else
                    if v488.Text ~= "" then
                      v488.Text = ""
                    end
                  end
                else
                  if v488.Text ~= "" then
                    v488.Text = ""
                  end
                end
              end
            end
          end

          task.wait(0.3)
        end

        return
      end))
    else
      if v481 then
        task.cancel(v481)
        v481 = nil
      end

      for i20 = 1, #getPlayers do
        local v491
        v491 = getPlayers[i20]

        local character13
        character13 = v491.Character

        local humanoidRootPart6
        humanoidRootPart6 = character13

        if character13 then
          do
          end

          humanoidRootPart6 = v491.Character:FindFirstChild("HumanoidRootPart")
        end

        if humanoidRootPart6 then
          do
          end

          local beastPowerBillboard2
          beastPowerBillboard2 = v491.Character.HumanoidRootPart:FindFirstChild("BeastPowerBillboard")

          if beastPowerBillboard2 then
            beastPowerBillboard2:Destroy()
          end
        end
      end
    end

    return
  end)

  local v492, v493

  library:CreateToggle(page, "Beast Spawn Timer", false, function(p43)
    local v494, v495, timerLabel4, uiStroke5, tweenInfo, tweenInfo2, f32, f33, f34, f35, v496,
      f36

    if p43 then
      v35 = true

      local v497
      v497 = coreGui

      if (coreGui:FindFirstChild("ElegantBeastTimer")) then
        do
        end

        coreGui.ElegantBeastTimer:Destroy()
      end

      local elegantBeastTimer
      elegantBeastTimer = Instance.new("ScreenGui")
      elegantBeastTimer.Name = "ElegantBeastTimer"
      elegantBeastTimer.DisplayOrder = 999

      timerLabel4 = (Instance.new("TextLabel"))
      timerLabel4.Name = "TimerLabel"
      timerLabel4.Size = UDim2.new(0, 400, 0, 50)
      timerLabel4.Position = UDim2.new(0.5, 0, 0.8, 0)
      timerLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
      timerLabel4.BackgroundTransparency = 1
      timerLabel4.Font = Enum.Font.GothamBlack
      timerLabel4.TextSize = 26
      timerLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
      timerLabel4.TextTransparency = 1
      timerLabel4.Text = ""
      timerLabel4.Parent = elegantBeastTimer

      uiStroke5 = (Instance.new("UIStroke"))
      uiStroke5.Color = Color3.fromRGB(0, 0, 0)
      uiStroke5.Thickness = 2
      uiStroke5.Transparency = 1
      uiStroke5.Parent = timerLabel4

      elegantBeastTimer.Parent = coreGui
      tweenInfo = (TweenInfo.new(0.8, Enum.EasingStyle.Sine))
      tweenInfo2 = (TweenInfo.new(0.5, Enum.EasingStyle.Linear))

      function f32()
        local v498 = tweenService
        local create = tweenService:Create(timerLabel4, tweenInfo, { TextTransparency = 0 })
        local v499
        create:Play()
        local v500 = tweenService

        do
        end

        ;(tweenService:Create(uiStroke5, tweenInfo, { Transparency = 0.3 })):Play()
        return
      end

      function f33()
        local v501 = tweenService
        local create2 = tweenService:Create(timerLabel4, tweenInfo, { TextTransparency = 1 })
        local v502
        create2:Play()
        local v503 = tweenService

        do
        end

        ;(tweenService:Create(uiStroke5, tweenInfo, { Transparency = 1 })):Play()
        return
      end

      function f34(textColor32)
        local v504 = tweenService

        do
        end

        ;(tweenService:Create(timerLabel4, tweenInfo2, { TextColor3 = textColor32 })):Play()
        return
      end

      function f35()
        local v505 = workspace

        for v506, v507 in v3(workspace:GetChildren()) do
          local model3
          model3 = v507:IsA("Model")

          local v508
          v508 = model3

          do
          end

          if model3 or v507:IsA("Folder") then
            local computerTable
            computerTable = v507:FindFirstChild("ComputerTable")

            local v509
            v509 = computerTable

            do
            end

            if computerTable or v507:FindFirstChild("FreezePod") then
              return true
            else
              ::L12135406::
            end
          else
            goto L12135406
          end
        end

        return false
      end

      v496 = false

      function f36()
        local v510 = localPlayer
        local tempPlayerStatsModule4 = localPlayer:FindFirstChild("TempPlayerStatsModule")
        local v511, v512, v513, health, v514, v515

        if not tempPlayerStatsModule4 then
          return
        else
          local isBeast
          isBeast = tempPlayerStatsModule4:FindFirstChild("IsBeast")

          do
          end

          if isBeast and isBeast.Value then
            return
          else
            health = (tempPlayerStatsModule4:FindFirstChild("Health"))

            do
            end

            do
            end

            if not health or health.Value <= 0 then
              return
            else
              f32()
              timerLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
              v514 = (os.clock())
              v515 = false

              v493 = (task.spawn(function()
                local v516, v517, v518, v519, v520, v521, v522

                while true do
                  do
                  end

                  do
                  end

                  if v35 and v496 then
                    local v523
                    v523 = health

                    do
                    end

                    if not (health and health.Value > 0) then
                      f33()
                      break
                    else
                      do
                      end

                      do
                      end

                      if waitForChild and waitForChild.Value == true then
                        if timerLabel4.Text ~= "The Beast has been released!" then
                          timerLabel4.Text = "The Beast has been released!"
                        end

                        f34(Color3.fromRGB(255, 255, 255))
                        task.delay(3, f33)
                        break
                      else
                        local v524
                        v524 = 15 - ((os.clock()) - v514)

                        if v524 <= 0 then
                          if timerLabel4.Text ~= "Beast Spawns In: 0.0" then
                            timerLabel4.Text = "Beast Spawns In: 0.0"
                          end
                        else
                          local v525
                          v525 = string.format("Beast Spawns In: %.1f", v524)

                          if timerLabel4.Text ~= v525 then
                            timerLabel4.Text = v525
                          end

                          do
                          end

                          do
                          end

                          if v524 <= 5 and not v515 then
                            v515 = true
                            f34(Color3.fromRGB(255, 85, 85))
                          end
                        end

                        task.wait(0.1)
                      end
                    end
                  else
                    break
                  end
                end

                return
              end))

              return
            end
          end
        end
      end

      v492 = (task.spawn(function()
        local v526 = "LOBBY"
        local v527, v528, v529, v530, v531

        while v35 do
          v496 = (f35())

          local v532
          v532 = localPlayer

          local tempPlayerStatsModule5
          tempPlayerStatsModule5 = localPlayer:FindFirstChild("TempPlayerStatsModule")

          local health2
          health2 = tempPlayerStatsModule5
          health2 = tempPlayerStatsModule5 and tempPlayerStatsModule5:FindFirstChild("Health")

          do
          end

          local v533
          v533 = health2 and health2.Value > 0 and v496

          do
          end

          do
          end

          local value2
          value2 = waitForChild and waitForChild.Value or false

          if not v533 then
            v526 = "LOBBY"
          else
            do
            end

            if v533 and not value2 then
              if v526 ~= "CAGE" then
                v526 = "CAGE"
                f36()
              end
            else
              do
              end

              if v533 and value2 then
                v526 = "PLAYING"
              end
            end
          end

          task.wait(0.2)
        end

        return
      end))
    else
      v35 = false

      if v493 then
        task.cancel(v493)
        v493 = nil
      end

      if v492 then
        task.cancel(v492)
        v492 = nil
      end

      local v534
      v534 = coreGui

      if (coreGui:FindFirstChild("ElegantBeastTimer")) then
        do
        end

        coreGui.ElegantBeastTimer:Destroy()
      end
    end

    return
  end)

  library:CreateToggle(page, "Life Timer", false, function(p44)
    local v535 = p44
    local v536, v537, v538, v539, v540, v541, v542
    lifeActive = p44
    local color8, color9, color10, f37, f38, f39, f40, f41, f42, f43, f44, f45, f46, f47

    if p44 then
      color8 = (Color3.fromRGB(0, 195, 255))
      color9 = (Color3.fromRGB(151, 0, 0))
      color10 = (Color3.new(0, 0, 0))

      function f37(p45, p46, p47)
        local v543 = p47
        local v544 = p46
        local v545 = p45

        return Color3.new(
          p45.R + (p46.R - p45.R) * p47, p45.G + (p46.G - p45.G) * p47,
          p45.B + (p46.B - p45.B) * p47
        )
      end

      function f38()
        local v546 = players
        local getPlayers6 = players:GetPlayers()
        local v547 = #getPlayers6

        for i21 = 1, v547 do
          local v548
          v548 = getPlayers6[i21]

          local character14
          character14 = v548.Character

          local v549
          v549 = character14

          do
          end

          if character14 and character14:FindFirstChild("BeastPowers") then
            return v548
          end
        end

        return nil
      end

      function f39(p48)
        local v550 = p48
        local tempPlayerStatsModule6 = p48:FindFirstChild("TempPlayerStatsModule")
        local v551 = tempPlayerStatsModule6

        do
        end

        return tempPlayerStatsModule6 and tempPlayerStatsModule6:FindFirstChild("Captured")
      end

      function f40(p49)
        local v552 = p49
        local tempPlayerStatsModule7 = p49:FindFirstChild("TempPlayerStatsModule")
        local v553

        if not tempPlayerStatsModule7 then
          return 0
        else
          local v554
          v554 = f39(p49)

          do
          end

          if v554 and v554.Value then
            local actionProgress3
            actionProgress3 = tempPlayerStatsModule7:FindFirstChild("ActionProgress")

            if actionProgress3 then
              return (1 - actionProgress3.Value) * 100
            else
              ::L494540::
              return 0
            end
          else
            local health3
            health3 = tempPlayerStatsModule7:FindFirstChild("Health")

            if health3 then
              return health3.Value
            else
              goto L494540
            end
          end
        end
      end

      function f41(p50)
        local v555 = p50
        local tempPlayerStatsModule8 = p50:FindFirstChild("TempPlayerStatsModule")
        local v556

        if not tempPlayerStatsModule8 then
          return 0
        else
          local v557
          v557 = f39(p50)

          do
          end

          if v557 and v557.Value then
            local actionProgress4
            actionProgress4 = tempPlayerStatsModule8:FindFirstChild("ActionProgress")

            if actionProgress4 then
              return (1 - actionProgress4.Value) * 50
            else
              ::L6010180::
              return 0
            end
          else
            local health4
            health4 = tempPlayerStatsModule8:FindFirstChild("Health")

            if health4 then
              return health4.Value * 0.5
            else
              goto L6010180
            end
          end
        end
      end

      function f42(p51)
        local v558 = p51

        if p51 >= 50 then
          return f37(color8, color9, (1 - (p51 - 50) / 50) * 0.5)
        else
          return f37(color8, color9, 0.5 + (1 - p51 / 50) * 0.5)
        end
      end

      function f43(p52, p53)
        local v559 = p52
        local v560

        if v45[p52] then
          return
        else
          local v561
          v561 = f38()

          do
          end

          if v561 and v561 == p52 then
            return
          else
            local studsOffset, v562
            v562, studsOffset = f2(p52.Character, v48)

            if not v562 then
              return
            else
              local healthTimerUI
              healthTimerUI = Instance.new("BillboardGui")
              healthTimerUI.Name = "HealthTimerUI"
              healthTimerUI.AlwaysOnTop = true
              healthTimerUI.Size = UDim2.new(0, 100, 0, 30)
              healthTimerUI.StudsOffset = studsOffset
              healthTimerUI.LightInfluence = 1
              healthTimerUI.Parent = v562

              local healthLabel
              healthLabel = Instance.new("TextLabel")
              healthLabel.Name = "HealthLabel"
              healthLabel.Size = UDim2.new(1, 0, 1, 0)
              healthLabel.BackgroundTransparency = 1
              healthLabel.Font = Enum.Font.GothamBold
              healthLabel.TextSize = 18
              healthLabel.Text = ""
              healthLabel.TextColor3 = color8
              healthLabel.TextStrokeTransparency = 0
              healthLabel.TextStrokeColor3 = color10
              healthLabel.Parent = healthTimerUI

              v45[p52] = { Billboard = healthTimerUI, HealthLabel = healthLabel }
              return
            end
          end
        end
      end

      function f44(p54)
        local v563 = p54
        local v564 = v45[p54]
        local v565

        if not v564 then
          return
        else
          do
          end

          local textColor33
          textColor33 = f42((f40(p54)))

          local v566
          v566 = f41(p54)

          local v567
          v567 = string.format("%.3fs", v566)

          v564.HealthLabel.TextColor3 = textColor33
          v564.HealthLabel.Text = v567

          return
        end
      end

      function f45(p55)
        local v568 = p55
        local v569, v570, v571, v572, v573

        if v46[p55] then
          local v574
          v574 = v46[p55]

          if v574.ActionProgressConnection then
            do
            end

            v574.ActionProgressConnection:Disconnect()
          end

          if v574.HealthConnection then
            do
            end

            v574.HealthConnection:Disconnect()
          end

          if v574.CapturedConnection then
            do
            end

            v574.CapturedConnection:Disconnect()
          end

          v46[p55] = nil
        end

        if v45[p55] then
          local v575
          v575 = v45[p55]

          do
          end

          if v575 and v575.Billboard then
            do
            end

            v575.Billboard:Destroy()
          end

          v45[p55] = nil
        end

        v47[p55] = nil
        return
      end

      function f46(p56)
        local v576 = p56
        local v577, v578, f48, f49

        if p56 == localPlayer then
          return
        else
          f45(p56)

          function f48(p57)
            local v579 = p57
            local character15 = p56.Character
            local v580, v581, v582

            if not character15 then
              return
            else
              local head4
              head4 = character15:FindFirstChild("Head")

              if not head4 then
                return
              else
                local waitForChild8
                waitForChild8 = p57:WaitForChild("ActionProgress", 5)

                local v583
                v583 = not waitForChild8

                local waitForChild9
                waitForChild9 = p57:WaitForChild("Health", 5)

                local v584
                v584 = f39(p56)

                do
                end

                if v583 or not waitForChild9 then
                  return
                else
                  f43(p56, head4)
                  local 

                  do
                  end

                  do
                  end

                  local connect11

                  connect11 = waitForChild8.Changed:Connect(function()
                    f44(p56)
                    return
                  end)

                  do
                  end

                  v46[p56] = {
                    ActionProgressConnection = connect11,
                    HealthConnection = (waitForChild9.Changed:Connect(function()
                      f44(p56)
                      return
                    end)),
                  }

                  if v584 then
                    local changed2
                    changed2 = v584.Changed

                    v46[p56].CapturedConnection = changed2:Connect(function(p58)
                      v47[p56] = p58
                      f44(p56)
                      return
                    end)

                    v47[p56] = v584.Value
                  end

                  f44(p56)
                  return
                end
              end
            end
          end

          function f49(p59)
            if not p59 then
              return
            else
              local v585
              v585 = p56

              local findFirstChild5
              findFirstChild5 = p56:FindFirstChild("TempPlayerStatsModule", true)

              if findFirstChild5 then
                task.spawn(f48, findFirstChild5)
              end

              return
            end
          end

          local childAdded
          childAdded = p56.ChildAdded

          do
          end

          childAdded:Connect(function(p60)
            if p60.Name == "TempPlayerStatsModule" then
              f49(p56.Character)
            end

            return
          end)

          local characterAdded
          characterAdded = p56.CharacterAdded

          do
          end

          characterAdded:Connect(function(p61)
            task.wait(0.5)
            f49(p61)
            return
          end)

          f49(p56.Character)
          return
        end
      end

      function f47(p62)
        local v586 = p62

        if p62 == localPlayer then
          return
        else
          local character16
          character16 = p62.Character

          if character16 then
            local head5
            head5 = character16:FindFirstChild("Head")

            if head5 then
              if not v45[p62] then
                f43(p62, head5)
              else
                f44(p62)
              end
            end
          end

          return
        end
      end

      local v587
      v587 = players

      local getPlayers7
      getPlayers7 = players:GetPlayers()

      for i22 = 1, #getPlayers7 do
        if getPlayers7[i22] ~= localPlayer then
          task.spawn(f46, getPlayers7[i22])
        end
      end

      local playerAdded2
      playerAdded2 = players.PlayerAdded

      do
      end

      local connect12

      connect12 = playerAdded2:Connect(function(p63)
        local v588 = p63

        if p63 ~= localPlayer then
          task.spawn(f46, p63)
        end

        return
      end)

      table.insert(v10, connect12)

      do
      end

      local connect13
      connect13 = players.PlayerRemoving:Connect(f45)

      table.insert(v10, connect13)
      local 

      do
      end

      local v589

      v589 = task.spawn(function()
        while lifeActive do
          local v590
          v590 = players

          local getPlayers8
          getPlayers8 = players:GetPlayers()

          for i23 = 1, #getPlayers8 do
            f47(getPlayers8[i23])
          end

          task.wait(1)
        end

        return
      end)

      table.insert(v10, v589)
    else
      for v591, v592 in v4(v46) do
        if v592.ActionProgressConnection then
          do
          end

          v592.ActionProgressConnection:Disconnect()
        end

        if v592.HealthConnection then
          do
          end

          v592.HealthConnection:Disconnect()
        end

        if v592.CapturedConnection then
          do
          end

          v592.CapturedConnection:Disconnect()
        end
      end

      for v593, v594 in v4(v45) do
        do
        end

        if v594 and v594.Billboard then
          do
          end

          v594.Billboard:Destroy()
        end
      end

      for v595, v596 in v3(v10) do
        if (v5(v596)) == "thread" then
          task.cancel(v596)
        else
          v596:Disconnect()
        end
      end

      table.clear(v46)
      table.clear(v45)
      table.clear(v47)
      table.clear(v10)
    end

    return
  end)

  library:CreateSection(page, "Progress Settings")

  library:CreateDropdown(page, "PC Progress Design", { "Default", "Style 1", "Style 2" }, "Default", function(p64)
    v27 = p64
    local v597 = workspace

    for v598, v599 in v3(workspace:GetDescendants()) do
      local v600
      v600 = v599.Name == "ProgressBar"

      local v601
      v601 = v600

      do
      end

      if v600 and v599:IsA("BillboardGui") then
        v599:Destroy()
      end
    end

    table.clear(v26)
    return
  end)

  library:CreateDropdown(page, "Life Timer Origin", { "Head", "Torso", "Inferior" }, "Head", function(p65)
    local v602 = p65
    local v603, v604
    v48 = p65

    for v605, v606 in v4(v45) do
      do
      end

      do
      end

      if v605.Character and v606.Billboard then
        local v607, studsOffset2
        v607, studsOffset2 = f2(v605.Character, p65)

        if v607 then
          v606.Billboard.Parent = v607
          v606.Billboard.StudsOffset = studsOffset2
        end
      end
    end

    return
  end)

  library:CreateToggle(page, "Hide Head GetUp", false, function(p66)
    local v608 = p66
    local v609
    v44 = p66
    local v610 = players

    for v611, v612 in v3(players:GetPlayers()) do
      if v612.Character then
        do
        end

        local head6
        head6 = v612.Character:FindFirstChild("Head")

        local v613
        v613 = head6

        do
        end

        local ragdollCountdown4
        ragdollCountdown4 = head6 and head6:FindFirstChild("RagdollCountdown")

        if ragdollCountdown4 then
          ragdollCountdown4.Enabled = not p66
        end
      end
    end

    return
  end)

  library:CreateToggle(page, "WalkSpeed Lateral", false, function(p67)
    local v614 = p67
    local v615
    v32 = p67

    if not p67 then
      if speedListGui then
        do
        end

        speedListGui:Destroy()
        speedListGui = nil
      end

      table.clear(v33)
    end

    return
  end)

  library:CreateSlider(page, "Door progress size", 10, 200, 70, function(p68)
    v38 = p68 / 100

    for v616, v617 in v3(v36) do
      local billboardGui4
      billboardGui4 = v617:FindFirstChild("BillboardGui")

      if billboardGui4 then
        local progressBox3
        progressBox3 = billboardGui4:FindFirstChild("ProgressBox")

        if progressBox3 then
          progressBox3.Size = UDim2.new(v38, 0, v38 * 0.114, 0)
        end
      end
    end

    return
  end)

  library:CreateSection(page, "Color Settings")

  library:CreateColorPicker(page, "Progress Door Text Color", (Color3.fromRGB(133, 88, 0)), function(p69)
    local v618 = p69
    color = p69

    for v619, v620 in v3(v36) do
      local billboardGui5
      billboardGui5 = v620:FindFirstChild("BillboardGui")

      if billboardGui5 then
        local percentageBox3
        percentageBox3 = billboardGui5:FindFirstChild("PercentageBox")

        local playerNameLabel4
        playerNameLabel4 = billboardGui5:FindFirstChild("PlayerNameLabel")

        if percentageBox3 then
          percentageBox3.TextColor3 = p69
        end

        if playerNameLabel4 then
          playerNameLabel4.TextColor3 = p69
        end
      end
    end

    return
  end)

  library:CreateColorPicker(page, "Progress Door Fill Color", (Color3.fromRGB(133, 88, 0)), function(p70)
    local v621 = p70
    color2 = p70

    for v622, v623 in v3(v36) do
      local billboardGui6
      billboardGui6 = v623:FindFirstChild("BillboardGui")

      if billboardGui6 then
        local progressBox4
        progressBox4 = billboardGui6:FindFirstChild("ProgressBox")

        local v624
        v624 = progressBox4

        do
        end

        local progressFill3
        progressFill3 = progressBox4 and progressBox4:FindFirstChild("ProgressFill")

        if progressFill3 then
          progressFill3.BackgroundColor3 = p70
        end
      end
    end

    return
  end)

  library:CreateColorPicker(page, "Getup Not Hit Color", (Color3.fromRGB(255, 0, 0)), function(p71)
    color3 = p71
    return
  end)

  library:CreateColorPicker(page, "Getup Hit Color", (Color3.fromRGB(34, 255, 0)), function(p72)
    color4 = p72
    return
  end)

  task.defer(function()
    local v625, v626, v627, v628

    if not touchEnabled then
      return
    else
      local v629

      v629 = {
        "Progress Door Text Color", "Progress Door Fill Color", "Getup Not Hit Color",
        "Getup Hit Color",
      }

      for i24 = 1, 20 do
        local v630
        v630 = true

        for v631, v632 in v3(v629) do
          local v633
          v633 = false

          local v634
          v634 = page

          for v635, v636 in v3(page:GetDescendants()) do
            do
            end

            do
            end

            if (v636:IsA("TextLabel")) and v636.Text == v632 then
              local parent4
              parent4 = v636.Parent

              local v637
              v637 = parent4

              do
              end

              if parent4 and parent4:IsA("TextButton") then
                local parent5
                parent5 = parent4.Parent

                local v638
                v638 = parent5

                do
                end

                if parent5 and parent5:IsA("Frame") then
                  for v639, v640 in v3(parent5:GetChildren()) do
                    do
                    end

                    do
                    end

                    if (v640:IsA("Frame")) and v640 ~= parent4 then
                      local v641
                      v641 = {}

                      for v642, v643 in v3(v640:GetChildren()) do
                        if (v643:IsA("ImageButton")) then
                          table.insert(v641, v643)
                        end
                      end

                      if #v641 >= 2 then
                        local v644
                        v644 = v641[1]

                        local v645
                        v645 = v641[2]

                        if v644.Position.X.Offset > v645.Position.X.Offset then
                          local v646
                          v646 = v644

                          v644 = v645
                          v645 = v646
                        end

                        v644.Size = UDim2.new(0, 110, 0, 90)
                        v644.Position = UDim2.new(0, 5, 0, 10)

                        v645.Size = UDim2.new(0, 15, 0, 90)
                        v645.Position = UDim2.new(0, 122, 0, 10)

                        v633 = true
                      end
                    end
                  end
                end
              end
            end
          end

          if not v633 then
            v630 = false
          end
        end

        if v630 then
          break
        else
          task.wait(0.2)
        end
      end

      return
    end
  end)

  return
end
