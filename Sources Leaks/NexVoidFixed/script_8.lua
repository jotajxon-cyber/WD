-- This file was generated https://discord.gg/FkvN8UrXzt
-- by darl_cat_dev

do
end

return function(p1)
  local library, page, players, localPlayer, workspace, tweenService, theme, userConfigs, v25,
    soundService, replicatedStorage, new, fromRGB, new2, wait, lower, clamp, floor, v26, v27,
    v28, v29, insert, clear, find, match, v30, v31, v32, v33, v34, v35, volEnabled,
    volFootstepsMultiplier, volJumpMultiplier, volFallMultiplier, distEnabled,
    distFootstepsMultiplier, distJumpMultiplier, distFallMultiplier, v36, nexVoidCustomMusic,
    v37, v38, v39, v40, v41, v42, v43, v99, v107, v108, frame, frame2, frame3, frame4, frame5,
    frame6, v344, v345, textButton4, textLabel9, frame13, textBox, textButton5, textLabel12,
    frame16, textLabel14, v397, v398, v399, customSoundWalk, customSoundJump, customSoundFall

  do
    local v1 = p1

    do
    end

    library = p1.Page and p1.Library
    local v2 = library
    page = p1.Page
    players = p1.Players
    localPlayer = p1.LocalPlayer
    workspace = p1.Workspace
    tweenService = p1.TweenService
    theme = p1.Theme
    userConfigs = p1.UserConfigs
    local userInputService = p1.UserInputService
    local userInputService2 = userInputService

    local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20,
      v21, v22, v23, v24

    if not userInputService then
      do
      end

      userInputService2 = game:GetService("UserInputService")
    end

    v25 = userInputService2
  end

  do
    do
    end

    soundService = (game:GetService("SoundService"))

    do
    end

    replicatedStorage = (game:GetService("ReplicatedStorage"))
    new = Instance.new
    fromRGB = Color3.fromRGB
    new2 = UDim2.new
    local new3 = TweenInfo.new
    wait = task.wait
    lower = string.lower
    clamp = math.clamp
    floor = math.floor
    v26 = pairs
    v27 = typeof
    v28 = setmetatable
    v29 = pcall
    insert = table.insert
    clear = table.clear
    find = string.find
    match = string.match
    v30 = (new3(0.15))
    v31 = (new3(0.2))
    v32 = (new3(0.3))
  end

  v33 = { MuteSteps = false, MuteJumps = false, MuteHack = false }
  v34 = { Running = 0, Jumping = 0, Landing = 0 }
  v35 = (v28({}, { __mode = "k" }))
  volEnabled = userConfigs.Vol_Enabled

  if volEnabled == nil then
    volEnabled = false
  end

  volFootstepsMultiplier = userConfigs.Vol_FootstepsMultiplier or 10
  volJumpMultiplier = userConfigs.Vol_JumpMultiplier or 10
  volFallMultiplier = userConfigs.Vol_FallMultiplier or 10
  distEnabled = userConfigs.Dist_Enabled

  if distEnabled == nil then
    distEnabled = false
  end

  distFootstepsMultiplier = userConfigs.Dist_FootstepsMultiplier or 10
  distJumpMultiplier = userConfigs.Dist_JumpMultiplier or 10
  distFallMultiplier = userConfigs.Dist_FallMultiplier or 10
  v36 = {}

  nexVoidCustomMusic = (new("Sound"))
  nexVoidCustomMusic.Name = "NexVoid_CustomMusic"
  nexVoidCustomMusic.Looped = true
  nexVoidCustomMusic.Volume = 0.5
  nexVoidCustomMusic.Parent = soundService

  v37 = {
    { Name = "six seven", ID = "139780631670217" },
    { Name = "low cortisol", ID = "110919391228823" },
    { Name = "His Love", ID = "140684861805080" },
    { Name = "7 years of trying", ID = "90964788762820" },
    { Name = "7 years", ID = "115598617339786" },
    { Name = "Never Alone", ID = "86404842974521" },
    { Name = "ballerina cappucina", ID = "140675348569592" },
    { Name = "its you", ID = "139010646759693" }, { Name = "na na na", ID = "94884255368589" },
    { Name = "King Nasir Phonk", ID = "76650356472656" },
    { Name = "Metamorphosis", ID = "15689451063" },
    { Name = "Sin Teen", ID = "121242950842428" },
  }

  v38 = { "Hammer", "Gemstone Hammer", "Iron Hammer", "Mallet" }

  v39 = {
    action = true,
    warning = true,
    heartbeat = true,
    terror = true,
  }

  v40 = false
  v41 = {}
  v42 = (v28({}, { __mode = "k" }))
  v43 = v28({}, { __mode = "k" })

  local function f1(p2, p3, p4, p5)
    local v44 = p3
    local v45 = p2
    local v46 = p4
    local v47 = p5
    local uiGradient = p2:FindFirstChildOfClass("UIGradient")
    local v48 = uiGradient

    do
    end

    local uiGradient2 = uiGradient or new("UIGradient")

    uiGradient2.Color = ColorSequence.new({
      (ColorSequenceKeypoint.new(0, p3)), ColorSequenceKeypoint.new(1, p4),
    })

    uiGradient2.Rotation = p5 or 45
    uiGradient2.Parent = p2

    return uiGradient2
  end

  do
    do
    end

    local v49 = v43
    local v50 = f1
  end

  local f2

  local function f3(p6)
    local v51 = p6

    task.spawn(function()
      local v52 = p6
      local waitForChild = p6:WaitForChild("HumanoidRootPart", 10)
      local v53, v54, v55, v56

      if not waitForChild then
        return
      else
        wait(0.5)

        if not v35[p6] then
          v35[p6] = {}

          for v57, v58 in v26(v34) do
            local findFirstChild
            findFirstChild = waitForChild:FindFirstChild(v57)

            do
            end

            if findFirstChild and findFirstChild.ClassName == "Sound" then
              v35[p6][v57] = findFirstChild.SoundId
            end
          end
        end

        for v59, v60 in v26(v34) do
          local v61
          v61 = v60 == 0

          local v62
          v62 = v61

          local findFirstChild2
          findFirstChild2 = waitForChild:FindFirstChild(v59)

          do
          end

          if v61 or v60 == "0" then
            local v63
            v63 = findFirstChild2

            if findFirstChild2 then
              do
              end

              do
              end

              v63 = v35[p6] and v35[p6][v59]
            end

            if v63 then
              findFirstChild2.SoundId = v35[p6][v59]
            end
          else
            local v64
            v64 = f2(v60)

            if v64 then
              do
              end

              if findFirstChild2 and findFirstChild2.ClassName == "Sound" then
                findFirstChild2.SoundId = v64
              else
                local sound
                sound = new("Sound")
                sound.Name = v59
                sound.Parent = waitForChild
                sound.SoundId = v64
              end
            end
          end
        end

        return
      end
    end)

    return
  end

  do
    f2 = function(p7)
      local v65 = p7

      do
      end

      local v66 = (type(p7)) == "number" and p7 > 0
      local v67, v68

      if v66 then
        return "rbxassetid://" .. p7
      else
        local v69
        v69 = (type(p7)) == "string"

        local v70
        v70 = v69

        if v69 then
          do
          end

          do
          end

          v70 = p7 ~= "" and p7 ~= "0"
        end

        if v70 then
          if not (find(p7, "rbxassetid://", 1, true)) then
            return "rbxassetid://" .. p7
          else
            return p7
          end
        else
          return nil
        end
      end
    end

    local v71 = f3
  end

  local function f4()
    local v72 = players
    local getPlayers = players:GetPlayers()
    local v73 = #getPlayers

    for i = 1, v73 do
      local v74
      v74 = getPlayers[i]

      if v74.Character then
        f3(v74.Character)
      end
    end

    return
  end

  do
    local function f5(p8)
      local v75 = p8
      local v76

      if p8.Character then
        f3(p8.Character)
      end

      do
      end

      p8.CharacterAdded:Connect(function(character)
        f3(character)
        return
      end)

      return
    end

    local v77 = players
    local getPlayers2 = players:GetPlayers()

    for j = 1, #getPlayers2 do
      f5(getPlayers2[j])
    end

    do
    end

    players.PlayerAdded:Connect(f5)
  end

  local function f6(p9)
    local v78 = p9
    local v79 = p9
    local waitForChild2 = (p9:WaitForChild("HumanoidRootPart", 10))
    local f7

    if not waitForChild2 then
      return
    else
      function f7(p10, p11)
        local v80 = p10
        local v81 = p11
        local v82, v83, v84, v85, v86, v87

        if not p10 then
          return
        else
          local volume
          volume = 0.5

          if p11 == "Running" then
            volume = 0.65
          end

          if p9 == localPlayer.Character then
            do
            end

            do
            end

            if p11 == "Running" and v33.MuteSteps then
              volume = 0
            end

            do
            end

            do
            end

            do
            end

            if (p11 == "Jumping" or p11 == "Landing") and v33.MuteJumps then
              volume = 0
            end
          end

          p10.Volume = volume

          local v88
          v88 = p10

          do
          end

          ;(p10:GetPropertyChangedSignal("Volume")):Connect(function()
            local v89, v90, v91, v92, v93

            if p9 == localPlayer.Character then
              do
              end

              do
              end

              if p11 == "Running" and v33.MuteSteps then
                p10.Volume = 0
              else
                do
                end

                do
                end

                do
                end

                if (p11 == "Jumping" or p11 == "Landing") and v33.MuteJumps then
                  p10.Volume = 0
                end
              end
            end

            return
          end)

          return
        end
      end

      task.spawn(function()
        local v94 = waitForChild2
        local waitForChild3 = waitForChild2:WaitForChild("Running", 5)

        if waitForChild3 then
          f7(waitForChild3, "Running")
        end

        local v95 = waitForChild2
        local waitForChild4 = waitForChild2:WaitForChild("Jumping", 5)

        if waitForChild4 then
          f7(waitForChild4, "Jumping")
        end

        local v96 = waitForChild2
        local waitForChild5 = waitForChild2:WaitForChild("Landing", 5)

        if waitForChild5 then
          f7(waitForChild5, "Landing")
        end

        return
      end)

      return
    end
  end

  do
    do
    end

    players.PlayerAdded:Connect(function(player)
      do
      end

      player.CharacterAdded:Connect(f6)
      return
    end)

    local v97 = players
    local getPlayers3 = players:GetPlayers()

    for k = 1, #getPlayers3 do
      local v98
      v98 = getPlayers3[k]

      if v98.Character then
        f6(v98.Character)
      end

      do
      end

      v98.CharacterAdded:Connect(f6)
    end

    v99 = {}
  end

  local v100 = { "keyboard", "typing", "type", "hack", "key" }

  local function f8(p12)
    local v101 = lower(p12.Name)

    do
    end

    for m = 1, #v100 do
      if (find(v101, v100[m], 1, true)) then
        return true
      end
    end

    return false
  end

  local function f9(p13)
    local v102 = p13
    local v103, v104
    p13.Volume = 0
    local v105 = p13
    local volume2 = p13:GetPropertyChangedSignal("Volume")

    do
    end

    do
    end

    insert(v99, {
      Signal = (volume2:Connect(function()
        p13.Volume = 0
        return
      end)),
      Object = p13,
    })

    return
  end

  local function f10(p14)
    local parent = p14.Parent

    while parent do
      if parent.Name == "ComputerTable" then
        return true
      else
        parent = parent.Parent
      end
    end

    return false
  end

  do
    local v106 = f9
    v107 = false
    v108 = {}
  end

  local v109 = { "hit", "smack", "damage", "crack", "bone", "bash", "punch", "impact" }

  do
  end

  local f11

  local function f12(p15)
    local v110 = p15
    local v111 = p15.ClassName == "Sound"
    local v112 = v111
    local v113, v114

    do
    end

    if v111 and f11(p15.Name) then
      p15.Volume = 0

      local v115
      v115 = p15

      local volume3
      volume3 = p15:GetPropertyChangedSignal("Volume")

      do
      end

      do
      end

      insert(v108, {
        Signal = (volume3:Connect(function()
          if p15.Volume > 0 then
            p15.Volume = 0
          end

          return
        end)),
        Object = p15,
      })
    end

    return
  end

  do
    f11 = function(p16)
      local v116 = lower(p16)

      do
      end

      for n = 1, #v109 do
        if (match(v116, v109[n])) then
          return true
        end
      end

      return false
    end

    local v117 = f12
  end

  local v118 = (v28({}, { __mode = "k" }))
  local v119 = (v28({}, { __mode = "k" }))
  local v120 = (v28({}, { __mode = "k" }))
  local v121 = (v28({}, { __mode = "k" }))
  local v122 = { Footsteps = 0.65, Jump = 0.5, Fall = 0.5 }
  local v123 = { Footsteps = 60, Jump = 80, Fall = 80 }

  local function f13(p17)
    local v124 = lower(p17.Name)
    local v125 = find(v124, "running", 1, true)
    local v126 = v125

    if not v125 then
      local v127
      v127 = find(v124, "walk", 1, true)

      local v128
      v128 = v127

      do
      end

      v126 = v127 or find(v124, "step", 1, true)
    end

    if v126 then
      return "Footsteps"
    else
      local v129
      v129 = find(v124, "jumping", 1, true)

      local v130
      v130 = v129

      do
      end

      if v129 or find(v124, "jump", 1, true) then
        return "Jump"
      else
        local v131
        v131 = find(v124, "landing", 1, true)

        local v132
        v132 = v131

        if not v131 then
          local v133
          v133 = find(v124, "fall", 1, true)

          local v134
          v134 = v133

          do
          end

          v132 = v133 or find(v124, "land", 1, true)
        end

        if v132 then
          return "Fall"
        else
          return nil
        end
      end
    end
  end

  local v135

  local function f14(p18)
    local v136 = p18
    local v137, v138, v139, v140, v141, v142, v143, v144

    if v135 then
      return
    else
      local v145
      v145 = v119[p18]

      if not v145 then
        return
      else
        do
        end

        local v146
        v146 = v120[p18] or v122[v145] or 0.5

        local v147
        v147 = v121[p18]

        local v148
        v148 = v146

        local v149
        v149 = v147 or v123[v145] or 100

        local v150
        v150 = v149

        local v151
        v151 = 1

        if volEnabled then
          if v145 == "Footsteps" then
            v151 = volFootstepsMultiplier / 10
          else
            if v145 == "Jump" then
              v151 = volJumpMultiplier / 10
            else
              if v145 == "Fall" then
                v151 = volFallMultiplier / 10
              end
            end
          end
        end

        local v152
        v152 = 1

        if distEnabled then
          if v145 == "Footsteps" then
            v152 = distFootstepsMultiplier / 10
          else
            if v145 == "Jump" then
              v152 = distJumpMultiplier / 10
            else
              if v145 == "Fall" then
                v152 = distFallMultiplier / 10
              end
            end
          end
        end

        local character2
        character2 = localPlayer.Character

        local isDescendantOf
        isDescendantOf = character2

        if character2 then
          local v153
          v153 = p18
          isDescendantOf = p18:IsDescendantOf(character2)
        end

        if isDescendantOf then
          do
          end

          do
          end

          if v145 == "Footsteps" and v33.MuteSteps then
            v151 = 0
          end

          do
          end

          do
          end

          do
          end

          if (v145 == "Jump" or v145 == "Fall") and v33.MuteJumps then
            v151 = 0
          end
        end

        v143 = v146 * v151
        v144 = v149 * v152
        v135 = true

        v29(function()
          if p18.Volume ~= v143 then
            p18.Volume = v143
          end

          if p18.RollOffMaxDistance ~= v144 then
            p18.RollOffMaxDistance = v144
          end

          return
        end)

        v135 = false
        return
      end
    end
  end

  do
    local v154 = f13
    v135 = false
    local v155 = f14
  end

  local function f15(p19)
    local v156 = p19
    local v157, v158

    if p19.ClassName == "Sound" then
      v118[p19] = true

      if not v120[p19] then
        v120[p19] = p19.Volume
      end

      if not v121[p19] then
        v121[p19] = p19.RollOffMaxDistance
      end

      local v159
      v159 = f13(p19)

      if v159 then
        v119[p19] = v159
        f14(p19)

        local v160
        v160 = p19

        do
        end

        ;(p19:GetPropertyChangedSignal("Volume")):Connect(function()
          f14(p19)
          return
        end)

        local v161
        v161 = p19

        do
        end

        ;(p19:GetPropertyChangedSignal("RollOffMaxDistance")):Connect(function()
          f14(p19)
          return
        end)
      end
    end

    return
  end

  local function f16()
    for v162 in v26(v118) do
      f14(v162)
    end

    return
  end

  do
    local v163 = f15
    local v164 = workspace
    local getDescendants = workspace:GetDescendants()

    for i6 = 1, #getDescendants do
      local v165
      v165 = getDescendants[i6]

      if v165.ClassName == "Sound" then
        f15(v165)
      end
    end

    do
    end

    workspace.DescendantAdded:Connect(function(descendant)
      local v166 = descendant

      if descendant.ClassName == "Sound" then
        f15(descendant)
      end

      return
    end)
  end

  local function f17(p20)
    local v167 = p20

    do
    end

    local team = p20.Team and p20.Team.Name == "Beast"
    local backpack

    if team then
      return true
    else
      local character3
      character3 = p20.Character

      if character3 then
        for i7 = 1, #v38 do
          if (character3:FindFirstChild(v38[i7])) then
            return true
          end
        end

        backpack = p20:FindFirstChild("Backpack")

        if backpack then
          for i8 = 1, #v38 do
            if (backpack:FindFirstChild(v38[i8])) then
              return true
            end
          end

          return false
        else
          return false
        end
      else
        backpack = p20:FindFirstChild("Backpack")

        if backpack then
          for i8 = 1, #v38 do
            if (backpack:FindFirstChild(v38[i8])) then
              return true
            end
          end

          return false
        else
          return false
        end
      end
    end
  end

  do
  end

  local f18

  local function f19(p21)
    local v168 = p21

    if not v40 then
      return
    else
      if p21.ClassName == "Sound" then
        if v39[(lower(p21.Name))] then
          f18(p21)
        end
      end

      return
    end
  end

  do
    f18 = function(p22)
      local v169 = p22
      local v170

      if not v40 then
        return
      else
        if p22.ClassName == "Sound" then
          if not v42[p22] then
            v43[p22] = p22.Volume
            p22.Volume = 0

            local v171
            v171 = p22

            do
            end

            v42[p22] = (p22:GetPropertyChangedSignal("Volume")):Connect(function()
              do
              end

              do
              end

              if v40 and p22.Volume > 0 then
                p22.Volume = 0
              end

              return
            end)
          end
        end

        return
      end
    end

    local v172 = f19
  end

  local function f20(p23)
    local v173 = p23

    if p23.ClassName == "Sound" then
      f18(p23)
    end

    return
  end

  do
    do
    end

    local v174 = f20
  end

  local function f21(p24)
    local v175 = p24

    do
    end

    local v176 = not p24 or not v40
    local v177

    if v176 then
      return
    else
      local getDescendants2
      getDescendants2 = p24:GetDescendants()

      for i9 = 1, #getDescendants2 do
        local v178
        v178 = getDescendants2[i9]

        if v178.ClassName == "Sound" then
          f18(v178)
        end
      end

      do
      end

      insert(v41, (p24.DescendantAdded:Connect(f20)))
      return
    end
  end

  local function f22(p25)
    local v179 = p25
    local v180 = replicatedStorage

    do
    end

    local value = (replicatedStorage:FindFirstChild("CurrentMap"))
      and replicatedStorage.CurrentMap.Value

    local v181 = value
    local v182, v183, v184, v185

    if value then
      if p25 then
        for v186, v187 in v26(value:GetChildren()) do
          local v188
          v188 = v187.Name == "ComputerTable"

          local v189
          v189 = v188

          if v188 then
            local screen
            screen = v187:FindFirstChild("Screen")

            local errorSound
            errorSound = screen

            if screen then
              do
              end

              errorSound = v187.Screen:FindFirstChild("ErrorSound")
            end

            v189 = errorSound
          end

          if v189 then
            do
            end

            v187.Screen.ErrorSound:Play()
          end
        end
      else
        local computerTable
        computerTable = value:FindFirstChild("ComputerTable")

        local v190
        v190 = computerTable

        if computerTable then
          local screen2
          screen2 = computerTable:FindFirstChild("Screen")

          local errorSound2
          errorSound2 = screen2

          if screen2 then
            do
            end

            errorSound2 = computerTable.Screen:FindFirstChild("ErrorSound")
          end

          v190 = errorSound2
        end

        if v190 then
          do
          end

          computerTable.Screen.ErrorSound:Play()
        end
      end
    end

    return
  end

  local f23

  local function f24(p26)
    local v191 = p26
    local v192, v193
    v40 = p26

    if p26 then
      local v194
      v194 = workspace

      local getDescendants3
      getDescendants3 = workspace:GetDescendants()

      for i10 = 1, #getDescendants3 do
        f23(getDescendants3[i10])
      end

      local v195
      v195 = soundService

      local getDescendants4
      getDescendants4 = soundService:GetDescendants()

      for i11 = 1, #getDescendants4 do
        f23(getDescendants4[i11])
      end

      do
      end

      local connect
      connect = workspace.DescendantAdded:Connect(f23)

      do
      end

      local connect2
      connect2 = soundService.DescendantAdded:Connect(f23)

      insert(v41, connect)
      insert(v41, connect2)

      insert(v41, (task.spawn(function()
        local v196 = v28({}, { __mode = "k" })
        local v197, v198, v199

        while v40 do
          local v200
          v200 = players

          local getPlayers4
          getPlayers4 = players:GetPlayers()

          for i12 = 1, #getPlayers4 do
            local v201
            v201 = getPlayers4[i12]

            do
            end

            do
            end

            if v201.Character and f17(v201) then
              if not v196[v201] then
                v196[v201] = true
                task.spawn(f21, v201.Character)

                do
                end

                insert(v41, (v201.CharacterAdded:Connect(function(character4)
                  task.spawn(f21, character4)
                  return
                end)))
              end
            end
          end

          wait(1)
        end

        return
      end)))
    else
      for i13 = 1, #v41 do
        local v202
        v202 = v41[i13]

        if (v27(v202)) == "RBXScriptConnection" then
          v202:Disconnect()
        else
          if (v27(v202)) == "thread" then
            task.cancel(v202)
          end
        end
      end

      clear(v41)

      for v203, v204 in v26(v42) do
        if v204 then
          v204:Disconnect()
        end
      end

      clear(v42)

      for v205, v206 in v26(v43) do
      end

      clear(v43)
    end

    return
  end

  do
    f23 = function(p27)
      local v207 = p27

      if p27.ClassName == "Sound" then
        f19(p27)
      end

      return
    end

    local v208 = f24
    local v209 = f22
  end

  local function f25()
    local v210 = replicatedStorage

    do
    end

    local value2 = (replicatedStorage:FindFirstChild("CurrentMap"))
      and replicatedStorage.CurrentMap.Value

    local v211 = value2
    local v212 = value2
    local v213, v214

    if value2 then
      local facilitySiren
      facilitySiren = value2:FindFirstChild("FacilitySiren")

      local soundExitsUnlock
      soundExitsUnlock = facilitySiren

      if facilitySiren then
        do
        end

        soundExitsUnlock = value2.FacilitySiren:FindFirstChild("SoundExitsUnlock")
      end

      v212 = soundExitsUnlock
    end

    if v212 then
      do
      end

      value2.FacilitySiren.SoundExitsUnlock:Play()
    end

    return
  end

  do
    frame = new("Frame")
    frame.Size = new2(1, -2, 0, 0)
    frame.AutomaticSize = Enum.AutomaticSize.Y
    frame.BackgroundTransparency = 1
    frame.ZIndex = 10
    frame.Parent = page

    local v215 = new("UIListLayout", frame)
    v215.FillDirection = Enum.FillDirection.Horizontal
    v215.Padding = UDim.new(0, 12)
    v215.SortOrder = Enum.SortOrder.LayoutOrder

    frame2 = new("Frame")
    frame2.Size = new2(1, -2, 0, 0)
  end

  do
    frame2.AutomaticSize = Enum.AutomaticSize.Y
    frame2.BackgroundTransparency = 1
    frame2.ZIndex = 10
    frame2.Parent = page

    local v216 = new("UIListLayout", frame2)
    v216.FillDirection = Enum.FillDirection.Horizontal
    v216.Padding = UDim.new(0, 12)
    v216.SortOrder = Enum.SortOrder.LayoutOrder

    frame3 = new("Frame")
    frame3.Size = new2(0.5, -6, 0, 0)
    frame3.AutomaticSize = Enum.AutomaticSize.Y
    frame3.BackgroundColor3 = Color3.new(0, 0, 0)
  end

  do
    frame3.BackgroundTransparency = 0.45
    frame3.BorderSizePixel = 0
    frame3.LayoutOrder = 1
    frame3.ZIndex = 11
    frame3.Parent = frame

    ;(new("UICorner", frame3)).CornerRadius = UDim.new(0, 6)

    local v217 = new("UIStroke", frame3)
    v217.Color = fromRGB(40, 40, 40)
    v217.Thickness = 1

    local v218 = new("UIListLayout", frame3)
    v218.SortOrder = Enum.SortOrder.LayoutOrder
    v218.Padding = UDim.new(0, 4)
  end

  do
    local v219 = new("UIPadding", frame3)
    v219.PaddingTop = UDim.new(0, 8)
    v219.PaddingBottom = UDim.new(0, 8)
    v219.PaddingLeft = UDim.new(0, 10)
    v219.PaddingRight = UDim.new(0, 10)

    frame4 = new("Frame")
    frame4.Size = new2(0.5, -6, 0, 0)
    frame4.AutomaticSize = Enum.AutomaticSize.Y
    frame4.BackgroundColor3 = Color3.new(0, 0, 0)
    frame4.BackgroundTransparency = 0.45
    frame4.BorderSizePixel = 0
    frame4.LayoutOrder = 2
  end

  do
    frame4.ZIndex = 11
    frame4.Parent = frame

    ;(new("UICorner", frame4)).CornerRadius = UDim.new(0, 6)

    local v220 = new("UIStroke", frame4)
    v220.Color = fromRGB(40, 40, 40)
    v220.Thickness = 1

    local v221 = new("UIListLayout", frame4)
    v221.SortOrder = Enum.SortOrder.LayoutOrder
    v221.Padding = UDim.new(0, 4)

    local v222 = new("UIPadding", frame4)
    v222.PaddingTop = UDim.new(0, 8)
    v222.PaddingBottom = UDim.new(0, 8)
    v222.PaddingLeft = UDim.new(0, 10)
    v222.PaddingRight = UDim.new(0, 10)
  end

  do
    frame5 = new("Frame")
    frame5.Size = new2(0.5, -6, 0, 0)
    frame5.AutomaticSize = Enum.AutomaticSize.Y
    frame5.BackgroundColor3 = Color3.new(0, 0, 0)
    frame5.BackgroundTransparency = 0.45
    frame5.BorderSizePixel = 0
    frame5.LayoutOrder = 1
    frame5.ZIndex = 11
    frame5.Parent = frame2

    ;(new("UICorner", frame5)).CornerRadius = UDim.new(0, 6)

    local v223 = new("UIStroke", frame5)
    v223.Color = fromRGB(40, 40, 40)
    v223.Thickness = 1
  end

  do
    local v224 = new("UIListLayout", frame5)
    v224.SortOrder = Enum.SortOrder.LayoutOrder
    v224.Padding = UDim.new(0, 4)

    local v225 = new("UIPadding", frame5)
    v225.PaddingTop = UDim.new(0, 8)
    v225.PaddingBottom = UDim.new(0, 8)
    v225.PaddingLeft = UDim.new(0, 10)
    v225.PaddingRight = UDim.new(0, 10)

    frame6 = new("Frame")
    frame6.Size = new2(0.5, -6, 0, 0)
    frame6.AutomaticSize = Enum.AutomaticSize.Y
    frame6.BackgroundColor3 = Color3.new(0, 0, 0)
  end

  do
    frame6.BackgroundTransparency = 0.45
    frame6.BorderSizePixel = 0
    frame6.LayoutOrder = 2
    frame6.ZIndex = 11
    frame6.Parent = frame2

    ;(new("UICorner", frame6)).CornerRadius = UDim.new(0, 6)

    local v226 = new("UIStroke", frame6)
    v226.Color = fromRGB(40, 40, 40)
    v226.Thickness = 1

    local v227 = new("UIListLayout", frame6)
    v227.SortOrder = Enum.SortOrder.LayoutOrder
    v227.Padding = UDim.new(0, 4)
  end

  do
    local v228 = new("UIPadding", frame6)
    v228.PaddingTop = UDim.new(0, 8)
    v228.PaddingBottom = UDim.new(0, 8)
    v228.PaddingLeft = UDim.new(0, 10)
    v228.PaddingRight = UDim.new(0, 10)
  end

  local function f26(p28, p29, p30, p31)
    local v229 = p28
    local v230 = p30
    local v231 = p29
    local v232 = p31
    local textButton = new("TextButton")
    local v233

    textButton.Size = new2(1, 0, 0, 30)
    textButton.BackgroundTransparency = 1
    textButton.Text = ""
    textButton.ZIndex = p28.ZIndex + 1
    textButton.Parent = p28

    local textLabel = (new("TextLabel"))
    textLabel.Size = new2(1, -40, 1, 0)
    textLabel.Position = new2(0, 5, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = p29
    textLabel.Font = theme.Font
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextScaled = true

    local v234 = new("UITextSizeConstraint", textLabel)
    v234.MinTextSize = 7
    v234.MaxTextSize = 11

    textLabel.TextColor3 = theme.TextDark
    textLabel.ZIndex = textButton.ZIndex + 1
    textLabel.Parent = textButton

    local frame7 = (new("Frame"))
    frame7.Size = new2(0, 30, 0, 14)
    frame7.Position = new2(1, -30, 0.5, -7)
    frame7.BackgroundColor3 = theme.SwitchOff
    frame7.ZIndex = textButton.ZIndex + 1
    frame7.Parent = textButton

    ;(new("UICorner", frame7)).CornerRadius = UDim.new(1, 0)
    local v235 = (f1(frame7, theme.SwitchOff, theme.SwitchOff, 90))

    local frame8 = (new("Frame"))
    frame8.Size = new2(0, 12, 0, 12)
    frame8.Position = new2(0, 1, 0.5, -6)
    frame8.BackgroundColor3 = fromRGB(150, 150, 150)
    frame8.ZIndex = textButton.ZIndex + 2
    frame8.Parent = frame7

    ;(new("UICorner", frame8)).CornerRadius = UDim.new(1, 0)
    local v236 = p30

    local function f27()
      local position = new2(1, -13, 0.5, -6)
      local position2 = new2(0, 1, 0.5, -6)
      local v237, v238, v239, v240, v241, v242

      if v236 then
        local v243
        v243 = tweenService

        do
        end

        ;(tweenService:Create(frame7, v31, { BackgroundColor3 = theme.Accent })):Play()

        v235.Color = ColorSequence.new({
          (ColorSequenceKeypoint.new(0, theme.Accent)),
          ColorSequenceKeypoint.new(1, theme.AccentDark),
        })

        local v244
        v244 = tweenService

        do
        end

        ;(tweenService:Create(frame8, v31, {
          Position = position,
          BackgroundColor3 = (Color3.new(0, 0, 0)),
        })):Play()

        local v245
        v245 = tweenService

        do
        end

        ;(tweenService:Create(textLabel, v31, { TextColor3 = theme.Text })):Play()
      else
        local v246
        v246 = tweenService

        do
        end

        ;(tweenService:Create(frame7, v31, { BackgroundColor3 = theme.SwitchOff })):Play()

        v235.Color = ColorSequence.new({
          (ColorSequenceKeypoint.new(0, theme.SwitchOff)),
          ColorSequenceKeypoint.new(1, theme.SwitchOff),
        })

        local v247
        v247 = tweenService

        do
        end

        ;(tweenService:Create(frame8, v31, {
          Position = position2,
          BackgroundColor3 = (fromRGB(150, 150, 150)),
        })):Play()

        local v248
        v248 = tweenService

        do
        end

        ;(tweenService:Create(textLabel, v31, { TextColor3 = theme.TextDark })):Play()
      end

      return
    end

    do
    end

    textButton.MouseButton1Click:Connect(function()
      v236 = not v236
      f27()
      p31(v236)
      return
    end)

    f27()

    return {
      Set = function(p32)
        local v249 = p32
        v236 = p32
        f27()
        p31(p32)
        return
      end,
    }
  end

  local function f28(p33, p34, p35, p36, p37, p38, p39)
    local v250 = p34
    local v251 = p35
    local v252 = p37
    local v253 = p36
    local v254 = p33
    local v255 = p38
    local v256 = p39
    local frame9 = new("Frame")
    local v257, v258, v259, v260

    frame9.Size = new2(1, 0, 0, 35)
    frame9.BackgroundTransparency = 1
    frame9.ZIndex = p33.ZIndex + 1
    frame9.Parent = p33

    local textLabel2 = new("TextLabel")
    textLabel2.Size = new2(1, -45, 0, 20)
    textLabel2.Position = new2(0, 5, 0, 2)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Text = p34
    textLabel2.Font = theme.Font
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    textLabel2.TextScaled = true

    local v261 = new("UITextSizeConstraint", textLabel2)
    v261.MinTextSize = 7
    v261.MaxTextSize = 11

    textLabel2.TextColor3 = theme.TextDark
    textLabel2.ZIndex = frame9.ZIndex + 1
    textLabel2.Parent = frame9

    local textLabel3 = (new("TextLabel"))
    textLabel3.Size = new2(0, 40, 0, 20)
    textLabel3.Position = new2(1, -5, 0, 2)
    textLabel3.AnchorPoint = Vector2.new(1, 0)
    textLabel3.BackgroundTransparency = 1

    local v262 = textLabel3
    local v263 = tostring(p37)
    local v264 = p38
    local v265 = p38 or ""
    local v266 = textLabel3

    textLabel3.Text = v263 .. v265
    textLabel3.Font = theme.Font
    textLabel3.TextSize = 11
    textLabel3.TextXAlignment = Enum.TextXAlignment.Right
    textLabel3.TextColor3 = theme.Text
    textLabel3.ZIndex = frame9.ZIndex + 1
    textLabel3.Parent = frame9

    local frame10 = (new("Frame"))
    frame10.Size = new2(1, -10, 0, 8)
    frame10.Position = new2(0, 5, 0, 25)
    frame10.BackgroundColor3 = theme.SwitchOff
    frame10.BorderSizePixel = 0
    frame10.ZIndex = frame9.ZIndex + 1
    frame10.Parent = frame9

    ;(new("UICorner", frame10)).CornerRadius = UDim.new(1, 0)

    local frame11 = (new("Frame"))
    frame11.Size = new2((p37 - p35) / (p36 - p35), 0, 1, 0)
    frame11.BackgroundColor3 = theme.Accent
    frame11.BorderSizePixel = 0
    frame11.ZIndex = frame9.ZIndex + 2
    frame11.Parent = frame10

    ;(new("UICorner", frame11)).CornerRadius = UDim.new(1, 0)
    f1(frame11, theme.Accent, theme.AccentDark, 0)

    local textButton2 = new("TextButton")
    textButton2.Size = new2(1, 0, 1, 0)
    textButton2.BackgroundTransparency = 1
    textButton2.Text = ""
    textButton2.Parent = frame10

    local v267 = p37
    local v268 = false

    local function f29(p40)
      local v269 = new2((clamp((p40.Position.X - frame10.AbsolutePosition.X)
        / frame10.AbsoluteSize.X, 0, 1)), 0, 1, 0)

      local v270
      frame11.Size = v269
      local v271 = floor(p35 + (p36 - p35) * v269.X.Scale)
      local v272 = textLabel3
      local v273 = tostring(v271)
      local v274 = p38

      do
      end

      textLabel3.Text = v273 .. (p38 or "")
      v267 = v271
      p39(v271)
      return
    end

    do
    end

    textButton2.InputBegan:Connect(function(input)
      local v275 = input

      do
      end

      do
      end

      if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        v268 = true
        f29(input)
      end

      return
    end)

    do
    end

    v25.InputEnded:Connect(function(input2)
      local v276 = input2

      do
      end

      do
      end

      if input2.UserInputType == Enum.UserInputType.MouseButton1
        or input2.UserInputType == Enum.UserInputType.Touch then
        v268 = false
      end

      return
    end)

    do
    end

    v25.InputChanged:Connect(function(input3)
      local v277 = v268
      local v278 = input3
      local v279 = v277
      local v280, v281

      if v277 then
        do
        end

        do
        end

        v279 = input3.UserInputType == Enum.UserInputType.MouseMovement
          or input3.UserInputType == Enum.UserInputType.Touch
      end

      if v279 then
        f29(input3)
      end

      return
    end)

    do
    end

    return {
      Set = function(p41)
        local v282, v283
        v267 = (clamp(p41, p35, p36))
        local v284 = tweenService

        do
        end

        ;(tweenService:Create(frame11, v31, { Size = (new2((v267 - p35) / (p36 - p35), 0, 1, 0)) })):Play()
        local v285 = tostring(v267)
        local v286 = p38
        local v287 = textLabel3

        do
        end

        textLabel3.Text = v285 .. (p38 or "")
        p39(v267)
        return
      end,
    }
  end

  local function f30(p42, p43, p44)
    local v288 = p44
    local v289 = p43
    local v290 = p42
    local textButton3 = new("TextButton")
    local v291, v292, v293

    textButton3.Size = new2(1, 0, 0, 30)
    textButton3.BackgroundTransparency = 1
    textButton3.Text = ""
    textButton3.Parent = p42

    local textLabel4 = (new("TextLabel"))
    textLabel4.Size = new2(1, -10, 1, 0)
    textLabel4.Position = new2(0, 5, 0, 0)
    textLabel4.BackgroundTransparency = 1
    textLabel4.Text = p43

    local v294 = textLabel4

    textLabel4:SetAttribute("OriginalText", p43)
    textLabel4.Font = theme.Font
    textLabel4.TextXAlignment = Enum.TextXAlignment.Left
    textLabel4.TextScaled = true

    local v295 = new("UITextSizeConstraint", textLabel4)
    v295.MinTextSize = 7
    v295.MaxTextSize = 11

    textLabel4.TextColor3 = theme.TextDark
    textLabel4.Parent = textButton3

    do
    end

    textButton3.MouseEnter:Connect(function()
      local v296 = tweenService

      do
      end

      ;(tweenService:Create(textLabel4, v30, { TextColor3 = theme.Accent })):Play()
      return
    end)

    do
    end

    textButton3.MouseLeave:Connect(function()
      local v297 = tweenService

      do
      end

      ;(tweenService:Create(textLabel4, v30, { TextColor3 = theme.TextDark })):Play()
      return
    end)

    do
    end

    textButton3.MouseButton1Click:Connect(p44)
    return textButton3
  end

  do
    local headerContainer = new("Frame")
    headerContainer.Name = "HeaderContainer"
    headerContainer.Size = new2(1, 0, 0, 20)
    headerContainer.BackgroundTransparency = 1
    headerContainer.ZIndex = frame3.ZIndex + 1
    headerContainer.Parent = frame3

    local textLabel5 = new("TextLabel")
    textLabel5.Size = new2(1, 0, 1, 0)
    textLabel5.BackgroundTransparency = 1
    textLabel5.Text = "Volume Settings"
    textLabel5.Font = theme.Font
    textLabel5.TextColor3 = fromRGB(255, 255, 255)
    textLabel5.TextSize = 12
    textLabel5.TextXAlignment = Enum.TextXAlignment.Left
    textLabel5.Parent = headerContainer
  end

  do
    f26(frame3, "Enable Volume Modifier", volEnabled, function(p45)
      local v298 = p45
      volEnabled = p45
      userConfigs.Vol_Enabled = p45
      f16()
      return
    end)

    local v299 = (f28(frame3, "FootSteps Volume", 0, 100, volFootstepsMultiplier, "", function(p46)
      local v300 = p46
      volFootstepsMultiplier = p46
      userConfigs.Vol_FootstepsMultiplier = p46
      f16()
      return
    end))

    local v301 = (f28(frame3, "Jump Volume", 0, 100, volJumpMultiplier, "", function(p47)
      local v302 = p47
      volJumpMultiplier = p47
      userConfigs.Vol_JumpMultiplier = p47
      f16()
      return
    end))

    local v303 = (f28(frame3, "Fall Volume", 0, 100, volFallMultiplier, "", function(p48)
      local v304 = p48
      volFallMultiplier = p48
      userConfigs.Vol_FallMultiplier = p48
      f16()
      return
    end))

    f30(frame3, "Reset Volumes", function()
      v299.Set(10)
      v301.Set(10)
      v303.Set(10)
      return
    end)

    local headerContainer2 = new("Frame")
    headerContainer2.Name = "HeaderContainer"
    headerContainer2.Size = new2(1, 0, 0, 20)
    headerContainer2.BackgroundTransparency = 1
    headerContainer2.ZIndex = frame4.ZIndex + 1
    headerContainer2.Parent = frame4

    local textLabel6 = new("TextLabel")
    textLabel6.Size = new2(1, 0, 1, 0)
    textLabel6.BackgroundTransparency = 1
    textLabel6.Text = "Distance of Sounds"
    textLabel6.Font = theme.Font
    textLabel6.TextColor3 = fromRGB(255, 255, 255)
    textLabel6.TextSize = 12
    textLabel6.TextXAlignment = Enum.TextXAlignment.Left
    textLabel6.Parent = headerContainer2
  end

  do
    f26(frame4, "Enable Distance Modifier", distEnabled, function(p49)
      local v305 = p49
      distEnabled = p49
      userConfigs.Dist_Enabled = p49
      f16()
      return
    end)

    local v306 = (f28(frame4, "FootSteps Distance", 0, 100, distFootstepsMultiplier, "", function(p50)
      local v307 = p50
      distFootstepsMultiplier = p50
      userConfigs.Dist_FootstepsMultiplier = p50
      f16()
      return
    end))

    local v308 = (f28(frame4, "Jump Distance", 0, 100, distJumpMultiplier, "", function(p51)
      local v309 = p51
      distJumpMultiplier = p51
      userConfigs.Dist_JumpMultiplier = p51
      f16()
      return
    end))

    local v310 = (f28(frame4, "Fall Distance", 0, 100, distFallMultiplier, "", function(p52)
      local v311 = p52
      distFallMultiplier = p52
      userConfigs.Dist_FallMultiplier = p52
      f16()
      return
    end))

    f30(frame4, "Reset Distances", function()
      v306.Set(10)
      v308.Set(10)
      v310.Set(10)
      return
    end)

    local headerContainer3 = new("Frame")
    headerContainer3.Name = "HeaderContainer"
    headerContainer3.Size = new2(1, 0, 0, 20)
    headerContainer3.BackgroundTransparency = 1
    headerContainer3.Parent = frame5

    local textLabel7 = new("TextLabel")
    textLabel7.Size = new2(1, 0, 1, 0)
    textLabel7.BackgroundTransparency = 1
    textLabel7.Text = "Mute Settings"
    textLabel7.Font = theme.Font
    textLabel7.TextColor3 = fromRGB(255, 255, 255)
    textLabel7.TextSize = 12
    textLabel7.TextXAlignment = Enum.TextXAlignment.Left
    textLabel7.Parent = headerContainer3
  end

  do
    f26(frame5, "Remove Your Steps", false, function(muteSteps)
      v33.MuteSteps = muteSteps

      if localPlayer.Character then
        f6(localPlayer.Character)
      end

      f16()
      return
    end)

    f26(frame5, "Remove Your Jumps", false, function(muteJumps)
      v33.MuteJumps = muteJumps

      if localPlayer.Character then
        f6(localPlayer.Character)
      end

      f16()
      return
    end)

    local connect3

    f26(frame5, "Remove Pc Hack Sounds", false, function(p53)
      local v312, v313, v314, v315

      if p53 then
        local v316
        v316 = workspace

        local getDescendants5
        getDescendants5 = workspace:GetDescendants()

        for i14 = 1, #getDescendants5 do
          local v317
          v317 = getDescendants5[i14]

          local v318
          v318 = v317.ClassName == "Sound"

          local v319
          v319 = v318

          if v318 then
            do
            end

            do
            end

            v319 = (f8(v317)) and f10(v317)
          end

          if v319 then
            f9(v317)
          end
        end

        do
        end

        connect3 = (workspace.DescendantAdded:Connect(function(descendant2)
          local v320 = descendant2
          local v321, v322

          if descendant2.ClassName == "Sound" then
            do
            end

            do
            end

            if (f8(descendant2)) and f10(descendant2) then
              f9(descendant2)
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

        for i15 = 1, #v99 do
          local v323
          v323 = v99[i15]

          if v323.Object then
            v323.Object.Volume = 0.5
          end
        end

        v99 = {}
      end

      return
    end)

    local connect4

    f26(frame5, "No hit sound", false, function(p54)
      local v324 = p54
      local v325, v326, v327
      v107 = p54
      local f31

      if p54 then
        function f31(p55)
          local v328 = p55
          local getDescendants6 = p55:GetDescendants()
          local v329 = #getDescendants6
          local v330

          for i16 = 1, v329 do
            f12(getDescendants6[i16])
          end

          do
          end

          p55.DescendantAdded:Connect(function(descendant3)
            local v331 = descendant3

            task.defer(function()
              local v332 = descendant3
              local parent2 = descendant3
              local v333, v334

              if descendant3 then
                do
                end

                do
                end

                parent2 = descendant3.Parent and v107
              end

              if parent2 then
                f12(descendant3)
              end

              return
            end)

            return
          end)

          return
        end

        local v335
        v335 = players

        local getPlayers5
        getPlayers5 = players:GetPlayers()

        for i17 = 1, #getPlayers5 do
          local v336
          v336 = getPlayers5[i17]

          if v336.Character then
            f31(v336.Character)
          end

          do
          end

          v336.CharacterAdded:Connect(function(character5)
            local v337 = character5

            if v107 then
              f31(character5)
            end

            return
          end)
        end

        local v338
        v338 = soundService

        local getDescendants7
        getDescendants7 = soundService:GetDescendants()

        for i18 = 1, #getDescendants7 do
          f12(getDescendants7[i18])
        end

        do
        end

        connect4 = (soundService.DescendantAdded:Connect(function(descendant4)
          local v339 = descendant4

          task.defer(function()
            local v340 = descendant4
            local parent3 = descendant4
            local v341, v342

            if descendant4 then
              do
              end

              do
              end

              parent3 = descendant4.Parent and v107
            end

            if parent3 then
              f12(descendant4)
            end

            return
          end)

          return
        end))
      else
        if connect4 then
          do
          end

          connect4:Disconnect()
          connect4 = nil
        end

        for i19 = 1, #v108 do
          local v343
          v343 = v108[i19]

          if v343.Object then
            v343.Object.Volume = 0.5
          end
        end

        v108 = {}
      end

      return
    end)

    f26(frame5, "Mute Sounds Beast", false, function(p56)
      f24(p56)
      return
    end)

    local headerContainer4 = new("Frame")
    headerContainer4.Name = "HeaderContainer"
    headerContainer4.Size = new2(1, 0, 0, 20)
    headerContainer4.BackgroundTransparency = 1
    headerContainer4.Parent = frame6

    local textLabel8 = new("TextLabel")
    textLabel8.Size = new2(1, 0, 1, 0)
    textLabel8.BackgroundTransparency = 1
    textLabel8.Text = "Spam Sounds"
    textLabel8.Font = theme.Font
    textLabel8.TextColor3 = fromRGB(255, 255, 255)
    textLabel8.TextSize = 12
    textLabel8.TextXAlignment = Enum.TextXAlignment.Left
    textLabel8.Parent = headerContainer4
  end

  do
    v344 = { "WarningSound", "SeenSound", "SafeSound", "DetectedSound", "CorrectSound" }
    v345 = {}

    for i20 = 1, #v344 do
      local v346
      v346 = v344[i20]

      local v347
      v347 = soundService

      v345[v346] = soundService:FindFirstChild(v346)
    end

    do
    end

    soundService.ChildAdded:Connect(function(child)
      local v348 = child

      if child.ClassName == "Sound" then
        local name
        name = child.Name

        for i21 = 1, #v344 do
          if v344[i21] == name then
            v345[name] = child
            break
          end
        end
      end

      return
    end)

    local v349 = { "WarningSound", "SeenSound" }

    for i22 = 1, #v349 do
      local v350 = v349[i22]

      f26(frame6, "Spam " .. v350, false, function(p57)
        v36[v350] = p57
        return
      end)
    end

    f26(frame6, "Spam PC Error (All)", false, function(errorAll)
      v36.ErrorAll = errorAll
      return
    end)

    f26(frame6, "Spam Exit Siren", false, function(siren)
      v36.Siren = siren
      return
    end)

    textButton4 = new("TextButton")
    textButton4.Size = new2(1, 0, 0, 30)
    textButton4.BackgroundTransparency = 1
  end

  do
    textButton4.Text = ""
    textButton4.ZIndex = frame6.ZIndex + 1
    textButton4.Parent = frame6

    textLabel9 = (new("TextLabel"))
    textLabel9.Size = new2(1, -40, 1, 0)
    textLabel9.Position = new2(0, 5, 0, 0)
    textLabel9.BackgroundTransparency = 1
    textLabel9.Text = "Others"
    textLabel9.Font = theme.Font
    textLabel9.TextXAlignment = Enum.TextXAlignment.Left
    textLabel9.TextScaled = true

    local v351 = new("UITextSizeConstraint", textLabel9)
    v351.MinTextSize = 7
    v351.MaxTextSize = 11
  end

  do
    textLabel9.TextColor3 = theme.TextDark
    textLabel9.ZIndex = textButton4.ZIndex + 1
    textLabel9.Parent = textButton4

    local textLabel10 = (new("TextLabel"))
    textLabel10.Size = new2(0, 30, 0, 30)
    textLabel10.Position = new2(1, -30, 0, 0)
    textLabel10.BackgroundTransparency = 1
    textLabel10.Text = "▼"
    textLabel10.Font = Enum.Font.Gotham
    textLabel10.TextColor3 = theme.TextDark
    textLabel10.TextSize = 8
    textLabel10.ZIndex = textButton4.ZIndex + 1
    textLabel10.Parent = textButton4

    local frame12 = (new("Frame"))
    frame12.Size = new2(1, 0, 0, 0)
    frame12.AutomaticSize = Enum.AutomaticSize.Y
    frame12.BackgroundTransparency = 1
    frame12.Visible = false
    frame12.ZIndex = frame6.ZIndex + 1
    frame12.Parent = frame6

    local v352 = new("UIListLayout", frame12)
    v352.SortOrder = Enum.SortOrder.LayoutOrder
    v352.Padding = UDim.new(0, 4)

    local v353 = false

    do
    end

    textButton4.MouseButton1Click:Connect(function()
      local v354 = not v353
      local v355, v356, v357, v358, v359, v360
      v353 = v354
      frame12.Visible = v353
      local v361 = textLabel10

      do
      end

      do
      end

      do
      end

      textLabel10.Text = v353 and "▲" or "▼"
      local v362 = textLabel9

      do
      end

      do
      end

      do
      end

      textLabel9.TextColor3 = v353 and theme.Text or theme.TextDark
      return
    end)

    f26(frame12, "Spam SafeSound", false, function(safeSound)
      v36.SafeSound = safeSound
      return
    end)

    f26(frame12, "Spam DetectedSound", false, function(detectedSound)
      v36.DetectedSound = detectedSound
      return
    end)

    f26(frame12, "Spam CorrectSound", false, function(correctSound)
      v36.CorrectSound = correctSound
      return
    end)

    f26(frame12, "Spam PC Error (One)", false, function(errorOne)
      v36.ErrorOne = errorOne
      return
    end)
  end

  do
    task.spawn(function()
      local v363, v364

      while true do
        wait(0.05)

        for i23 = 1, #v344 do
          local v365
          v365 = v344[i23]

          if v36[v365] then
            local v366
            v366 = v345[v365]

            if v366 then
              do
              end

              do
              end

              if v366.TimePosition >= v366.TimeLength * 0.5 or not v366.IsPlaying then
                v366:Play()
              end
            end
          end
        end

        if v36.ErrorAll then
          f22(true)
          wait(0.05)
        end

        if v36.ErrorOne then
          f22(false)
          wait(0.05)
        end

        if v36.Siren then
          f25()
          wait(0.25)
        end
      end
    end)

    frame13 = new("Frame")
    frame13.Size = new2(1, -2, 0, 95)
    frame13.BackgroundColor3 = Color3.new(0, 0, 0)
    frame13.BackgroundTransparency = 0.45
    frame13.BorderSizePixel = 0
    frame13.ClipsDescendants = false
    frame13.ZIndex = 100
    frame13.Parent = page

    local v367 = new("UIStroke", frame13)
    v367.Color = fromRGB(40, 40, 40)
    v367.Thickness = 1
  end

  do
    local v368 = new("UIPadding", frame13)
    v368.PaddingTop = UDim.new(0, 10)
    v368.PaddingBottom = UDim.new(0, 10)
    v368.PaddingLeft = UDim.new(0, 12)
    v368.PaddingRight = UDim.new(0, 12)

    local textLabel11 = new("TextLabel")
    textLabel11.Size = new2(0.4, 0, 0, 16)
    textLabel11.BackgroundTransparency = 1
    textLabel11.Text = "Music Player"
    textLabel11.Font = theme.Font
    textLabel11.TextColor3 = theme.Text
    textLabel11.TextSize = 12
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.ZIndex = 101
    textLabel11.Parent = frame13
  end

  textBox = (new("TextBox"))
  textBox.Size = new2(0.32, -6, 0, 28)
  textBox.Position = new2(0, 0, 0, 42)
  textBox.PlaceholderText = "Insert ID..."
  textBox.Text = ""
  textBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textBox.BackgroundTransparency = 0.45
  textBox.TextColor3 = theme.Text
  textBox.PlaceholderColor3 = theme.TextDark
  textBox.Font = theme.Font
  textBox.TextSize = 10
  textBox.ClearTextOnFocus = true
  textBox.ZIndex = 101
  textBox.Parent = frame13

  ;(new("UICorner", textBox)).CornerRadius = UDim.new(0, 4)
  ;(new("UIStroke", textBox)).Color = fromRGB(40, 40, 40)

  textButton5 = (new("TextButton"))
  textButton5.Size = new2(0.32, -6, 0, 28)
  textButton5.Position = new2(0.32, 6, 0, 42)
  textButton5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton5.BackgroundTransparency = 0.45
  textButton5.Text = "Select Song"
  textButton5.Font = theme.Font
  textButton5.TextSize = 10
  textButton5.TextColor3 = theme.TextDark
  textButton5.ZIndex = 102
  textButton5.Parent = frame13

  ;(new("UICorner", textButton5)).CornerRadius = UDim.new(0, 4)
  ;(new("UIStroke", textButton5)).Color = fromRGB(40, 40, 40)

  textLabel12 = (new("TextLabel"))
  textLabel12.Size = new2(0, 16, 1, 0)
  textLabel12.Position = new2(1, -18, 0, 0)
  textLabel12.BackgroundTransparency = 1
  textLabel12.Text = "▼"
  textLabel12.Font = Enum.Font.Gotham
  textLabel12.TextColor3 = theme.TextDark

  do
    textLabel12.TextSize = 8
    textLabel12.ZIndex = 103
    textLabel12.Parent = textButton5

    local frame14 = (new("Frame"))
    frame14.Size = new2(1, 0, 0, 134)
    frame14.Position = new2(0, 0, 1, 4)
    frame14.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame14.BackgroundTransparency = 0.15
    frame14.BorderSizePixel = 0
    frame14.Visible = false
    frame14.ZIndex = 200
    frame14.Parent = textButton5

    ;(new("UICorner", frame14)).CornerRadius = UDim.new(0, 4)
    ;(new("UIStroke", frame14)).Color = fromRGB(40, 40, 40)

    local v369 = new("ScrollingFrame", frame14)
    v369.Size = new2(1, -4, 1, -4)
    v369.Position = new2(0, 2, 0, 2)
    v369.BackgroundTransparency = 1
    v369.BorderSizePixel = 0
    v369.ScrollBarThickness = 2
    v369.ScrollBarImageColor3 = theme.Accent
    v369.CanvasSize = new2(0, 0, 0, #v37 * 22)
    v369.ZIndex = 201

    ;(new("UIListLayout", v369)).SortOrder = Enum.SortOrder.LayoutOrder

    for i24 = 1, #v37 do
      local v370 = v37[i24]

      local textButton6 = (new("TextButton"))
      textButton6.Size = new2(1, 0, 0, 22)
      textButton6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton6.BackgroundTransparency = 1
      textButton6.Text = v370.Name
      textButton6.Font = Enum.Font.Gotham
      textButton6.TextSize = 9
      textButton6.TextColor3 = theme.TextDark
      textButton6.ZIndex = 202
      textButton6.Parent = v369

      local frame15
      frame15 = new("Frame")
      frame15.Size = new2(1, -10, 0, 1)
      frame15.Position = new2(0, 5, 1, -1)
      frame15.BackgroundColor3 = fromRGB(40, 40, 40)
      frame15.BorderSizePixel = 0
      frame15.ZIndex = 203
      frame15.Parent = textButton6

      do
      end

      textButton6.MouseEnter:Connect(function()
        local v371 = tweenService

        do
        end

        ;(tweenService:Create(textButton6, v30, {
          BackgroundTransparency = 0.6,
          BackgroundColor3 = (Color3.fromRGB(255, 255, 255)),
          TextColor3 = theme.Text,
        })):Play()

        return
      end)

      do
      end

      textButton6.MouseLeave:Connect(function()
        local v372 = tweenService

        do
        end

        ;(tweenService:Create(textButton6, v30, {
          BackgroundTransparency = 1,
          TextColor3 = theme.TextDark,
        })):Play()

        return
      end)

      do
      end

      textButton6.MouseButton1Click:Connect(function()
        textBox.Text = v370.ID
        textButton5.Text = v370.Name
        frame14.Visible = false
        textLabel12.Text = "▼"
        return
      end)
    end

    do
    end

    textButton5.MouseButton1Click:Connect(function()
      local v373, v374, v375
      frame14.Visible = not frame14.Visible
      local v376 = textLabel12
      local v377 = textLabel12

      do
      end

      do
      end

      do
      end

      textLabel12.Text = frame14.Visible and "▲" or "▼"
      return
    end)
  end

  do
    local v378 = textBox

    do
    end

    ;(textBox:GetPropertyChangedSignal("Text")):Connect(function()
      local text = textBox.Text
      local v379 = false
      local v380 = #v37

      for i25 = 1, v380 do
        local v381
        v381 = v37[i25]

        if v381.ID == text then
          textButton5.Text = v381.Name
          v379 = true
          break
        end
      end

      if not v379 then
        textButton5.Text = "Select Song"
      end

      return
    end)

    local textButton7 = (new("TextButton"))
    textButton7.Size = new2(0.34, -12, 0, 28)
    textButton7.Position = new2(0.66, 12, 0, 42)
    textButton7.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton7.BackgroundTransparency = 0.45
    textButton7.Text = "Play"
    textButton7.Font = theme.Font
    textButton7.TextSize = 10
    textButton7.TextColor3 = theme.TextDark
    textButton7.ZIndex = 101
    textButton7.Parent = frame13

    ;(new("UICorner", textButton7)).CornerRadius = UDim.new(0, 4)
    ;(new("UIStroke", textButton7)).Color = fromRGB(40, 40, 40)

    local v382 = false

    do
    end

    textButton7.MouseButton1Click:Connect(function()
      if v382 then
        local v383
        v383 = nexVoidCustomMusic

        nexVoidCustomMusic:Stop()
        v382 = false
        textButton7.Text = "Play"
      else
        local v384
        v384 = match(textBox.Text, "%d+")

        if v384 then
          local v385
          v385 = nexVoidCustomMusic

          nexVoidCustomMusic:Stop()
          nexVoidCustomMusic.SoundId = "rbxassetid://" .. v384

          local v386
          v386 = nexVoidCustomMusic

          nexVoidCustomMusic:Play()
          v382 = true
          textButton7.Text = "Stop"
        else
          textBox.Text = ""
          textBox.PlaceholderText = "Invalid ID!"
        end
      end

      return
    end)
  end

  do
    frame16 = new("Frame")
    frame16.Size = new2(0.4, 0, 0, 35)
    frame16.Position = new2(0.6, 0, 0, -4)
    frame16.BackgroundTransparency = 1
    frame16.ZIndex = 101
    frame16.Parent = frame13

    local textLabel13 = new("TextLabel")
    textLabel13.Size = new2(1, -35, 0, 14)
    textLabel13.BackgroundTransparency = 1
    textLabel13.Text = "Music Vol"
    textLabel13.Font = theme.Font
    textLabel13.TextColor3 = theme.TextDark
    textLabel13.TextSize = 10
    textLabel13.TextXAlignment = Enum.TextXAlignment.Left
    textLabel13.ZIndex = 102
    textLabel13.Parent = frame16
  end

  do
    textLabel14 = (new("TextLabel"))
    textLabel14.Size = new2(0, 30, 0, 14)
    textLabel14.Position = new2(1, -30, 0, 0)
    textLabel14.BackgroundTransparency = 1
    textLabel14.Text = "50%"
    textLabel14.Font = theme.Font
    textLabel14.TextColor3 = theme.Text
    textLabel14.TextSize = 10
    textLabel14.TextXAlignment = Enum.TextXAlignment.Right
    textLabel14.ZIndex = 102
    textLabel14.Parent = frame16

    local frame17 = (new("Frame"))
    frame17.Size = new2(1, 0, 0, 5)
    frame17.Position = new2(0, 0, 0, 20)
    frame17.BackgroundColor3 = theme.SwitchOff
    frame17.BorderSizePixel = 0
    frame17.ZIndex = 102
    frame17.Parent = frame16

    ;(new("UICorner", frame17)).CornerRadius = UDim.new(1, 0)

    local frame18 = (new("Frame"))
    frame18.Size = new2(0.5, 0, 1, 0)
    frame18.BackgroundColor3 = theme.Accent
    frame18.BorderSizePixel = 0
    frame18.ZIndex = 103
    frame18.Parent = frame17

    ;(new("UICorner", frame18)).CornerRadius = UDim.new(1, 0)
    f1(frame18, theme.Accent, theme.AccentDark, 0)

    local textButton8 = new("TextButton")
    textButton8.Size = new2(1, 0, 1, 0)
    textButton8.BackgroundTransparency = 1
    textButton8.Text = ""
    textButton8.ZIndex = 104
    textButton8.Parent = frame17

    local v387 = false

    local function f32(p58)
      local v388 = clamp(
        (p58.Position.X - frame17.AbsolutePosition.X) / frame17.AbsoluteSize.X, 0, 1
      )

      local v389
      frame18.Size = new2(v388, 0, 1, 0)

      do
      end

      textLabel14.Text = (floor(v388 * 100)) .. "%"
      nexVoidCustomMusic.Volume = v388
      return
    end

    do
    end

    textButton8.InputBegan:Connect(function(input4)
      local v390 = input4

      do
      end

      do
      end

      if input4.UserInputType == Enum.UserInputType.MouseButton1
        or input4.UserInputType == Enum.UserInputType.Touch then
        v387 = true
        f32(input4)
      end

      return
    end)

    do
    end

    v25.InputEnded:Connect(function(input5)
      local v391 = input5

      do
      end

      do
      end

      if input5.UserInputType == Enum.UserInputType.MouseButton1
        or input5.UserInputType == Enum.UserInputType.Touch then
        v387 = false
      end

      return
    end)

    do
    end

    v25.InputChanged:Connect(function(input6)
      local v392 = v387
      local v393 = input6
      local v394 = v392
      local v395, v396

      if v392 then
        do
        end

        do
        end

        v394 = input6.UserInputType == Enum.UserInputType.MouseMovement
          or input6.UserInputType == Enum.UserInputType.Touch
      end

      if v394 then
        f32(input6)
      end

      return
    end)
  end

  library:CreateSection(page, "Custom Sound Packs")
  v397 = {}
  v398 = {}
  v399 = {}

  do
  end

  customSoundWalk = userConfigs.CustomSound_Walk or "0"

  do
  end

  customSoundJump = userConfigs.CustomSound_Jump or "0"

  do
  end

  customSoundFall = userConfigs.CustomSound_Fall or "0"

  v34.Running = customSoundWalk
  v34.Jumping = customSoundJump
  v34.Landing = customSoundFall

  local function f33(p59, p60)
    local v400 = p60
    local v401, v402, v403, v404

    for v405, v406 in v26(p59) do
      if v405 == p60 then
        local v407
        v407 = tweenService

        do
        end

        ;(tweenService:Create(v406.Btn, v32, {
          BackgroundColor3 = theme.Accent,
          BackgroundTransparency = 0,
          TextColor3 = (Color3.new(0, 0, 0)),
        })):Play()

        local v408
        v408 = tweenService

        do
        end

        ;(tweenService:Create(v406.Stroke, v32, { Color = theme.Accent, Transparency = 0 })):Play()
      else
        local v409
        v409 = tweenService

        do
        end

        ;(tweenService:Create(v406.Btn, v32, {
          BackgroundColor3 = (Color3.new(0, 0, 0)),
          BackgroundTransparency = 0.45,
          TextColor3 = (Color3.fromRGB(150, 150, 150)),
        })):Play()

        local v410
        v410 = tweenService

        do
        end

        ;(tweenService:Create(v406.Stroke, v32, {
          Color = (Color3.fromRGB(40, 40, 40)),
          Transparency = 0,
        })):Play()
      end
    end

    return
  end

  local function f34(p61, p62, p63)
    local v411 = p63
    local v412 = p62
    local v413 = p61
    local frame19 = new("Frame")
    local v414, v415, v416

    frame19.Size = new2(1, -2, 0, 65)
    frame19.Position = new2(0, 1, 0, 0)
    frame19.BackgroundColor3 = Color3.new(0, 0, 0)
    frame19.BackgroundTransparency = 0.45
    frame19.BorderSizePixel = 0
    frame19.ZIndex = 1
    frame19.Parent = p61

    local v417 = new("UIStroke", frame19)
    v417.Color = fromRGB(40, 40, 40)
    v417.Thickness = 1

    local textLabel15 = new("TextLabel")
    textLabel15.Size = new2(1, -20, 0, 20)
    textLabel15.Position = new2(0, 10, 0, 5)
    textLabel15.BackgroundTransparency = 1
    textLabel15.Text = p62
    textLabel15:SetAttribute("OriginalText", p62)
    textLabel15.TextColor3 = theme.Text
    textLabel15.Font = theme.Font
    textLabel15.TextSize = 12
    textLabel15.TextXAlignment = Enum.TextXAlignment.Left
    textLabel15.Parent = frame19

    local frame20 = new("Frame")
    frame20.Size = new2(1, -20, 0, 26)
    frame20.Position = new2(0, 10, 0, 30)
    frame20.BackgroundTransparency = 1
    frame20.Parent = frame19

    local v418 = new("UIListLayout", frame20)
    v418.FillDirection = Enum.FillDirection.Horizontal
    v418.Padding = UDim.new(0, 8)
    v418.SortOrder = Enum.SortOrder.LayoutOrder

    local v419 = #p63
    local v420 = v419
    local v421 = 1 / v419

    for i26 = 1, v419 do
      local v422 = p63[i26]

      local textButton9
      textButton9 = new("TextButton")
      textButton9.Size = new2(v421, -((v419 - 1) * 8 / v419), 1, 0)
      textButton9.BackgroundColor3 = Color3.new(0, 0, 0)
      textButton9.BackgroundTransparency = 0.45
      textButton9.Text = v422.Name
      textButton9:SetAttribute("OriginalText", v422.Name)
      textButton9.Font = Enum.Font.GothamBold
      textButton9.TextSize = 11
      textButton9.TextColor3 = Color3.fromRGB(150, 150, 150)
      textButton9.Parent = frame20

      ;(new("UICorner", textButton9)).CornerRadius = UDim.new(0, 6)

      local v423 = (new("UIStroke", textButton9))
      v423.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
      v423.Color = fromRGB(40, 40, 40)
      v423.Thickness = 1

      local v424 = (lower(v422.Type))

      if v424 == "walk" then
        v397[v422.ID] = { Btn = textButton9, Stroke = v423 }
      else
        if v424 == "jump" then
          v398[v422.ID] = { Btn = textButton9, Stroke = v423 }
        else
          if v424 == "fall" then
            v399[v422.ID] = { Btn = textButton9, Stroke = v423 }
          end
        end
      end

      do
      end

      textButton9.MouseEnter:Connect(function()
        do
        end

        local running = v424 == "walk" and v34.Running
        local jumping = running
        local v425, v426, v427, v428, v429

        if not running then
          do
          end

          do
          end

          do
          end

          jumping = v424 == "jump" and v34.Jumping or v34.Landing
        end

        do
        end

        if jumping ~= v422.ID then
          local v430
          v430 = tweenService

          do
          end

          ;(tweenService:Create(v423, v31, { Color = theme.Accent })):Play()
        end

        return
      end)

      do
      end

      textButton9.MouseLeave:Connect(function()
        do
        end

        local running2 = v424 == "walk" and v34.Running
        local jumping2 = running2
        local v431, v432, v433, v434, v435

        if not running2 then
          do
          end

          do
          end

          do
          end

          jumping2 = v424 == "jump" and v34.Jumping or v34.Landing
        end

        do
        end

        if jumping2 ~= v422.ID then
          local v436
          v436 = tweenService

          do
          end

          ;(tweenService:Create(v423, v31, { Color = (fromRGB(40, 40, 40)) })):Play()
        end

        return
      end)

      do
      end

      textButton9.MouseButton1Click:Connect(function()
        if v424 == "walk" then
          v34.Running = v422.ID
          userConfigs.CustomSound_Walk = v422.ID
          f33(v397, v422.ID)
        else
          if v424 == "jump" then
            v34.Jumping = v422.ID
            userConfigs.CustomSound_Jump = v422.ID
            f33(v398, v422.ID)
          else
            if v424 == "fall" then
              v34.Landing = v422.ID
              userConfigs.CustomSound_Fall = v422.ID
              f33(v399, v422.ID)
            end
          end
        end

        f4()
        return
      end)
    end

    return
  end

  do
    local textButton10 = new("TextButton")
    textButton10.Size = new2(1, -2, 0, 30)
    textButton10.Position = new2(0, 1, 0, 0)
    textButton10.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton10.BackgroundTransparency = 0.45
    textButton10.Text = "Default Sounds (Reset All)"
    textButton10.TextColor3 = fromRGB(150, 150, 150)
    textButton10.Font = Enum.Font.GothamBold
    textButton10.TextSize = 11
    textButton10.ZIndex = 1
    textButton10.Parent = page

    ;(new("UICorner", textButton10)).CornerRadius = UDim.new(0, 6)

    local v437 = new("UIStroke", textButton10)
    v437.Color = fromRGB(40, 40, 40)
    v437.Thickness = 1

    do
    end

    textButton10.MouseButton1Click:Connect(function()
      v34.Running = "0"
      v34.Jumping = "0"
      v34.Landing = "0"

      userConfigs.CustomSound_Walk = "0"
      userConfigs.CustomSound_Jump = "0"
      userConfigs.CustomSound_Fall = "0"

      f33(v397, "0")
      f33(v398, "0")
      f33(v399, "0")

      f4()
      return
    end)
  end

  f34(page, "NorthDxv1Ces", {
    { Name = "Walk", ID = "119933956036500", Type = "Walk" },
    { Name = "Jump", ID = "87683560682449", Type = "Jump" },
    { Name = "Fall", ID = "73586375325988", Type = "Fall" },
  })

  f34(page, "michawell", {
    { Name = "Walk", ID = "116140177933689", Type = "Walk" },
    { Name = "Jump", ID = "70420181848348", Type = "Jump" },
  })

  f34(page, "DraxynSoulx", {
    { Name = "Walk", ID = "130152479167305", Type = "Walk" },
    { Name = "Jump", ID = "122238807601932", Type = "Jump" },
    { Name = "Fall", ID = "71782790555091", Type = "Fall" },
  })

  f34(page, "Luana_Mitxu", {
    { Name = "Walk", ID = "107070338913559", Type = "Walk" },
    { Name = "Jump", ID = "133939057526098", Type = "Jump" },
  })

  f34(page, "Facility Gamer", {
    { Name = "Walk", ID = "131592620665625", Type = "Walk" },
    { Name = "Jump", ID = "89459688918065", Type = "Jump" },
  })

  f34(page, "NoobTwoPoint", {
    { Name = "Walk", ID = "110709356093026", Type = "Walk" },
    { Name = "Jump", ID = "124276657634407", Type = "Jump" },
  })

  f34(page, "Tio Morcego", {
    { Name = "Walk", ID = "97458293386939", Type = "Walk" },
    { Name = "Jump", ID = "72503238596964", Type = "Jump" },
    { Name = "Fall", ID = "83702883984130", Type = "Fall" },
  })

  f34(page, "FKPS", {
    { Name = "Walk", ID = "97733831736820", Type = "Walk" },
    { Name = "Jump", ID = "86031664547378", Type = "Jump" },
    { Name = "Fall", ID = "78180192109919", Type = "Fall" },
  })

  f34(page, "Normal", {
    { Name = "Walk", ID = "79392671800290", Type = "Walk" },
    { Name = "Jump", ID = "80853972291847", Type = "Jump" },
    { Name = "Fall", ID = "88947883822456", Type = "Fall" },
  })

  f34(page, "Extra Jumps (Part 1)", {
    { Name = "Pew", ID = "136299701781122", Type = "Jump" },
    { Name = "Sharingan", ID = "118102230060662", Type = "Jump" },
    { Name = "Albino", ID = "129415490412106", Type = "Jump" },
  })

  f34(page, "Extra Jumps (Part 2)", {
    { Name = "1Rxdrigo", ID = "80276851298640", Type = "Jump" },
    { Name = "Three Jumps", ID = "126925004664723", Type = "Jump" },
    { Name = "Yusei Jump", ID = "119519595212440", Type = "Jump" },
  })

  f33(v397, customSoundWalk)
  f33(v398, customSoundJump)
  f33(v399, customSoundFall)

  return
end
