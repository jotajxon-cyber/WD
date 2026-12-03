-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev
return function(p1)
  local library, page, v2, v36, localPlayer, v38, v39, sendNotification, isMobile,
    userInputService, replicatedStorage, createInput, createDropdown, createPlayerDropdown, v62,
    v63, v64, name, displayName, text, name2, v65, v66, v67, v68, v69, v70, v71, spoofName,
    spoofLevel, spoofIcon, v72, v73, v74, v187, v189, v190, v387, f35, v407, f37, v422, v445

  do
    local v1 = p1
    library = p1.Library
    page = p1.Page
    v2 = workspace
    local players = p1.Players
    local players2 = players

    local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20,
      v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35

    if not players then
      do
      end

      players2 = game:GetService("Players")
    end

    v36 = players2

    do
    end

    localPlayer = p1.LocalPlayer or v36.LocalPlayer
    local v37 = localPlayer
  end

  do
    local runService = p1.RunService
    local runService2 = runService

    if not runService then
      do
      end

      runService2 = game:GetService("RunService")
    end

    v38 = runService2
    local coreGui = p1.CoreGui
    local coreGui2 = coreGui

    if not coreGui then
      do
      end

      coreGui2 = game:GetService("CoreGui")
    end

    v39 = coreGui2
    sendNotification = p1.SendNotification
    isMobile = p1.isMobile

    do
    end

    userInputService = (game:GetService("UserInputService"))
  end

  do
  end

  replicatedStorage = (game:GetService("ReplicatedStorage"))
  createInput = library.CreateInput

  function library:CreateInput(p2, p3, p4, p5)
    local v40 = p2
    local getChildren = p2:GetChildren()
    local v41, v42
    createInput(self, p2, p3, p4, p5)

    do
    end

    do
    end

    local v43

    for index, value in ipairs((p2.GetChildren(p2))) do
      if not (table.find(getChildren, value)) then
        v43 = value
        break
      end
    end

    if v43 then
      task.defer(function()
        local v44 = v43
        local v45

        for index2, value2 in ipairs(v44:GetDescendants()) do
          if (value2:IsA("TextBox")) then
            value2.BackgroundColor3 = Color3.new(0, 0, 0)
            value2.BackgroundTransparency = 0.55
            value2.Size = UDim2.new(0, 110, 0, 24)
            value2.Position = UDim2.new(1, -115, 0.5, -12)
            value2.TextXAlignment = Enum.TextXAlignment.Center

            local parent
            parent = value2.Parent

            if parent then
              local textLabel
              textLabel = parent:FindFirstChildWhichIsA("TextLabel")

              do
              end

              if textLabel and textLabel ~= value2 then
                textLabel.Size = UDim2.new(1, -125, 1, 0)
              end
            end
          end
        end

        return
      end)
    end

    return
  end

  createDropdown = library.CreateDropdown

  function library:CreateDropdown(p6, p7, p8, p9, p10)
    local v46 = p6
    local getChildren2 = p6:GetChildren()
    local v47, v48
    createDropdown(self, p6, p7, p8, p9, p10)

    do
    end

    do
    end

    local v49

    for index3, value3 in ipairs((p6.GetChildren(p6))) do
      if not (table.find(getChildren2, value3)) then
        v49 = value3
        break
      end
    end

    if v49 then
      task.defer(function()
        local v50 = v49
        local v51, v52

        for index4, value4 in ipairs(v50:GetDescendants()) do
          local textLabel2
          textLabel2 = value4:IsA("TextLabel")

          local v53
          v53 = textLabel2

          if textLabel2 then
            do
            end

            do
            end

            v53 = value4.Text == "▼" or value4.Text == "▲"
          end

          if v53 then
            value4.Position = UDim2.new(1, -20, 0.5, -10)
          end
        end

        return
      end)
    end

    return
  end

  createPlayerDropdown = library.CreatePlayerDropdown

  function library:CreatePlayerDropdown(p11, p12, p13, p14)
    local v54 = p11
    local getChildren3 = p11:GetChildren()
    local v55, v56
    createPlayerDropdown(self, p11, p12, p13, p14)

    do
    end

    do
    end

    local v57

    for index5, value5 in ipairs((p11.GetChildren(p11))) do
      if not (table.find(getChildren3, value5)) then
        v57 = value5
        break
      end
    end

    if v57 then
      task.defer(function()
        local v58 = v57
        local v59, v60

        for index6, value6 in ipairs(v58:GetDescendants()) do
          local textLabel3
          textLabel3 = value6:IsA("TextLabel")

          local v61
          v61 = textLabel3

          if textLabel3 then
            do
            end

            do
            end

            v61 = value6.Text == "▼" or value6.Text == "▲"
          end

          if v61 then
            value6.Position = UDim2.new(1, -20, 0.5, -10)
          end
        end

        return
      end)
    end

    return
  end

  v62 = (setmetatable({}, { __mode = "k" }))
  v63 = "Default"
  v64 = (setmetatable({}, { __mode = "k" }))
  name = localPlayer.Name
  displayName = localPlayer.DisplayName
  text = "1"
  name2 = localPlayer.Name
  v65 = 100
  v66 = "rbxassetid://1188562340"
  v67 = false

  v68 = {
    VIP = "rbxassetid://1188562340",
    QA = "rbxassetid://105177418407648",
    CON = "rbxassetid://76898592264692",
    Mod = "rbxassetid://105155010224102",
    Dev = "rbxassetid://18940006678",
    Manager = "rbxassetid://131476591459702",
    MrWindy = "rbxassetid://18937953345",
    Nenhum = "",
  }

  v69 = (setmetatable({}, { __mode = "k" }))
  v70 = false
  v71 = "Select Player"
  spoofName = "Fake Name"
  spoofLevel = 100

  do
    spoofIcon = ""
    v72 = {}
    v73 = {}
    v74 = (setmetatable({}, { __mode = "k" }))

    local function f1(p15)
      local v75 = p15

      if p15 then
        v74[p15] = true
      end

      return
    end

    local function f2(p16)
      local v76 = p16

      if p16 then
        v74[p16] = nil
      end

      return
    end

    local v77 = v36

    for index7, value7 in ipairs(v36:GetPlayers()) do
      if value7.Character then
        f1(value7.Character)
      end

      do
      end

      value7.CharacterAdded:Connect(f1)

      do
      end

      value7.CharacterRemoving:Connect(f2)
    end

    do
    end

    v36.PlayerAdded:Connect(function(player)
      local v78 = player
      local characterAdded = player.CharacterAdded
      local v79
      characterAdded:Connect(f1)

      do
      end

      player.CharacterRemoving:Connect(f2)
      return
    end)
  end

  local v80 = false

  local function f3(p17)
    local v81 = p17

    do
    end

    do
    end

    if p17.Name == "BlackOutScreenGui" and v80 then
      task.defer(function()
        p17.Enabled = false
        local currentCamera = v2.CurrentCamera

        if currentCamera then
          currentCamera.CameraType = Enum.CameraType.Custom
        end

        return
      end)
    end

    return
  end

  local connect, connect2

  local function f4(p18)
    local v82 = p18
    local v83, v84, v85, v86, v87, v88
    v80 = p18
    local v89 = localPlayer
    local playerGui = localPlayer:FindFirstChild("PlayerGui")

    if p18 then
      if playerGui then
        for index8, value8 in ipairs(playerGui:GetChildren()) do
          f3(value8)
        end

        if connect then
          do
          end

          connect:Disconnect()
        end

        do
        end

        connect = (playerGui.ChildAdded:Connect(f3))
      end

      if connect2 then
        do
        end

        connect2:Disconnect()
      end

      do
      end

      connect2 = (localPlayer.CharacterAdded:Connect(function()
        local v90 = localPlayer
        local waitForChild = localPlayer:WaitForChild("PlayerGui", 5)
        local v91, v92

        if waitForChild then
          for index9, value9 in ipairs(waitForChild:GetChildren()) do
            f3(value9)
          end

          if connect then
            do
            end

            connect:Disconnect()
          end

          do
          end

          connect = (waitForChild.ChildAdded:Connect(f3))
        end

        return
      end))
    else
      if connect then
        do
        end

        connect:Disconnect()
        connect = nil
      end

      if connect2 then
        do
        end

        connect2:Disconnect()
        connect2 = nil
      end

      if playerGui then
        for index10, value10 in ipairs(playerGui:GetChildren()) do
          if value10.Name == "BlackOutScreenGui" then
            value10.Enabled = true
          end
        end
      end
    end

    return
  end

  local v93 = false
  local v94 = {}
  local v95 = (setmetatable({}, { __mode = "k" }))
  local v96 = setmetatable({}, { __mode = "k" })
  local v97 = v96
  local v98 = false
  local v99 = {}

  local function f5()
    local v100, v101
    table.clear(v99)
    local v102 = v36

    for index11, value11 in ipairs(v36:GetPlayers()) do
      if value11.Name ~= "" then
        v99[value11.Name] = true
      end

      do
      end

      do
      end

      if value11.DisplayName and value11.DisplayName ~= "" then
        v99[value11.DisplayName] = true
      end
    end

    return
  end

  local function f6(p19)
    local v103 = p19
    local v104 = not p19
    local v105 = v104
    local v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118

    if not v104 then
      local v119
      v119 = p19
      v105 = not (p19:IsA("GuiObject"))
    end

    local gsub, v120

    if v105 then
      return
    else
      local v121
      v121 = p19

      local textLabel4
      textLabel4 = p19:IsA("TextLabel")

      local v122
      v122 = textLabel4

      if not textLabel4 then
        local v123
        v123 = p19

        local textButton
        textButton = p19:IsA("TextButton")

        local textBox
        textBox = textButton

        if not textButton then
          local v124
          v124 = p19
          textBox = p19:IsA("TextBox")
        end

        v122 = textBox
      end

      if not v122 then
        return
      else
        local v125
        v125 = { pcall(function() return p19.Text end) }

        local v126
        v126 = v125[2]

        local v127
        v127 = not v125[1]

        local v128
        v128 = v127

        if not v127 then
          do
          end

          do
          end

          v128 = not v126 or v126 == ""
        end

        if v128 then
          return
        else
          local v129
          v129 = false

          gsub = v126

          if v67 then
            do
            end

            if (gsub:find(name, 1, true)) then
              local v130
              v130 = gsub

              v129 = true
              gsub = (v130:gsub(name, name2))
            end

            local v131
            v131 = displayName

            local find
            find = displayName

            if displayName then
              do
              end

              find = gsub:find(displayName, 1, true)
            end

            if find then
              do
              end

              gsub = (gsub:gsub(displayName, name2))
              v129 = true
            end
          end

          if v70 then
            for key, value12 in pairs(v72) do
              local spoofName2
              spoofName2 = value12.spoofName

              do
              end

              if (gsub:find(key, 1, true)) then
                do
                end

                gsub = (gsub:gsub(key, spoofName2))
                v129 = true
              end

              local v132
              v132 = v73[key]

              local displayName2
              displayName2 = v132 and v132.DisplayName

              local find2
              find2 = displayName2

              if displayName2 then
                do
                end

                find2 = gsub:find(displayName2, 1, true)
              end

              if find2 then
                do
                end

                gsub = (gsub:gsub(displayName2, spoofName2))
                v129 = true
              end
            end
          end

          if v129 then
            if not v69[p19] then
              v69[p19] = v126
            end

            pcall(function()
              p19.Text = gsub
              return
            end)
          else
            do
            end

            do
            end

            if v69[p19] and v126 ~= v69[p19] then
              v120 = v69[p19]

              local v133
              v133 = false

              local v134
              v134 = v67

              local v135
              v135 = v134

              if v134 then
                local v136
                v136 = v120

                local find3
                find3 = v120:find(name, 1, true)

                local v137
                v137 = find3

                if not find3 then
                  local v138
                  v138 = displayName

                  local find4
                  find4 = displayName

                  if displayName then
                    local v139
                    v139 = v120
                    find4 = v120:find(displayName, 1, true)
                  end

                  v137 = find4
                end

                v135 = v137
              end

              if v135 then
                v133 = true
              end

              do
              end

              do
              end

              if v70 and not v133 then
                for key2 in pairs(v72) do
                  local v140
                  v140 = v73[key2]

                  local displayName3
                  displayName3 = v140 and v140.DisplayName

                  local v141
                  v141 = v120

                  local find5
                  find5 = v120:find(key2, 1, true)

                  local v142
                  v142 = find5

                  if not find5 then
                    local find6
                    find6 = displayName3

                    if displayName3 then
                      local v143
                      v143 = v120
                      find6 = v120:find(displayName3, 1, true)
                    end

                    v142 = find6
                  end

                  if v142 then
                    v133 = true
                    break
                  end
                end
              end

              if not v133 then
                pcall(function()
                  p19.Text = v120
                  return
                end)
              end
            end
          end

          return
        end
      end
    end
  end

  do
    local playerAdded = v36.PlayerAdded
    table.insert(v94, playerAdded:Connect(f5))
    local playerRemoving = v36.PlayerRemoving
    table.insert(v94, playerRemoving:Connect(f5))
    f5()
  end

  local function f7(p20)
    local v144 = p20

    local function f8(p21)
      local v145 = p21
      local waitForChild2 = p21:WaitForChild("Humanoid", 5)

      if waitForChild2 then
        if not v95[waitForChild2] then
          v95[waitForChild2] = waitForChild2.DisplayDistanceType
        end

        if v93 then
          waitForChild2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        end
      end

      return
    end

    local v146

    if v93 then
      do
      end

      local connect3
      connect3 = p20.CharacterAdded:Connect(f8)

      table.insert(v94, connect3)

      if p20.Character then
        f8(p20.Character)
      end
    end

    return
  end

  local function f9(p22)
    local v147 = p22
    local v148

    if not v93 then
      return
    else
      local v149
      v149 = p22

      local v150
      v150 = not (p22:IsA("TextLabel"))

      local v151
      v151 = v150

      if v150 then
        local v152
        v152 = p22

        local v153
        v153 = not (p22:IsA("TextButton"))

        local v154
        v154 = v153

        if v153 then
          local v155
          v155 = p22
          v154 = not (p22:IsA("TextBox"))
        end

        v151 = v154
      end

      if v151 then
        return
      else
        local 

        local function f10()
          local v156

          if v98 then
            return
          else
            local text2
            text2 = p22.Text

            if text2 == "" then
              return
            else
              if not v96[p22] then
                v96[p22] = text2
              end

              local v157
              v157 = false

              for key3 in pairs(v99) do
                local v158
                v158 = text2

                local v159
                v159 = key3

                if (v158:find(key3, 1, true)) then
                  do
                  end

                  text2 = (text2:gsub(key3, ""))
                  v157 = true
                end
              end

              if v157 then
                v98 = false
              end

              return
            end
          end
        end

        f10()

        local v160
        v160 = p22

        do
        end

        local connect4
        connect4 = (p22:GetPropertyChangedSignal("Text")):Connect(f10)

        table.insert(v94, connect4)
        return
      end
    end
  end

  local function f11(p23)
    local v161 = p23
    local v162, v163, v164, v165
    v93 = p23

    if p23 then
      f5()

      local v166
      v166 = v36

      for index12, value13 in ipairs(v36:GetPlayers()) do
        f7(value13)
      end

      do
      end

      local connect5
      connect5 = v36.PlayerAdded:Connect(f7)

      table.insert(v94, connect5)

      local v167
      v167 = localPlayer

      local waitForChild3
      waitForChild3 = localPlayer:WaitForChild("PlayerGui", 5)

      if waitForChild3 then
        for index13, value14 in ipairs(waitForChild3:GetDescendants()) do
          f9(value14)
        end

        do
        end

        local connect6
        connect6 = waitForChild3.DescendantAdded:Connect(f9)

        table.insert(v94, connect6)
      end

      pcall(function()
        local v168 = v39
        local v169

        for index14, value15 in ipairs(v39:GetDescendants()) do
          f9(value15)
        end

        do
        end

        local connect7 = v39.DescendantAdded:Connect(f9)
        table.insert(v94, connect7)
        return
      end)
    else
      for index15, value16 in ipairs(v94) do
      end

      table.clear(v94)

      for key4, value17 in pairs(v95) do
        local v170 = key4
        local displayDistanceType = value17

        local v171
        v171 = v170

        do
        end

        if v170 and v170.Parent then
          pcall(function()
            v170.DisplayDistanceType = displayDistanceType
            return
          end)
        end
      end

      table.clear(v95)

      for key5, value18 in pairs(v96) do
        local v172 = key5
        local text3 = value18

        local v173
        v173 = v172

        do
        end

        if v172 and v172.Parent then
          pcall(function()
            v172.Text = text3
            return
          end)
        end
      end

      v98 = false
      table.clear(v96)
    end

    return
  end

  local function f12(p24)
    local v174 = p24
    local v175 = v36

    for index16, value19 in ipairs(v36:GetPlayers()) do
      local character
      character = value19.Character

      local v176
      v176 = character

      do
      end

      if character and p24:IsDescendantOf(value19.Character) then
        return true
      end
    end

    return false
  end

  local v177 = f11
  local nexMotionBlur, connect8, connect9

  local function f13(p25)
    local v178 = p25
    local v179, v180, v181, v182, v183, lookVector

    if p25 then
      local currentCamera2
      currentCamera2 = v2.CurrentCamera

      if not nexMotionBlur then
        local nexMotionBlur2
        nexMotionBlur2 = currentCamera2:FindFirstChild("NexMotionBlur")

        local v184
        v184 = nexMotionBlur2

        do
        end

        nexMotionBlur = nexMotionBlur2 or Instance.new("BlurEffect")
        nexMotionBlur.Name = "NexMotionBlur"
      end

      nexMotionBlur.Parent = currentCamera2
      lookVector = currentCamera2.CFrame.LookVector

      do
      end

      connect9 = (v2.Changed:Connect(function(p26)
        if p26 == "CurrentCamera" then
          local currentCamera3
          currentCamera3 = v2.CurrentCamera

          if nexMotionBlur then
            nexMotionBlur.Parent = currentCamera3
          end
        end

        return
      end))

      do
      end

      connect8 = (v38.Heartbeat:Connect(function()
        local currentCamera4 = v2.CurrentCamera
        local v185, v186

        if not currentCamera4 then
          return
        else
          do
          end

          do
          end

          if not nexMotionBlur or nexMotionBlur.Parent == nil then
            nexMotionBlur = (Instance.new("BlurEffect"))
            nexMotionBlur.Name = "NexMotionBlur"
            nexMotionBlur.Parent = currentCamera4
          end

          local lookVector2
          lookVector2 = currentCamera4.CFrame.LookVector

          nexMotionBlur.Size = math.clamp((lookVector2 - lookVector).Magnitude * 100, 0, 56)
          lookVector = lookVector2
          return
        end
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

      if nexMotionBlur then
        do
        end

        nexMotionBlur:Destroy()
        nexMotionBlur = nil
      end
    end

    return
  end

  v187 = false
  local v188 = {}

  do
  end

  local v191 = (setmetatable({}, { __mode = "k" }))
  local v192 = false
  local count = 0
  local v193 = (setmetatable({}, { __mode = "k" }))
  local v194 = {}
  local cframe = (CFrame.new(0, -9999, 0))
  local cframe2 = (CFrame.new(0, 0.1, -0.15))

  local function f14()
    local v195 = {}
    local v196 = v36

    for index17, value20 in ipairs(v36:GetPlayers()) do
      if value20 ~= localPlayer then
        table.insert(v195, value20)
      end
    end

    return v195
  end

  local function f15(p27)
    local v197 = p27
    local v198 = {}
    local v199 = {}
    local v200 = p27
    local v201

    for index18, value21 in ipairs(p27:GetDescendants()) do
      table.insert(v199, value21)
      value21:SetAttribute("TempSyncID", #v199)
    end

    local v202 = {}
    local v203 = p27

    for index19, value22 in ipairs(p27:GetDescendants()) do
      local luaSourceContainer
      luaSourceContainer = value22:IsA("LuaSourceContainer")

      local v204
      v204 = luaSourceContainer

      if not luaSourceContainer then
        local sound
        sound = value22:IsA("Sound")

        local v205
        v205 = sound

        if not sound then
          local particleEmitter
          particleEmitter = value22:IsA("ParticleEmitter")

          local v206
          v206 = particleEmitter

          if not particleEmitter then
            local trail
            trail = value22:IsA("Trail")

            local v207
            v207 = trail

            if not trail then
              local beam
              beam = value22:IsA("Beam")

              local light
              light = beam

              if not beam then
                local attachment
                attachment = value22:IsA("Attachment")

                local v208
                v208 = attachment

                do
                end

                light = attachment or value22:IsA("Light")
              end

              v207 = light
            end

            v206 = v207
          end

          v205 = v206
        end

        v204 = v205
      end

      if v204 then
        v202[value22] = value22.Archivable
        value22.Archivable = false
      end
    end

    local v209 = p27
    local archivable = p27.Archivable

    p27.Archivable = true
    p27.Archivable = archivable

    for index20, value23 in ipairs(v199) do
    end

    for key6, value24 in pairs(v202) do
      do
      end

      if key6 and key6.Parent then
        key6.Archivable = value24
      end
    end

    local v210

    if not v210 then
      return nil, {}
    else
      local v211
      v211 = v210

      for index21, value25 in ipairs(v210:GetDescendants()) do
        local tempSyncID
        tempSyncID = value25:GetAttribute("TempSyncID")

        if tempSyncID then
          local v212
          v212 = v199[tempSyncID]

          if v212 then
            v198[v212] = value25
          end

          value25:SetAttribute("TempSyncID", nil)
        end
      end

      return v210, v198
    end
  end

  local function f16(p28)
    local v213 = p28

    do
    end

    local v214 = not (p28:IsA("BasePart")) or p28.Transparency >= 1
    local v215, v216, v217

    if v214 then
      return false
    else
      local size
      size = p28.Size

      local v218
      v218 = size.X < 0.1

      local v219
      v219 = v218

      if not v218 then
        do
        end

        do
        end

        v219 = size.Y < 0.1 or size.Z < 0.1
      end

      if v219 then
        return false
      else
        local parent2
        parent2 = p28.Parent

        while true do
          do
          end

          if parent2 and parent2 ~= v2 then
            if v193[parent2] then
              return false
            else
              parent2 = parent2.Parent
            end
          else
            break
          end
        end

        return true
      end
    end
  end

  local function f17(p29, p30)
    local v220 = p29
    local v221 = p30
    local v222

    if v191[p29] then
      return
    else
      local v223
      v223 = p29

      local archivable2
      archivable2 = p29.Archivable

      local 

      do
      end

      p29.Archivable = true

      local v224, v225

      v224, v225 = pcall(function()
        local v226 = p29
        return p29:Clone()
      end)

      p29.Archivable = archivable2

      do
      end

      if v224 and v225 then
        v225.Parent = p30
        v225.Anchored = true

        local getDescendants
        getDescendants = v225.GetDescendants

        v225.CanCollide = false

        for index22, value26 in ipairs(getDescendants(v225)) do
          local luaSourceContainer2
          luaSourceContainer2 = value26:IsA("LuaSourceContainer")

          local v227
          v227 = luaSourceContainer2

          if not luaSourceContainer2 then
            local sound2
            sound2 = value26:IsA("Sound")

            local v228
            v228 = sound2

            if not sound2 then
              local particleEmitter2
              particleEmitter2 = value26:IsA("ParticleEmitter")

              local beam2
              beam2 = particleEmitter2

              if not particleEmitter2 then
                local trail2
                trail2 = value26:IsA("Trail")

                local v229
                v229 = trail2

                do
                end

                beam2 = trail2 or value26:IsA("Beam")
              end

              v228 = beam2
            end

            v227 = v228
          end

          if v227 then
            value26:Destroy()
          else
            if (value26:IsA("BasePart")) then
              value26.Anchored = true
              value26.CanCollide = false
            end
          end
        end

        v191[p29] = v225
      end

      return
    end
  end

  local function f18(p31)
    local v230 = p31
    count = count + 1
    local v231 = count

    for key7, value27 in pairs(v191) do
      if value27 then
        value27:Destroy()
      end
    end

    table.clear(v191)
    local v232 = p31
    p31:ClearAllChildren()

    task.spawn(function()
      local v233 = v2
      local v234 = 0
      local v235, v236, v237, v238

      for index23, value28 in ipairs((v2:GetDescendants())) do
        do
        end

        do
        end

        if not v187 or v231 ~= count then
          return
        else
          do
          end

          do
          end

          if (value28:IsA("BasePart")) and f16(value28) then
            f17(value28, p31)
          end

          v234 = v234 + 1

          if v234 >= 150 then
            task.wait()
            v234 = 0
          end
        end
      end

      return
    end)

    return
  end

  local function f19(p32)
    local v239 = p32
    local v240 = v188[p32]
    local v241

    if v240 then
      if v240.clone then
        do
        end

        v240.clone:Destroy()
      end

      for index24, value29 in ipairs(v240.connections) do
        if value29 then
          value29:Disconnect()
        end
      end

      v188[p32] = nil
    end

    return
  end

  local function f20(p33, p34, p35)
    local v242 = p35
    local v243 = p33
    local v244 = p34

    for key8 in pairs(v188) do
      f19(key8)
    end

    table.clear(v188)

    if not p33 then
      for key9, value30 in pairs(v191) do
        if value30 then
          value30:Destroy()
        end
      end

      table.clear(v191)

      if p35 then
        p35:ClearAllChildren()
      end

      if p34 then
        p34.CFrame = cframe
      end
    end

    return
  end

  local v245, f21

  local function f22(p36, p37)
    local v246 = p37
    local v247 = p36
    local v248, v249

    for key10 in pairs(v188) do
      local v250
      v250 = not key10

      local v251
      v251 = v250

      if not v250 then
        local v252
        v252 = not key10.Parent

        local v253
        v253 = v252

        if not v252 then
          local v254
          v254 = not key10.Character

          local v255
          v255 = v254

          if not v254 then
            do
            end

            v255 = not (key10.Character:FindFirstChild("Head"))
          end

          v253 = v255
        end

        v251 = v253
      end

      if v251 then
        f19(key10)
      else
        if (key10.Character.Head.Position - p36).Magnitude >= 40 then
          f19(key10)
        end
      end
    end

    local v256 = v36

    for index25, value31 in ipairs(v36:GetPlayers()) do
      local character2
      character2 = value31.Character

      local head
      head = character2
      head = character2 and character2:FindFirstChild("Head")

      do
      end

      if head and (head.Position - p36).Magnitude < 30 then
        if not v188[value31] then
          f21(value31, value31 == v245, p37)
        end
      end
    end

    return
  end

  do
    do
    end

    function f21(p38, p39, p40)
      local v257 = p39
      local v258 = p38
      local v259 = p40
      local v260

      if not v187 then
        return
      else
        local character3
        character3 = p38.Character

        if not character3 then
          return
        else
          local v261, v262
          v262, v261 = f15(character3)

          if not v262 then
            return
          else
            if p39 then
              local head2
              head2 = v262:FindFirstChild("Head")

              if head2 then
                head2.Transparency = 1
              end

              for index26, value32 in ipairs(v262:GetChildren()) do
                if (value32:IsA("Accessory")) then
                  local handle
                  handle = value32:FindFirstChild("Handle")

                  if handle then
                    handle.Transparency = 1
                  end
                end
              end
            end

            v262.Parent = p40

            local v263
            v263 = {}

            v260 = {
              clone = v262,
              connections = v263,
              realParts = {},
              cloneParts = {},
              instanceMap = v261,
            }

            for key11, value33 in pairs(v261) do
              if (key11:IsA("BasePart")) then
                value33.CanCollide = false
                value33.Anchored = true

                table.insert(v260.realParts, key11)
                table.insert(v260.cloneParts, value33)
              end
            end

            local descendantAdded
            descendantAdded = character3.DescendantAdded

            table.insert(v263, descendantAdded:Connect(function(p41)
              local v264 = p41

              task.defer(function()
                local v265 = not v187
                local v266 = v265
                local v267, v268, v269, v270

                if not v265 then
                  do
                  end

                  do
                  end

                  v266 = not v260.clone or not p41.Parent
                end

                if v266 then
                  return
                else
                  if v260.instanceMap[p41] then
                    return
                  else
                    do
                    end

                    local clone
                    clone = v260.instanceMap[p41.Parent] or v260.clone

                    local v271
                    v271 = clone

                    local v272
                    v272 = p41

                    local archivable3
                    archivable3 = p41.Archivable

                    p41.Archivable = true
                    local v273, v274

                    v274, v273 = pcall(function()
                      local v275 = p41
                      return p41:Clone()
                    end)

                    p41.Archivable = archivable3

                    do
                    end

                    if v274 and v273 then
                      v273.Parent = clone
                      v260.instanceMap[p41] = v273

                      local v276
                      v276 = p41

                      if (p41:IsA("BasePart")) then
                        v273.CanCollide = false
                        v273.Anchored = true

                        table.insert(v260.realParts, p41)
                        table.insert(v260.cloneParts, v273)
                      end

                      for index27, value34 in ipairs(v273:GetDescendants()) do
                        local luaSourceContainer3
                        luaSourceContainer3 = value34:IsA("LuaSourceContainer")

                        local v277
                        v277 = luaSourceContainer3

                        if not luaSourceContainer3 then
                          local sound3
                          sound3 = value34:IsA("Sound")

                          local v278
                          v278 = sound3

                          if not sound3 then
                            local particleEmitter3
                            particleEmitter3 = value34:IsA("ParticleEmitter")

                            local beam3
                            beam3 = particleEmitter3

                            if not particleEmitter3 then
                              local trail3
                              trail3 = value34:IsA("Trail")

                              local v279
                              v279 = trail3

                              do
                              end

                              beam3 = trail3 or value34:IsA("Beam")
                            end

                            v278 = beam3
                          end

                          v277 = v278
                        end

                        if v277 then
                          value34:Destroy()
                        else
                          if (value34:IsA("BasePart")) then
                            value34.Anchored = true
                            value34.CanCollide = false
                          end
                        end
                      end
                    end

                    return
                  end
                end
              end)

              return
            end))

            local characterAdded2
            characterAdded2 = p38.CharacterAdded

            table.insert(v263, characterAdded2:Connect(function()
              if not v187 then
                return
              else
                f19(p38)

                task.spawn(function()
                  local v280, v281
                  task.wait(0.2)

                  do
                  end

                  do
                  end

                  if v187 and p38.Character then
                    f21(p38, p38 == v245, p40)
                  end

                  return
                end)

                return
              end
            end))

            v188[p38] = v260
            return
          end
        end
      end
    end

    local v282 = f22
  end

  local f23

  do
  end

  local connect10

  function f23(p42, p43, p44, p45, p46)
    local v283 = p42
    local v284 = p43
    local v285 = p44
    local v286 = p45
    local v287 = p46
    local v288, v289, v290, v291

    if connect10 then
      do
      end

      connect10:Disconnect()
      connect10 = nil
    end

    f20(true, p45, p46)

    do
    end

    do
    end

    if not p42 or p42 == localPlayer then
      v245 = nil
      v192 = false
      p43.Text = "Spectating: None"
      return
    else
      v245 = p42
      p43.Text = "Spectating: " .. v245.DisplayName
      v192 = false

      local character4
      character4 = v245.Character

      local head3
      head3 = character4
      head3 = character4 and character4:FindFirstChild("Head")

      if head3 then
        task.spawn(f22, head3.Position, p44)
      end

      do
      end

      connect10 = (v38.RenderStepped:Connect(function()
        local v292, v293

        if not v187 then
          return
        else
          do
          end

          do
          end

          if not v245 or not v245.Parent then
            f23(nil, p43, p44, p45, p46)
            return
          else
            local character5
            character5 = v245.Character

            local v294
            v294 = character5

            do
            end

            if character5 and character5:FindFirstChild("Head") then
              v192 = true

              local head4
              head4 = character5.Head

              if p45 then
                p45.CFrame = head4.CFrame * cframe2
              end
            else
              if v192 then
                f20(true, p45, p46)
                v192 = false
              end
            end

            return
          end
        end
      end))

      return
    end
  end

  local miniSpectateGUI, f24

  local function f25(p47)
    local v295 = p47
    local v296, v297, v298, v299, v300, v301
    v187 = p47

    local mainFrame, playerNameLabel, viewport, camera, clonedMap, f26, f27, v302, v303,
      position, position2

    if p47 then
      local v304
      v304 = localPlayer

      local playerGui2
      playerGui2 = localPlayer:WaitForChild("PlayerGui")

      if (playerGui2:FindFirstChild("MiniSpectateGUI")) then
        do
        end

        playerGui2.MiniSpectateGUI:Destroy()
      end

      miniSpectateGUI = (Instance.new("ScreenGui"))
      miniSpectateGUI.Name = "MiniSpectateGUI"
      miniSpectateGUI.ResetOnSpawn = false
      miniSpectateGUI.Parent = playerGui2

      mainFrame = (Instance.new("Frame"))
      mainFrame.Name = "MainFrame"
      mainFrame.Size = UDim2.new(0, 260, 0, 160)
      mainFrame.Position = UDim2.new(0.5, -130, 0.2, 0)
      mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
      mainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
      mainFrame.BorderSizePixel = 1
      mainFrame.Active = true
      mainFrame.Parent = miniSpectateGUI

      local topBar
      topBar = Instance.new("Frame")
      topBar.Name = "TopBar"
      topBar.Size = UDim2.new(1, 0, 0, 22)
      topBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
      topBar.BorderSizePixel = 0
      topBar.Parent = mainFrame

      local divider
      divider = Instance.new("Frame")
      divider.Name = "Divider"
      divider.Size = UDim2.new(1, 0, 0, 1)
      divider.Position = UDim2.new(0, 0, 1, 0)
      divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
      divider.BorderSizePixel = 0
      divider.Parent = topBar

      playerNameLabel = (Instance.new("TextLabel"))
      playerNameLabel.Name = "PlayerNameLabel"
      playerNameLabel.Size = UDim2.new(1, 0, 1, 0)
      playerNameLabel.BackgroundTransparency = 1
      playerNameLabel.Text = "Spectating: None"
      playerNameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
      playerNameLabel.Font = Enum.Font.SourceSansBold
      playerNameLabel.TextSize = 13
      playerNameLabel.Parent = topBar

      viewport = (Instance.new("ViewportFrame"))
      viewport.Name = "Viewport"
      viewport.Size = UDim2.new(1, 0, 1, -23)
      viewport.Position = UDim2.new(0, 0, 0, 23)
      viewport.BackgroundTransparency = 1
      viewport.BorderSizePixel = 0
      viewport.Parent = mainFrame
      viewport.Ambient = Color3.fromRGB(255, 255, 255)
      viewport.LightColor = Color3.fromRGB(255, 255, 255)
      viewport.LightDirection = Vector3.new(0, -1, 0)

      camera = (Instance.new("Camera"))
      camera.FieldOfView = 75

      viewport.CurrentCamera = camera
      camera.Parent = viewport

      clonedMap = (Instance.new("Folder"))
      clonedMap.Name = "ClonedMap"
      clonedMap.Parent = viewport

      local leftBtn
      leftBtn = Instance.new("TextButton")
      leftBtn.Name = "LeftBtn"
      leftBtn.Size = UDim2.new(0, 20, 0, 20)
      leftBtn.Position = UDim2.new(0, 10, 1, -25)
      leftBtn.BackgroundTransparency = 1
      leftBtn.BorderSizePixel = 0
      leftBtn.Text = "<"
      leftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
      leftBtn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      leftBtn.TextStrokeTransparency = 0.5
      leftBtn.Font = Enum.Font.SourceSansBold
      leftBtn.TextSize = 20
      leftBtn.ZIndex = 10
      leftBtn.Parent = mainFrame

      local zbtn
      zbtn = Instance.new("TextButton")
      zbtn.Name = "ZBtn"
      zbtn.Size = UDim2.new(0, 20, 0, 20)
      zbtn.Position = UDim2.new(0.5, -10, 1, -25)
      zbtn.BackgroundTransparency = 1
      zbtn.BorderSizePixel = 0
      zbtn.Text = "z"
      zbtn.TextColor3 = Color3.fromRGB(255, 255, 255)
      zbtn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      zbtn.TextStrokeTransparency = 0.5
      zbtn.Font = Enum.Font.SourceSansBold
      zbtn.TextSize = 20
      zbtn.ZIndex = 10
      zbtn.Parent = mainFrame

      local rightBtn
      rightBtn = Instance.new("TextButton")
      rightBtn.Name = "RightBtn"
      rightBtn.Size = UDim2.new(0, 20, 0, 20)
      rightBtn.Position = UDim2.new(1, -30, 1, -25)
      rightBtn.BackgroundTransparency = 1
      rightBtn.BorderSizePixel = 0
      rightBtn.Text = ">"
      rightBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
      rightBtn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      rightBtn.TextStrokeTransparency = 0.5
      rightBtn.Font = Enum.Font.SourceSansBold
      rightBtn.TextSize = 20
      rightBtn.ZIndex = 10
      rightBtn.Parent = mainFrame

      function f26(p48)
        local v305 = p48

        if p48 then
          v193[p48] = true
        end

        return
      end

      function f27(p49)
        local v306 = p49

        if p49 then
          v193[p49] = nil
        end

        return
      end

      local 

      local function f28(p50)
        local v307 = p50

        if p50.Character then
          f26(p50.Character)
        end

        local characterAdded3 = p50.CharacterAdded
        table.insert(v194, characterAdded3:Connect(f26))
        local characterRemoving = p50.CharacterRemoving
        table.insert(v194, characterRemoving:Connect(f27))
        return
      end

      local v308
      v308 = v36

      for index28, value35 in ipairs(v36:GetPlayers()) do
        f28(value35)
      end

      local playerAdded2
      playerAdded2 = v36.PlayerAdded

      table.insert(v194, playerAdded2:Connect(f28))

      local playerRemoving2
      playerRemoving2 = v36.PlayerRemoving

      table.insert(v194, playerRemoving2:Connect(function(p51)
        local v309 = p51

        if p51.Character then
          f27(p51.Character)
        end

        f19(p51)
        return
      end))

      do
      end

      leftBtn.MouseButton1Click:Connect(function()
        f24(-1, playerNameLabel, viewport, camera, clonedMap)
        return
      end)

      do
      end

      zbtn.MouseButton1Click:Connect(function()
        f24(1, playerNameLabel, viewport, camera, clonedMap)
        return
      end)

      do
      end

      rightBtn.MouseButton1Click:Connect(function()
        f24(1, playerNameLabel, viewport, camera, clonedMap)
        return
      end)

      local inputBegan
      inputBegan = userInputService.InputBegan

      table.insert(v194, inputBegan:Connect(function(p52, p53)
        local v310 = p52

        if p53 then
          return
        else
          if p52.KeyCode == Enum.KeyCode.Z then
            f24(1, playerNameLabel, viewport, camera, clonedMap)
          end

          return
        end
      end))

      local descendantAdded2
      descendantAdded2 = v2.DescendantAdded

      table.insert(v194, descendantAdded2:Connect(function(p54)
        local v311 = p54

        do
        end

        do
        end

        if (p54:IsA("BasePart")) and f16(p54) then
          f17(p54, clonedMap)
        end

        return
      end))

      local descendantRemoving
      descendantRemoving = v2.DescendantRemoving

      table.insert(v194, descendantRemoving:Connect(function(p55)
        local v312 = p55
        local v313

        if (p55:IsA("BasePart")) then
          v313 = v191[p55]

          if v313 then
            pcall(function()
              local v314 = v313
              v313:Destroy()
              return
            end)

            v191[p55] = nil
          end
        end

        return
      end))

      v302 = nil
      v303 = nil
      position = nil
      position2 = nil

      do
      end

      mainFrame.InputBegan:Connect(function(input)
        local v315 = input

        do
        end

        local v316 = input.UserInputType == Enum.UserInputType.MouseButton1
          or input.UserInputType == Enum.UserInputType.Touch

        local v317

        if v316 then
          v302 = true
          position = input.Position
          position2 = mainFrame.Position

          do
          end

          input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
              v302 = false
            end

            return
          end)
        end

        return
      end)

      do
      end

      mainFrame.InputChanged:Connect(function(input2)
        local v318 = input2

        do
        end

        do
        end

        if input2.UserInputType == Enum.UserInputType.MouseMovement
          or input2.UserInputType == Enum.UserInputType.Touch then
          v303 = input2
        end

        return
      end)

      local inputChanged
      inputChanged = userInputService.InputChanged

      table.insert(v194, inputChanged:Connect(function(p56)
        local v319 = p56

        do
        end

        local v320 = p56 == v303 and v302

        if v320 then
          local v321
          v321 = p56.Position - position

          mainFrame.Position = UDim2.new(
            position2.X.Scale, position2.X.Offset + v321.X, position2.Y.Scale,
            position2.Y.Offset + v321.Y
          )
        end

        return
      end))

      task.spawn(function()
        local v322, v323

        while true do
          local v324
          v324 = v187

          local v325
          v325 = v324

          do
          end

          if v324 and task.wait(0.5) then
            do
            end

            do
            end

            if v245 and v245.Parent then
              local character6
              character6 = v245.Character

              local v326
              v326 = character6

              do
              end

              local head5
              head5 = character6 and character6:FindFirstChild("Head")

              if head5 then
                f22(head5.Position, viewport)
              end
            else
              task.wait(1)
            end
          else
            break
          end
        end

        return
      end)

      f18(clonedMap)
      f24(1, playerNameLabel, viewport, camera, clonedMap)
    else
      v187 = false

      if miniSpectateGUI then
        pcall(function()
          do
          end

          miniSpectateGUI:Destroy()
          return
        end)

        miniSpectateGUI = nil
      end

      if connect10 then
        pcall(function()
          do
          end

          connect10:Disconnect()
          return
        end)

        connect10 = nil
      end

      for index29, value36 in ipairs(v194) do
      end

      table.clear(v194)
      f20(false, nil, nil)
      table.clear(v193)
      v245 = nil
      v192 = false
    end

    return
  end

  do
    f24 = function(p57, p58, p59, p60, p61)
      local v327 = p60
      local v328 = p58
      local v329 = p59
      local v330 = p57
      local v331 = p61
      local v332 = f14()

      if #v332 == 0 then
        f23(nil, p58, p59, p60, p61)
        return
      else
        local v333
        v333 = 0

        if v245 then
          for index30, value37 in ipairs(v332) do
            if value37 == v245 then
              v333 = index30
              break
            end
          end
        end

        local v334
        v334 = v333 + p57

        if v334 > #v332 then
          v334 = 1
        else
          if v334 < 1 then
            v334 = #v332
          end
        end

        f23(v332[v334], p58, p59, p60, p61)
        return
      end
    end

    local v335 = f25
    local v336 = f6
  end

  local f29, v337

  local function f30()
    local v338

    if not v337 then
      v337 = true

      pcall(function()
        local v339 = v39
        local v340, v341

        for index31, value38 in ipairs(v39:GetDescendants()) do
          f29(value38)
        end

        do
        end

        v39.DescendantAdded:Connect(f29)
        local v342 = localPlayer
        local waitForChild4 = localPlayer:WaitForChild("PlayerGui", 5)

        if waitForChild4 then
          for index32, value39 in ipairs(waitForChild4:GetDescendants()) do
            f29(value39)
          end

          do
          end

          waitForChild4.DescendantAdded:Connect(f29)
        end

        return
      end)
    end

    for key12, value40 in pairs(v69) do
      local v343 = key12
      local text4 = value40

      local v344
      v344 = v343

      do
      end

      if v343 and v343.Parent then
        pcall(function()
          v343.Text = text4
          return
        end)

        f6(v343)
      end
    end

    return
  end

  function f29(p62)
    local v345 = p62

    if not p62 then
      return
    else
      local v346
      v346 = p62

      local textLabel5
      textLabel5 = p62:IsA("TextLabel")

      local v347
      v347 = textLabel5

      if not textLabel5 then
        local v348
        v348 = p62

        local textButton2
        textButton2 = p62:IsA("TextButton")

        local textBox2
        textBox2 = textButton2

        if not textButton2 then
          local v349
          v349 = p62
          textBox2 = p62:IsA("TextBox")
        end

        v347 = textBox2
      end

      if v347 then
        f6(p62)

        pcall(function()
          local v350 = p62

          do
          end

          ;(p62:GetPropertyChangedSignal("Text")):Connect(function()
            f6(p62)
            return
          end)

          return
        end)
      end

      return
    end
  end

  local findFirstChild

  local function f31()
    do
    end

    do
    end

    if not v67 and not v70 then
      return
    else
      pcall(function()
        local v351 = localPlayer
        local playerGui3 = localPlayer:FindFirstChild("PlayerGui")

        do
        end

        local v352 = not findFirstChild or not findFirstChild.Parent
        local v353, v354, v355, v356, v357, v358, v359, v360

        if v352 then
          local v361
          v361 = playerGui3

          do
          end

          findFirstChild = playerGui3 and playerGui3:FindFirstChild("PlayerNamesFrame", true)
        end

        local v362 = findFirstChild

        if v70 then
          for key13, value41 in pairs(v72) do
            local v363
            v363 = key13

            local v364 = value41

            local v365
            v365 = v36

            local findFirstChild2
            findFirstChild2 = v36:FindFirstChild(key13)

            do
            end

            if findFirstChild2 and findFirstChild2.Character then
              do
              end

              local humanoid = (findFirstChild2.Character:FindFirstChildOfClass("Humanoid"))

              if humanoid then
                pcall(function()
                  humanoid.DisplayName = v364.spoofName
                  return
                end)
              end
            end

            if v362 then
              local findFirstChild3
              findFirstChild3 = v362:FindFirstChild(key13 .. "PlayerFrame")

              if findFirstChild3 then
                local levelLabel
                levelLabel = findFirstChild3:FindFirstChild("LevelLabel")

                local nameLabel
                nameLabel = findFirstChild3:FindFirstChild("NameLabel")

                local iconLabel
                iconLabel = findFirstChild3:FindFirstChild("IconLabel")

                if levelLabel then
                  levelLabel.Text = tostring(v364.spoofLevel)
                end

                if nameLabel then
                  nameLabel.Text = v364.spoofName
                end

                if iconLabel then
                  iconLabel.ImageTransparency = 1

                  local iconeFakeCorrigido
                  iconeFakeCorrigido = iconLabel:FindFirstChild("IconeFakeCorrigido")

                  if not iconeFakeCorrigido then
                    iconeFakeCorrigido = Instance.new("ImageLabel")
                    iconeFakeCorrigido.Name = "IconeFakeCorrigido"
                    iconeFakeCorrigido.BackgroundTransparency = 1
                    iconeFakeCorrigido.AnchorPoint = Vector2.new(0.5, 0.5)
                    iconeFakeCorrigido.Position = UDim2.new(0.5, 0, 0.5, 0)
                    iconeFakeCorrigido.ZIndex = iconLabel.ZIndex + 1
                    iconeFakeCorrigido.Parent = iconLabel
                  end

                  iconeFakeCorrigido.Image = v364.spoofIcon
                  iconeFakeCorrigido.Visible = true
                  iconeFakeCorrigido.ScaleType = Enum.ScaleType.Fit

                  do
                  end

                  do
                  end

                  if v364.spoofIcon == v68.QA or v364.spoofIcon == v68.CON then
                    iconeFakeCorrigido.Size = UDim2.new(1.35, 0, 1.35, 0)
                  else
                    iconeFakeCorrigido.Size = UDim2.new(1, 0, 1, 0)
                  end
                end
              end
            end
          end
        end

        local levelLabel2, nameLabel2, v366, iconLabel2, humanoid2

        if v67 then
          local character7
          character7 = localPlayer.Character

          if character7 then
            humanoid2 = (character7:FindFirstChildOfClass("Humanoid"))

            if humanoid2 then
              pcall(function()
                humanoid2.DisplayName = name2
                return
              end)
            end

            local head6
            head6 = character7:FindFirstChild("Head")

            if head6 then
              for index33, value42 in ipairs(head6:GetChildren()) do
                if (value42:IsA("BillboardGui")) then
                  for index34, value43 in ipairs(value42:GetDescendants()) do
                    f29(value43)
                  end
                end
              end
            end
          end

          if not v362 then
            return
          else
            local findFirstChild4
            findFirstChild4 = v362:FindFirstChild(localPlayer.Name .. "PlayerFrame")

            if not findFirstChild4 then
              return
            else
              levelLabel2 = findFirstChild4:FindFirstChild("LevelLabel")
              nameLabel2 = findFirstChild4:FindFirstChild("NameLabel")
              v366 = levelLabel2
              iconLabel2 = findFirstChild4:FindFirstChild("IconLabel")

              if levelLabel2 then
                do
                end

                do
                end

                v366 = text == "1" and levelLabel2.Text ~= (tostring(v65))
              end

              if v366 then
                text = levelLabel2.Text
              end

              if levelLabel2 then
                levelLabel2.Text = tostring(v65)
              end

              if nameLabel2 then
                nameLabel2.Text = name2
              end

              if iconLabel2 then
                iconLabel2.ImageTransparency = 1

                local iconeFakeCorrigido2
                iconeFakeCorrigido2 = iconLabel2:FindFirstChild("IconeFakeCorrigido")

                if not iconeFakeCorrigido2 then
                  iconeFakeCorrigido2 = Instance.new("ImageLabel")
                  iconeFakeCorrigido2.Name = "IconeFakeCorrigido"
                  iconeFakeCorrigido2.BackgroundTransparency = 1
                  iconeFakeCorrigido2.AnchorPoint = Vector2.new(0.5, 0.5)
                  iconeFakeCorrigido2.Position = UDim2.new(0.5, 0, 0.5, 0)
                  iconeFakeCorrigido2.ZIndex = iconLabel2.ZIndex + 1
                  iconeFakeCorrigido2.Parent = iconLabel2
                end

                iconeFakeCorrigido2.Image = v66
                iconeFakeCorrigido2.Visible = true
                iconeFakeCorrigido2.ScaleType = Enum.ScaleType.Fit

                do
                end

                do
                end

                if v66 == v68.QA or v66 == v68.CON then
                  iconeFakeCorrigido2.Size = UDim2.new(1.35, 0, 1.35, 0)
                else
                  iconeFakeCorrigido2.Size = UDim2.new(1, 0, 1, 0)
                end
              end

              findFirstChild4.LayoutOrder = -v65
              return
            end
          end
        else
          return
        end
      end)

      return
    end
  end

  do
    v337 = false
    local v367 = f30
    findFirstChild = nil
    local v368 = f31
  end

  local function f32()
    do
    end

    local v369 = v71 == "Select Player" or v71 == ""

    if v369 then
      return
    else
      local v370
      v370 = v36

      local findFirstChild5
      findFirstChild5 = v36:FindFirstChild(v71)

      if findFirstChild5 then
        if not v73[findFirstChild5.Name] then
          local displayName4
          displayName4 = findFirstChild5.DisplayName

          local text5
          text5 = "1"

          local v371
          v371 = localPlayer

          local playerGui4
          playerGui4 = localPlayer:FindFirstChild("PlayerGui")

          local v372
          v372 = playerGui4

          do
          end

          local findFirstChild6
          findFirstChild6 = playerGui4 and playerGui4:FindFirstChild("PlayerNamesFrame", true)

          if findFirstChild6 then
            local findFirstChild7

            findFirstChild7 = findFirstChild6:FindFirstChild(findFirstChild5.Name
              .. "PlayerFrame")

            if findFirstChild7 then
              local nameLabel3
              nameLabel3 = findFirstChild7:FindFirstChild("NameLabel")

              local levelLabel3
              levelLabel3 = findFirstChild7:FindFirstChild("LevelLabel")

              if nameLabel3 then
                displayName4 = nameLabel3.Text
              end

              if levelLabel3 then
                text5 = levelLabel3.Text
              end
            end
          end

          v73[findFirstChild5.Name] = {
            Name = displayName4,
            Level = text5,
            DisplayName = findFirstChild5.DisplayName,
          }
        end

        v72[findFirstChild5.Name] = {
          spoofName = spoofName,
          spoofLevel = spoofLevel,
          spoofIcon = spoofIcon,
        }

        if v70 then
          f30()
        end
      end

      return
    end
  end

  local connect11

  local function f33()
    do
    end

    local v373 = v67 or v70
    local v374, v375

    if v373 then
      if not connect11 then
        do
        end

        connect11 = (v38.Heartbeat:Connect(f31))
      end
    else
      if connect11 then
        do
        end

        connect11:Disconnect()
        connect11 = nil
      end
    end

    return
  end

  local function f34(p63)
    local v376 = p63
    local v377, v378, v379, v380, v381, v382, humanoid3

    if not p63 then
      return
    else
      v72[p63] = nil
      v382 = v73[p63]

      local v383
      v383 = v36

      local findFirstChild8
      findFirstChild8 = v36:FindFirstChild(p63)

      local character8
      character8 = findFirstChild8

      if findFirstChild8 then
        do
        end

        do
        end

        character8 = findFirstChild8.Character and v382
      end

      if character8 then
        do
        end

        humanoid3 = (findFirstChild8.Character:FindFirstChildOfClass("Humanoid"))

        if humanoid3 then
          pcall(function()
            humanoid3.DisplayName = v382.DisplayName
            return
          end)
        end
      end

      local v384
      v384 = localPlayer

      local playerGui5
      playerGui5 = localPlayer:FindFirstChild("PlayerGui")

      local v385
      v385 = playerGui5

      do
      end

      local findFirstChild9
      findFirstChild9 = playerGui5 and playerGui5:FindFirstChild("PlayerNamesFrame", true)

      if findFirstChild9 then
        local findFirstChild10
        findFirstChild10 = findFirstChild9:FindFirstChild(p63 .. "PlayerFrame")

        if findFirstChild10 then
          local iconLabel3
          iconLabel3 = findFirstChild10:FindFirstChild("IconLabel")

          local nameLabel4
          nameLabel4 = findFirstChild10:FindFirstChild("NameLabel")

          local levelLabel4
          levelLabel4 = findFirstChild10:FindFirstChild("LevelLabel")

          if iconLabel3 then
            iconLabel3.ImageTransparency = 0

            local iconeFakeCorrigido3
            iconeFakeCorrigido3 = iconLabel3:FindFirstChild("IconeFakeCorrigido")

            if iconeFakeCorrigido3 then
              iconeFakeCorrigido3.Visible = false
            end
          end

          do
          end

          if nameLabel4 and v382 then
            nameLabel4.Text = v382.Name
          end

          do
          end

          if levelLabel4 and v382 then
            levelLabel4.Text = v382.Level
          end
        end
      end

      f30()
      return
    end
  end

  do
    local v386 = f32
    v387 = false
    v189 = {}
    v190 = nil
    local v388 = f12
  end

  local function f36()
    f35()

    v190 = (task.spawn(function()
      local v389 = v2

      do
      end

      local map = (v2:FindFirstChild("Map")) or v2
      local v390 = map
      local getDescendants2 = map:GetDescendants()
      local v391 = 0
      local v392 = #getDescendants2
      local v393, v394, v395, v396

      for i = 1, v392 do
        if not v387 then
          break
        else
          local v397
          v397 = getDescendants2[i]

          local part
          part = v397:IsA("Part")

          local v398
          v398 = part

          if part then
            local v399
            v399 = v397.Shape == Enum.PartType.Block

            local canCollide
            canCollide = v399

            if v399 then
              do
              end

              do
              end

              canCollide = v397.Transparency < 0.95 and v397.CanCollide
            end

            v398 = canCollide
          end

          if v398 then
            local size2
            size2 = v397.Size

            local v400
            v400 = size2.X >= 0.5

            local v401
            v401 = v400

            if v400 then
              do
              end

              do
              end

              v401 = size2.Y >= 0.5 and size2.Z >= 0.5
            end

            if v401 then
              local v402
              v402 = not (f12(v397))

              local v403
              v403 = v402

              do
              end

              if v402 and not (v397:FindFirstChildOfClass("SelectionBox")) then
                local selectionBox
                selectionBox = Instance.new("SelectionBox")
                selectionBox.Color3 = Color3.fromRGB(255, 255, 255)
                selectionBox.LineThickness = 0.025
                selectionBox.Adornee = v397
                selectionBox.Parent = v397

                table.insert(v189, selectionBox)
              end
            end
          end

          v391 = v391 + 1

          if v391 >= 80 then
            v391 = 0
            task.wait()
          end
        end
      end

      v190 = nil
      return
    end))

    return
  end

  do
    f35 = function()
      local v404

      if v190 then
        task.cancel(v190)
        v190 = nil
      end

      for j = #v189, 1, -1 do
        local v405
        v405 = v189[j]

        do
        end

        if v405 and v405.Parent then
          v405:Destroy()
        end
      end

      table.clear(v189)
      return
    end

    local v406 = f36
    v407 = false
  end

  local v408 = (setmetatable({}, { __mode = "k" }))

  local v409 = {
    ComputerTable = true,
    ExitDoor = true,
    SingleDoor = true,
    DoubleDoor = true,
    VentBlock = true,
    InvisibleWall = true,
    OBSpawnPad = true,
    WindowBlock = true,
    FacilitySiren = true,
  }

  local v410

  do
  end

  local function f38()
    f37()

    v410 = (task.spawn(function()
      local v411 = v2
      local getDescendants3 = v2:GetDescendants()
      local v412 = 0
      local v413 = #getDescendants3

      for k = 1, v413 do
        if not v407 then
          break
        else
          local v414
          v414 = getDescendants3[k]

          local basePart
          basePart = v414:IsA("BasePart")

          local v415
          v415 = basePart

          if basePart then
            local v416
            v416 = v414.Transparency == 1

            local v417
            v417 = v416

            if v416 then
              local v418
              v418 = not v409[v414.Name]

              local v419
              v419 = v418

              do
              end

              v417 = v418 and not (f12(v414))
            end

            v415 = v417
          end

          if v415 then
            v408[v414] = 1
            v414.Transparency = 0.5
            v414.Color = Color3.fromRGB(255, 0, 0)
          end

          v412 = v412 + 1

          if v412 >= 100 then
            v412 = 0
            task.wait()
          end
        end
      end

      v410 = nil
      return
    end))

    return
  end

  do
    f37 = function()
      local v420

      if v410 then
        task.cancel(v410)
        v410 = nil
      end

      for key14, value44 in pairs(v408) do
        do
        end

        if key14 and key14.Parent then
          key14.Transparency = value44
        end
      end

      table.clear(v408)
      return
    end

    local v421 = f38
    v422 = false
  end

  local v423 = (setmetatable({}, { __mode = "k" }))

  local v424 = {
    jumpbutton = true,
    crouch = true,
    crawl = true,
    interact = true,
    action = true,
    climb = true,
    shift = true,
    joystick = true,
    thumbstick = true,
    outerimage = true,
    innerimage = true,
  }

  local function f39(p64)
    local v425 = p64
    local v426

    if not v423[p64] then
      local v427
      v427 = v423

      local v428
      v428 = v423

      local imageButton
      imageButton = p64:IsA("ImageButton")

      local v429
      v429 = imageButton

      do
      end

      local imageTransparency
      imageTransparency = (imageButton or p64:IsA("ImageLabel")) and p64.ImageTransparency

      local v430
      v430 = v423

      local imageTransparency2
      imageTransparency2 = imageTransparency or nil

      local v431
      v431 = v423

      do
      end

      local backgroundTransparency
      backgroundTransparency = (p64:IsA("GuiObject")) and p64.BackgroundTransparency

      local v432
      v432 = v423

      local backgroundTransparency2
      backgroundTransparency2 = backgroundTransparency or nil

      local v433
      v433 = v423

      local textButton3
      textButton3 = p64:IsA("TextButton")

      local v434
      v434 = textButton3

      do
      end

      local textTransparency
      textTransparency = (textButton3 or p64:IsA("TextLabel")) and p64.TextTransparency

      local v435
      v435 = v423

      local textTransparency2
      textTransparency2 = textTransparency or nil

      local v436
      v436 = v423

      local textButton4
      textButton4 = p64:IsA("TextButton")

      local v437
      v437 = textButton4

      do
      end

      local textStrokeTransparency

      textStrokeTransparency = (textButton4 or p64:IsA("TextLabel"))
        and p64.TextStrokeTransparency

      local v438
      v438 = v423

      v423[p64] = {
        ImageTransparency = imageTransparency2,
        BackgroundTransparency = backgroundTransparency2,
        TextTransparency = textTransparency2,
        TextStrokeTransparency = textStrokeTransparency or nil,
      }
    end

    local imageButton2 = p64:IsA("ImageButton")
    local v439 = imageButton2

    do
    end

    if imageButton2 or p64:IsA("ImageLabel") then
      p64.ImageTransparency = 1
      p64.BackgroundTransparency = 1
    else
      local textButton5
      textButton5 = p64:IsA("TextButton")

      local v440
      v440 = textButton5

      do
      end

      if textButton5 or p64:IsA("TextLabel") then
        p64.TextTransparency = 1
        p64.TextStrokeTransparency = 1
        p64.BackgroundTransparency = 1
      else
        if (p64:IsA("GuiObject")) then
          p64.BackgroundTransparency = 1
        end
      end
    end

    return
  end

  local function f40(p65)
    local v441 = p65

    do
    end

    local v442 = not p65 or not p65.Parent
    local v443

    if v442 then
      return
    else
      do
      end

      local lower
      lower = p65.Name:lower()

      local v444
      v444 = false

      for key15 in pairs(v424) do
        if (lower:find(key15, 1, true)) then
          v444 = true
          break
        end
      end

      if v444 then
        f39(p65)

        for index35, value45 in ipairs(p65:GetDescendants()) do
          f39(value45)
        end
      end

      return
    end
  end

  v445 = {
    ThumbstickEnabled = false,
    ThumbstickX = 0,
    ThumbstickY = 0,
    JumpEnabled = false,
    JumpX = 0,
    JumpY = 0,
    JumpScale = 1,
    EEnabled = false,
    CEnabled = false,
    EState = { X = 0, Y = 0, Size = 45 },
    CState = { X = 0, Y = 0, Size = 45 },
  }

  local position3, size3, position4, size4

  local function f41(p66, p67)
    local v446 = p66
    local v447 = p67
    local v448, v449, v450, v451

    if not p66 then
      return
    else
      local v452
      v452 = p67

      if p67 then
        do
        end

        do
        end

        v452 = position3 and size3
      end

      if v452 then
        p66.Position = position3
        p66.Size = size3
      else
        local v453
        v453 = not p67

        local v454
        v454 = v453

        if v453 then
          do
          end

          do
          end

          v454 = position4 and size4
        end

        if v454 then
          p66.Position = position4
          p66.Size = size4
        end
      end

      return
    end
  end

  local jumpButton, dynamicThumbstickFrame

  local function f42()
    local v455 = jumpButton
    local v456 = v455
    local v457, v458, v459

    if v455 then
      local parent3
      parent3 = jumpButton.Parent

      local parent4
      parent4 = parent3

      if parent3 then
        do
        end

        do
        end

        parent4 = dynamicThumbstickFrame and dynamicThumbstickFrame.Parent
      end

      v456 = parent4
    end

    if v456 then
      return jumpButton, dynamicThumbstickFrame
    else
      local v460
      v460 = localPlayer

      local playerGui6
      playerGui6 = localPlayer:FindFirstChild("PlayerGui")

      if not playerGui6 then
        return nil, nil
      else
        local touchGui
        touchGui = playerGui6:FindFirstChild("TouchGui")

        if not touchGui then
          return nil, nil
        else
          local touchControlFrame
          touchControlFrame = touchGui:FindFirstChild("TouchControlFrame")

          if not touchControlFrame then
            return nil, nil
          else
            do
            end

            jumpButton = (touchControlFrame:FindFirstChild("JumpButton"))

            local thumbstickFrame
            thumbstickFrame = touchControlFrame:FindFirstChild("ThumbstickFrame")

            local v461
            v461 = thumbstickFrame

            do
            end

            dynamicThumbstickFrame = thumbstickFrame
              or touchControlFrame:FindFirstChild("DynamicThumbstickFrame")

            return jumpButton, dynamicThumbstickFrame
          end
        end
      end
    end
  end

  local function f43(p68, p69)
    local v462 = p68
    local v463 = p69

    if not p68 then
      return
    else
      if p69 then
        if not position3 then
          position3 = p68.Position
          size3 = p68.Size
        end
      else
        if not position4 then
          position4 = p68.Position
          size4 = p68.Size
        end
      end

      return
    end
  end

  local position5, size5, position6

  do
  end

  local f44

  local function f45()
    local v464, v465
    f44()
    local v466, v467 = f42()

    if v467 then
      do
      end

      do
      end

      if v445.ThumbstickEnabled and position6 then
        v467.Position = UDim2.new(
          position6.X.Scale, position6.X.Offset + v445.ThumbstickX * 2, position6.Y.Scale,
          position6.Y.Offset + v445.ThumbstickY * 2
        )
      else
        if position6 then
          v467.Position = position6
        end
      end
    end

    return
  end

  local function f46()
    local v468, v469, v470, v471
    f44()
    local v472 = f42()

    if v472 then
      local jumpEnabled
      jumpEnabled = v445.JumpEnabled

      local v473
      v473 = jumpEnabled

      if jumpEnabled then
        do
        end

        do
        end

        v473 = position5 and size5
      end

      if v473 then
        v472.Position = UDim2.new(
          position5.X.Scale, position5.X.Offset + v445.JumpX * 2, position5.Y.Scale,
          position5.Y.Offset + v445.JumpY * 2
        )

        v472.Size = UDim2.new(
          0, size5.X.Offset * v445.JumpScale, 0, size5.Y.Offset * v445.JumpScale
        )
      else
        do
        end

        do
        end

        if position5 and size5 then
          v472.Position = position5
          v472.Size = size5
        end
      end
    end

    return
  end

  do
    f44 = function()
      local v474, v475
      local v476, v477 = f42()

      do
      end

      if v476 and not position5 then
        position5 = v476.Position
        size5 = v476.Size
      end

      do
      end

      if v477 and not position6 then
        position6 = v477.Position
      end

      return
    end

    local v478 = f45
    local v479 = f46
  end

  local contextButtonFrame, v480, v481

  local function f47(p70)
    local v482 = p70
    local v483 = p70 == "E"
    local parent5 = v483
    local v484, v485, v486, v487, v488, v489, v490, v491, v492, v493, v494, v495

    if v483 then
      do
      end

      do
      end

      parent5 = v480 and v480.Parent
    end

    local parent6

    if parent5 then
      return v480
    else
      do
      end

      local v496
      v496 = p70 == "C" or p70 == "Q"

      local parent7
      parent7 = v496

      if v496 then
        do
        end

        do
        end

        parent7 = v481 and v481.Parent
      end

      if parent7 then
        return v481
      else
        local v497
        v497 = localPlayer

        local playerGui7
        playerGui7 = localPlayer:FindFirstChild("PlayerGui")

        if not playerGui7 then
          return nil
        else
          do
          end

          do
          end

          if not contextButtonFrame or not contextButtonFrame.Parent then
            local contextActionGui
            contextActionGui = playerGui7:FindFirstChild("ContextActionGui")

            local v498
            v498 = contextActionGui

            do
            end

            contextButtonFrame = contextActionGui
              and contextActionGui:FindFirstChild("ContextButtonFrame")
          end

          local v499
          v499 = contextButtonFrame

          if not v499 then
            return nil
          else
            for index36, value46 in ipairs(v499:GetDescendants()) do
              local textLabel6
              textLabel6 = value46:IsA("TextLabel")

              local v500
              v500 = textLabel6

              if textLabel6 then
                do
                end

                do
                end

                v500 = value46.Name == "ActionTitle" and value46.Text == p70
              end

              if v500 then
                parent6 = value46.Parent

                while true do
                  do
                  end

                  if parent6 and parent6 ~= v499 then
                    if parent6.Name == "ContextActionButton" then
                      if p70 == "E" then
                        v480 = parent6
                      end

                      do
                      end

                      do
                      end

                      if p70 == "C" or p70 == "Q" then
                        v481 = parent6
                      end

                      return parent6
                    else
                      parent6 = parent6.Parent
                    end
                  else
                    break
                  end
                end
              else
              end
            end

            return nil
          end
        end
      end
    end
  end

  local function f48()
    do
    end

    do
    end

    return (f47("C")) or f47("Q")
  end

  local v501 = f43

  local function f49(p71, p72, p73)
    local v502 = p71
    local v503 = p72
    local v504 = p73
    local v505 = p71

    do
    end

    if p71 and p72 then
      pcall(function()
        local v506 = f43
        local v507, v508, v509
        f43(p71, p73)
        local v510 = p73

        do
        end

        local v511 = p73 and position3 or position4
        local v512 = p73
        local v513 = v511

        do
        end

        local v514 = p73 and size3 or size4
        local v515 = v514

        if v511 then
          p71.Position = UDim2.new(
            v511.X.Scale + p72.X / 10, v511.X.Offset, v511.Y.Scale + p72.Y / 10, v511.Y.Offset
          )
        end

        local size6 = p72.Size
        local offset = size6

        if not size6 then
          do
          end

          offset = v514 and v514.X.Offset or 45
        end

        local v516 = offset
        p71.Size = UDim2.fromOffset(v516, v516)
        return
      end)
    end

    return
  end

  local v517 = f41

  local function f50()
    local v518 = f48()

    if v518 then
      if v445.CEnabled then
        f49(v518, v445.CState, false)
      else
        f41(v518, false)
      end
    end

    return
  end

  local function f51()
    local e = f47("E")

    if e then
      if v445.EEnabled then
        f49(e, v445.EState, true)
      else
        f41(e, true)
      end
    end

    return
  end

  local connect12

  local function f52(p74)
    local v519, v520, v521, v522

    if p74 then
      local v523
      v523, v522 = f42()

      local v524
      v524 = v522

      do
      end

      if v522 and not connect12 then
        local v525
        v525 = v522

        do
        end

        connect12 = ((v522:GetPropertyChangedSignal("Position")):Connect(function()
          do
          end

          local thumbstickEnabled = v445.ThumbstickEnabled and position6

          if thumbstickEnabled then
            local udim

            udim = UDim2.new(
              position6.X.Scale, position6.X.Offset + v445.ThumbstickX * 2, position6.Y.Scale,
              position6.Y.Offset + v445.ThumbstickY * 2
            )

            if v522.Position ~= udim then
              v522.Position = udim
            end
          end

          return
        end))
      end
    else
      if connect12 then
        do
        end

        connect12:Disconnect()
        connect12 = nil
      end
    end

    return
  end

  do
    connect12 = nil
    local v526 = f52
    local v527 = isMobile

    do
    end

    if isMobile or userInputService.TouchEnabled then
      task.spawn(function()
        local v528, v529

        while (task.wait(2.5)) do
          local thumbstickEnabled2
          thumbstickEnabled2 = v445.ThumbstickEnabled

          local v530
          v530 = thumbstickEnabled2

          if not thumbstickEnabled2 then
            local jumpEnabled2
            jumpEnabled2 = v445.JumpEnabled

            local eenabled
            eenabled = jumpEnabled2

            if not jumpEnabled2 then
              do
              end

              do
              end

              eenabled = v445.EEnabled or v445.CEnabled
            end

            v530 = eenabled
          end

          if v530 then
            pcall(function()
              f50()
              f51()
              f45()
              f46()
              return
            end)
          end
        end

        return
      end)

      f45()
      f46()
      f50()
      f51()
      f52(v445.ThumbstickEnabled)
    end

    library:CreateSection(page, "Camera & UI", "Left")
    local connect13

    library:CreateToggle(page, "stretch screen", false, function(p75)
      local v531, v532, currentCamera5

      if p75 then
        (getgenv()).Resolution = { [".gg/scripters"] = 0.65 }
        currentCamera5 = v2.CurrentCamera

        do
        end

        connect13 = (v38.RenderStepped:Connect(function()
          currentCamera5.CFrame = currentCamera5.CFrame * (CFrame.new(
            0, 0, 0, 1, 0, 0, 0, (getgenv()).Resolution[".gg/scripters"], 0, 0, 0, 1
          ))

          return
        end))
      else
        if connect13 then
          do
          end

          connect13:Disconnect()
          connect13 = nil
        end

        ;(getgenv()).Resolution = { [".gg/scripters"] = 1 }
      end

      return
    end)

    library:CreateToggle(page, "Players Cam", false, function(p76)
      f25(p76)
      return
    end)

    library:CreateToggle(page, "Cam Blur", false, function(p77)
      f13(p77)
      return
    end)

    local connect14, toggle

    toggle = (library:CreateToggle(page, "Hide Buttons (Mobile)", false, function(p78)
      local v533, v534, v535, v536, playerGui8, v537, v538

      if p78 then
        do
        end

        do
        end

        if not isMobile and not userInputService.TouchEnabled then
          sendNotification("This feature is only available on Touch/Mobile devices!", 3)

          task.spawn(function()
            if toggle then
              toggle.Set(false)
            end

            return
          end)

          v422 = false
          return
        else
          v422 = true
          v536 = localPlayer
          playerGui8 = localPlayer:WaitForChild("PlayerGui")

          for index37, value47 in ipairs(playerGui8:GetDescendants()) do
            f40(value47)
          end

          if connect14 then
            do
            end

            connect14:Disconnect()
          end

          do
          end

          connect14 = (playerGui8.DescendantAdded:Connect(function(descendant)
            local v539 = descendant

            if v422 then
              f40(descendant)
            end

            return
          end))

          ::L3588921::
          return
        end
      else
        v422 = false

        if connect14 then
          do
          end

          connect14:Disconnect()
          connect14 = nil
        end

        goto L3588921
      end
    end))
  end

  do
    local toggle2

    toggle2 = (library:CreateToggle(page, "Touch Sensitivity", false, function(p79)
      local v540, v541

      if p79 then
        do
        end

        do
        end

        if not isMobile and not userInputService.TouchEnabled then
          sendNotification("This feature is only available on Touch/Mobile devices!", 3)

          task.spawn(function()
            if toggle2 then
              toggle2.Set(false)
            end

            return
          end)

          return
        else
          ::L3049911::
          return
        end
      else
        goto L3049911
      end
    end))

    library:CreateSlider(page, "Sensitivity Value", 1, 100, 10, function(p80) return end)
    library:CreateSection(page, "Visual Environment", "Left")

    local v542 = { "Default" }

    do
    end

    for index38, value48 in ipairs(Enum.Font:GetEnumItems()) do
      do
      end

      do
      end

      if value48.Name ~= "Unknown" and value48.Name ~= "Legacy" then
        table.insert(v542, value48.Name)
      end
    end

    library:CreateDropdown(page, "Font Changer", v542, "Default", function(p81)
      local function f53(p82)
        local v543 = p82

        if not v64[p82] then
          v64[p82] = p82.FontFace
        end

        local v544

        if v63 == "Default" then
          pcall(function()
            p82.FontFace = v64[p82]
            return
          end)
        else
          v544 = Enum.Font[v63]

          if v544 then
            pcall(function()
              p82.FontFace = Font.fromEnum(v544)
              return
            end)
          end
        end

        return
      end

      local v545, v546
      v63 = p81
      local v547 = f53
      local v548 = localPlayer

      do
      end

      for key16, value49 in pairs((localPlayer:WaitForChild("PlayerGui")):GetDescendants()) do
        local textLabel7
        textLabel7 = value49:IsA("TextLabel")

        local textBox3
        textBox3 = textLabel7

        if not textLabel7 then
          local textButton6
          textButton6 = value49:IsA("TextButton")

          local v549
          v549 = textButton6

          do
          end

          textBox3 = textButton6 or value49:IsA("TextBox")
        end

        if textBox3 then
          f53(value49)
        end
      end

      local v550 = localPlayer

      do
      end

      ;(localPlayer:WaitForChild("PlayerGui")).DescendantAdded:Connect(function(descendant2)
        local v551 = descendant2
        local textLabel8 = descendant2:IsA("TextLabel")
        local textBox4 = textLabel8

        if not textLabel8 then
          local textButton7
          textButton7 = descendant2:IsA("TextButton")

          local v552
          v552 = textButton7

          do
          end

          textBox4 = textButton7 or descendant2:IsA("TextBox")
        end

        if textBox4 then
          task.defer(f53, descendant2)
        end

        return
      end)

      return
    end)

    local connect15

    library:CreateToggle(page, "Hide Leaves (Only Homestead)", false, function(p83)
      local v553, v554, v555, f54, f55

      if p83 then
        function f54(p84)
          local v556 = p84
          local g = p84.G
          local b = p84.B

          do
          end

          do
          end

          return g > p84.R * 1.1 and g > b * 1.1
        end

        function f55(p85)
          local v557 = p85
          local v558 = not (p85:IsA("BasePart"))
          local v559 = v558
          local v560, v561, v562, v563, v564, v565

          if not v558 then
            do
            end

            do
            end

            v559 = p85.Transparency == 1 or p85.Name == "HumanoidRootPart"
          end

          local leaf, v566

          if v559 then
            return
          else
            if not p85.CanCollide then
              local material
              material = p85.Material

              do
              end

              local lower2
              lower2 = p85.Name:lower()

              local parent8
              parent8 = p85.Parent

              local v567
              v567 = false

              while true do
                do
                end

                if parent8 and parent8 ~= v2 then
                  if v74[parent8] then
                    v567 = true
                    break
                  else
                    parent8 = parent8.Parent
                  end
                else
                  break
                end
              end

              if v567 then
                return
              else
                leaf = lower2:find("leaf")
                v566 = leaf

                if not leaf then
                  local bush
                  bush = lower2:find("bush")

                  local v568
                  v568 = bush

                  if not bush then
                    local grass
                    grass = lower2:find("grass")

                    local v569
                    v569 = grass

                    if not grass then
                      local tree
                      tree = lower2:find("tree")

                      local v570
                      v570 = tree

                      if not tree then
                        local v571
                        v571 = material == Enum.Material.Grass

                        local v572
                        v572 = v571

                        if not v571 then
                          do
                          end

                          do
                          end

                          v572 = material == Enum.Material.LeafyGrass or f54(p85.Color)
                        end

                        v570 = v572
                      end

                      v569 = v570
                    end

                    v568 = v569
                  end

                  v566 = v568
                end

                if v566 then
                  if not v62[p85] then
                    v62[p85] = p85.Transparency
                    p85.Transparency = 1
                  end
                end

                ::L14579550::
                return
              end
            else
              goto L14579550
            end
          end
        end

        task.spawn(function()
          local v573 = v2

          for index39, value50 in ipairs((v2:GetDescendants())) do
            f55(value50)

            if index39 % 400 == 0 then
              task.wait()
            end
          end

          return
        end)

        do
        end

        connect15 = (v2.DescendantAdded:Connect(f55))
      else
        if connect15 then
          do
          end

          connect15:Disconnect()
        end

        for key17, value51 in pairs(v62) do
          do
          end

          if key17 and key17.Parent then
            key17.Transparency = value51
          end
        end

        table.clear(v62)
      end

      return
    end)

    library:CreateToggle(page, "Hide Player Names", false, function(p86)
      f11(p86)
      return
    end)

    library:CreateToggle(page, "Remove Black Screen", false, function(p87)
      f4(p87)
      return
    end)
  end

  do
    local connect16

    library:CreateToggle(page, "Show Wallhops", false, function(p88)
      local v574, v575, v576
      v387 = p88

      if v387 then
        f36()

        local v577
        v577 = replicatedStorage

        local currentMap
        currentMap = replicatedStorage:FindFirstChild("CurrentMap")

        if currentMap then
          if connect16 then
            do
            end

            connect16:Disconnect()
          end

          do
          end

          connect16 = (currentMap.Changed:Connect(function()
            task.wait(2)

            if v387 then
              f36()
            end

            return
          end))
        end
      else
        if connect16 then
          do
          end

          connect16:Disconnect()
          connect16 = nil
        end

        f35()
      end

      return
    end)

    local connect17

    library:CreateToggle(page, "Barrier Visibility", false, function(p89)
      local v578, v579, v580
      v407 = p89

      if v407 then
        f38()

        local v581
        v581 = replicatedStorage

        local currentMap2
        currentMap2 = replicatedStorage:FindFirstChild("CurrentMap")

        if currentMap2 then
          if connect17 then
            do
            end

            connect17:Disconnect()
          end

          do
          end

          connect17 = (currentMap2.Changed:Connect(function()
            task.wait(2)

            if v407 then
              f38()
            end

            return
          end))
        end
      else
        if connect17 then
          do
          end

          connect17:Disconnect()
          connect17 = nil
        end

        f37()
      end

      return
    end)

    local v582 = 70

    library:CreateSlider(page, "Fov Changer", 70, 120, 70, function(p90)
      v582 = p90
      return
    end)

    do
    end

    v38.RenderStepped:Connect(function()
      local currentCamera6 = v2.CurrentCamera

      do
      end

      if currentCamera6 and currentCamera6.FieldOfView ~= v582 then
        currentCamera6.FieldOfView = v582
      end

      return
    end)

    library:CreateSection(page, "Visual Name/Level", "Right")

    library:CreateToggle(page, "Enable Visuals", false, function(p91)
      local v583 = p91
      v67 = p91
      f33()

      if p91 then
        f30()
      else
        pcall(function()
          local character9 = localPlayer.Character
          local humanoid4

          if character9 then
            humanoid4 = (character9:FindFirstChildOfClass("Humanoid"))

            if humanoid4 then
              pcall(function()
                humanoid4.DisplayName = displayName
                return
              end)
            end
          end

          local v584 = localPlayer
          local playerGui9 = localPlayer:FindFirstChild("PlayerGui")

          if not playerGui9 then
            return
          else
            local findFirstChild11
            findFirstChild11 = playerGui9:FindFirstChild("PlayerNamesFrame", true)

            if findFirstChild11 then
              local findFirstChild12

              findFirstChild12 = findFirstChild11:FindFirstChild(localPlayer.Name
                .. "PlayerFrame")

              if findFirstChild12 then
                local levelLabel5
                levelLabel5 = findFirstChild12:FindFirstChild("LevelLabel")

                local nameLabel5
                nameLabel5 = findFirstChild12:FindFirstChild("NameLabel")

                local iconLabel4
                iconLabel4 = findFirstChild12:FindFirstChild("IconLabel")

                if levelLabel5 then
                  levelLabel5.Text = tostring(text)
                end

                if nameLabel5 then
                  nameLabel5.Text = displayName
                end

                if iconLabel4 then
                  iconLabel4.ImageTransparency = 0

                  local iconeFakeCorrigido4
                  iconeFakeCorrigido4 = iconLabel4:FindFirstChild("IconeFakeCorrigido")

                  if iconeFakeCorrigido4 then
                    iconeFakeCorrigido4.Visible = false
                  end
                end

                findFirstChild12.LayoutOrder = -(tonumber(text))
              end
            end

            return
          end
        end)

        f30()
      end

      return
    end)

    library:CreateInput(page, "Fake Name", localPlayer.Name, function(p92)
      name2 = p92

      if v67 then
        f30()
      end

      return
    end)

    library:CreateInput(page, "Fake Level", "67", function(p93)
      v65 = (tonumber(p93)) or 100
      return
    end)
  end

  do
    library:CreateDropdown(page, "Select Icon", { "VIP", "QA", "CON", "Mod", "Dev", "Manager", "MrWindy", "Nenhum" }, "VIP", function(p94)
      do
      end

      do
      end

      v66 = v68[p94] or ""
      return
    end)

    library:CreateSection(page, "Change names other players.", "Right")

    library:CreateToggle(page, "Enable Others Spoofing", false, function(p95)
      local v585 = p95
      v70 = p95
      f33()

      if p95 then
        f32()
      else
        for key18 in pairs(v72) do
          f34(key18)
        end

        table.clear(v72)
      end

      return
    end)

    library:CreatePlayerDropdown(page, "Target Player", "Select Player", function(p96)
      v71 = p96

      if v70 then
        f32()
      end

      return
    end)

    library:CreateDropdown(page, "Target Fake Icon", { "VIP", "QA", "CON", "Mod", "Dev", "Manager", "MrWindy", "Nenhum" }, "VIP", function(p97)
      do
      end

      do
      end

      spoofIcon = v68[p97] or ""

      if v70 then
        f32()
      end

      return
    end)

    library:CreateInput(page, "Target Fake Name", "Fake Name", function(p98)
      spoofName = p98

      if v70 then
        f32()
      end

      return
    end)

    library:CreateInput(page, "Target Fake Level", "100", function(p99)
      spoofLevel = (tonumber(p99)) or 100

      if v70 then
        f32()
      end

      return
    end)

    library:CreateButton(page, "Reset Selected Player", function()
      do
      end

      do
      end

      if v71 ~= "Select Player" and v71 ~= "" then
        f34(v71)
        sendNotification("Restored " .. v71 .. " back to normal.", 3)
      else
        sendNotification("Please select a valid player first!", 3)
      end

      return
    end)

    local v586 = isMobile

    do
    end

    if isMobile or userInputService.TouchEnabled then
      library:CreateSection(page, "Button customization (mov)", "Left")

      library:CreateToggle(page, "Enable Thumbstick", v445.ThumbstickEnabled, function(p100)
        local v587 = p100
        v445.ThumbstickEnabled = p100
        f45()
        f52(p100)
        return
      end)

      library:CreateSlider(page, "Thumbstick X", -100, 100, v445.ThumbstickX or 0, function(thumbstickX)
        v445.ThumbstickX = thumbstickX
        f45()
        return
      end)

      library:CreateSlider(page, "Thumbstick Y", -100, 100, v445.ThumbstickY or 0, function(thumbstickY)
        v445.ThumbstickY = thumbstickY
        f45()
        return
      end)

      library:CreateToggle(page, "Enable Jump Button", v445.JumpEnabled, function(jumpEnabled3)
        v445.JumpEnabled = jumpEnabled3
        f46()
        return
      end)

      library:CreateSlider(page, "Jump X", -100, 100, v445.JumpX or 0, function(jumpX)
        v445.JumpX = jumpX
        f46()
        return
      end)

      local 

      do
      end

      library:CreateSlider(page, "Jump Y", -100, 100, v445.JumpY or 0, function(jumpY)
        v445.JumpY = jumpY
        f46()
        return
      end)

      library:CreateSlider(page, "Jump Scale", 10, 20, (math.floor((v445.JumpScale or 1) * 10)), function(p101)
        v445.JumpScale = p101 / 10
        f46()
        return
      end)

      library:CreateButton(page, "By Baw", function() return end)
      library:CreateSection(page, "Button customization (C,Q & E)", "Right")

      library:CreateToggle(page, "Enable Button E", v445.EEnabled, function(eenabled2)
        v445.EEnabled = eenabled2
        f51()
        return
      end)

      local floor
      floor = math.floor

      do
      end

      do
      end

      do
      end

      library:CreateSlider(page, "E Position X", -200, 200, (floor((v445.EState and v445.EState.X or 0) * 20)), function(p102)
        v445.EState.X = p102 / 20

        if v445.EEnabled then
          f51()
        end

        return
      end)

      local floor2
      floor2 = math.floor

      do
      end

      do
      end

      do
      end

      library:CreateSlider(page, "E Position Y", -200, 200, (floor2((v445.EState and v445.EState.Y or 0) * 20)), function(p103)
        v445.EState.Y = p103 / 20

        if v445.EEnabled then
          f51()
        end

        return
      end)

      do
      end

      do
      end

      do
      end

      library:CreateSlider(page, "E Size", 35, 70, v445.EState and v445.EState.Size or 45, function(size7)
        v445.EState.Size = size7

        if v445.EEnabled then
          f51()
        end

        return
      end)

      library:CreateToggle(page, "Enable Button C / Q", v445.CEnabled, function(cenabled)
        v445.CEnabled = cenabled
        f50()
        return
      end)

      local floor3
      floor3 = math.floor

      do
      end

      do
      end

      do
      end

      library:CreateSlider(page, "C/Q Position X", -200, 200, (floor3((v445.CState and v445.CState.X or 0) * 20)), function(p104)
        v445.CState.X = p104 / 20

        if v445.CEnabled then
          f50()
        end

        return
      end)

      local floor4
      floor4 = math.floor

      do
      end

      do
      end

      do
      end

      library:CreateSlider(page, "C/Q Position Y", -200, 200, (floor4((v445.CState and v445.CState.Y or 0) * 20)), function(p105)
        v445.CState.Y = p105 / 20

        if v445.CEnabled then
          f50()
        end

        return
      end)

      do
      end

      do
      end

      library:CreateSlider(page, "C/Q Size", 35, 70, v445.CState and v445.CState.Size or 45, function(size8)
        v445.CState.Size = size8

        if v445.CEnabled then
          f50()
        end

        return
      end)

      library:CreateButton(page, "Reset All Customizations", function()
        v445 = {
          ThumbstickEnabled = v445.ThumbstickEnabled,
          ThumbstickX = 0,
          ThumbstickY = 0,
          JumpEnabled = v445.JumpEnabled,
          JumpX = 0,
          JumpY = 0,
          JumpScale = 1,
          EEnabled = v445.EEnabled,
          CEnabled = v445.CEnabled,
          EState = { X = 0, Y = 0, Size = 45 },
          CState = { X = 0, Y = 0, Size = 45 },
        }

        f45()
        f46()
        f50()
        f51()
        sendNotification("HUD Controls reset to defaults!", 3)
        return
      end)

      library:CreateButton(page, "By Baw", function() return end)
    end

    library.CreateInput = createInput
  end

  library.CreateDropdown = createDropdown
  library.CreatePlayerDropdown = createPlayerDropdown

  return
end
