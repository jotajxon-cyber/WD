-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

return function(p1)
  local v1 = p1
  local library = p1.Library
  local page = p1.Page
  local players = p1.Players
  local localPlayer = p1.LocalPlayer
  local v2 = p1.Workspace
  local replicatedStorage = p1.ReplicatedStorage

  do
  end

  local guiService = (game:GetService("GuiService"))

  do
  end

  local teleportService = (game:GetService("TeleportService"))
  local v3 = game
  local v4, v5
  v3:GetService("TweenService")

  do
  end

  local runService = (game:GetService("RunService"))

  do
  end

  local starterGui = (game:GetService("StarterGui"))
  local v6 = replicatedStorage
  local waitForChild = (replicatedStorage:WaitForChild("RemoteEvent", 1))
  local new = CFrame.new
  local wait = task.wait
  local spawn = task.spawn
  local v7 = ipairs
  local v8 = pairs
  local floor = math.floor
  local v9 = tick

  local function f1(p2, p3, p4)
    local v10 = p2
    local v11 = p3
    local v12 = p4

    if not v11 then
      v11 = v10
      v10 = "NexVoid"
      v12 = 3
    else
      if (type(v11)) == "number" then
        v12 = v11
        v11 = v10
        v10 = "NexVoid"
      end
    end

    v12 = v12 or 3

    spawn(function()
      pcall(function()
        local v13 = starterGui
        starterGui:SetCore("SendNotification", { Title = v10, Text = v11, Duration = v12 })
        return
      end)

      return
    end)

    return
  end

  local v14 = false
  local v15 = false
  local v16 = false
  local v17 = false

  local v18 = {
    FarmTweenSpeed = 22,
    WaitTweenFast = 8,
    TriggerPrioritization = 1,
    CampHackOut = 15,
    CampEscapeOut = 20,
    CampTweenAnimOut = 30,
    HideBeastNearDist = 35,
    TriggerUnCampOut = 5,
    ExitCancel = false,
    AntiPCError = true,
    HideBeastNear = true,
  }

  local v19 = false
  local v20 = false
  local v21 = false
  local v22 = false
  local v23 = 0
  local v24 = 0
  local v25 = {}
  local v26 = 0
  local v27 = false
  local v28 = false
  local v29

  local function f2()
    if v29 then
      pcall(function()
        do
        end

        v29:Destroy()
        return
      end)

      v29 = nil
    end

    return
  end

  local function f3(p5)
    local v30 = p5
    local v31 = p5 or localPlayer
    local v32 = v31
    local character = v31.Character
    local humanoidRootPart = character

    if character then
      local humanoid
      humanoid = character:FindFirstChild("Humanoid")

      local v33
      v33 = humanoid

      do
      end

      humanoidRootPart = humanoid and character:FindFirstChild("HumanoidRootPart")
    end

    return humanoidRootPart
  end

  local function f4()
    local v34, v35

    if (f3()) then
      do
      end

      local lobbySpawnPad
      lobbySpawnPad = workspace:FindFirstChild("LobbySpawnPad")

      if lobbySpawnPad then
        do
        end

        localPlayer.Character:PivotTo(lobbySpawnPad.CFrame * (new(0, 3, 0)))
      end
    end

    return
  end

  local function f5()
    do
    end

    local lobbySpawnPad2 = workspace:FindFirstChild("LobbySpawnPad")

    do
    end

    if lobbySpawnPad2 and f3() then
      return (localPlayer.Character.HumanoidRootPart.Position - lobbySpawnPad2.Position).Magnitude
        < 150
    else
      return false
    end
  end

  local v36, v37

  local function f6()
    local v38, v39
    v37 = nil
    v36 = nil
    v21 = false
    v23 = 0
    f2()

    do
    end

    do
    end

    if (f3()) and localPlayer.Character.HumanoidRootPart.Anchored then
      localPlayer.Character.HumanoidRootPart.Anchored = false
    end

    return
  end

  local function f7()
    local v40 = localPlayer
    local tempPlayerStatsModule = localPlayer:FindFirstChild("TempPlayerStatsModule")
    local v41, character2, v42

    if tempPlayerStatsModule then
      local isBeast
      isBeast = tempPlayerStatsModule:FindFirstChild("IsBeast")

      do
      end

      if isBeast and isBeast.Value then
        return true
      else
        character2 = localPlayer.Character
        v42 = character2

        if character2 then
          local beastHammer
          beastHammer = character2:FindFirstChild("BeastHammer")

          local weapon
          weapon = beastHammer

          if not beastHammer then
            local hammer
            hammer = character2:FindFirstChild("Hammer")

            local v43
            v43 = hammer

            do
            end

            weapon = hammer or character2:FindFirstChild("Weapon")
          end

          v42 = weapon
        end

        if v42 then
          return true
        else
          return false
        end
      end
    else
      character2 = localPlayer.Character
      v42 = character2

      if character2 then
        local beastHammer
        beastHammer = character2:FindFirstChild("BeastHammer")

        local weapon
        weapon = beastHammer

        if not beastHammer then
          local hammer
          hammer = character2:FindFirstChild("Hammer")

          local v43
          v43 = hammer

          do
          end

          weapon = hammer or character2:FindFirstChild("Weapon")
        end

        v42 = weapon
      end

      if v42 then
        return true
      else
        return false
      end
    end
  end

  local function f8(p6)
    local position = p6.Position
    local v44 = players
    local v45, v46

    for v47, v48 in v7(players:GetPlayers()) do
      do
      end

      do
      end

      if v48 ~= localPlayer and f3(v48) then
        if (v48.Character.HumanoidRootPart.Position - position).Magnitude < 3.5 then
          return true
        else
        end
      else
      end
    end

    return false
  end

  local function f9()
    local v49 = replicatedStorage
    local isGameActive = replicatedStorage:FindFirstChild("IsGameActive")
    local v50 = isGameActive and not isGameActive.Value

    if v50 then
      return false
    else
      local v51
      v51 = replicatedStorage

      local gameStatus
      gameStatus = replicatedStorage:FindFirstChild("GameStatus")

      if gameStatus then
        local v52
        v52 = string.lower(gameStatus.Value)

        local v53
        v53 = string.find(v52, "intermission")

        local v54
        v54 = v53

        if not v53 then
          local v55
          v55 = string.find(v52, "game over")

          local v56
          v56 = v55

          do
          end

          v54 = v55 or string.find(v52, "lobby")
        end

        if v54 then
          return false
        else
          return true
        end
      else
        return true
      end
    end
  end

  local function f10(p7)
    local v57 = p7
    local v58, character3, v59

    if not (f3(p7)) then
      return false
    else
      local tempPlayerStatsModule2
      tempPlayerStatsModule2 = p7:FindFirstChild("TempPlayerStatsModule")

      if tempPlayerStatsModule2 then
        local isBeast2
        isBeast2 = tempPlayerStatsModule2:FindFirstChild("IsBeast")

        do
        end

        if isBeast2 and isBeast2.Value then
          return true
        else
          character3 = p7.Character
          v59 = character3

          if character3 then
            local beastHammer2
            beastHammer2 = character3:FindFirstChild("BeastHammer")

            local weapon2
            weapon2 = beastHammer2

            if not beastHammer2 then
              local hammer2
              hammer2 = character3:FindFirstChild("Hammer")

              local v60
              v60 = hammer2

              do
              end

              weapon2 = hammer2 or character3:FindFirstChild("Weapon")
            end

            v59 = weapon2
          end

          if v59 then
            return true
          else
            local backpack
            backpack = p7:FindFirstChild("Backpack")

            local v61
            v61 = backpack

            if backpack then
              local beastHammer3
              beastHammer3 = backpack:FindFirstChild("BeastHammer")

              local weapon3
              weapon3 = beastHammer3

              if not beastHammer3 then
                local hammer3
                hammer3 = backpack:FindFirstChild("Hammer")

                local v62
                v62 = hammer3

                do
                end

                weapon3 = hammer3 or backpack:FindFirstChild("Weapon")
              end

              v61 = weapon3
            end

            if v61 then
              return true
            else
              return false
            end
          end
        end
      else
        character3 = p7.Character
        v59 = character3

        if character3 then
          local beastHammer2
          beastHammer2 = character3:FindFirstChild("BeastHammer")

          local weapon2
          weapon2 = beastHammer2

          if not beastHammer2 then
            local hammer2
            hammer2 = character3:FindFirstChild("Hammer")

            local v60
            v60 = hammer2

            do
            end

            weapon2 = hammer2 or character3:FindFirstChild("Weapon")
          end

          v59 = weapon2
        end

        if v59 then
          return true
        else
          local backpack
          backpack = p7:FindFirstChild("Backpack")

          local v61
          v61 = backpack

          if backpack then
            local beastHammer3
            beastHammer3 = backpack:FindFirstChild("BeastHammer")

            local weapon3
            weapon3 = beastHammer3

            if not beastHammer3 then
              local hammer3
              hammer3 = backpack:FindFirstChild("Hammer")

              local v62
              v62 = hammer3

              do
              end

              weapon3 = hammer3 or backpack:FindFirstChild("Weapon")
            end

            v61 = weapon3
          end

          if v61 then
            return true
          else
            return false
          end
        end
      end
    end
  end

  local function f11()
    local v63 = v37
    local v64 = v63
    local v65, v66

    if v63 then
      do
      end

      do
      end

      v64 = v37.Parent == players and f10(v37)
    end

    if v64 then
      return v37
    else
      local v67
      v67 = players

      for v68, v69 in v7(players:GetPlayers()) do
        if (f10(v69)) then
          v37 = v69
          return v69
        end
      end

      v37 = nil
      return nil
    end
  end

  local function f12(p8)
    local v70 = p8

    if not p8 then
      return nil
    else
      local humanoidRootPart2
      humanoidRootPart2 = p8:FindFirstChild("HumanoidRootPart")

      local upperTorso
      upperTorso = humanoidRootPart2

      if not humanoidRootPart2 then
        local torso
        torso = p8:FindFirstChild("Torso")

        local v71
        v71 = torso

        do
        end

        upperTorso = torso or p8:FindFirstChild("UpperTorso")
      end

      return upperTorso
    end
  end

  local function f13()
    local v72 = v2

    for v73, v74 in v8(v2:GetChildren()) do
      local freezePod
      freezePod = v74:FindFirstChild("FreezePod")

      local v75
      v75 = freezePod

      do
      end

      if freezePod or v74:FindFirstChild("ComputerTable") then
        return v74
      end
    end

    return nil
  end

  local function f14(p9)
    local v76 = p9
    local v77

    if not p9 then
      return nil
    else
      for v78, v79 in v8(p9:GetChildren()) do
        if v79.Name == "FreezePod" then
          local findFirstChild
          findFirstChild = v79:FindFirstChild("PodTrigger", true)

          if findFirstChild then
            local capturedTorso
            capturedTorso = findFirstChild:FindFirstChild("CapturedTorso")

            local event
            event = findFirstChild:FindFirstChild("Event")

            local v80
            v80 = capturedTorso

            if capturedTorso then
              do
              end

              v80 = event and capturedTorso.Value == nil
            end

            if v80 then
              return event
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

  local getPivot, tempPlayerStatsModule3

  local function f15()
    local v81 = false

    local function f16()
      local v82, v83, v84, v85, v86

      if tempPlayerStatsModule3 then
        do
        end

        local ragdoll
        ragdoll = tempPlayerStatsModule3:FindFirstChild("Ragdoll")

        do
        end

        if ragdoll and ragdoll.Value then
          v81 = true
          return false
        else
          do
          end

          local health
          health = tempPlayerStatsModule3:FindFirstChild("Health")

          do
          end

          do
          end

          if health and health.Value <= 0 or tempPlayerStatsModule3.IsBeast.Value then
            return false
          else
            return f3()
          end
        end
      else
        return f3()
      end
    end

    local function f17()
      local v87 = v19
      local v88 = v87
      local v89, v90

      if v87 then
        local v91
        v91 = not (f7())

        local v92
        v92 = v91

        if v91 then
          do
          end

          do
          end

          v92 = (f9()) and f16()
        end

        v88 = v92
      end

      return v88
    end

    local function f18()
      local v93 = { Computers = {}, ExitDoors = {} }
      local v94 = replicatedStorage
      local currentMap = replicatedStorage:FindFirstChild("CurrentMap")
      local value = currentMap and currentMap.Value
      local v95 = value

      if value then
        local getChildren
        getChildren = value:GetChildren()

        for i = 1, #getChildren do
          local v96
          v96 = getChildren[i]

          if v96.Name == "ComputerTable" then
            table.insert(v93.Computers, v96)
          else
            if v96.Name == "ExitDoor" then
              table.insert(v93.ExitDoors, v96)
            end
          end
        end
      end

      return v93
    end

    local v97 = (f18())
    local count = 0
    local v98, v99

    while true do
      do
      end

      do
      end

      if #v97.Computers == 0 and count < 10 then
        wait(0.5)
        v97 = (f18())
        count = count + 1
      else
        break
      end
    end

    local function f19(p10)
      local v100 = p10
      local v101, v102, v103

      if not (f3()) then
        return
      else
        v22 = true

        local humanoidRootPart3
        humanoidRootPart3 = localPlayer.Character.HumanoidRootPart
        humanoidRootPart3.Anchored = true

        while true do
          do
          end

          do
          end

          if (f3()) and f17() then
            local position2
            position2 = humanoidRootPart3.Position

            local v104
            v104 = p10.Position - position2

            local magnitude
            magnitude = v104.Magnitude

            if magnitude < 1.5 then
              break
            else
              do
              end

              local wait2
              wait2 = runService.Heartbeat:Wait()

              local v105
              v105 = v18.FarmTweenSpeed * wait2

              if v105 > magnitude then
                v105 = magnitude
              end

              humanoidRootPart3.CFrame = (new(position2 + v104.Unit * v105))
                * humanoidRootPart3.CFrame.Rotation
            end
          else
            break
          end
        end

        if (f3()) then
          humanoidRootPart3.Anchored = false
          humanoidRootPart3.CFrame = (new(p10.Position)) * humanoidRootPart3.CFrame.Rotation
        end

        v22 = false
        return
      end
    end

    local v106 = false
    local v107 = {}
    local v108, v109

    local function f20(p11)
      local v110 = f17()
      local v111 = p11
      local v112 = v110

      local v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126,
        v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137

      if v110 then
        do
        end

        do
        end

        v112 = p11.Screen.BrickColor ~= (BrickColor.new("Dark green")) and not v106
      end

      local triggerPrioritization, v138, v139, v140, v141

      if v112 then
        v106 = true
        triggerPrioritization = v18.TriggerPrioritization

        if triggerPrioritization == 1 then
          v138 = {
            (p11:FindFirstChild("ComputerTrigger1")), (p11:FindFirstChild("ComputerTrigger2")),
            p11:FindFirstChild("ComputerTrigger3"),
          }
        else
          if triggerPrioritization == 2 then
            v138 = {
              (p11:FindFirstChild("ComputerTrigger2")),
              (p11:FindFirstChild("ComputerTrigger3")), p11:FindFirstChild("ComputerTrigger1"),
            }
          else
            v138 = {
              (p11:FindFirstChild("ComputerTrigger3")),
              (p11:FindFirstChild("ComputerTrigger1")), p11:FindFirstChild("ComputerTrigger2"),
            }
          end
        end

        v139 = #v138
        v140 = 1

        local restartFor
        repeat
          restartFor = false
        for j = 1, v139, v140 do
          local v142
          v142 = v138[j]

          local v143
          v143 = v142

          if v142 then
            local v144
            v144 = f17()

            local v145
            v145 = v144

            if v144 then
              local v146
              v146 = v142.ActionSign.Value == 20

              local v147
              v147 = v146

              if v146 then
                local v148
                v148 = not (f8(v142))

                local v149
                v149 = v148

                if v148 then
                  do
                  end

                  do
                  end

                  v149 = p11.Screen.BrickColor ~= (BrickColor.new("Dark green")) and v108 == p11
                end

                v147 = v149
              end

              v145 = v147
            end

            v143 = v145
          end

          if v143 then
            local magnitude2
            magnitude2 = (localPlayer.Character.HumanoidRootPart.Position - v142.Position).Magnitude

            if magnitude2 / v18.FarmTweenSpeed < v18.WaitTweenFast then
              wait(v18.WaitTweenFast - magnitude2 / v18.FarmTweenSpeed)
            end

            if (f17()) then
            end

            repeat
              wait()

              local v150
              v150 = not (f17())

              v141 = v150

              if not v150 then
                do
                end

                do
                end

                v141 = v21 == false or v23 >= v18.CampHackOut
              end
            until v141

            f1("Objective", "Moving to computer table", 2.5)
            f19(v142)

            if p11.Screen.BrickColor == (BrickColor.new("Dark green")) then
              v109 = nil
              v106 = false
              return
            else
              if not (f17()) then
                v109 = nil
                v106 = false
                return
              else
                local v151
                v151 = v142.ActionSign.Value ~= 20

                local v152
                v152 = v151

                if not v151 then
                  do
                  end

                  do
                  end

                  v152 = v108 ~= p11 and v108 ~= nil
                end

                if v152 then
                else
                  local v153
                  v153 = 0

                  if (f17()) then
                    local v154
                    v154 = p11.Screen.BrickColor == (BrickColor.new("Dark green"))
                  end

                  while true do
                    wait()

                    if (f8(v142)) then
                      break
                    end

                    local v155
                    v155 = f17()

                    local v156
                    v156 = v155

                    if v155 then
                      do
                      end

                      do
                      end

                      v156 = not v21
                        and tempPlayerStatsModule3.CurrentAnimation.Value ~= "Typing"
                    end

                    if v156 then
                      v153 = v153 + 1

                      if (f3()) then
                        do
                        end

                        if (localPlayer.Character.HumanoidRootPart:FindFirstChild("KSAttachmentZVel")) then
                          localPlayer.Character.HumanoidRootPart.KSAttachmentZVel.LinearVelocity.Enabled = false
                        end

                        do
                        end

                        localPlayer.Character:PivotTo(v142.CFrame)
                      end

                      do
                      end

                      replicatedStorage.RemoteEvent:FireServer(
                        "Input", "Trigger", true, v142.Event
                      )

                      wait(0.1)

                      do
                      end

                      replicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                      wait(0.4)

                      local v157
                      v157 = f3()

                      local ksAttachmentZVel
                      ksAttachmentZVel = v157

                      if v157 then
                        do
                        end

                        ksAttachmentZVel = localPlayer.Character.HumanoidRootPart:FindFirstChild("KSAttachmentZVel")
                      end

                      if ksAttachmentZVel then
                        localPlayer.Character.HumanoidRootPart.KSAttachmentZVel.LinearVelocity.Enabled = true
                      end
                    else
                      do
                      end

                      do
                      end

                      if (f17()) and not v21 then
                        if v109 ~= p11 then
                          f1("Hacking", "Successfully started hacking", 3)
                        end

                        v109 = p11
                        v153 = 0

                        if v15 then
                          if (f3()) then
                            do
                            end

                            localPlayer.Character:PivotTo(v142.CFrame * (new(0, 50, 0)))
                          end

                          do
                          end

                          replicatedStorage.RemoteEvent:FireServer(
                            "Input", "Trigger", true, v142.Event
                          )

                          do
                          end

                          replicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                        end

                        if v18.AntiPCError then
                          do
                          end

                          replicatedStorage.RemoteEvent:FireServer(
                            "SetPlayerMinigameResult", true
                          )
                        end
                      end
                    end

                    if v23 >= v18.CampHackOut then
                      v107[(floor((v9()) * 1000))] = p11
                      f2()
                      v21 = false
                      v106 = false
                      v109 = nil
                      v23 = 0
                      getPivot = nil

                      if (f3()) then
                        localPlayer.Character.HumanoidRootPart.Anchored = false
                      end

                      f1("Fleeing", "The Beast is camping. Changing computers.", 3.5)
                      return
                    else
                      local v158
                      v158 = v153 >= 15

                      local v159
                      v159 = v158

                      if v158 then
                        do
                        end

                        do
                        end

                        v159 = (f17()) and not v21
                      end

                      if v159 then
                        v109 = nil
                        v106 = false
                        f1("Error", "Failed to start hacking. Re-trying.", 3)
                        return
                      else
                        local v160
                        v160 = not (f17())

                        local v161
                        v161 = v160

                        if not v160 then
                          local v162
                          v162 = p11.Screen.BrickColor == (BrickColor.new("Dark green"))

                          local v163
                          v163 = v162

                          if not v162 then
                            do
                            end

                            do
                            end

                            v163 = v108 ~= p11 and v108 ~= nil
                          end

                          v161 = v163
                        end

                        if v161 then
                          restartFor = true
                          break
                        end
                      end
                    end
                  end

                  if restartFor then
                    break
                  end

                  f1("Keyboard Occupied", "Another player took this spot.", 3)
                  restartFor = true
                  break
                end
              end
            end
          else
            restartFor = true
            break
          end
        end
        until not restartFor

        v109 = nil
        v106 = false
        return
      else
        return
      end
    end

    v109 = nil
    local v164 = f20

    local function f21()
      local v165 = false
      local v166 = 4
      local huge = math.huge
      local v167 = 0

      local v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181,
        v182, v183

      ;(coroutine.wrap(function()
        local v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195

        while (f17()) do
          wait(0.2)

          if v109 then
            v108 = v109
          else
            v167 = 0
            v166 = 4
            huge = math.huge

            local v196
            v196 = v108

            local v197
            v197 = v196

            do
            end

            if v196 and v108.Screen.BrickColor == (BrickColor.new("Dark green")) then
              f1("Completed", "Computer fully hacked!", 3)
              v108 = nil
            end

            local v198
            v198 = f11()

            local v199
            v199 = (v9()) * 1000

            for k = 1, #v97.Computers do
              local v200
              v200 = v97.Computers[k]

              local computerTrigger3
              computerTrigger3 = v200:FindFirstChild("ComputerTrigger3")

              local v201
              v201 = nil

              for v202, v203 in v8(v107) do
                local v204
                v204 = computerTrigger3

                local v205
                v205 = v202

                if computerTrigger3 then
                  local v206
                  v206 = v198

                  if v198 then
                    local v207
                    v207 = f3(v198)

                    local v208
                    v208 = v207

                    if v207 then
                      local v209
                      v209 = v203 == v200

                      local v210
                      v210 = v209

                      if v209 then
                        do
                        end

                        do
                        end

                        v210 = v199 - v202 > 5000
                          and (computerTrigger3.Position
                              - v198.Character.HumanoidRootPart.Position).Magnitude
                            > v18.HideBeastNearDist + 10
                      end

                      v208 = v210
                    end

                    v206 = v208
                  end

                  v204 = v206
                end

                if v204 then
                  v107[v202] = nil
                else
                  if v203 == v200 then
                    v201 = v203
                  end
                end
              end

              if v200.Screen.BrickColor ~= (BrickColor.new("Dark green")) then
                v167 = v167 + 1
              end

              local v211
              v211 = v200.Screen.BrickColor ~= (BrickColor.new("Dark green"))

              local v212
              v212 = v211

              if v211 then
                do
                end

                do
                end

                v212 = not v201 and f3()
              end

              if v212 then
                local v213

                v213 = {
                  (v200:FindFirstChild("ComputerTrigger3")),
                  (v200:FindFirstChild("ComputerTrigger2")),
                  v200:FindFirstChild("ComputerTrigger1"),
                }

                local magnitude3
                magnitude3 = (v213[1].Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude

                local v214
                v214 = #v213

                local v215
                v215 = 3

                for m = 1, v214 do
                  local v216
                  v216 = v213[m]

                  do
                  end

                  if v216 and v216.ActionSign.Value ~= 20 then
                    v215 = v215 - 1
                  end
                end

                do
                end

                do
                end

                if v200 == v109 and v215 >= 1 then
                  v215 = v215 + 1
                else
                  if v215 < 1 then
                    v215 = -1
                  end
                end

                do
                end

                do
                end

                do
                end

                if (v215 >= 1 or v215 == -1) and v215 <= v166 then
                  do
                  end

                  do
                  end

                  if v215 == v166 and magnitude3 > huge then
                  else
                    v108 = v200
                    v166 = v215
                    huge = magnitude3
                  end
                else
                end
              else
              end
            end
          end
        end

        return
      end))()

      if (f17()) then
      end

      local v217

      repeat
        wait(0.5)

        do
        end

        do
        end

        if v108 and not v106 then
          f20(v108)
        else
          if v167 < 1 then
            v165 = true
          end
        end

        do
        end

        v217 = not (f17()) or v165
      until v217

      do
      end

      do
      end

      local v218, v219

      if not (f17()) or v18.ExitCancel then
        return
      else
        f1("Escape", "Heading to exit doors.", 4)
        f17()

        repeat
          wait(0.5)

          for n = 1, #v97.ExitDoors do
            local v220
            v220 = v97.ExitDoors[n]

            if not (f17()) then
            else
              if (f17()) then
              end

              repeat
                wait(0.5)

                local v221
                v221 = not (f17())

                v218 = v221

                if not v221 then
                  do
                  end

                  do
                  end

                  v218 = v21 == false or v23 >= v18.CampEscapeOut
                end
              until v218

              if (v220:FindFirstChild("ExitDoorTrigger")) then
                f19(v220.ExitDoorTrigger)

                if (f17()) then
                  local v222
                  v222 = not (v220:FindFirstChild("ExitDoorTrigger"))
                end

                repeat
                  wait()

                  local exitDoorTrigger
                  exitDoorTrigger = v220:FindFirstChild("ExitDoorTrigger")

                  local v223
                  v223 = exitDoorTrigger

                  if exitDoorTrigger then
                    local v224
                    v224 = v220.ExitDoorTrigger.ActionSign.Value ~= 0

                    local v225
                    v225 = v224

                    if v224 then
                      do
                      end

                      do
                      end

                      v225 = not v21 and f3()
                    end

                    v223 = v225
                  end

                  if v223 then
                    do
                    end

                    localPlayer.Character:PivotTo(v220.ExitDoorTrigger.CFrame
                      * (new(0, v220.ExitDoorTrigger.Size.Y / 2, 0)))

                    do
                    end

                    replicatedStorage.RemoteEvent:FireServer(
                      "Input", "Trigger", true, v220.ExitDoorTrigger.Event
                    )

                    do
                    end

                    replicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                    wait(0.5)
                  end

                  local v226
                  v226 = not (f17())

                  v219 = v226

                  if not v226 then
                    do
                    end

                    do
                    end

                    v219 = not (v220:FindFirstChild("ExitDoorTrigger"))
                      or v23 >= v18.CampEscapeOut
                  end
                until v219

                do
                end

                do
                end

                if v23 >= v18.CampEscapeOut and f3() then
                  f2()
                  localPlayer.Character.HumanoidRootPart.Anchored = false
                  v21 = false
                  v23 = 0
                  getPivot = nil
                else

                  if (f17()) then
                    wait(0.5)

                    if (v220:FindFirstChild("ExitArea")) then
                      f1("Escape", "Escaping...", 3)
                      f19(v220.ExitArea)
                    end
                  end
                end
              else

                if (f17()) then
                  wait(0.5)

                  if (v220:FindFirstChild("ExitArea")) then
                    f1("Escape", "Escaping...", 3)
                    f19(v220.ExitArea)
                  end
                end
              end
            end
          end
        until not (f17())

        return
      end
    end

    local v227 = coroutine.create(function()
      do
      end

      do
      end

      if (f16()) and not v20 then
        v20 = true
        f1("Auto Farm", "NexVoid Farm initiated successfully.", 3)
        f21()

        if not v81 then
          wait(1)
          f4()
        end

        v20 = false
      end

      return
    end)

    coroutine.resume(v227)
    table.insert(v25, v227)
    return
  end

  local function f22()
    if v28 then
      return
    else
      v28 = true

      spawn(function()
        local v228, v229, v230, v231, v232, v233, v234, v235, v236, v237, v238, v239, v240,
          v241, v242, v243, v244, v245, v246, v247, v248, v249, v250, v251, v252, v253, v254,
          v255, v256, v257, v258, v259, v260, v261

        while true do
          do
          end

          do
          end

          if v19 or (getgenv()).NexVoidLigado then
            local v262
            v262 = wait(0.1)

            if not (f3()) then
              f2()
            end

            do
            end

            do
            end

            do
            end

            if (v19 or (getgenv()).NexVoidLigado) and f7() then
              for v263, v264 in v8(v25) do
                local v265 = v264

                pcall(function()
                  coroutine.close(v265)
                  return
                end)

                v25[v263] = nil
              end

              v20 = false
              f2()

              if (f3()) then
                localPlayer.Character.HumanoidRootPart.Anchored = false
              end

              pcall(function()
                local v266 = localPlayer
                local playerGui = localPlayer:FindFirstChild("PlayerGui")
                local simpleAutoFarmGUI = playerGui
                local v267

                if playerGui then
                  do
                  end

                  simpleAutoFarmGUI = localPlayer.PlayerGui:FindFirstChild("SimpleAutoFarmGUI")
                end

                if simpleAutoFarmGUI then
                  localPlayer.PlayerGui.SimpleAutoFarmGUI.MainFrame.StatusLabel.Text = "Status: Paused (Beast Round)"
                end

                return
              end)
            else
              do
              end

              do
              end

              do
              end

              do
              end

              if not (v19 or (getgenv()).NexVoidLigado) or not (f9()) then
                f6()

                do
                end

                do
                end

                if v19 or (getgenv()).NexVoidLigado then
                  if not v27 then
                    f1("Lobby State", "Waiting for the game match to start...", 5)
                    v27 = true
                  end
                end
              else
                if v27 then
                  v27 = false
                end

                local v268
                v268 = localPlayer

                tempPlayerStatsModule3 = (localPlayer:FindFirstChild("TempPlayerStatsModule"))
                v36 = (f11())

                local v269
                v269 = v17

                local v270
                v270 = v269

                if v269 then
                  local hideBeastNear
                  hideBeastNear = v18.HideBeastNear

                  local v271
                  v271 = hideBeastNear

                  if hideBeastNear then
                    local v272
                    v272 = f3()

                    local v273
                    v273 = v272

                    if v272 then
                      local v274
                      v274 = tempPlayerStatsModule3

                      do
                      end

                      v273 = tempPlayerStatsModule3 and not tempPlayerStatsModule3.IsBeast.Value
                    end

                    v271 = v273
                  end

                  v270 = v271
                end

                if v270 then
                  do
                  end

                  do
                  end

                  if v36 == nil or not (f3(v36)) then
                    if v21 then
                      v21 = false
                      v23 = 0
                      f2()

                      if (f3()) then
                        localPlayer.Character.HumanoidRootPart.Anchored = false

                        if getPivot then
                          do
                          end

                          localPlayer.Character:PivotTo(getPivot)
                        end
                      end

                      getPivot = nil
                      f1("Beast Gone", "Resuming.", 3)
                    end
                  else
                    local position3
                    position3 = localPlayer.Character.HumanoidRootPart.Position

                    local position4
                    position4 = v36.Character.HumanoidRootPart.Position

                    do
                    end

                    do
                    end

                    do
                    end

                    local magnitude4
                    magnitude4 = (position4 - (getPivot and getPivot.Position or position3)).Magnitude

                    do
                    end

                    local v275
                    v275 = v19 and v22

                    if not v275 then
                      do
                      end

                      do
                      end

                      if not v21 and magnitude4 < v18.HideBeastNearDist then
                        do
                        end

                        getPivot = (localPlayer.Character:GetPivot())
                        v21 = true
                        v23 = 0
                        f1("Beast Warning", "Standing on safe platform.", 3.5)
                      end
                    end

                    local v276
                    v276 = v21

                    local v277
                    v277 = v276

                    if v276 then
                      do
                      end

                      do
                      end

                      v277 = getPivot and not v275
                    end

                    if v277 then
                      local v278
                      v278 = new(0, 75, 0)

                      if (localPlayer.Character.HumanoidRootPart.Position
                          - (getPivot * v278).Position).Magnitude
                        > 8 then
                        do
                        end

                        localPlayer.Character:PivotTo(getPivot * (new(0, 75, 0)) * (new(0, 3, 0)))
                      end

                      do
                      end

                      do
                      end

                      if (position4 - getPivot.Position).Magnitude > v18.HideBeastNearDist + 15
                        and tempPlayerStatsModule3.Ragdoll.Value == false then
                        f2()

                        if (f3()) then
                          localPlayer.Character.HumanoidRootPart.Anchored = false

                          do
                          end

                          localPlayer.Character:PivotTo(getPivot)
                        end

                        v21 = false
                        v23 = 0
                        getPivot = nil
                        f1("Beast Away", "Returning to ground.", 3)
                      end
                    end
                  end
                end

                if v21 then
                  v23 = v23 + v262
                  v24 = 0
                else
                  v24 = v24 + v262

                  if v24 > v18.TriggerUnCampOut then
                    v23 = 0
                  end
                end

                do
                end

                do
                end

                if (f3()) and localPlayer.Character.HumanoidRootPart.Position.Y < -2000 then
                  f4()
                end

                local v279
                v279 = v19

                local v280
                v280 = v279

                if v279 then
                  local v281
                  v281 = not v20

                  local v282
                  v282 = v281

                  if v281 then
                    do
                    end

                    do
                    end

                    v282 = not (f7()) and f9()
                  end

                  v280 = v282
                end

                if v280 then
                  spawn(function()
                    local v283, v284, v285, v286

                    while true do
                      local v287
                      v287 = f5()

                      local v288
                      v288 = v287

                      if v287 then
                        do
                        end

                        do
                        end

                        v288 = (f9()) and v19
                      end

                      if v288 then
                        wait(0.2)
                      else
                        break
                      end
                    end

                    local v289 = v19
                    local v290 = v289

                    if v289 then
                      do
                      end

                      do
                      end

                      v290 = not v20 and not (f5())
                    end

                    if v290 then
                      spawn(f15)
                    end

                    return
                  end)
                end

                local v291
                v291 = replicatedStorage

                local currentMap2
                currentMap2 = replicatedStorage:FindFirstChild("CurrentMap")

                local value2
                value2 = currentMap2 and currentMap2.Value

                local v292
                v292 = value2

                if value2 then
                  local v293
                  v293 = 0

                  local getChildren2
                  getChildren2 = value2:GetChildren()

                  for i6 = 1, #getChildren2 do
                    if getChildren2[i6].Name == "ComputerTable" then
                      v293 = v293 + 1
                    end
                  end

                  if v293 ~= v26 then
                    if v293 > 0 then
                      wait(3)

                      do
                      end

                      do
                      end

                      if v19 and not v20 then
                        spawn(function()
                          local v294, v295, v296, v297

                          while true do
                            local v298
                            v298 = f5()

                            local v299
                            v299 = v298

                            if v298 then
                              do
                              end

                              do
                              end

                              v299 = (f9()) and v19
                            end

                            if v299 then
                              wait(0.2)
                            else
                              break
                            end
                          end

                          local v300 = v19
                          local v301 = v300

                          if v300 then
                            do
                            end

                            do
                            end

                            v301 = not v20 and not (f5())
                          end

                          if v301 then
                            spawn(f15)
                          end

                          return
                        end)
                      end
                    else
                      v20 = false
                      v36 = nil
                    end

                    v26 = v293
                  end
                end
              end
            end
          else
            break
          end
        end

        v28 = false
        return
      end)

      return
    end
  end

  library:CreateSection(page, "Main Farming (BETA)")
  local toggle, toggle2, toggle3, toggle4, toggle5

  library:CreateToggle(page, "Enable Auto Farm", false, function(p12)
    local v302 = p12
    v14 = p12

    if p12 then
      if toggle then
        toggle.Set(true)
      end
    else
      if toggle2 then
        toggle2.Set(false)
      end

      if toggle3 then
        toggle3.Set(false)
      end

      if toggle4 then
        toggle4.Set(false)
      end

      if toggle5 then
        toggle5.Set(false)
      end
    end

    return
  end)

  toggle2 = (library:CreateToggle(page, "Auto Win Survivor (Teleport)", false, function(p13)
    local v303 = p13

    if p13 then
      if not v14 then
        task.spawn(function()
          task.wait()
          toggle2.Set(false)
          f1("Enable 'Enable Auto Farm' first!", 3)
          return
        end)

        return
      else
        if toggle3 then
          toggle3.Set(false)
        end

        f22()
        (getgenv()).NexVoidLigado = p13

        if not p13 then
          (getgenv()).FarmRodando = false
        end

        return
      end
    else
      (getgenv()).FarmRodando = false
      (getgenv()).NexVoidLigado = p13

      if not p13 then
        (getgenv()).FarmRodando = false
      end

      return
    end
  end))

  local connect

  toggle3 = (library:CreateToggle(page, "Auto win survivor (fly)", false, function(p14)
    local v304 = p14
    local v305, v306, v307, v308, v309

    if p14 then
      if not v14 then
        task.spawn(function()
          task.wait()
          toggle3.Set(false)
          f1("Enable 'Enable Auto Farm' first!", 3)
          return
        end)

        return
      else
        if toggle2 then
          toggle2.Set(false)
        end

        v19 = p14

        if p14 then
          f22()

          local v310
          v310 = replicatedStorage

          local currentMap3
          currentMap3 = replicatedStorage:FindFirstChild("CurrentMap")

          do
          end

          if currentMap3 and not connect then
            do
            end

            connect = (currentMap3.Changed:Connect(function(p15)
              local v311 = p15
              local v312, v313, v314, v315, v316, v317
              f6()
              local v318 = p15

              if p15 then
                do
                end

                do
                end

                v318 = v19 and not v20
              end

              local v319, v320

              if v318 then
                if (f7()) then
                  return
                else
                  while true do
                    local v321
                    v321 = f5()

                    local v322
                    v322 = v321

                    if v321 then
                      do
                      end

                      do
                      end

                      v322 = (f9()) and v19
                    end

                    if v322 then
                      wait(0.2)
                    else
                      break
                    end
                  end

                  v319 = v19
                  v320 = v319

                  if v319 then
                    do
                    end

                    do
                    end

                    v320 = not v20 and not (f5())
                  end

                  if v320 then
                    f1("Match", "Teleported! Starting farm instantly.", 3)
                    spawn(f15)
                  end

                  return
                end
              else
                return
              end
            end))
          end

          do
          end

          do
          end

          if (f9()) and not (f7()) then
            spawn(f15)
          else
            f1("NexVoid", "Waiting for the match to start...", 4)
          end
        else
          if connect then
            do
            end

            connect:Disconnect()
            connect = nil
          end

          for v323, v324 in v8(v25) do
            local v325 = v324

            pcall(function()
              coroutine.close(v325)
              return
            end)

            v25[v323] = nil
          end

          v20 = false
          f2()

          if (f3()) then
            localPlayer.Character.HumanoidRootPart.Anchored = false
          end
        end

        return
      end
    else
      v19 = p14

      if p14 then
        f22()

        local v310
        v310 = replicatedStorage

        local currentMap3
        currentMap3 = replicatedStorage:FindFirstChild("CurrentMap")

        do
        end

        if currentMap3 and not connect then
          do
          end

          connect = (currentMap3.Changed:Connect(function(p15)
            local v311 = p15
            local v312, v313, v314, v315, v316, v317
            f6()
            local v318 = p15

            if p15 then
              do
              end

              do
              end

              v318 = v19 and not v20
            end

            local v319, v320

            if v318 then
              if (f7()) then
                return
              else
                while true do
                  local v321
                  v321 = f5()

                  local v322
                  v322 = v321

                  if v321 then
                    do
                    end

                    do
                    end

                    v322 = (f9()) and v19
                  end

                  if v322 then
                    wait(0.2)
                  else
                    break
                  end
                end

                v319 = v19
                v320 = v319

                if v319 then
                  do
                  end

                  do
                  end

                  v320 = not v20 and not (f5())
                end

                if v320 then
                  f1("Match", "Teleported! Starting farm instantly.", 3)
                  spawn(f15)
                end

                return
              end
            else
              return
            end
          end))
        end

        do
        end

        do
        end

        if (f9()) and not (f7()) then
          spawn(f15)
        else
          f1("NexVoid", "Waiting for the match to start...", 4)
        end
      else
        if connect then
          do
          end

          connect:Disconnect()
          connect = nil
        end

        for v323, v324 in v8(v25) do
          local v325 = v324

          pcall(function()
            coroutine.close(v325)
            return
          end)

          v25[v323] = nil
        end

        v20 = false
        f2()

        if (f3()) then
          localPlayer.Character.HumanoidRootPart.Anchored = false
        end
      end

      return
    end
  end))

  toggle4 = (library:CreateToggle(page, "Auto Win Beast", false, function(p16)
    local v326 = p16

    do
    end

    if p16 and not v14 then
      task.spawn(function()
        task.wait()
        toggle4.Set(false)
        f1("Enable 'Enable Auto Farm' first!", 3)
        return
      end)

      return
    else
      (getgenv()).AutoWinBeast = p16
      return
    end
  end))

  library:CreateToggle(page, "Auto Save (Silent)", false, function(p17)
    local v327 = p17
    ;(getgenv()).AutoHelpSilent = p17

    if p17 then
      f1("Auto Save (Silent) | Players in pod will be saved magically.", 5)
    end

    return
  end)

  toggle5 = (library:CreateToggle(page, "Auto Save (Teleport)", false, function(p18)
    local v328 = p18
    ;(getgenv()).AutoHelpTeleport = p18

    if p18 then
      f1("Auto Help (Teleport) | Enabled", 3)

      task.spawn(function()
        local v329 = false

        local function f23(p19)
          local v330 = p19

          if not p19 then
            return nil
          else
            local humanoidRootPart4
            humanoidRootPart4 = p19:FindFirstChild("HumanoidRootPart")

            local upperTorso2
            upperTorso2 = humanoidRootPart4

            if not humanoidRootPart4 then
              local torso2
              torso2 = p19:FindFirstChild("Torso")

              local v331
              v331 = torso2

              do
              end

              upperTorso2 = torso2 or p19:FindFirstChild("UpperTorso")
            end

            return upperTorso2
          end
        end

        local v332, v333, v334, v335, v336, v337, v338, v339, v340, v341, v342, v343, v344,
          v345, v346, v347, v348

        while (getgenv()).AutoHelpTeleport do
          task.wait(0.05)

          local character4
          character4 = localPlayer.Character

          local v349
          v349 = f23(character4)

          local v350
          v350 = localPlayer

          local tempPlayerStatsModule4
          tempPlayerStatsModule4 = localPlayer:FindFirstChild("TempPlayerStatsModule")

          local v351
          v351 = not character4

          local v352
          v352 = v351

          if not v351 then
            do
            end

            do
            end

            v352 = not v349 or not tempPlayerStatsModule4
          end

          if v352 then
          else
            local health2
            health2 = tempPlayerStatsModule4:FindFirstChild("Health")

            local ragdoll2
            ragdoll2 = tempPlayerStatsModule4:FindFirstChild("Ragdoll")

            local captured
            captured = tempPlayerStatsModule4:FindFirstChild("Captured")

            do
            end

            if health2 and health2.Value <= 0 then
            else
              do
              end

              if ragdoll2 and ragdoll2.Value then
              else
                do
                end

                if captured and captured.Value then
                else
                  local v353
                  v353 = players

                  for v354, v355 in v8(players:GetPlayers()) do
                    do
                    end

                    do
                    end

                    if v355 == localPlayer or v329 then
                    else
                      local tempPlayerStatsModule5
                      tempPlayerStatsModule5 = v355:FindFirstChild("TempPlayerStatsModule")

                      local v356
                      v356 = tempPlayerStatsModule5

                      do
                      end

                      local captured2

                      captured2 = tempPlayerStatsModule5
                        and tempPlayerStatsModule5:FindFirstChild("Captured")

                      local value3
                      value3 = captured2

                      if captured2 then
                        do
                        end

                        do
                        end

                        value3 = (captured2:IsA("BoolValue")) and captured2.Value
                      end

                      if value3 then
                        local v357
                        v357 = f23(v355.Character)

                        if v357 then
                          local cframe
                          cframe = v349.CFrame

                          do
                          end

                          local autoHelpTeleport
                          autoHelpTeleport = captured2.Value and (getgenv()).AutoHelpTeleport

                          repeat
                            task.wait(0.05)

                            local v358
                            v358 = f23(localPlayer.Character)

                            if v358 then
                              v358.CFrame = v357.CFrame * (CFrame.new(0, -4.5, 0))
                                * (CFrame.Angles((math.rad(90)), 0, 0))
                            end

                            local v359
                            v359 = waitForChild

                            waitForChild:FireServer("Input", "Action", true)

                            do
                            end

                            do
                            end

                            local v360
                            v360 = not (captured2.Value and (getgenv()).AutoHelpTeleport)

                            v344 = v360

                            if not v360 then
                              local value4
                              value4 = ragdoll2.Value

                              local value5
                              value5 = value4

                              if not value4 then
                                do
                                end

                                do
                                end

                                value5 = captured.Value or health2.Value <= 0
                              end

                              v344 = value5
                            end
                          until v344

                          do
                          end

                          if cframe and localPlayer.Character then
                            do
                            end

                            localPlayer.Character:PivotTo(cframe)
                          end

                          v329 = false
                          break
                        else
                        end
                      else
                      end
                    end
                  end
                end
              end
            end
          end
        end

        return
      end)
    end

    return
  end))

  library:CreateSection(page, "Farm Settings")

  toggle = (library:CreateToggle(page, "Anti AFK", false, function(p20)
    local v361 = v14
    local v362 = p20

    do
    end

    if v361 and not p20 then
      task.spawn(function()
        task.wait()
        toggle.Set(true)
        f1("Anti AFK cannot be disabled while Auto Farm is active!", 3)
        return
      end)

      return
    else
      _G.AntiAfkEnabled = p20
      return
    end
  end))

  library:CreateToggle(page, "Beast Protection (Safe Platform)", false, function(p21)
    local v363 = p21
    local v364
    v17 = p21

    if p21 then
      f1("Beast Protection", "Safe platform protection is now active.", 3)
    else
      f1("Beast Protection", "Safe platform protection disabled.", 3)
      v21 = false
      v23 = 0
      f2()

      if (f3()) then
        localPlayer.Character.HumanoidRootPart.Anchored = false

        if getPivot then
          do
          end

          localPlayer.Character:PivotTo(getPivot)
        end
      end

      getPivot = nil
    end

    return
  end)

  library:CreateToggle(page, "Auto-Hide Hack", false, function(p22)
    local v365 = p22
    v15 = p22

    if p22 then
      f1("Auto-Hide Hack Enabled", "You will be hidden above the PC while hacking.", 3)
    end

    return
  end)

  library:CreateToggle(page, "Wait For Exit Beast Farm", false, function(p23)
    local v366 = p23
    v16 = p23

    if p23 then
      f1(
        "Wait For Exit Beast Farm Enabled",
        "The Beast will wait for all computers to be hacked.", 3
      )
    end

    return
  end)

  local connect2

  library:CreateToggle(page, "Auto Rejoin (Disconnection)", false, function(p24)
    local v367 = p24
    local v368, v369
    ;(getgenv()).AutoRejoinEnabled = p24

    if p24 then
      f1("Auto Rejoin Enabled", 3)

      if not connect2 then
        do
        end

        connect2 = (guiService.ErrorMessageChanged:Connect(function(p25)
          local v370 = p25
          local autoRejoinEnabled = (getgenv()).AutoRejoinEnabled
          local v371 = autoRejoinEnabled
          local v372

          if autoRejoinEnabled then
            do
            end

            v371 = p25 and p25 ~= ""
          end

          if v371 then
            wait(3)

            pcall(function()
              local v373 = teleportService
              teleportService:Teleport(game.PlaceId, localPlayer)
              return
            end)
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
    end

    return
  end)

  local connect3

  library:CreateToggle(page, "Moderator Alert/Kick", false, function(p26)
    local v374 = p26
    local v375, v376
    ;(getgenv()).ModAlertKickEnabled = p26

    local function f24(p27)
      local v377 = p27
      local v378, v379, v380

      if p27 == localPlayer then
        return
      else
        v380 = false

        pcall(function()
          local v381 = p27

          if (p27:GetRankInGroup(3195655)) >= 200 then
            v380 = true
          end

          return
        end)

        do
        end

        do
        end

        if v380 and (getgenv()).ModAlertKickEnabled then
          local v382
          v382 = localPlayer

          localPlayer:Kick("[Security] A moderator (" .. p27.Name
            .. ") joined. You have been disconnected to prevent bans.")
        end

        return
      end
    end

    if p26 then
      f1("Moderator Alert/Kick Enabled", 3)

      local v383
      v383 = players

      for v384, v385 in v7(players:GetPlayers()) do
        task.spawn(f24, v385)
      end

      if not connect3 then
        do
        end

        connect3 = (players.PlayerAdded:Connect(function(player)
          f24(player)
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

  library:CreateSlider(page, "Fly Farm Speed", 16, 30, 22, function(farmTweenSpeed)
    v18.FarmTweenSpeed = farmTweenSpeed
    return
  end)

  local v386 = replicatedStorage
  local waitForChild2 = (replicatedStorage:WaitForChild("IsGameActive", 1))

  task.spawn(function()
    do
    end

    local virtualUser = (game:GetService("VirtualUser"))
    local v387, v388

    if _G.AntiAfkConnection then
      do
      end

      _G.AntiAfkConnection:Disconnect()
    end

    do
    end

    _G.AntiAfkConnection = localPlayer.Idled:Connect(function()
      if _G.AntiAfkEnabled then
        local v389
        v389 = virtualUser

        virtualUser:CaptureController()

        local v390
        v390 = virtualUser

        virtualUser:ClickButton2(Vector2.new(0, 0))
      end

      return
    end)

    return
  end)

  task.spawn(function()
    local v391

    while true do
      task.wait(0.5)

      local autoWinBeast
      autoWinBeast = (getgenv()).AutoWinBeast

      local value6
      value6 = autoWinBeast

      if autoWinBeast then
        local v392
        v392 = waitForChild2

        do
        end

        value6 = waitForChild2 and waitForChild2.Value
      end

      if value6 then
        pcall(function()
          local character5 = localPlayer.Character
          local v393 = localPlayer
          local backpack2 = localPlayer:FindFirstChild("Backpack")
          local v394 = character5 and backpack2
          local v395, v396

          if v394 then
            for v397, v398 in v7(backpack2:GetChildren()) do
              local tool
              tool = v398:IsA("Tool")

              local v399
              v399 = tool

              if tool then
                do
                end

                local hammer4
                hammer4 = v398.Name:match("Hammer")

                local hammerEvent
                hammerEvent = hammer4

                if not hammer4 then
                  do
                  end

                  local mallet
                  mallet = v398.Name:match("Mallet")

                  local v400
                  v400 = mallet

                  do
                  end

                  hammerEvent = mallet or v398:FindFirstChild("HammerEvent")
                end

                v399 = hammerEvent
              end

              if v399 then
                local humanoid2
                humanoid2 = character5:FindFirstChildOfClass("Humanoid")

                if humanoid2 then
                  humanoid2:EquipTool(v398)
                end

                break
              end
            end
          end

          return
        end)
      end
    end
  end)

  task.spawn(function()
    while true do
      task.wait(0.1)

      if (getgenv()).AutoWinBeast then
        pcall(function()
          local v401 = not waitForChild2
          local v402 = v401
          local v403, v404, v405, v406, v407, v408

          if not v401 then
            local v409
            v409 = not waitForChild2.Value

            local v410
            v410 = v409

            if not v409 then
              local v411
              v411 = localPlayer
              v410 = not (localPlayer:FindFirstChild("TempPlayerStatsModule"))
            end

            v402 = v410
          end

          local character6, v412, v413, v414

          if v402 then
            return
          else
            if v16 then
              local v415
              v415 = f13()

              if v415 then
                local v416
                v416 = true

                for v417, v418 in v8(v415:GetChildren()) do
                  if v418.Name == "ComputerTable" then
                    local screen
                    screen = v418:FindFirstChild("Screen")

                    local v419
                    v419 = screen

                    do
                    end

                    if screen and screen.BrickColor ~= (BrickColor.new("Dark green")) then
                      v416 = false
                      break
                    else
                    end
                  else
                  end
                end

                if not v416 then
                  return
                else
                  character6 = localPlayer.Character
                  v412 = f12(character6)
                  v413 = not (character6:FindFirstChild("HammerEvent", true))
                  v414 = v413

                  do
                  end

                  if v413 or not v412 then
                    return
                  else
                    local v420
                    v420 = nil

                    local v421
                    v421 = players

                    for v422, v423 in v8(players:GetPlayers()) do
                      do
                      end

                      do
                      end

                      if v423 ~= localPlayer and v423.Character then
                        local tempPlayerStatsModule6
                        tempPlayerStatsModule6 = v423:FindFirstChild("TempPlayerStatsModule")

                        local captured3
                        captured3 = tempPlayerStatsModule6

                        if tempPlayerStatsModule6 then
                          do
                          end

                          do
                          end

                          captured3 = (tempPlayerStatsModule6:FindFirstChild("Captured"))
                            and not tempPlayerStatsModule6.Captured.Value
                        end

                        if captured3 then
                          local v424
                          v424 = f12(v423.Character)

                          if v424 then
                            v420 = v424
                            break
                          else
                          end
                        else
                        end
                      else
                      end
                    end

                    do
                    end

                    if v420 and localPlayer.Character then
                      do
                      end

                      localPlayer.Character:PivotTo(v420.CFrame * (CFrame.new(0, 0, 1.5)))
                      v412.Velocity = Vector3.zero
                    end

                    return
                  end
                end
              else
                character6 = localPlayer.Character
                v412 = f12(character6)
                v413 = not (character6:FindFirstChild("HammerEvent", true))
                v414 = v413

                do
                end

                if v413 or not v412 then
                  return
                else
                  local v420
                  v420 = nil

                  local v421
                  v421 = players

                  for v422, v423 in v8(players:GetPlayers()) do
                    do
                    end

                    do
                    end

                    if v423 ~= localPlayer and v423.Character then
                      local tempPlayerStatsModule6
                      tempPlayerStatsModule6 = v423:FindFirstChild("TempPlayerStatsModule")

                      local captured3
                      captured3 = tempPlayerStatsModule6

                      if tempPlayerStatsModule6 then
                        do
                        end

                        do
                        end

                        captured3 = (tempPlayerStatsModule6:FindFirstChild("Captured"))
                          and not tempPlayerStatsModule6.Captured.Value
                      end

                      if captured3 then
                        local v424
                        v424 = f12(v423.Character)

                        if v424 then
                          v420 = v424
                          break
                        else
                        end
                      else
                      end
                    else
                    end
                  end

                  do
                  end

                  if v420 and localPlayer.Character then
                    do
                    end

                    localPlayer.Character:PivotTo(v420.CFrame * (CFrame.new(0, 0, 1.5)))
                    v412.Velocity = Vector3.zero
                  end

                  return
                end
              end
            else
              character6 = localPlayer.Character
              v412 = f12(character6)
              v413 = not (character6:FindFirstChild("HammerEvent", true))
              v414 = v413

              do
              end

              if v413 or not v412 then
                return
              else
                local v420
                v420 = nil

                local v421
                v421 = players

                for v422, v423 in v8(players:GetPlayers()) do
                  do
                  end

                  do
                  end

                  if v423 ~= localPlayer and v423.Character then
                    local tempPlayerStatsModule6
                    tempPlayerStatsModule6 = v423:FindFirstChild("TempPlayerStatsModule")

                    local captured3
                    captured3 = tempPlayerStatsModule6

                    if tempPlayerStatsModule6 then
                      do
                      end

                      do
                      end

                      captured3 = (tempPlayerStatsModule6:FindFirstChild("Captured"))
                        and not tempPlayerStatsModule6.Captured.Value
                    end

                    if captured3 then
                      local v424
                      v424 = f12(v423.Character)

                      if v424 then
                        v420 = v424
                        break
                      else
                      end
                    else
                    end
                  else
                  end
                end

                do
                end

                if v420 and localPlayer.Character then
                  do
                  end

                  localPlayer.Character:PivotTo(v420.CFrame * (CFrame.new(0, 0, 1.5)))
                  v412.Velocity = Vector3.zero
                end

                return
              end
            end
          end
        end)
      end
    end
  end)

  task.spawn(function()
    while true do
      task.wait(0.1)

      if (getgenv()).AutoWinBeast then
        pcall(function()
          local v425 = not waitForChild2
          local v426 = v425
          local v427, v428, v429, v430, v431, v432

          if not v425 then
            local v433
            v433 = not waitForChild2.Value

            local v434
            v434 = v433

            if not v433 then
              local v435
              v435 = localPlayer
              v434 = not (localPlayer:FindFirstChild("TempPlayerStatsModule"))
            end

            v426 = v434
          end

          local ragdoll3, captured4, v436, v437

          if v426 then
            return
          else
            local character7
            character7 = localPlayer.Character

            local v438
            v438 = character7

            do
            end

            local findFirstChild2
            findFirstChild2 = character7 and character7:FindFirstChild("HammerEvent", true)

            local v439
            v439 = not findFirstChild2

            local v440
            v440 = f12(character7)

            do
            end

            if v439 or not v440 then
              return
            else
              local v441
              v441 = players

              for v442, v443 in v8(players:GetPlayers()) do
                do
                end

                do
                end

                if v443 ~= localPlayer and v443.Character then
                  local tempPlayerStatsModule7
                  tempPlayerStatsModule7 = v443:FindFirstChild("TempPlayerStatsModule")

                  if not tempPlayerStatsModule7 then
                  else
                    ragdoll3 = tempPlayerStatsModule7:FindFirstChild("Ragdoll")
                    captured4 = tempPlayerStatsModule7:FindFirstChild("Captured")
                    v436 = f12(v443.Character)
                    v437 = v436

                    if v436 then
                      do
                      end

                      v437 = captured4 and not captured4.Value
                    end

                    if v437 then
                      if (v436.Position - v440.Position).Magnitude <= 12 then
                        do
                        end

                        if ragdoll3 and not ragdoll3.Value then
                          findFirstChild2:FireServer("HammerHit", v436)
                        end

                        do
                        end

                        if ragdoll3 and ragdoll3.Value == true then
                          findFirstChild2:FireServer("HammerTieUp", v436, v436.Position)
                        end
                      end
                    end

                  end
                else
                end
              end

              return
            end
          end
        end)
      end
    end
  end)

  task.spawn(function()
    while true do
      task.wait(0.1)

      if (getgenv()).AutoWinBeast then
        pcall(function()
          local v444 = not waitForChild2
          local v445 = v444
          local v446, v447, v448, v449

          if not v444 then
            local v450
            v450 = not waitForChild2.Value

            local v451
            v451 = v450

            if not v450 then
              local v452
              v452 = localPlayer
              v451 = not (localPlayer:FindFirstChild("TempPlayerStatsModule"))
            end

            v445 = v451
          end

          local ragdoll4, captured5, v453

          if v445 then
            return
          else
            do
            end

            if not (localPlayer.Character:FindFirstChild("HammerEvent", true)) then
              return
            else
              local v454
              v454 = f13()

              local v455
              v455 = players

              for v456, v457 in v8(players:GetPlayers()) do
                do
                end

                do
                end

                if v457 ~= localPlayer and v457.Character then
                  local tempPlayerStatsModule8
                  tempPlayerStatsModule8 = v457:FindFirstChild("TempPlayerStatsModule")

                  if not tempPlayerStatsModule8 then
                  else
                    ragdoll4 = tempPlayerStatsModule8:FindFirstChild("Ragdoll")
                    captured5 = tempPlayerStatsModule8:FindFirstChild("Captured")
                    v453 = ragdoll4

                    if ragdoll4 then
                      local v458
                      v458 = ragdoll4.Value == true

                      local v459
                      v459 = v458

                      if v458 then
                        do
                        end

                        v459 = captured5 and captured5.Value == false
                      end

                      v453 = v459
                    end

                    if v453 then
                      local v460
                      v460 = f14(v454)

                      if v460 then
                        local v461
                        v461 = waitForChild

                        waitForChild:FireServer("Input", "Trigger", true, v460)
                        task.wait(0.05)

                        local v462
                        v462 = waitForChild

                        waitForChild:FireServer("Input", "Action", true)
                      end
                    end

                  end
                else
                end
              end

              return
            end
          end
        end)
      end
    end
  end)

  ;(getgenv()).FarmRodando = false
  ;(getgenv()).EscapouDaPartida = false

  local v463 = getgenv()

  local function f25()
    local v464, v465

    if (getgenv()).EscapouDaPartida then
      return false
    else
      if (getgenv()).SouBeastNessaRodada then
        return false
      else
        if v21 then
          return false
        else
          if not localPlayer.Character then
            return false
          else
            local v466
            v466 = localPlayer

            local tempPlayerStatsModule9
            tempPlayerStatsModule9 = localPlayer:FindFirstChild("TempPlayerStatsModule")

            if not tempPlayerStatsModule9 then
              local v467
              v467 = waitForChild2

              do
              end

              if waitForChild2 and waitForChild2.Value == true then
                return true
              else
                (getgenv()).EscapouDaPartida = true
                ;(getgenv()).FarmRodando = false
                return false
              end
            else
              local ragdoll5
              ragdoll5 = tempPlayerStatsModule9:FindFirstChild("Ragdoll")

              local value7
              value7 = ragdoll5

              local captured6
              captured6 = tempPlayerStatsModule9:FindFirstChild("Captured")

              local v468
              v468 = captured6

              value7 = ragdoll5 and ragdoll5.Value

              local value8
              value8 = value7

              if not value7 then
                do
                end

                value8 = captured6 and captured6.Value
              end

              if value8 then
                return false
              else
                return true
              end
            end
          end
        end
      end
    end
  end

  v463.SouBeastNessaRodada = false

  local function f26(p28, p29, p30)
    f1(p28, p29, p30 or 3)
    return
  end

  local function f27(p31)
    local v469 = p31
    local character8 = localPlayer.Character
    local v470

    if not character8 then
      return false
    else
      local humanoidRootPart5
      humanoidRootPart5 = character8:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart5 then
        return false
      else
        local v471
        v471 = (humanoidRootPart5.Position - p31.Position).Magnitude / 25

        if v471 > 0.5 then
          f26(
            "Anti-Cheat Bypass",
            "Calculating jump... Waiting " .. (string.format("%.1f", v471)) .. "s", v471
          )

          humanoidRootPart5.Velocity = Vector3.new(0, 0, 0)
          v470 = 0

          while v470 < v471 do
            wait(0.1)
            v470 = v470 + 0.1

            if not (PossoAgir()) then
              return false
            end
          end


          if not (PossoAgir()) then
            return false
          else
            humanoidRootPart5.CFrame = p31
            humanoidRootPart5.Velocity = Vector3.new(0, 0, 0)

            local v472
            v472 = 0

            while v472 < 1.2 do
              wait(0.1)
              v472 = v472 + 0.1

              if not (PossoAgir()) then
                return false
              end
            end

            return true
          end
        else

          if not (PossoAgir()) then
            return false
          else
            humanoidRootPart5.CFrame = p31
            humanoidRootPart5.Velocity = Vector3.new(0, 0, 0)

            local v472
            v472 = 0

            while v472 < 1.2 do
              wait(0.1)
              v472 = v472 + 0.1

              if not (PossoAgir()) then
                return false
              end
            end

            return true
          end
        end
      end
    end
  end

  local function f28()
    local character9 = localPlayer.Character

    if not character9 then
      return false
    else
      local hammer5
      hammer5 = character9:FindFirstChild("Hammer")

      local v473
      v473 = hammer5

      do
      end

      if hammer5 or character9:FindFirstChild("BeastPowers") then
        return true
      else
        return false
      end
    end
  end

  local function f29(p32)
    local v474 = players
    local v475 = p32
    local v476, v477, v478, v479

    for v480, v481 in v8(players:GetPlayers()) do
      do
      end

      do
      end

      if v481 ~= localPlayer and v481.Character then
        do
        end

        local humanoidRootPart6
        humanoidRootPart6 = v481.Character:FindFirstChild("HumanoidRootPart")

        do
        end

        if humanoidRootPart6 and (humanoidRootPart6.Position - p32).Magnitude <= 6 then
          return true
        else
        end
      else
      end
    end

    return false
  end

  local v482 = f25
  local v483 = f29

  local function f30()
    local character10 = localPlayer.Character
    local v484 = character10
    local v485

    do
    end

    local humanoidRootPart7 = character10 and character10:FindFirstChild("HumanoidRootPart")
    local huge2 = math.huge
    local v486 = v2
    local v487, magnitude5

    for v488, v489 in v8(v2:GetDescendants()) do
      if v489.Name == "ComputerTable" then
        local screen2
        screen2 = v489:FindFirstChild("Screen")

        local keyboard
        keyboard = v489:FindFirstChild("Keyboard")

        local basePart
        basePart = keyboard
        basePart = keyboard or v489:FindFirstChildWhichIsA("BasePart")

        local findFirstChild3
        findFirstChild3 = v489:FindFirstChild("Event", true)

        local findFirstChildWhichIsA
        findFirstChildWhichIsA = findFirstChild3

        findFirstChildWhichIsA = findFirstChild3
          or v489:FindFirstChildWhichIsA("RemoteEvent", true)

        local v490
        v490 = screen2

        if screen2 then
          do
          end

          v490 = findFirstChildWhichIsA and basePart
        end

        if v490 then
          local v491
          v491 = string.lower(tostring(screen2.BrickColor))

          local v492
          v492 = not (string.find(v491, "green"))

          local v493
          v493 = v492

          do
          end

          if v492 and not (f29(basePart.Position)) then
            if humanoidRootPart7 then
              magnitude5 = (humanoidRootPart7.Position - basePart.Position).Magnitude

              if magnitude5 < huge2 then
                huge2 = magnitude5
                v487 = { mesa = v489, tela = screen2, evento = findFirstChildWhichIsA }
              end

            else
              return v489, screen2, findFirstChildWhichIsA
            end
          else
          end
        else
        end
      else
      end
    end

    if v487 then
      return v487.mesa, v487.tela, v487.evento
    else
      return nil, nil, nil
    end
  end

  local function f31()
    task.spawn(function()
      local v494, v495, v496, v497, v498, v499, v500, v501, v502, v503, v504

      if localPlayer.Character then
        do
        end

        localPlayer.Character:FindFirstChild("HumanoidRootPart")
      end

      local humanoidRootPart8

      repeat
        task.wait(0.1)

        local character11
        character11 = localPlayer.Character

        humanoidRootPart8 = character11

        if character11 then
          do
          end

          humanoidRootPart8 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        end
      until humanoidRootPart8

      task.wait(1)
      local v505, v506, getPivot2

      if (f28()) then
        (getgenv()).SouBeastNessaRodada = true
        ;(getgenv()).FarmRodando = false

        f26("System Status", "Beast Mode Detected. Farm Disabled.", 6)
        return
      else
        f26("NexVoid System", "Targets detected. Farm started.", 3)

        while true do
          do
          end

          do
          end

          if (getgenv()).FarmRodando and (getgenv()).NexVoidLigado then
            task.wait(0.2)

            if (getgenv()).EscapouDaPartida then
              break
            else
              if not (f25()) then
              else
                local v507
                v507 = { f30() }

                local v508
                v508 = v507[1]

                local v509
                v509 = v508

                local v510
                v510 = v507[2]

                local v511
                v511 = v507[3]

                if v508 then
                  do
                  end

                  v509 = v510 and v511
                end

                if v509 then
                  getPivot2 = nil

                  if (v508:IsA("Model")) then
                    getPivot2 = v508:GetPivot()
                  else
                    local basePart2
                    basePart2 = v508:FindFirstChildWhichIsA("BasePart")

                    if basePart2 then
                      getPivot2 = basePart2.CFrame
                    end
                  end

                  if getPivot2 then
                    if (f27(getPivot2 * (CFrame.new(0, 3, -3)))) then
                      while true do
                        do
                        end

                        do
                        end

                        if (getgenv()).FarmRodando and not (getgenv()).EscapouDaPartida then
                          if not (f25()) then
                            break
                          else
                            local v512
                            v512 = string.lower(tostring(v510.BrickColor))

                            if (string.find(v512, "green")) then
                              break
                            else
                              local v513
                              v513 = waitForChild

                              waitForChild:FireServer("Input", "Trigger", true, v511)

                              local v514
                              v514 = waitForChild

                              waitForChild:FireServer("Input", "Action", true)

                              local v515
                              v515 = waitForChild

                              waitForChild:FireServer("SetPlayerMinigameResult", true)

                              local character12
                              character12 = localPlayer.Character

                              local v516
                              v516 = character12

                              do
                              end

                              if character12 and character12:FindFirstChild("HumanoidRootPart") then
                                character12.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                              end

                              task.wait(0.1)
                            end
                          end
                        else
                          break
                        end
                      end
                    end
                  end

                else
                  local v517
                  v517 = v2

                  for v518, v519 in v8(v2:GetDescendants()) do
                    if v519.Name == "ExitDoor" then
                      local findFirstChild4
                      findFirstChild4 = v519:FindFirstChild("Light", true)

                      local basePart3
                      basePart3 = findFirstChild4

                      if not findFirstChild4 then
                        local findFirstChild5
                        findFirstChild5 = v519:FindFirstChild("Lock", true)

                        local v520
                        v520 = findFirstChild5

                        do
                        end

                        basePart3 = findFirstChild5 or v519:FindFirstChildWhichIsA("BasePart")
                      end

                      local findFirstChild6
                      findFirstChild6 = v519:FindFirstChild("Event", true)

                      local findFirstChildWhichIsA2
                      findFirstChildWhichIsA2 = findFirstChild6

                      findFirstChildWhichIsA2 = findFirstChild6
                        or v519:FindFirstChildWhichIsA("RemoteEvent", true)

                      local v521
                      v521 = basePart3

                      if basePart3 then
                        local v522
                        v522 = findFirstChildWhichIsA2

                        do
                        end

                        v521 = findFirstChildWhichIsA2 and not (f29(basePart3.Position))
                      end

                      if v521 then
                        f26("Target Locked", "Moving to Exit Door.", 4)

                        if (f27(basePart3.CFrame * (CFrame.new(0, 0, -3)))) then
                          while true do
                            do
                            end

                            do
                            end

                            if (getgenv()).FarmRodando and not (getgenv()).EscapouDaPartida then
                              if not (f25()) then
                                break
                              else
                                local v523
                                v523 = string.lower(tostring(basePart3.BrickColor))

                                if (string.find(v523, "green")) then
                                  break
                                else
                                  local v524
                                  v524 = localPlayer

                                  local findFirstChild7

                                  findFirstChild7 = localPlayer:FindFirstChild(
                                    "ActionProgress", true
                                  )

                                  local v525
                                  v525 = findFirstChild7

                                  do
                                  end

                                  if findFirstChild7 and findFirstChild7:IsA("NumberValue") then
                                    if findFirstChild7.Value >= 0.99 then
                                      break
                                    else
                                      v505 = waitForChild

                                      waitForChild:FireServer(
                                        "Input", "Trigger", true, findFirstChildWhichIsA2
                                      )

                                      v506 = waitForChild
                                      waitForChild:FireServer("Input", "Action", true)
                                      task.wait(0.1)
                                    end
                                  else
                                    v505 = waitForChild

                                    waitForChild:FireServer(
                                      "Input", "Trigger", true, findFirstChildWhichIsA2
                                    )

                                    v506 = waitForChild
                                    waitForChild:FireServer("Input", "Action", true)
                                    task.wait(0.1)
                                  end
                                end
                              end
                            else
                              break
                            end
                          end

                          if (getgenv()).EscapouDaPartida then
                            break
                          else
                            f26("Target Unlocked", "Door opened. Escaping...", 4)
                            task.wait(3)

                            local character13
                            character13 = localPlayer.Character

                            local v526
                            v526 = character13

                            do
                            end

                            if character13 and character13:FindFirstChild("HumanoidRootPart") then
                              local humanoidRootPart9
                              humanoidRootPart9 = character13.HumanoidRootPart

                              local getBoundingBox
                              getBoundingBox = v519:GetBoundingBox()

                              humanoidRootPart9.CFrame = CFrame.new(getBoundingBox.Position)
                              task.wait(0.5)

                              for v527, v528 in v8(v519:GetDescendants()) do
                                local basePart4
                                basePart4 = v528:IsA("BasePart")

                                local v529
                                v529 = basePart4

                                if basePart4 then
                                  do
                                  end

                                  do
                                  end

                                  v529 = v528.Transparency >= 0.8 and not v528.CanCollide
                                end

                                if v529 then
                                  humanoidRootPart9.CFrame = v528.CFrame
                                  task.wait(0.2)

                                  local v530
                                  v530 = localPlayer

                                  if not (localPlayer:FindFirstChild("TempPlayerStatsModule")) then
                                    break
                                  else
                                  end
                                else
                                end
                              end
                            end

                            ;(getgenv()).EscapouDaPartida = true
                            ;(getgenv()).FarmRodando = false

                            f26("System Status", "Successfully escaped. Paused.", 6)
                            break
                          end
                        else
                        end
                      else
                      end
                    else
                    end
                  end

                  if (getgenv()).EscapouDaPartida then
                    break
                  else
                  end
                end
              end
            end
          else
            break
          end
        end

        return
      end
    end)

    return
  end

  local function f32()
    local v531 = replicatedStorage
    local currentMap4 = replicatedStorage:FindFirstChild("CurrentMap")
    local value9 = currentMap4
    local v532, v533, v534, v535, v536, v537

    if currentMap4 then
      do
      end

      do
      end

      value9 = (currentMap4:IsA("ObjectValue")) and currentMap4.Value
    end

    local value10

    if value9 then
      value10 = currentMap4.Value
    end

    if not value10 then
      do
      end

      local findFirstChild8
      findFirstChild8 = workspace:FindFirstChild("ComputerTable", true)

      do
      end

      if findFirstChild8 and findFirstChild8.Parent then
        value10 = findFirstChild8.Parent
      end
    end

    if not value10 then
      do
      end

      local findFirstChild9
      findFirstChild9 = workspace:FindFirstChild("FreezePod", true)

      do
      end

      if findFirstChild9 and findFirstChild9.Parent then
        value10 = findFirstChild9.Parent
      end
    end

    return value10
  end

  local function f33(p33)
    local v538 = p33
    local v539, v540

    if (type(p33)) ~= "table" then
      return nil
    else
      for v541, v542 in v8(p33) do
        if v542.Name == "FreezePod" then
          local findFirstChild10
          findFirstChild10 = v542:FindFirstChild("PodTrigger", true)

          if findFirstChild10 then
            local capturedTorso2
            capturedTorso2 = findFirstChild10:FindFirstChild("CapturedTorso")

            local v543
            v543 = capturedTorso2

            local event2
            event2 = findFirstChild10:FindFirstChild("Event")

            if capturedTorso2 then
              local value11
              value11 = event2

              if event2 then
                do
                end

                do
                end

                value11 = (capturedTorso2:IsA("ObjectValue")) and capturedTorso2.Value
              end

              v543 = value11
            end

            if v543 then
              return event2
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

  task.spawn(function()
    while true do
      if (getgenv()).NexVoidLigado then
        pcall(function()
          local v544 = waitForChild2
          local v545 = waitForChild2 and waitForChild2.Value == true
          local v546, v547, v548, v549

          if v545 then
            local v550
            v550 = not (getgenv()).FarmRodando

            local v551
            v551 = v550

            if v550 then
              do
              end

              do
              end

              v551 = not (getgenv()).EscapouDaPartida and not (getgenv()).SouBeastNessaRodada
            end

            if v551 then
              (getgenv()).FarmRodando = true
              f26("NexVoid System", "Auto Farm initialized. Waiting for round.", 5)
              f31()
            end
          else
            local farmRodando
            farmRodando = (getgenv()).FarmRodando

            local escapouDaPartida
            escapouDaPartida = farmRodando

            if not farmRodando then
              do
              end

              do
              end

              escapouDaPartida = (getgenv()).EscapouDaPartida or (getgenv()).SouBeastNessaRodada
            end

            if escapouDaPartida then
              (getgenv()).FarmRodando = false
              ;(getgenv()).EscapouDaPartida = false
              ;(getgenv()).SouBeastNessaRodada = false

              f26("System Status", "Round ended. Resetting to Standby mode.", 5)

              local character14
              character14 = localPlayer.Character

              local v552
              v552 = character14

              do
              end

              if character14 and character14:FindFirstChild("HumanoidRootPart") then
                character14.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
              end
            end
          end

          return
        end)
      end

      task.wait(1)
    end
  end)

  local v553 = f32
  local v554 = f33

  task.spawn(function()
    local v555 = f32()
    local v556, v557, v558, v559, v560, v561, v562, v563, v564, v565, v566

    while true do
      task.wait(0.05)

      if not (getgenv()).AutoHelpSilent then
      else
        local v567
        v567 = localPlayer

        local tempPlayerStatsModule10
        tempPlayerStatsModule10 = localPlayer:FindFirstChild("TempPlayerStatsModule")

        if not tempPlayerStatsModule10 then
        else
          local health3
          health3 = tempPlayerStatsModule10:FindFirstChild("Health")

          local ragdoll6
          ragdoll6 = tempPlayerStatsModule10:FindFirstChild("Ragdoll")

          local captured7
          captured7 = tempPlayerStatsModule10:FindFirstChild("Captured")

          do
          end

          if health3 and health3.Value <= 0 then
          else
            do
            end

            if ragdoll6 and ragdoll6.Value then
            else
              do
              end

              if captured7 and captured7.Value then
              else
                if not v555 then
                  v555 = f32()
                else
                  local v568
                  v568 = players

                  for v569, v570 in v8(players:GetPlayers()) do
                    if v570 == localPlayer then
                    else
                      local tempPlayerStatsModule11
                      tempPlayerStatsModule11 = v570:FindFirstChild("TempPlayerStatsModule")

                      local v571
                      v571 = tempPlayerStatsModule11

                      do
                      end

                      local captured8

                      captured8 = tempPlayerStatsModule11
                        and tempPlayerStatsModule11:FindFirstChild("Captured")

                      local value12
                      value12 = captured8

                      if captured8 then
                        do
                        end

                        do
                        end

                        value12 = (captured8:IsA("BoolValue")) and captured8.Value
                      end

                      if value12 then
                        local v572
                        v572 = f33(v555:GetChildren())

                        if not v572 then
                        else
                          do
                          end

                          local autoHelpSilent
                          autoHelpSilent = captured8.Value and (getgenv()).AutoHelpSilent

                          repeat
                            task.wait(0.05)

                            local v573
                            v573 = waitForChild

                            waitForChild:FireServer("Input", "Trigger", true, v572)

                            local v574
                            v574 = waitForChild

                            waitForChild:FireServer("Input", "Action", true)

                            do
                            end

                            do
                            end

                            local v575
                            v575 = not (captured8.Value and (getgenv()).AutoHelpSilent)

                            v564 = v575

                            if not v575 then
                              local value13
                              value13 = ragdoll6.Value

                              local value14
                              value14 = value13

                              if not value13 then
                                do
                                end

                                do
                                end

                                value14 = captured7.Value or health3.Value <= 0
                              end

                              v564 = value14
                            end
                          until v564

                          break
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
    end
  end)

  return
end
