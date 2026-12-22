if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- config

hitsoundid = 7654404889
dist = 0.5


-- script

print("fnb autoplay executed")

side = 1

local UserInputService = game:GetService("UserInputService")


UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
	if gameProcessedEvent then return end
	
	if input.KeyCode == Enum.KeyCode.X then
		side = 1
        game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "LEFT SIDE",
                Text = "LEFT SIDE"
        })
	end
    if input.KeyCode == Enum.KeyCode.C then
        side = 2
        game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "RIGHT SIDE",
                Text = "RIGHT SIDE"
        })

	end
end)


game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "AUTOPLAYER",
        Text = "X = LEFT, C = RIGHT"
})

        
while true do
    if side == 1 then
        ks = game:GetService("Players").LocalPlayer.PlayerGui.Main.MatchFrame.KeySync1
    elseif side == 2 then
        ks = game:GetService("Players").LocalPlayer.PlayerGui.Main.MatchFrame.KeySync2
    end
    
    if ks ~= nil then
        liney = ks.JudgmentLine.Position.Y.Scale
        local animation = nil
        local animationTrack = nil

        for _,arrowNum in ipairs({1,2,3,4}) do
            arrowName = "Arrow" .. tostring(arrowNum)
            arrow = ks:FindFirstChild(arrowName)
            for _,v in arrow.Notes:GetChildren() do
                sc = v.Position.Y.Scale
                if sc ~= nil then
                    if math.abs(sc - liney) < dist + math.random()/2 then
                        local args = {
                            {
                                v.Name,
                                v:GetAttribute("T") -- time
                            },
                            0,
                            arrowNum -- arrownum
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Notes"):FireServer(unpack(args))
                        v:Destroy()
                        
                        
                        for i, wow in next, game.Players.LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks() do
                            wow:Stop()
                        end

                        local animation = game:GetService("ReplicatedStorage").Animations.Boyfriend.Notes:FindFirstChild("Side"..tostring(side))
                        local animationTrack = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(animation)
                        
                        animationTrack:Play()
                        animationTrack:AdjustSpeed(0)
                        animationTrack.TimePosition = arrowNum-1

                    end
                end
            end
        end
    end
    task.wait()
end
