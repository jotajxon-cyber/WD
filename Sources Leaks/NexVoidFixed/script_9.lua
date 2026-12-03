-- This file was generated https://discord.gg/FkvN8UrXzt

do
end

return function(p1)
  local v1 = p1
  local library = p1.Library
  local page = p1.Page
  local v2 = p1.Workspace
  local players = p1.Players
  local localPlayer = p1.LocalPlayer
  local runService = p1.RunService
  local userInputService = p1.UserInputService
  local replicatedStorage = p1.ReplicatedStorage
  local coreGui = p1.CoreGui

  do
  end

  local collectionService = (game:GetService("CollectionService"))

  do
  end

  local tweenService = (game:GetService("TweenService"))
  local currentCamera = v2.CurrentCamera
  local spawn = task.spawn
  local wait = task.wait
  local cancel = task.cancel
  local delay = task.delay
  local new = Vector3.new
  local new2 = CFrame.new
  local v3 = pairs
  local v4 = pcall
  local clock = os.clock
  local v5 = false
  local v6 = 50
  local v7 = false
  local v8 = 120
  local v9 = {}
  local v10 = false
  local v11 = 16
  local v12 = {}
  local v13 = false
  local v14 = false
  local v15 = 2
  local v16 = 2
  local v17 = 2
  local v18 = (new(2, 2, 2))
  local v19 = false
  local v20 = false
  local v21 = 15
  local v22 = 10
  local v23 = 15
  local v24 = false
  local v25 = false
  local v26 = false
  local v27 = false
  local v28 = false
  local v29 = false
  local v30 = "Crawl"
  local v31 = 0.3
  local v32 = false
  local v33 = {}
  local v34 = {}
  local v35 = false
  local v36 = false
  local v37 = false
  local v38 = 0
  local walkSpeed = 17
  local v39 = false
  local v40 = "All"
  local v41 = false
  local v42 = false
  local v43 = false
  local v44 = 0
  local v45 = "F"
  local cframe = (CFrame.Angles(0, 1.0471975511966, 0))
  local overlapParams = (OverlapParams.new())
  local v46
  overlapParams.FilterType = Enum.RaycastFilterType.Exclude

  local raycastParams = (RaycastParams.new())
  raycastParams.FilterType = Enum.RaycastFilterType.Exclude

  local v47, waitForChild, waitForChild2, waitForChild3, waitForChild4

  local function f1(p2)
    local v48 = p2
    local v49, v50
    v47 = p2
    waitForChild = (p2:WaitForChild("Humanoid", 10))
    waitForChild2 = (p2:WaitForChild("HumanoidRootPart", 10))
    waitForChild3 = (p2:WaitForChild("BeastPowers", 10))
    local v51 = localPlayer
    waitForChild4 = (localPlayer:WaitForChild("TempPlayerStatsModule", 10))
    overlapParams.FilterDescendantsInstances = { p2 }
    raycastParams.FilterDescendantsInstances = { p2 }

    if v32 then
      v35 = false
      fullStopAutoHit()
    end

    do
    end

    do
    end

    if v25 and waitForChild then
      local v52
      v52 = waitForChild

      waitForChild:SetStateEnabled(Enum.HumanoidStateType.Physics, false)

      local v53
      v53 = waitForChild

      waitForChild:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

      local v54
      v54 = waitForChild

      waitForChild:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
    end

    return
  end

  if localPlayer.Character then
    spawn(f1, localPlayer.Character)
  end

  do
  end

  localPlayer.CharacterAdded:Connect(f1)

  local function f2(p3)
    local v55 = p3
    local v56, v57

    if not p3 then
      return false
    else
      local v58
      v58 = waitForChild3

      local v59
      v59 = v58

      if not v58 then
        local hammer
        hammer = p3:FindFirstChild("Hammer")

        local team
        team = hammer

        if not hammer then
          do
          end

          do
          end

          team = localPlayer.Team and localPlayer.Team.Name == "Beast"
        end

        v59 = team
      end

      return v59
    end
  end

  local connect

  local function f3(p4)
    local v60 = p4
    local v61, v62, v63

    if connect then
      do
      end

      connect:Disconnect()
      connect = nil
    end

    if not waitForChild then
      return
    else
      do
      end

      do
      end

      connect = ((waitForChild:GetPropertyChangedSignal("WalkSpeed")):Connect(function()
        do
        end

        do
        end

        if v24 and f2(p4) then
          if waitForChild.WalkSpeed < 16 then
            waitForChild.WalkSpeed = 16.5
          end
        end

        return
      end))

      return
    end
  end

  local userGameSettings

  local function f4()
    if not waitForChild then
      return
    else
      local currentCamera2
      currentCamera2 = v2.CurrentCamera

      if not userGameSettings then
        v4(function()
          do
          end

          userGameSettings = ((UserSettings()):GetService("UserGameSettings"))
          return
        end)
      end

      if userGameSettings then
        if userGameSettings.RotationType ~= Enum.RotationType.CameraRelative then
          v4(function()
            userGameSettings.RotationType = Enum.RotationType.CameraRelative
            return
          end)
        end
      end

      userInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

      local magnitude
      magnitude = (currentCamera2.Focus.Position - currentCamera2.CFrame.Position).Magnitude

      if magnitude > 1 then
        currentCamera2.CFrame = currentCamera2.CFrame * (new2(1.75, 0, 0))
        currentCamera2.Focus = currentCamera2.CFrame * (new2(0, 0, -magnitude))
      end

      return
    end
  end

  local function f5(p5)
    local v64 = p5

    if waitForChild then
      v9[p5] = {
        JumpPower = waitForChild.JumpPower,
        UseJumpPower = waitForChild.UseJumpPower,
        JumpHeight = waitForChild.JumpHeight,
      }
    end

    return
  end

  local function f6(p6)
    local v65 = waitForChild
    local v66 = p6

    do
    end

    if v65 and v9[p6] then
      waitForChild.UseJumpPower = v9[p6].UseJumpPower
      waitForChild.JumpPower = v9[p6].JumpPower
      waitForChild.JumpHeight = v9[p6].JumpHeight
    end

    return
  end

  local function f7(p7)
    local v67 = p7

    if waitForChild then
      v12[p7] = waitForChild.WalkSpeed
    end

    return
  end

  local function f8(p8)
    local v68 = p8

    do
    end

    do
    end

    if waitForChild and v12[p8] then
      waitForChild.WalkSpeed = v12[p8]
    end

    return
  end

  local v69

  local function f9()
    local v70 = v69
    local v71 = v70
    local v72, v73, v74, v75

    if v70 then
      local parent
      parent = v69.Parent

      local isDescendantOf
      isDescendantOf = parent

      if parent then
        do
        end

        isDescendantOf = v69:IsDescendantOf(workspace)
      end

      v71 = isDescendantOf
    end

    if v71 then
      return v69
    else
      local v76
      v76 = players

      local getPlayers
      getPlayers = players:GetPlayers()

      for i = 1, #getPlayers do
        local v77
        v77 = getPlayers[i]

        do
        end

        do
        end

        if v77 ~= localPlayer and v77.Character then
          do
          end

          local hammer2
          hammer2 = v77.Character:FindFirstChild("Hammer")

          if hammer2 then
            local findFirstChild
            findFirstChild = hammer2:FindFirstChild("HammerEvent", true)

            if findFirstChild then
              v69 = findFirstChild
              return findFirstChild
            else
            end
          else
          end
        else
        end
      end

      return nil
    end
  end

  local function f10()
    v18 = (new(v15, v16, v17))
    return
  end

  local function f11()
    local v78 = v14 and 0.6 or 1
    local v79 = players
    local getPlayers2 = players:GetPlayers()
    local v80 = #getPlayers2

    for j = 1, v80 do
      local v81
      v81 = getPlayers2[j]

      if v81 ~= localPlayer then
        local character
        character = v81.Character

        local v82
        v82 = character

        do
        end

        local humanoidRootPart
        humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart then
          if humanoidRootPart.Size ~= v18 then
            humanoidRootPart.Size = v18
          end

          if humanoidRootPart.Transparency ~= v78 then
            humanoidRootPart.Transparency = v78
          end

          if humanoidRootPart.CanCollide then
            humanoidRootPart.CanCollide = false
          end
        end
      end
    end

    return
  end

  local function f12()
    local v83, v84

    if not waitForChild2 then
      return nil
    else
      local huge
      huge = math.huge

      local v85
      v85 = nil

      local v86

      v86 = {
        v4(function()
          local v87 = collectionService
          return collectionService:GetTagged("LOCKER")
        end),
      }

      local v88
      v88 = v86[2]

      do
      end

      do
      end

      if not v86[1] or not v88 then
        return nil
      else
        local v89
        v89 = #v88

        local position
        position = waitForChild2.Position

        for k = 1, v89 do
          local v90
          v90 = v88[k]

          if (v90:IsA("Model")) then
            local magnitude2
            magnitude2 = ((v90:GetPivot()).Position - position).Magnitude

            if magnitude2 < huge then
              huge = magnitude2
              v85 = v90
            end
          end
        end

        return v85
      end
    end
  end

  local function f13(p9, p10, p11)
    local v91 = p9
    local v92 = p11
    local v93 = localPlayer
    local v94 = p10
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    local v95, v96, v97, v98, v99, v100, v101, instance, tweenInfo

    if not playerGui then
      return
    else
      local notifyGui
      notifyGui = playerGui:FindFirstChild("NotifyGui")

      if not notifyGui then
        local notifyGui2
        notifyGui2 = Instance.new("ScreenGui", playerGui)
        notifyGui2.Name = "NotifyGui"

        notifyGui = notifyGui2
      end

      local v102
      v102 = p11 or 3

      instance = (Instance.new("ImageLabel", notifyGui))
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
      instance3.Text = p9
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
      instance4.Text = p10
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

      do
      end

      local new3
      new3 = TweenInfo.new

      do
      end

      do
      end

      local quint
      quint = Enum.EasingStyle.Quint

      do
      end

      do
      end

      do
      end

      local v103
      v103 = new3(0.35, quint, Enum.EasingDirection.Out)

      tweenInfo = (TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In))

      local v104
      v104 = tweenService

      do
      end

      ;(tweenService:Create(instance, v103, { Position = (UDim2.new(1, -20, 1, -25)) })):Play()

      local v105
      v105 = tweenService

      local create

      create = tweenService:Create(instance6, (TweenInfo.new(v102, Enum.EasingStyle.Linear)), {
        Size = (UDim2.new(0, 0, 1, 0)),
      })


      do
      end

      create:Play()

      delay(v102, function()
        local v106 = tweenService

        local create2 = tweenService:Create(instance, tweenInfo, {
          Position = (UDim2.new(1, 300, 1, -25)),
        })

        create2:Play()

        wait(0.35)
        local v107 = instance
        instance:Destroy()
        return
      end)

      return
    end
  end

  local soundHitWall, loadAnimation

  local function f14()
    do
    end

    local isPlaying = soundHitWall and soundHitWall.IsPlaying
    local v108, v109, v110, v111

    if isPlaying then
      do
      end

      soundHitWall:Stop()
    end

    do
    end

    do
    end

    if loadAnimation and loadAnimation.IsPlaying then
      do
      end

      loadAnimation:Stop()
    end

    v36 = false
    v37 = false

    table.clear(v33)
    table.clear(v34)

    return
  end

  local hammer3, handle, soundHitPlayer, hitPlayerAnimation

  local function f15()
    do
    end

    local v112 = not v47 or not waitForChild
    local v113, v114

    if v112 then
      return false
    else
      do
      end

      local animator
      animator = waitForChild:FindFirstChildOfClass("Animator")

      local v115
      v115 = animator

      do
      end

      local instance7
      instance7 = animator or Instance.new("Animator", waitForChild)

      if not instance7 then
        return false
      else
        do
        end

        hammer3 = (v47:FindFirstChild("Hammer"))

        if not hammer3 then
          return false
        else
          local v116
          v116 = hammer3

          handle = (hammer3:FindFirstChild("Handle"))

          if not hammer3 then
            return false
          else
            local v117
            v117 = handle

            soundHitPlayer = (handle:FindFirstChild("SoundHitPlayer"))

            local v118
            v118 = handle

            soundHitWall = (handle:FindFirstChild("SoundHitWall"))

            if soundHitWall then
              soundHitWall.Looped = true
            end

            local v119
            v119 = hammer3

            local animation
            animation = hammer3:FindFirstChildWhichIsA("Animation")

            if animation then
              local animation2
              animation2 = Instance.new("Animation")
              animation2.AnimationId = animation.AnimationId

              loadAnimation = (instance7:LoadAnimation(animation2))
              loadAnimation.Looped = true
            end

            local v120
            v120 = hammer3

            hitPlayerAnimation = (hammer3:FindFirstChild("HitPlayerAnimation"))
            return true
          end
        end
      end
    end
  end

  local function f16()
    local v121 = not waitForChild
    local v122 = v121
    local v123, v124, v125, v126, v127, v128, v129

    if not v121 then
      do
      end

      do
      end

      v122 = v37 or not hitPlayerAnimation
    end

    if v122 then
      return
    else
      do
      end

      local animator2
      animator2 = waitForChild:FindFirstChildOfClass("Animator")

      if not animator2 then
        return
      else
        v37 = true

        do
        end

        do
        end

        if loadAnimation and loadAnimation.IsPlaying then
          do
          end

          loadAnimation:Stop()
        end

        local loadAnimation2
        loadAnimation2 = animator2:LoadAnimation(hitPlayerAnimation)
        loadAnimation2:Play()

        do
        end

        loadAnimation2.Stopped:Once(function()
          local v130
          v37 = false

          if loadAnimation then
            do
            end

            loadAnimation:Play()
          end

          return
        end)

        return
      end
    end
  end

  local function f17(p12)
    local v131 = p12
    local v132, v133, v134, v135, v136, v137, v138, v139, v140

    if not p12 then
      return
    else
      local v141
      v141 = v2

      if (v2:Raycast(p12.Position, p12.CFrame.LookVector * 2.5, raycastParams)) then
        if not v36 then
          v36 = true

          do
          end

          do
          end

          if loadAnimation and not v37 then
            do
            end

            loadAnimation:Play()
          end

          do
          end

          do
          end

          if soundHitWall and not soundHitWall.IsPlaying then
            do
            end

            soundHitWall:Play()
          end
        end
      else
        if v36 then
          v36 = false

          do
          end

          do
          end

          if soundHitWall and soundHitWall.IsPlaying then
            do
            end

            soundHitWall:Stop()
          end
        end
      end

      return
    end
  end

  local function f18()
    local cframe2 = currentCamera.CFrame
    currentCamera.CFrame = cframe2 * cframe
    wait(0.01)
    currentCamera.CFrame = cframe2
    return
  end

  library:CreateSection(page, "Survivor")

  library:CreateToggle(page, "Beast Untie Player", false, function(p13)
    local v142 = p13
    ;(getgenv()).BeastUntieLigado = p13

    if p13 then
      spawn(function()
        while (getgenv()).BeastUntieLigado do
          local v143 = (f9())

          local v144
          v144 = v143

          local remoteEvent
          remoteEvent = v143

          if v143 then
            local v145
            v145 = v143
            remoteEvent = v143:IsA("RemoteEvent")
          end

          if remoteEvent then
            v4(function()
              local v146 = v143
              v143:FireServer("HammerClick", true)
              return
            end)
          end

          wait(0.05)
        end

        return
      end)
    end

    return
  end)

  local v147

  library:CreateToggle(page, "Anti Ragdoll", false, function(p14)
    local v148 = p14
    local v149, v150, v151, v152, v153, v154
    v25 = p14

    if p14 then
      if waitForChild then
        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.Physics, false)

        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
      end

      v147 = (spawn(function()
        local v155, v156, v157, v158, v159, v160

        while v25 do
          wait(0.1)

          do
          end

          do
          end

          if waitForChild and waitForChild4 then
            do
            end

            local ragdoll
            ragdoll = waitForChild4:FindFirstChild("Ragdoll")

            do
            end

            if ragdoll and ragdoll.Value then
              do
              end

              waitForChild:ChangeState(Enum.HumanoidStateType.GettingUp)

              do
              end

              waitForChild:ChangeState(Enum.HumanoidStateType.Running)
            end
          end
        end

        return
      end))
    else
      if v147 then
        cancel(v147)
        v147 = nil
      end

      if waitForChild then
        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.Physics, true)

        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)

        do
        end

        waitForChild:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
      end
    end

    return
  end)

  library:CreateToggle(page, "Slow Beast", false, function(p15)
    local v161 = p15
    ;(getgenv()).SlowBeastLigado = p15

    if p15 then
      spawn(function()
        local function f19()
          local v162 = players
          local getPlayers3 = players:GetPlayers()
          local v163 = #getPlayers3
          local v164, v165, v166, v167

          for m = 1, v163 do
            local v168
            v168 = getPlayers3[m]

            do
            end

            do
            end

            if v168 ~= localPlayer and v168.Character then
              do
              end

              if (v168.Character:FindFirstChild("BeastPowers")) then
                do
                end

                return v168.Character:FindFirstChild("PowersEvent", true)
              else
              end
            else
            end
          end

          return nil
        end

        while (getgenv()).SlowBeastLigado do
          local v169 = (f19())

          local v170
          v170 = v169

          local remoteEvent2
          remoteEvent2 = v169

          if v169 then
            local v171
            v171 = v169
            remoteEvent2 = v169:IsA("RemoteEvent")
          end

          if remoteEvent2 then
            v4(function()
              local v172 = v169
              v169:FireServer("Jumped")
              return
            end)
          end

          wait(0.05)
        end

        return
      end)
    end

    return
  end)

  local v173, v174

  library:CreateToggle(page, "Slow Runner Beast", false, function(p16)
    local v175 = p16
    ;(getgenv()).SmartSlowBeastLigado = p16

    if p16 then
      spawn(function()
        local v176 = 100

        local function f20()
          local v177 = v173
          local v178 = v177
          local v179, v180, v181, v182, v183, v184

          if v177 then
            local parent2
            parent2 = v173.Parent

            local parent3
            parent3 = parent2

            if parent2 then
              do
              end

              do
              end

              parent3 = v174 and v174.Parent
            end

            v178 = parent3
          end

          if v178 then
            return v173, v174
          else
            local v185
            v185 = players

            local getPlayers4
            getPlayers4 = players:GetPlayers()

            for n = 1, #getPlayers4 do
              local v186
              v186 = getPlayers4[n]

              do
              end

              do
              end

              if v186 ~= localPlayer and v186.Character then
                do
                end

                local beastPowers
                beastPowers = v186.Character:FindFirstChild("BeastPowers")

                if beastPowers then
                  do
                  end

                  local findFirstChild2
                  findFirstChild2 = v186.Character:FindFirstChild("PowersEvent", true)

                  local v187
                  v187 = findFirstChild2

                  local numberValue
                  numberValue = beastPowers:FindFirstChildOfClass("NumberValue")

                  do
                  end

                  if findFirstChild2 and numberValue then
                    v173 = findFirstChild2
                    v174 = numberValue
                    return findFirstChild2, numberValue
                  else
                  end
                else
                end
              else
              end
            end

            return nil, nil
          end
        end

        local v188

        while (getgenv()).SmartSlowBeastLigado do
          local v189

          local v190
          v190, v189 = f20()

          local v191
          v191 = v190

          do
          end

          if v190 and v189 then
            local value
            value = v189.Value

            if value < v176 then
              v4(function()
                local v192 = v190
                v190:FireServer("Jumped")
                return
              end)
            end

            v176 = value
          else
            v176 = 100
          end

          wait(0.05)
        end

        return
      end)
    end

    return
  end)

  library:CreateToggle(page, "Touch Fling", false, function(p17)
    local v193 = p17
    ;(getgenv()).TouchFlingEnabled = p17

    if p17 then
      spawn(function()
        local v194 = 0.05
        local v195, v196, v197

        while (getgenv()).TouchFlingEnabled do
          do
          end

          runService.Heartbeat:Wait()

          local v198
          v198 = waitForChild2

          if v198 then
            local velocity
            velocity = v198.Velocity

            v198.Velocity = velocity * 900000000 + (new(0, 900000000, 0))

            do
            end

            runService.RenderStepped:Wait()

            if v198 then
              v198.Velocity = velocity
            end

            do
            end

            runService.Stepped:Wait()

            if v198 then
              v198.Velocity = velocity + (new(0, v194, 0))
              v194 = v194 * -1
            end
          end
        end

        return
      end)
    end

    return
  end)

  local v199

  library:CreateToggle(page, "No Hack Fail", false, function(p18)
    local v200 = p18
    ;(getgenv()).AutoAcertar = p18

    if p18 then
      if v199 then
        cancel(v199)
      end

      v199 = (spawn(function()
        local v201 = replicatedStorage
        local remoteEvent3 = (replicatedStorage:FindFirstChild("RemoteEvent"))

        while (getgenv()).AutoAcertar do
          wait(0.1)

          v4(function()
            if remoteEvent3 then
              local v202
              v202 = remoteEvent3
              remoteEvent3:FireServer("SetPlayerMinigameResult", true)
            end

            return
          end)
        end

        return
      end))
    else
      (getgenv()).AutoAcertar = false

      if v199 then
        cancel(v199)
        v199 = nil
      end
    end

    return
  end)

  library:CreateToggle(page, "Slow Beast Aura", false, function(p19)
    local v203 = p19
    ;(getgenv()).AuraSlowBeastLigado = p19

    if p19 then
      spawn(function()
        local function f21()
          local v204 = players
          local getPlayers5 = players:GetPlayers()
          local v205 = #getPlayers5
          local v206, v207, v208, v209, v210, v211

          for i6 = 1, v205 do
            local v212
            v212 = getPlayers5[i6]

            do
            end

            do
            end

            if v212 ~= localPlayer and v212.Character then
              do
              end

              if (v212.Character:FindFirstChild("BeastPowers")) then
                do
                end

                local findFirstChild3
                findFirstChild3 = v212.Character:FindFirstChild("PowersEvent", true)

                do
                end

                local humanoidRootPart2
                humanoidRootPart2 = v212.Character:FindFirstChild("HumanoidRootPart")

                do
                end

                if findFirstChild3 and humanoidRootPart2 then
                  return findFirstChild3, humanoidRootPart2
                else
                end
              else
              end
            else
            end
          end

          return nil, nil
        end

        local v213

        while (getgenv()).AuraSlowBeastLigado do
          local v214
          v214 = waitForChild2

          local v215

          local v216
          v216, v215 = f21()

          local v217
          v217 = v216

          local v218
          v218 = v216

          if v216 then
            do
            end

            v218 = v215 and v214
          end

          if v218 then
            if (v214.Position - v215.Position).Magnitude <= v23 then
              v4(function()
                local v219 = v216
                v216:FireServer("Jumped")
                return
              end)
            end
          end

          wait(0.05)
        end

        return
      end)
    end

    return
  end)

  library:CreateSlider(page, "Slow Beast Aura Range", 5, 100, 15, function(p20)
    v23 = p20
    return
  end)

  local v220 = false

  library:CreateToggle(page, "Use Beast Ability", false, function(p21)
    local v221 = p21
    v220 = p21

    if p21 then
      spawn(function()
        local function f22()
          local v222 = players
          local getPlayers6 = players:GetPlayers()
          local v223 = #getPlayers6

          for i7 = 1, v223 do
            local character2
            character2 = getPlayers6[i7].Character

            local v224
            v224 = character2

            do
            end

            if character2 and character2:FindFirstChild("BeastPowers") then
              return character2
            end
          end

          return
        end

        while v220 do
          wait(0.5)

          local v225
          v225 = f22()

          if v225 then
            local beastPowers2
            beastPowers2 = v225:FindFirstChild("BeastPowers")

            local v226
            v226 = beastPowers2

            do
            end

            local powersEvent = beastPowers2 and beastPowers2:FindFirstChild("PowersEvent")

            if powersEvent then
              v4(function()
                local v227 = powersEvent
                powersEvent:FireServer("Input")
                return
              end)
            end
          end
        end

        return
      end)
    end

    return
  end)

  local connect2, cframe3, connect3

  library:CreateToggle(page, "Anti Seer", false, function(p22)
    local v228 = p22
    local v229, v230, v231
    v26 = p22
    local f23

    if p22 then
      function f23()
        local v232, v233

        if connect2 then
          do
          end

          connect2:Disconnect()
          connect2 = nil
        end

        local v234 = localPlayer
        local playerGui2 = localPlayer:FindFirstChildOfClass("PlayerGui")
        local v235 = playerGui2

        do
        end

        local waitForChild5 = playerGui2 and playerGui2:WaitForChild("ScreenGui", 3)
        local v236 = waitForChild5

        do
        end

        local waitForChild6 = waitForChild5 and waitForChild5:WaitForChild("WarningFrame", 3)

        if waitForChild6 then
          local v237
          v237 = waitForChild6

          do
          end

          connect2 = ((waitForChild6:GetPropertyChangedSignal("Visible")):Connect(function()
            local v238 = not v26
            local v239 = v238
            local v240, v241, v242, v243, v244, v245, v246, v247, v248, v249

            if not v238 then
              do
              end

              do
              end

              v239 = not v47 or not waitForChild2
            end

            if v239 then
              return
            else
              do
              end

              do
              end

              if waitForChild6.Visible == true and not v27 then
                v27 = true
                cframe3 = waitForChild2.CFrame

                local v250
                v250 = f12()

                if v250 then
                  do
                  end

                  v47:PivotTo(v250:GetPivot())
                end
              else
                do
                end

                do
                end

                if waitForChild6.Visible == false and v27 then
                  wait(0.5)

                  do
                  end

                  do
                  end

                  if cframe3 and v47.Parent then
                    do
                    end

                    v47:PivotTo(cframe3)
                  end

                  v27 = false
                  cframe3 = nil
                end
              end

              return
            end
          end))
        end

        return
      end

      v27 = false

      local v251
      v251 = f23

      f23()

      local v252
      v252 = localPlayer

      local playerGui3
      playerGui3 = localPlayer:FindFirstChildOfClass("PlayerGui")

      if playerGui3 then
        do
        end

        connect3 = (playerGui3.ChildAdded:Connect(function(child)
          if child.Name == "ScreenGui" then
            wait(0.5)
            f23()
          end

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

      v27 = false
      cframe3 = nil
    end

    return
  end)

  library:CreateToggle(page, "Beast Power Info", false, function(p23)
    local v253 = p23
    local v254, v255
    v28 = p23
    local waitForChild7

    if p23 then
      local v256
      v256 = replicatedStorage

      local waitForChild8
      waitForChild8 = replicatedStorage:WaitForChild("IsGameActive", 5)

      local v257
      v257 = replicatedStorage

      local v258
      v258 = waitForChild8

      waitForChild7 = (replicatedStorage:WaitForChild("CurrentPower", 5))

      do
      end

      if waitForChild8 and waitForChild7 then
        if waitForChild8.Value == true then
          f13("NexVoid", "Beast Power: <b><font color='rgb(255, 255, 255)'>"
            .. (tostring(waitForChild7.Value)) .. "</font></b>", 4)
        else
          f13(
            "NexVoid", "Match has <b><font color='rgb(220, 60, 60)'>not started</font></b>.", 4
          )
        end

        do
        end

        connect3 = (waitForChild8.Changed:Connect(function(p24)
          local v259 = p24

          do
          end

          if p24 and v28 then
            wait(2.5)

            f13("NexVoid", "Beast Power: <b><font color='rgb(255, 255, 255)'>"
              .. (tostring(waitForChild7.Value)) .. "</font></b>", 5)
          end

          return
        end))
      end
    else
      if connect3 then
        do
        end

        connect3:Disconnect()
        connect3 = nil
      end
    end

    return
  end)

  local v260, v261

  library:CreateToggle(page, "Fast Hack Type", false, function(p25)
    local v262 = p25
    v29 = p25

    if p25 then

      do
      end

      v260 = (spawn(function()
        local v263, v264, v265, isBeast, actionEvent, v266, v267, v268, v269, v270, v271, v272,
          v273, v274, v275, v276

        while v29 do
          local v277
          v277 = waitForChild4

          do
          end

          if v277 and waitForChild then
            local currentAnimation
            currentAnimation = v277:FindFirstChild("CurrentAnimation")

            do
            end

            do
            end

            if not currentAnimation or currentAnimation.Value ~= "Typing" then
              wait(0.5)
            else
              isBeast = v277:FindFirstChild("IsBeast")
              actionEvent = v277:FindFirstChild("ActionEvent")
              v266 = isBeast

              if isBeast then
                do
                end

                do
                end

                v266 = isBeast.Value == false and actionEvent
              end

              if v266 then
                local value2
                value2 = actionEvent.Value

                if value2 then
                  if v30 == "Crawl" then
                    local v278
                    v278 = replicatedStorage

                    local animations
                    animations = replicatedStorage:FindFirstChild("Animations")

                    local v279
                    v279 = animations

                    do
                    end

                    local animCrawl
                    animCrawl = animations and animations:FindFirstChild("AnimCrawl")

                    if animCrawl then
                      do
                      end

                      local loadAnimation3
                      loadAnimation3 = waitForChild:LoadAnimation(animCrawl)

                      do
                      end

                      replicatedStorage.RemoteEvent:FireServer("Input", "Crawl", true)
                      waitForChild.HipHeight = -2
                      loadAnimation3:Play(0.1, 1, 0)
                      wait(0.1)

                      do
                      end

                      replicatedStorage.RemoteEvent:FireServer("Input", "Crawl", false)
                      waitForChild.HipHeight = 0
                      loadAnimation3:Stop()
                    end
                  else
                    if v30 == "Jump" then
                      do
                      end

                      waitForChild:ChangeState(Enum.HumanoidStateType.Jumping)
                    else
                      if v30 == "Air" then
                        do
                        end

                        replicatedStorage.RemoteEvent:FireServer(
                          "Input", "Trigger", false, value2
                        )

                        do
                        end

                        replicatedStorage.RemoteEvent:FireServer("Input", "Action", false)
                      end
                    end
                  end

                  wait(0.05)

                  do
                  end

                  replicatedStorage.RemoteEvent:FireServer("Input", "Trigger", true, value2)

                  do
                  end

                  replicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                end
              end

              wait(v31)
            end
          else
            wait(0.5)
            wait(v31)
          end
        end

        return
      end))

      v261 = (spawn(function()
        local v280

        while v29 do
          do
          end

          replicatedStorage.RemoteEvent:FireServer("SetPlayerMinigameResult", true)
          wait(0.1)
        end

        return
      end))
    else
      if v260 then
        cancel(v260)
        v260 = nil
      end

      if v261 then
        cancel(v261)
        v261 = nil
      end
    end

    return
  end)

  library:CreateDropdown(page, "Fast Hack Mode", { "Crawl", "Jump", "Air" }, "Crawl", function(p26)
    v30 = p26
    return
  end)

  library:CreateSlider(page, "Fast Hack Interval", 5, 100, 30, function(p27)
    v31 = p27 / 100
    return
  end)

  library:CreateSection(page, "Beast")

  local v281 = false

  library:CreateToggle(page, "Beast Camera Mode", false, function(p28)
    local v282 = p28
    local v283, v284
    ;(getgenv()).CamDModeEnabled = p28

    if not p28 then
      v4(function()
        local v285 = waitForChild4
        local v286 = v285
        local v287

        do
        end

        local isBeast2 = v285 and v285:FindFirstChild("IsBeast")

        do
        end

        if isBeast2 and isBeast2.Value == true then
          localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
        else
          localPlayer.CameraMode = Enum.CameraMode.Classic
        end

        return
      end)
    end

    if not v281 then
      v281 = true

      do
      end

      localPlayer.CharacterAdded:Connect(function() return end)

      local v288
      v288 = localPlayer

      do
      end

      ;(localPlayer:GetPropertyChangedSignal("CameraMode")):Connect(function()
        local v289

        if localPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        else
          do
          end

          local v290

          v290 = localPlayer.CameraMode == Enum.CameraMode.Classic
            and not (getgenv()).CamDModeEnabled
        end

        return
      end)

      spawn(function()
        while (wait(0.1)) do
          if (getgenv()).CamDModeEnabled then
            if localPlayer.CameraMode ~= Enum.CameraMode.Classic then
              localPlayer.CameraMode = Enum.CameraMode.Classic
            end
          else
            v4(function()
              local v291 = waitForChild4
              local v292 = v291
              local v293

              do
              end

              local isBeast3 = v291 and v291:FindFirstChild("IsBeast")

              do
              end

              if isBeast3 and isBeast3.Value == true then
                if localPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
                  localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
                end
              end

              return
            end)
          end
        end

        return
      end)
    end

    return
  end)

  library:CreateToggle(page, "Crawl Beast", false, function(p29)
    local v294 = p29
    ;(getgenv()).AutoCrawlLigado = p29

    if p29 then
      spawn(function()
        local function f24()
          local v295 = v2
          local getDescendants = v2:GetDescendants()
          local v296 = #getDescendants
          local v297, v298

          for i8 = 1, v296 do
            local v299 = getDescendants[i8]

            local v300
            v300 = v299

            do
            end

            do
            end

            if (v299:IsA("BasePart")) and v299.Name == "VentBlock" then
              v299.CFrame = new2(0, -10000, 0)
              v299.CanCollide = false

              v4(function()
                local v301 = v299
                v299:Destroy()
                return
              end)
            end
          end

          return
        end

        while (getgenv()).AutoCrawlLigado do
          v4(function()
            local v302 = waitForChild4
            local v303, v304

            if v302 then
              local isBeast4
              isBeast4 = v302:FindFirstChild("IsBeast")

              local disableCrawl
              disableCrawl = v302:FindFirstChild("DisableCrawl")

              do
              end

              if isBeast4 and isBeast4.Value == true then
                do
                end

                if disableCrawl and disableCrawl.Value == true then
                  disableCrawl.Value = false
                  f24()
                end
              end
            end

            return
          end)

          wait(2)
        end

        return
      end)
    else
      v4(function()
        local v305 = waitForChild4

        if v305 then
          local isBeast5
          isBeast5 = v305:FindFirstChild("IsBeast")

          local v306
          v306 = isBeast5

          local disableCrawl2
          disableCrawl2 = v305:FindFirstChild("DisableCrawl")

          do
          end

          if isBeast5 and isBeast5.Value == true then
            if disableCrawl2 then
              disableCrawl2.Value = true
            end
          end
        end

        return
      end)
    end

    return
  end)

  local v307 = false

  local function f25(p30)
    local v308 = not currentCamera
    local v309 = p30
    local v310 = v308 or not p30
    local v311

    if v310 then
      return false
    else
      local cframe4
      cframe4 = currentCamera.CFrame

      do
      end

      return (cframe4.LookVector:Dot((p30.Position - cframe4.Position).Unit)) >= 0.85
    end
  end

  library:CreateToggle(page, "Auto Tie at Crosshair", false, function(p31)
    local v312 = p31
    v307 = p31

    if p31 then
      spawn(function()
        local function f26(p32)
          local v313 = p32

          if not p32 then
            return nil
          else
            local humanoidRootPart3
            humanoidRootPart3 = p32:FindFirstChild("HumanoidRootPart")

            local upperTorso
            upperTorso = humanoidRootPart3

            if not humanoidRootPart3 then
              local torso
              torso = p32:FindFirstChild("Torso")

              local v314
              v314 = torso

              do
              end

              upperTorso = torso or p32:FindFirstChild("UpperTorso")
            end

            return upperTorso
          end
        end

        while v307 do
          wait(0.1)

          v4(function()
            local v315 = v47
            local findFirstChild4 = v315
            local v316, v317, v318, v319, v320, v321, v322, v323

            if v315 then
              do
              end

              findFirstChild4 = v47:FindFirstChild("HammerEvent", true)
            end

            local v324 = findFirstChild4
            local v325 = not v324
            local v326 = waitForChild2

            do
            end

            if v325 or not v326 then
              return
            else
              local v327
              v327 = players

              local getPlayers7
              getPlayers7 = players:GetPlayers()

              for i9 = 1, #getPlayers7 do
                local v328
                v328 = getPlayers7[i9]

                do
                end

                do
                end

                if v328 ~= localPlayer and v328.Character then
                  local tempPlayerStatsModule
                  tempPlayerStatsModule = v328:FindFirstChild("TempPlayerStatsModule")

                  if tempPlayerStatsModule then
                    local ragdoll2
                    ragdoll2 = tempPlayerStatsModule:FindFirstChild("Ragdoll")

                    local v329
                    v329 = ragdoll2

                    local captured
                    captured = tempPlayerStatsModule:FindFirstChild("Captured")

                    do
                    end

                    if ragdoll2 and captured then
                      do
                      end

                      do
                      end

                      if ragdoll2.Value == true and captured.Value == false then
                        local v330
                        v330 = f26(v328.Character)

                        if v330 then
                          do
                          end

                          do
                          end

                          if (v330.Position - v326.Position).Magnitude <= v21 and f25(v330) then
                            v324:FireServer("HammerTieUp", v330, v330.Position)
                          end
                        end
                      end
                    end
                  end
                end
              end

              return
            end
          end)
        end

        return
      end)
    end

    return
  end)

  library:CreateSlider(page, "Auto Tie Crosshair Range", 5, 30, 15, function(p33)
    v21 = p33
    return
  end)

  local v331 = false

  library:CreateToggle(page, "Auto Tie After Hit", false, function(p34)
    local v332 = p34
    v331 = p34

    if p34 then
      spawn(function()
        local function f27(p35)
          local v333 = p35

          if not p35 then
            return nil
          else
            local humanoidRootPart4
            humanoidRootPart4 = p35:FindFirstChild("HumanoidRootPart")

            local upperTorso2
            upperTorso2 = humanoidRootPart4

            if not humanoidRootPart4 then
              local torso2
              torso2 = p35:FindFirstChild("Torso")

              local v334
              v334 = torso2

              do
              end

              upperTorso2 = torso2 or p35:FindFirstChild("UpperTorso")
            end

            return upperTorso2
          end
        end

        local v335 = {}

        while v331 do
          wait(0.05)

          v4(function()
            local v336 = v47
            local findFirstChild5 = v336
            local v337, v338, v339, v340, v341, v342, v343

            if v336 then
              do
              end

              findFirstChild5 = v47:FindFirstChild("HammerEvent", true)
            end

            local v344 = findFirstChild5
            local v345 = waitForChild2

            do
            end

            do
            end

            if not v344 or not v345 then
              return
            else
              local v346
              v346 = players

              local getPlayers8
              getPlayers8 = players:GetPlayers()

              for i10 = 1, #getPlayers8 do
                local v347
                v347 = getPlayers8[i10]

                do
                end

                do
                end

                if v347 ~= localPlayer and v347.Character then
                  local tempPlayerStatsModule2
                  tempPlayerStatsModule2 = v347:FindFirstChild("TempPlayerStatsModule")

                  if tempPlayerStatsModule2 then
                    local ragdoll3
                    ragdoll3 = tempPlayerStatsModule2:FindFirstChild("Ragdoll")

                    local v348
                    v348 = ragdoll3

                    local captured2
                    captured2 = tempPlayerStatsModule2:FindFirstChild("Captured")

                    do
                    end

                    if ragdoll3 and captured2 then
                      do
                      end

                      do
                      end

                      if ragdoll3.Value == true and captured2.Value == false then
                        if not v335[v347.Name] then
                          local v349
                          v349 = f27(v347.Character)

                          if v349 then
                            if (v349.Position - v345.Position).Magnitude <= 15 then
                              v344:FireServer("HammerTieUp", v349, v349.Position)
                              v335[v347.Name] = true
                            end
                          end
                        end
                      else
                        if ragdoll3.Value == false then
                          v335[v347.Name] = false
                        end
                      end
                    end
                  end
                end
              end

              return
            end
          end)
        end

        return
      end)
    end

    return
  end)

  local connect4

  library:CreateToggleKeybind(page, "No Jump Delay", false, "None", function(p36)
    local v350 = p36
    local v351, v352, v353
    v24 = p36

    if p36 then
      if v47 then
        f3(v47)
      end

      if not connect4 then
        do
        end

        connect4 = (localPlayer.CharacterAdded:Connect(function(character3)
          f3(character3)
          return
        end))
      end
    else
      if connect then
        do
        end

        connect:Disconnect()
        connect = nil
      end

      if connect4 then
        do
        end

        connect4:Disconnect()
        connect4 = nil
      end

      if waitForChild then
        waitForChild.WalkSpeed = (f2(v47)) and 16.5 or 16
      end
    end

    return
  end)

  local walkSpeed2 = 26
  local connect5

  library:CreateToggle(page, "Runner Speed Boost", false, function(p37)
    local v354 = p37
    local v355, v356, v357, v358

    if p37 then
      v358 = 1

      if connect5 then
        do
        end

        connect5:Disconnect()
      end

      do
      end

      connect5 = (runService.Stepped:Connect(function()
        v4(function()
          local v359, v360, v361

          if not waitForChild then
            return
          else
            local v362
            v362 = waitForChild3

            local v363
            v363 = v362

            do
            end

            local numberValue2
            numberValue2 = v362 and v362:FindFirstChildOfClass("NumberValue")

            if numberValue2 then
              local value3
              value3 = numberValue2.Value

              if value3 < v358 then
                waitForChild.WalkSpeed = walkSpeed2
              else
                local v364
                v364 = waitForChild

                do
                end

                local v365
                v365 = v10 and v11

                local v366
                v366 = v364

                v364.WalkSpeed = v365 or 16
              end

              v358 = value3
            else
              local v367
              v367 = waitForChild

              do
              end

              do
              end

              v367.WalkSpeed = v10 and v11 or 16
              v358 = 1
            end

            return
          end
        end)

        return
      end))
    else
      if connect5 then
        do
        end

        connect5:Disconnect()
        connect5 = nil
      end

      v4(function()
        local v368

        if waitForChild then
          local v369
          v369 = waitForChild

          do
          end

          local v370
          v370 = v10 and v11

          local v371
          v371 = v369

          v369.WalkSpeed = v370 or 16
        end

        return
      end)
    end

    return
  end)

  library:CreateSlider(page, "Runner Speed Boost Val", 16, 50, 26, function(p38)
    walkSpeed2 = p38
    return
  end)

  library:CreateToggle(page, "Hit Aura", false, function(p39)
    local v372 = p39
    ;(getgenv()).HitAuraAtivo = p39

    if p39 then
      spawn(function()
        local function f28(p40)
          local v373 = p40

          if not p40 then
            return nil
          else
            local humanoidRootPart5
            humanoidRootPart5 = p40:FindFirstChild("HumanoidRootPart")

            local upperTorso3
            upperTorso3 = humanoidRootPart5

            if not humanoidRootPart5 then
              local torso3
              torso3 = p40:FindFirstChild("Torso")

              local v374
              v374 = torso3

              do
              end

              upperTorso3 = torso3 or p40:FindFirstChild("UpperTorso")
            end

            return upperTorso3
          end
        end

        local v375, v376, ragdoll4, v377, captured3, v378, v379

        while (getgenv()).HitAuraAtivo do
          wait(0.15)

          local v380
          v380 = v47

          local v381
          v381 = waitForChild2

          do
          end

          do
          end

          if not v380 or not v381 then
          else
            local findFirstChild6
            findFirstChild6 = v380:FindFirstChild("HammerEvent", true)

            if not findFirstChild6 then
            else
              local v382
              v382 = players

              local getPlayers9
              getPlayers9 = players:GetPlayers()

              for i11 = 1, #getPlayers9 do
                local v383
                v383 = getPlayers9[i11]

                if v383 ~= localPlayer then
                  local tempPlayerStatsModule3
                  tempPlayerStatsModule3 = v383:FindFirstChild("TempPlayerStatsModule")

                  if not tempPlayerStatsModule3 then
                  else
                    ragdoll4 = tempPlayerStatsModule3:FindFirstChild("Ragdoll")
                    v377 = ragdoll4
                    captured3 = tempPlayerStatsModule3:FindFirstChild("Captured")

                    do
                    end

                    if ragdoll4 and captured3 then
                      do
                      end

                      do
                      end

                      if not ragdoll4.Value and not captured3.Value then
                        local v384
                        v384 = f28(v383.Character)

                        if v384 then
                          if (v384.Position - v381.Position).Magnitude <= v22 then
                            findFirstChild6:FireServer("HammerHit", v384)
                          end
                        end
                      end
                    end

                  end
                else
                end
              end
            end
          end
        end

        return
      end)
    end

    return
  end)

  library:CreateSlider(page, "Hit Aura Range", 5, 15, 10, function(p41)
    v22 = p41
    return
  end)

  local v385

  library:CreateToggle(page, "Hitbox Extender", false, function(p42)
    local v386 = p42
    local v387
    v13 = p42

    if p42 then
      v385 = (spawn(function()
        while v13 do
          f11()
          wait(1)
        end

        return
      end))
    else
      if v385 then
        cancel(v385)
        v385 = nil
      end

      local v388
      v388 = players

      local getPlayers10
      getPlayers10 = players:GetPlayers()

      for i12 = 1, #getPlayers10 do
        local v389
        v389 = getPlayers10[i12]

        local v390
        v390 = v389 ~= localPlayer

        local v391
        v391 = v390

        if v390 then
          local character4
          character4 = v389.Character

          local humanoidRootPart6
          humanoidRootPart6 = character4

          if character4 then
            do
            end

            humanoidRootPart6 = v389.Character:FindFirstChild("HumanoidRootPart")
          end

          v391 = humanoidRootPart6
        end

        if v391 then
          v389.Character.HumanoidRootPart.Size = new(2, 2, 1)
          v389.Character.HumanoidRootPart.Transparency = 1
          v389.Character.HumanoidRootPart.CanCollide = true
        end
      end
    end

    return
  end)

  library:CreateSlider(page, "Hitbox X", 2, 10, 2, function(p43)
    v15 = p43
    f10()
    return
  end)

  library:CreateSlider(page, "Hitbox Y", 2, 10, 2, function(p44)
    v16 = p44
    f10()
    return
  end)

  library:CreateSlider(page, "Hitbox Z", 2, 10, 2, function(p45)
    v17 = p45
    f10()
    return
  end)

  library:CreateToggle(page, "Show Hitbox", false, function(p46)
    v14 = p46
    return
  end)

  local connect6

  library:CreateToggle(page, "Auto Hit", false, function(p47)
    local v392 = p47
    local v393, v394
    v32 = p47
    local f29, f30

    if p47 then
      function f29(p48)
        local v395 = p48
        local hammer4 = p48
        local v396, v397

        if p48 then
          do
          end

          do
          end

          hammer4 = (p48:FindFirstChild("Hammer")) and waitForChild3
        end

        return hammer4
      end

      v35 = false

      function f30(p49)
        local character5 = p49.Character
        local v398 = character5
        local v399

        do
        end

        local humanoid = character5 and character5:FindFirstChildOfClass("Humanoid")

        do
        end

        return humanoid and humanoid.PlatformStand
      end

      local v400
      v400 = f29

      local v401
      v401 = f30

      do
      end

      connect6 = (runService.Heartbeat:Connect(function()
        local v402 = clock()
        local v403, v404, v405, getPartBoundsInBox, vector, v406, v407, v408, v409

        if v402 - v38 < 0.033 then
          return
        else
          local v410
          v410 = v402

          v38 = v402

          local v411
          v411 = waitForChild2

          local v412
          v412 = not v32

          local v413
          v413 = v412

          if not v412 then
            do
            end

            do
            end

            v413 = not (f29(v47)) or not v411
          end

          if v413 then
            if v35 then
              v35 = false
              f14()
            end

            return
          else
            if not v35 then
              if (f15()) then
                v35 = true
                f17(v411)
                vector = Vector3.new(6, 7, 6)
                v405 = v2
                getPartBoundsInBox = v2:GetPartBoundsInBox(v411.CFrame, vector, overlapParams)

                for i13 = 1, #getPartBoundsInBox do
                  local v414
                  v414 = getPartBoundsInBox[i13]

                  local model
                  model = v414:FindFirstAncestorOfClass("Model")

                  local getPlayerFromCharacter
                  getPlayerFromCharacter = model

                  if model then
                    local v415
                    v415 = players
                    getPlayerFromCharacter = players:GetPlayerFromCharacter(model)
                  end

                  local v416 = getPlayerFromCharacter

                  local v417
                  v417 = v416

                  do
                  end

                  if v416 and v416 ~= localPlayer then
                    if (f30(v416)) then
                      if not v34[v416] then
                        v34[v416] = true

                        local v418
                        v418 = waitForChild3

                        local powersEvent2
                        powersEvent2 = v418

                        if v418 then
                          do
                          end

                          powersEvent2 = waitForChild3:FindFirstChild("PowersEvent")
                        end

                        if powersEvent2 then
                          powersEvent2:FireServer("Jumped")
                        end
                      end
                    else
                      v34[v416] = nil

                      if not v33[v416] then
                        v33[v416] = true

                        local v419
                        v419 = hammer3

                        local hammerEvent
                        hammerEvent = v419

                        if v419 then
                          do
                          end

                          hammerEvent = hammer3:FindFirstChild("HammerEvent")
                        end

                        if hammerEvent then
                          hammerEvent:FireServer("HammerHit", v414)
                        end

                        if soundHitPlayer then
                          do
                          end

                          soundHitPlayer:Play()
                        end


                        do
                        end

                        f16()

                        delay(0.1, function()
                          v33[v416] = nil
                          return
                        end)
                      end
                    end
                  end
                end

                return
              else
                return
              end
            else
              f17(v411)
              vector = Vector3.new(6, 7, 6)
              v405 = v2
              getPartBoundsInBox = v2:GetPartBoundsInBox(v411.CFrame, vector, overlapParams)

              for i13 = 1, #getPartBoundsInBox do
                local v414
                v414 = getPartBoundsInBox[i13]

                local model
                model = v414:FindFirstAncestorOfClass("Model")

                local getPlayerFromCharacter
                getPlayerFromCharacter = model

                if model then
                  local v415
                  v415 = players
                  getPlayerFromCharacter = players:GetPlayerFromCharacter(model)
                end

                local v416 = getPlayerFromCharacter

                local v417
                v417 = v416

                do
                end

                if v416 and v416 ~= localPlayer then
                  if (f30(v416)) then
                    if not v34[v416] then
                      v34[v416] = true

                      local v418
                      v418 = waitForChild3

                      local powersEvent2
                      powersEvent2 = v418

                      if v418 then
                        do
                        end

                        powersEvent2 = waitForChild3:FindFirstChild("PowersEvent")
                      end

                      if powersEvent2 then
                        powersEvent2:FireServer("Jumped")
                      end
                    end
                  else
                    v34[v416] = nil

                    if not v33[v416] then
                      v33[v416] = true

                      local v419
                      v419 = hammer3

                      local hammerEvent
                      hammerEvent = v419

                      if v419 then
                        do
                        end

                        hammerEvent = hammer3:FindFirstChild("HammerEvent")
                      end

                      if hammerEvent then
                        hammerEvent:FireServer("HammerHit", v414)
                      end

                      if soundHitPlayer then
                        do
                        end

                        soundHitPlayer:Play()
                      end


                      do
                      end

                      f16()

                      delay(0.1, function()
                        v33[v416] = nil
                        return
                      end)
                    end
                  end
                end
              end

              return
            end
          end
        end
      end))
    else
      if connect6 then
        do
        end

        connect6:Disconnect()
        connect6 = nil
      end

      v35 = false
      f14()
    end

    return
  end)

  library:CreateSection(page, "Players Pt. 1")

  local v420 = {
    ["Dance 1"] = { R6 = "27789359", R15 = "3333432454" },
    ["Dance 2"] = { R6 = "30196114", R15 = "4555808220" },
    ["Dance 3"] = { R6 = "248263260", R15 = "4049037604" },
    ["Dance 4"] = { R6 = "45834924", R15 = "4555782893" },
    ["Dance 5"] = { R6 = "33796059", R15 = "10214311282" },
    ["Dance 6"] = { R6 = "28488254", R15 = "10714010337" },
    Wave = { R6 = "128777973", R15 = "507722262" },
    Cheer = { R6 = "129423030", R15 = "507710771" },
  }

  local v421

  local function f31()
    local v422, v423

    if v421 then
      do
      end

      v421:Stop()

      do
      end

      v421:Destroy()
      v421 = nil
    end

    return
  end

  local function f32(p50)
    local v424 = p50
    local humanoid2 = p50:FindFirstChildOfClass("Humanoid")

    do
    end

    return humanoid2 and humanoid2.RigType == Enum.HumanoidRigType.R15
  end

  local function f33(p51)
    local v425 = p51
    local v426, v427, v428, v429
    f31()
    local animator3, animation3

    if not waitForChild then
      return
    else
      animation3 = (Instance.new("Animation"))
      animation3.AnimationId = "rbxassetid://" .. p51

      do
      end

      do
      end

      animator3 = (waitForChild:FindFirstChildOfClass("Animator")) or waitForChild

      local v430
      v430 = animator3

      local v431, v432

      v432, v431 = v4(function()
        local v433 = animator3
        return animator3:LoadAnimation(animation3)
      end)

      do
      end

      if v432 and v431 then
        v421 = v431

        do
        end

        v421:Play()
      end

      return
    end
  end

  library:CreateDropdown(page, "Emotes", {
    "None", "Dance 1", "Dance 2", "Dance 3", "Dance 4", "Dance 5", "Dance 6", "Wave", "Cheer",
  }, "None", function(p52)
    local v434 = p52

    if p52 == "None" then
      f31()
    else
      local v435
      v435 = v420[p52]

      if v435 then
        if v47 then
          if (f32(v47)) then
            f33(v435.R15)
          else
            f33(v435.R6)
          end
        end
      end
    end

    return
  end)

  local connect7, connect8

  library:CreateToggleKeybind(page, "Walkspeed", false, "None", function(p53)
    local v436 = p53
    local v437, v438, v439, v440
    v10 = p53

    if p53 then
      if v47 then
        f7(v47)
      end

      if not connect7 then
        do
        end

        connect7 = (runService.Stepped:Connect(function()
          do
          end

          do
          end

          if v10 and waitForChild then
            if not v12[v47] then
              f7(v47)
            end

            waitForChild.WalkSpeed = v11
          end

          return
        end))
      end

      if not connect8 then
        do
        end

        connect8 = (localPlayer.CharacterAdded:Connect(function(character6)
          local v441 = character6
          character6:WaitForChild("Humanoid", 5)

          if v10 then
            f7(character6)
          end

          return
        end))
      end
    else
      if connect7 then
        do
        end

        connect7:Disconnect()
        connect7 = nil
      end

      if connect8 then
        do
        end

        connect8:Disconnect()
        connect8 = nil
      end

      if v47 then
        f8(v47)
      end
    end

    return
  end)

  library:CreateSlider(page, "Speed Value", 16, 200, 16, function(p54)
    v11 = p54
    return
  end)

  local connect9, connect10

  library:CreateToggleKeybind(page, "Jump Power", false, "None", function(p55)
    local v442 = p55
    local v443, v444, v445, v446
    v7 = p55

    if p55 then
      if v47 then
        f5(v47)
      end

      if not connect9 then
        do
        end

        connect9 = (runService.Stepped:Connect(function()
          do
          end

          do
          end

          if v7 and waitForChild then
            if not v9[v47] then
              f5(v47)
            end

            waitForChild.UseJumpPower = true
            waitForChild.JumpPower = v8
            waitForChild.JumpHeight = v8 / 2
          end

          return
        end))
      end

      if not connect10 then
        do
        end

        connect10 = (localPlayer.CharacterAdded:Connect(function(character7)
          local v447 = character7
          character7:WaitForChild("Humanoid", 5)

          if v7 then
            f5(character7)
          end

          return
        end))
      end
    else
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

      if v47 then
        f6(v47)
      end
    end

    return
  end)

  library:CreateSlider(page, "Jump Power Val", 50, 300, 120, function(p56)
    v8 = p56
    return
  end)

  local instance8, instance9, connect11, connect12

  library:CreateToggleKeybind(page, "Fly", false, "None", function(p57)
    local v448 = p57

    local function f34(p58)
      local v449 = p58
      local v450, v451, v452, v453

      if not p58 then
        return
      else
        local waitForChild9
        waitForChild9 = p58:WaitForChild("HumanoidRootPart", 5)

        local waitForChild10
        waitForChild10 = p58:WaitForChild("Humanoid", 5)

        do
        end

        do
        end

        if not waitForChild9 or not waitForChild10 then
          return
        else
          if v5 then
            waitForChild10.PlatformStand = true

            if instance8 then
              do
              end

              instance8:Destroy()
            end

            if instance9 then
              do
              end

              instance9:Destroy()
            end

            instance8 = (Instance.new("BodyGyro", waitForChild9))
            instance8.P = 90000
            instance8.MaxTorque = new(9000000000, 9000000000, 9000000000)
            instance8.CFrame = waitForChild9.CFrame

            instance9 = (Instance.new("BodyVelocity", waitForChild9))
            instance9.Velocity = new(0, 0, 0)
            instance9.MaxForce = new(9000000000, 9000000000, 9000000000)
          end

          return
        end
      end
    end

    local v454, v455, v456, v457, v458, v459
    v5 = p57

    if p57 then
      f34(v47)

      if not connect12 then
        do
        end

        connect12 = (localPlayer.CharacterAdded:Connect(f34))
      end

      if not connect11 then
        do
        end

        connect11 = (runService.RenderStepped:Connect(function()
          local v460 = v5
          local v461 = v460
          local v462, v463, v464

          if v460 then
            local v465
            v465 = instance8

            local v466
            v466 = v465

            if v465 then
              do
              end

              do
              end

              v466 = instance9 and v47
            end

            v461 = v466
          end

          if v461 then
            local v467
            v467 = waitForChild2

            local v468
            v468 = waitForChild

            do
            end

            if v467 and v468 then
              v468.PlatformStand = true

              instance8.CFrame = new2(
                v467.Position, v467.Position + currentCamera.CFrame.LookVector
              )

              local moveDirection
              moveDirection = v468.MoveDirection

              if moveDirection.Magnitude > 0 then
                _G.flatLook = (new(
                  currentCamera.CFrame.LookVector.X, 0, currentCamera.CFrame.LookVector.Z
                )).Unit

                local lookVector
                lookVector = currentCamera.CFrame.LookVector

                local rightVector
                rightVector = currentCamera.CFrame.RightVector

                local v469
                v469 = new(lookVector.X, 0, lookVector.Z)

                local v470
                v470 = new(rightVector.X, 0, rightVector.Z)

                local dot
                dot = moveDirection:Dot(v469.Unit)

                local dot2
                dot2 = moveDirection:Dot(v470.Unit)

                instance9.Velocity = (currentCamera.CFrame.LookVector * dot
                    + currentCamera.CFrame.RightVector * dot2).Unit
                  * v6
              else
                instance9.Velocity = new(0, 0, 0)
              end
            end
          end

          return
        end))
      end
    else
      if connect11 then
        do
        end

        connect11:Disconnect()
        connect11 = nil
      end

      if connect12 then
        do
        end

        connect12:Disconnect()
        connect12 = nil
      end

      if waitForChild then
        waitForChild.PlatformStand = false
      end

      if instance8 then
        do
        end

        instance8:Destroy()
        instance8 = nil
      end

      if instance9 then
        do
        end

        instance9:Destroy()
        instance9 = nil
      end
    end

    return
  end)

  library:CreateSlider(page, "Fly Speed", 10, 200, 50, function(p59)
    v6 = p59
    return
  end)

  local walkSpeed3 = 6
  local connect13

  library:CreateToggle(page, "Crawl Boost", false, function(p60)
    local v471 = p60
    local v472, v473, v474

    if p60 then
      if connect13 then
        do
        end

        connect13:Disconnect()
      end

      do
      end

      connect13 = (runService.RenderStepped:Connect(function()
        local v475, v476

        if waitForChild then
          do
          end

          do
          end

          if waitForChild.WalkSpeed > 1 and waitForChild.WalkSpeed < 11 then
            waitForChild.WalkSpeed = walkSpeed3
          end
        end

        return
      end))
    else
      if connect13 then
        do
        end

        connect13:Disconnect()
        connect13 = nil
      end
    end

    return
  end)

  library:CreateSlider(page, "Crawl Boost Val", 1, 50, 6, function(p61)
    walkSpeed3 = p61
    return
  end)

  local connect14

  library:CreateToggle(page, "Fatigue Settings", false, function(p62)
    local v477 = p62
    local v478, v479, v480, v481, v482

    if p62 then
      v480 = false
      v481 = nil
      v482 = nil

      do
      end

      connect14 = (runService.Stepped:Connect(function()
        do
        end

        local v483 = not waitForChild or not waitForChild3
        local v484, v485, v486, v487

        if v483 then
          v480 = false
          v481 = nil
          return
        else
          local walkSpeed4
          walkSpeed4 = waitForChild.WalkSpeed

          local v488
          v488 = walkSpeed4 >= 3

          local v489
          v489 = v488

          if v488 then
            local v490
            v490 = walkSpeed4 <= 4

            local v491
            v491 = v490

            if v490 then
              do
              end

              do
              end

              v491 = v482 == nil or v482 > 4
            end

            v489 = v491
          end

          if v489 then
            v480 = true
            v481 = (tick())
          end

          do
          end

          do
          end

          if v480 and v481 then
            local v492
            v492 = (tick()) - v481

            if v492 < 0 then
              waitForChild.WalkSpeed = walkSpeed
            else
              if v492 < 0.8 then
                waitForChild.WalkSpeed = 3.4
              else
                v480 = false
                v481 = nil
              end
            end
          end

          if walkSpeed4 > 6 then
            v480 = false
            v481 = nil
          end

          v482 = walkSpeed4
          return
        end
      end))
    else
      if connect14 then
        do
        end

        connect14:Disconnect()
        connect14 = nil
      end
    end

    return
  end)

  library:CreateSlider(page, "Fatigue Boost Speed", 16, 35, 17, function(p63)
    walkSpeed = p63
    return
  end)

  library:CreateSection(page, "Players Pt. 2")

  local connect15

  library:CreateToggle(page, "Fast Double Jump", false, function(p64)
    local v493 = p64
    local v494 = game

    do
    end

    local v495 = v494.GetService(v494, "Players")

    do
    end

    local userInputService2 = (game:GetService("UserInputService"))

    do
    end

    local runService2 = (game:GetService("RunService"))

    do
    end

    local debris = (game:GetService("Debris"))
    local localPlayer2 = v495.LocalPlayer
    local v496, v497, f35, f36, f37, f38

    if p64 then
      if (getgenv()).ConexoesFTF then
        for v498, v499 in v3((getgenv()).ConexoesFTF) do
          local v500 = v499

          v4(function()
            local v501 = v500
            v500:Disconnect()
            return
          end)
        end
      end

      ;(getgenv()).ConexoesFTF = {}

      if (getgenv()).PulosOriginais then
        for v502, v503 in v3((getgenv()).PulosOriginais) do
          local v504 = v503

          v4(function()
            local v505 = v504
            v504:Enable()
            return
          end)
        end
      end

      ;(getgenv()).PulosOriginais = {}

      function f35(p65)
        local v506 = p65

        if not getconnections then
          return
        else
          for v507, v508 in v3(getconnections(userInputService2.JumpRequest)) do
            local v509 = v508

            v4(function()
              local v510 = v509.Function
              local v511

              if (type(v510)) == "function" then
                local v512
                v512 = getfenv(v510)

                local script
                script = v512.script

                local isDescendantOf2
                isDescendantOf2 = script

                if script then
                  do
                  end

                  isDescendantOf2 = v512.script:IsDescendantOf(p65)
                end

                if isDescendantOf2 then
                  table.insert((getgenv()).PulosOriginais, v509)

                  local v513
                  v513 = v509

                  v509:Disable()
                end
              end

              return
            end)
          end

          return
        end
      end

      function f36(p66)
        local v514 = p66

        if not p66 then
          return
        else
          local part
          part = Instance.new("Part")
          part.Transparency = 1
          part.Size = new(0.1, 0.1, 0.1)
          part.CanCollide = false
          part.Massless = true
          part.Anchored = true

          part.CFrame = (new2(p66.Position.X, p66.Position.Y - 3.2, p66.Position.Z))
            * p66.CFrame.Rotation

          part.Parent = workspace

          local particleEmitter
          particleEmitter = Instance.new("ParticleEmitter")
          particleEmitter.LightInfluence = 0
          particleEmitter.Brightness = 2

          particleEmitter.Size = NumberSequence.new({
            (NumberSequenceKeypoint.new(0, 0.6)), (NumberSequenceKeypoint.new(0.05, 1.2)),
            NumberSequenceKeypoint.new(1, 0.4),
          })

          particleEmitter.Transparency = NumberSequence.new({
            (NumberSequenceKeypoint.new(0, 0)), (NumberSequenceKeypoint.new(0.7, 0)),
            NumberSequenceKeypoint.new(1, 1),
          })

          particleEmitter.EmissionDirection = Enum.NormalId.Front
          particleEmitter.Lifetime = NumberRange.new(0.3)
          particleEmitter.Rate = 0
          particleEmitter.Speed = NumberRange.new(12)
          particleEmitter.Acceleration = new(0, 4, 0)
          particleEmitter.SpreadAngle = Vector2.new(0, 180)
          particleEmitter.Shape = Enum.ParticleEmitterShape.Disc
          particleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
          particleEmitter.LockedToPart = true
          particleEmitter.Parent = part
          particleEmitter:Emit(24)

          local v515
          v515 = debris

          debris:AddItem(part, 0.5)
          return
        end
      end

      function f37(p67)
        local v516 = p67
        local v517, v518, v519, v520

        if not p67 then
          return
        else
          local packedGemstone
          packedGemstone = p67:FindFirstChild("PackedGemstone")

          local v521
          v521 = packedGemstone

          local handle2
          handle2 = packedGemstone
          handle2 = packedGemstone and packedGemstone:FindFirstChild("Handle")

          local v522
          v522 = handle2

          do
          end

          local rightArm
          rightArm = handle2 or p67:FindFirstChild("Right Arm")

          if not rightArm then
            return
          else
            local part2
            part2 = Instance.new("Part")
            part2.Transparency = 1
            part2.Size = new(0.1, 0.1, 0.1)
            part2.CanCollide = false
            part2.Massless = true
            part2.Parent = workspace

            local weld
            weld = Instance.new("Weld")
            weld.Part0 = part2
            weld.Part1 = rightArm

            local v523
            v523 = packedGemstone
            v523 = packedGemstone and new2()

            local v524
            v524 = v523

            do
            end

            weld.C0 = v523 or new2(0.4, 0.6, 0.7)
            weld.Parent = part2

            local particleEmitter2
            particleEmitter2 = Instance.new("ParticleEmitter")
            particleEmitter2.LightInfluence = 0
            particleEmitter2.Brightness = 2

            particleEmitter2.Size = NumberSequence.new({
              (NumberSequenceKeypoint.new(0, 0)), (NumberSequenceKeypoint.new(0.1, 0.6)),
              NumberSequenceKeypoint.new(1, 0),
            })

            particleEmitter2.EmissionDirection = Enum.NormalId.Top
            particleEmitter2.Lifetime = NumberRange.new(0.8)
            particleEmitter2.Rate = 0
            particleEmitter2.RotSpeed = NumberRange.new(270)
            particleEmitter2.Speed = NumberRange.new(0)

            do
            end

            do
            end

            particleEmitter2.Shape = packedGemstone and Enum.ParticleEmitterShape.Disc
              or Enum.ParticleEmitterShape.Sphere

            do
            end

            do
            end

            particleEmitter2.ShapeStyle = packedGemstone
                and Enum.ParticleEmitterShapeStyle.Surface
              or Enum.ParticleEmitterShapeStyle.Volume

            particleEmitter2.LockedToPart = true
            particleEmitter2.Parent = part2
            particleEmitter2:Emit(1)

            local v525
            v525 = debris

            debris:AddItem(part2, 1)
            return
          end
        end
      end

      function f38(p68)
        local v526 = p68
        local v527, v528, v529, v530, v531
        wait(1)
        f35(p68)
        local v532 = p68
        local waitForChild11 = (p68:WaitForChild("Humanoid", 5))
        local v533 = p68
        local waitForChild12 = (p68:WaitForChild("HumanoidRootPart", 5))

        do
        end

        do
        end

        local v534, v535, v536, v537, jump

        if not waitForChild11 or not waitForChild12 then
          return
        else
          v534 = true
          v535 = 0
          v536 = 0
          v537 = false
          jump = false

          local heartbeat
          heartbeat = runService2.Heartbeat

          do
          end

          local connect16

          connect16 = heartbeat:Connect(function()
            do
            end

            local v538 = not waitForChild11 or not waitForChild11.Parent
            local v539, v540, v541, v542

            if v538 then
              return
            else
              do
              end

              do
              end

              if jump and not waitForChild11.Jump then
                v535 = (time())
              end

              do
              end

              do
              end

              if v537 and (time()) - v536 >= 0.6 then

                do
                end

                v537 = false

                spawn(function()
                  f37(p68)
                  return
                end)
              end

              jump = waitForChild11.Jump
              return
            end
          end)

          table.insert((getgenv()).ConexoesFTF, connect16)

          local stateChanged
          stateChanged = waitForChild11.StateChanged

          do
          end

          local connect17

          connect17 = stateChanged:Connect(function(p69, p70)
            do
            end

            do
            end

            if p70 == Enum.HumanoidStateType.Landed and not waitForChild11.Jump then
              v534 = true
            end

            return
          end)

          table.insert((getgenv()).ConexoesFTF, connect17)

          local jumpRequest
          jumpRequest = userInputService2.JumpRequest

          do
          end

          local connect18

          connect18 = jumpRequest:Connect(function()
            local v543 = not waitForChild11
            local v544 = v543
            local v545, v546, v547, v548, v549

            if not v543 then
              do
              end

              do
              end

              v544 = not waitForChild12 or not waitForChild12.Parent
            end

            local raycastParams2

            if v544 then
              return
            else
              raycastParams2 = (RaycastParams.new())
              raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
              raycastParams2.FilterDescendantsInstances = { p68 }
              raycastParams2.RespectCanCollide = true

              v4(function()
                raycastParams2.CollisionGroup = "PLAYERS_BODIES"
                return
              end)

              local distance
              distance = 16

              local v550, v551

              v551, v550 = v4(function()
                do
                end

                return workspace:Blockcast(
                  waitForChild12.CFrame, (new(2.2, 2, 1.4)), (new(0, -16, 0)), raycastParams2
                )
              end)

              do
              end

              if v551 and v550 then
                distance = v550.Distance
              end

              local v552
              v552 = waitForChild11

              local getState
              getState = waitForChild11:GetState()

              local v553
              v553 = v534

              local v554
              v554 = v553

              if v553 then
                local v555
                v555 = distance > 3.5

                local v556
                v556 = v555

                if v555 then
                  local v557
                  v557 = waitForChild12.AssemblyLinearVelocity.Y < 16

                  local v558
                  v558 = v557

                  if v557 then
                    local v559
                    v559 = getState == Enum.HumanoidStateType.Freefall

                    local v560
                    v560 = v559

                    if v559 then
                      local v561
                      v561 = waitForChild11.FloorMaterial == Enum.Material.Air

                      local v562
                      v562 = v561

                      if v561 then
                        do
                        end

                        do
                        end

                        v562 = (time()) - v535 >= 0.05 and (time()) - v536 >= 0.6
                      end

                      v560 = v562
                    end

                    v558 = v560
                  end

                  v556 = v558
                end

                v554 = v556
              end

              if v554 then
                v534 = false
                waitForChild12.AssemblyLinearVelocity = new(0, 36, 0)
                v536 = (time())
                v537 = true
                f36(waitForChild12)
              end

              return
            end
          end)

          table.insert((getgenv()).ConexoesFTF, connect18)
          return
        end
      end

      if localPlayer2.Character then
        spawn(f38, localPlayer2.Character)
      end

      do
      end

      connect15 = (localPlayer2.CharacterAdded:Connect(function(character8)
        spawn(f38, character8)
        return
      end))

      table.insert((getgenv()).ConexoesFTF, connect15)
    else
      if connect15 then
        do
        end

        connect15:Disconnect()
        connect15 = nil
      end

      if (getgenv()).ConexoesFTF then
        for v563, v564 in v3((getgenv()).ConexoesFTF) do
          local v565 = v564

          v4(function()
            local v566 = v565
            v565:Disconnect()
            return
          end)
        end
      end

      ;(getgenv()).ConexoesFTF = {}

      if (getgenv()).PulosOriginais then
        for v567, v568 in v3((getgenv()).PulosOriginais) do
          local v569 = v568

          v4(function()
            local v570 = v569
            v569:Enable()
            return
          end)
        end
      end

      ;(getgenv()).PulosOriginais = {}
    end

    return
  end)

  local connect19

  library:CreateToggleKeybind(page, "Noclip", false, "None", function(p71)
    local v571, v572

    if p71 then
      if not connect19 then
        do
        end

        connect19 = (runService.Stepped:Connect(function()
          local v573, v574, v575

          if v47 then
            do
            end

            local getDescendants2
            getDescendants2 = v47:GetDescendants()

            for i14 = 1, #getDescendants2 do
              local v576
              v576 = getDescendants2[i14]

              do
              end

              do
              end

              if (v576:IsA("BasePart")) and v576.CanCollide then
                v576.CanCollide = false
              end
            end
          end

          return
        end))
      end
    else
      if connect19 then
        do
        end

        connect19:Disconnect()
        connect19 = nil
      end
    end

    return
  end)

  local shiftLockCrosshair, connect20

  library:CreateToggleKeybind(page, "ShiftLock", false, "None", function(p72)
    local v577 = p72
    local v578, v579, v580, v581
    v20 = p72

    if p72 then
      if not shiftLockCrosshair then
        shiftLockCrosshair = (Instance.new("ImageLabel"))
        shiftLockCrosshair.Name = "ShiftLockCrosshair"
        shiftLockCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
        shiftLockCrosshair.Position = UDim2.new(0.5, 0, 0.5, -29)
        shiftLockCrosshair.Size = UDim2.new(0.04, 0, 0.04, 0)
        shiftLockCrosshair.BackgroundTransparency = 1
        shiftLockCrosshair.Image = "rbxasset://textures/MouseLockedCursor.png"
        shiftLockCrosshair.Visible = true
        shiftLockCrosshair.ZIndex = 10

        local uiAspectRatioConstraint
        uiAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        uiAspectRatioConstraint.AspectRatio = 1
        uiAspectRatioConstraint.Parent = shiftLockCrosshair

        local v582
        v582 = coreGui

        local nexVoidHub
        nexVoidHub = coreGui:FindFirstChild("NexVoidHub")

        local nexVoidHub2
        nexVoidHub2 = nexVoidHub

        if not nexVoidHub then
          do
          end

          nexVoidHub2 = localPlayer.PlayerGui:FindFirstChild("NexVoidHub")
        end

        do
        end

        shiftLockCrosshair.Parent = nexVoidHub2
      else
        shiftLockCrosshair.Visible = true
      end

      local v583
      v583 = runService

      runService:BindToRenderStep("FinalNailSync", Enum.RenderPriority.Camera.Value + 1, f4)

      if not connect20 then
        do
        end

        connect20 = (localPlayer.CharacterAdded:Connect(function(character9)
          if v20 then
            local v584
            v584 = runService

            runService:UnbindFromRenderStep("FinalNailSync")
            wait(0.000005)

            local v585
            v585 = runService

            runService:BindToRenderStep(
              "FinalNailSync", Enum.RenderPriority.Camera.Value + 1, f4
            )
          end

          return
        end))
      end
    else
      if shiftLockCrosshair then
        shiftLockCrosshair.Visible = false
      end

      local v586
      v586 = runService

      runService:UnbindFromRenderStep("FinalNailSync")

      if connect20 then
        do
        end

        connect20:Disconnect()
        connect20 = nil
      end

      v4(function()
        if userGameSettings then
          userGameSettings.RotationType = Enum.RotationType.MovementRelative
        end

        return
      end)

      userInputService.MouseBehavior = Enum.MouseBehavior.Default
    end

    return
  end)

  local connect21

  library:CreateToggle(page, "Inf Jump", false, function(p73)
    local v587 = p73
    local v588, v589
    v19 = p73

    if p73 then
      if not connect21 then
        do
        end

        connect21 = (userInputService.JumpRequest:Connect(function()
          if v19 then
            v4(function()
              local v590 = waitForChild
              local v591 = waitForChild2
              local v592 = v590 and v591
              local jumpPower

              if v592 then
                if v590.UseJumpPower then
                  jumpPower = v590.JumpPower
                else
                  jumpPower = math.sqrt(2 * v2.Gravity * v590.JumpHeight)
                end

                local assemblyLinearVelocity
                assemblyLinearVelocity = v591.AssemblyLinearVelocity

                v591.AssemblyLinearVelocity = new(
                  assemblyLinearVelocity.X, jumpPower, assemblyLinearVelocity.Z
                )
              end

              return
            end)
          end

          return
        end))
      end
    else
      if connect21 then
        do
        end

        connect21:Disconnect()
        connect21 = nil
      end
    end

    return
  end)

  local v593

  library:CreateToggle(page, "Auto Interact", false, function(p74)
    local v594 = p74
    v39 = p74
    local f39

    if p74 then

      do
      end

      v41 = false

      do
      end

      f39 = function(p75)
        local v595 = p75
        local v596

        if not p75 then
          return false
        else
          local lower
          lower = string.lower

          do
          end

          local name
          name = p75.Name or ""

          local v597
          v597 = lower

          local v598
          v598 = {}

          local v599
          v599 = lower(name)

          if v40 == "All" then
            v598 = { "singledoor", "doubledoor", "exitdoor", "computertable", "freezepod" }
          else
            if v40 == "Doors" then
              v598 = { "singledoor", "doubledoor", "exitdoor" }
            else
              if v40 == "Computers" then
                v598 = { "computertable" }
              else
                if v40 == "Capsules" then
                  v598 = { "freezepod" }
                end
              end
            end
          end

          for i15 = 1, #v598 do
            if (string.find(v599, v598[i15])) then
              return true
            end
          end

          return false
        end
      end

      v593 = (spawn(function()
        local v600, v601, v602, v603

        while v39 do
          wait(0.1)

          local v604
          v604 = waitForChild

          local v605
          v605 = waitForChild2

          do
          end

          do
          end

          if not v605 or not v604 then
            if v41 then
              v41 = false

              v4(function()
                do
                end

                replicatedStorage.RemoteEvent:FireServer("Input", "Action", false)
                return
              end)
            end

            wait(0.5)
          else
            local v606
            v606 = false

            if not (v604.MoveDirection.Magnitude > 0) then
              local overlapParams2
              overlapParams2 = OverlapParams.new()
              overlapParams2.FilterType = Enum.RaycastFilterType.Exclude
              overlapParams2.FilterDescendantsInstances = { v47 }

              do
              end

              local getPartBoundsInRadius

              getPartBoundsInRadius = workspace:GetPartBoundsInRadius(
                v605.Position, 8, overlapParams2
              )

              for i16 = 1, #getPartBoundsInRadius do
                do
                end

                local model2
                model2 = getPartBoundsInRadius[i16]:FindFirstAncestorOfClass("Model")

                local v607
                v607 = model2

                do
                end

                if model2 and f39(model2) then
                  v606 = true
                  break
                end
              end
            end

            if v606 then
              if not v41 then
                v41 = true

                v4(function()
                  do
                  end

                  replicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                  return
                end)
              end
            else
              if v41 then
                v41 = false
              end
            end
          end
        end

        return
      end))
    else
      if v593 then
        cancel(v593)
        v593 = nil
      end

      if v41 then
        v41 = false

        v4(function()
          do
          end

          replicatedStorage.RemoteEvent:FireServer("Input", "Action", false)
          return
        end)
      end
    end

    return
  end)

  library:CreateDropdown(page, "Interact Mode", { "All", "Doors", "Computers", "Capsules" }, "All", function(p76)
    v40 = p76
    return
  end)

  local connect22

  library:CreateToggleKeybind(page, "Auto Wallhop", false, "None", function(p77)
    local v608 = p77
    local v609, v610
    v42 = p77
    local f40, instance10

    if p77 then
      function f40()
        local v611

        if v43 then
          return
        else
          v43 = true

          local v612
          v612 = waitForChild

          local v613
          v613 = not v612

          local v614
          v614 = waitForChild2

          do
          end

          if v613 or not v614 then
            v43 = false
            return
          else
            v612:ChangeState(Enum.HumanoidStateType.Jumping)

            v614.AssemblyLinearVelocity = Vector3.new(
              v614.AssemblyLinearVelocity.X, 50, v614.AssemblyLinearVelocity.Z
            )

            local cframe5
            cframe5 = currentCamera.CFrame

            currentCamera.CFrame = cframe5 * (CFrame.Angles(0, (math.rad(180)), 0))
            wait(0.01)
            currentCamera.CFrame = cframe5
            v43 = false
            return
          end
        end
      end

      instance10 = nil

      do
      end

      connect22 = (runService.Heartbeat:Connect(function()
        local v615, v616, v617, v618

        if not v42 then
          return
        else
          local v619
          v619 = clock()

          if v619 - v44 < 0.016 then
            return
          else
            local v620
            v620 = waitForChild2

            if not v620 then
              return
            else
              local raycastParams3
              raycastParams3 = RaycastParams.new()
              raycastParams3.FilterDescendantsInstances = { v47 }
              raycastParams3.FilterType = Enum.RaycastFilterType.Exclude

              do
              end

              local raycast

              raycast = workspace:Raycast(
                v620.Position, currentCamera.CFrame.LookVector * 3, raycastParams3
              )

              do
              end

              if raycast and raycast.Instance.CanCollide then
                do
                end

                do
                end

                if instance10 and instance10 ~= raycast.Instance then
                  v44 = v619
                  f40()
                end

                instance10 = raycast.Instance
              else
                instance10 = nil
              end

              return
            end
          end
        end
      end))
    else
      if connect22 then
        do
        end

        connect22:Disconnect()
        connect22 = nil
      end

      v43 = false
    end

    return
  end)

  local connect23, v621

  library:CreateToggle(page, "Macro", false, function(p78)
    local v622 = p78
    local v623, v624, v625, v626

    if p78 then
      do
      end

      connect23 = (userInputService.InputBegan:Connect(function(input, p79)
        local v627 = input

        do
        end

        local v628 = not p79 and v45 ~= "None"
        local v629

        if v628 then
          local v630
          v630 = Enum.KeyCode[v45]

          do
          end

          if v630 and input.KeyCode == v630 then
            f18()
          end
        end

        return
      end))

      if userInputService.TouchEnabled then
        if not v621 then
          local macroMobileGui
          macroMobileGui = Instance.new("ScreenGui")
          macroMobileGui.Name = "MacroMobileGui"
          macroMobileGui.ResetOnSpawn = false
          macroMobileGui.Parent = coreGui

          local textButton
          textButton = Instance.new("TextButton")
          textButton.Size = UDim2.new(0, 80, 0, 80)
          textButton.Position = UDim2.new(0.15, 0, 0.5, -40)
          textButton.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
          textButton.Text = ""
          textButton.Active = true
          textButton.Draggable = true
          textButton.Parent = macroMobileGui

          local uiCorner
          uiCorner = Instance.new("UICorner")
          uiCorner.CornerRadius = UDim.new(0, 40)
          uiCorner.Parent = textButton

          local uiStroke
          uiStroke = Instance.new("UIStroke")
          uiStroke.Color = Color3.fromRGB(35, 35, 35)
          uiStroke.Thickness = 1
          uiStroke.Parent = textButton

          local textLabel
          textLabel = Instance.new("TextLabel")
          textLabel.Size = UDim2.new(1, 0, 0, 20)
          textLabel.Position = UDim2.new(0, 0, 0.35, 0)
          textLabel.BackgroundTransparency = 1
          textLabel.Text = "MACRO"
          textLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
          textLabel.Font = Enum.Font.GothamBold
          textLabel.TextSize = 13
          textLabel.Parent = textButton

          do
          end

          textButton.MouseButton1Click:Connect(f18)
          v621 = macroMobileGui
        else
          v621.Enabled = true
        end
      end
    else
      if connect23 then
        do
        end

        connect23:Disconnect()
        connect23 = nil
      end

      if v621 then
        do
        end

        v621:Destroy()
        v621 = nil
      end
    end

    return
  end)

  library:CreateDropdown(page, "Macro Keybind", { "F", "E", "Q", "C", "V", "G", "Z", "X", "B", "None" }, "F", function(p80)
    v45 = p80
    return
  end)

  return
end
