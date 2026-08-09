if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- config
local useDisplayNames = true

-- script
local ws = game:GetService("Workspace")

game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "hESP",
		Text = "EXECUTED."
})


local mm2experimental = false
if (game.PlaceId == 142823291) then
    mm2experimental = true
    useDisplayNames = false
    game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = ":D MM2 DETECTED [hESP]",
		Text = "SHERRIF & MURDERER ESP ENABLED"
    })
end
while true do

    local getPlayers = game:GetService("Players"):GetPlayers()

    for i, v in pairs(getPlayers) do
        if v.Character then
            local foundESP = v.Character:FindFirstChild("ESP")
            while foundESP ~= nil do  
                foundESP:Destroy()
                foundESP = nil
                local foundESP = v.Character:FindFirstChild("ESP")
            end
        end
        
    end

    -- create

    for i, v in pairs(getPlayers) do
        if v ~= game.Players.LocalPlayer then
            local ESP = Instance.new("Highlight")
            ESP.Name = "ESP"
            ESP.FillTransparency = 0.8
            if v.Team then
                ESP.FillColor = v.Team.TeamColor.Color
                ESP.OutlineColor = v.Team.TeamColor.Color
            else
                ESP.FillColor = Color3.fromRGB(255, 255, 255)
                ESP.OutlineColor = Color3.fromRGB(255, 255, 255)
            end

            ESP.Parent = v.Character


            local nameColour = Color3.fromRGB(255,255,255)
            if v.Team then
                nameColour = v.TeamColor.Color
            end

            if mm2experimental == true then
                pcall( function ()
                local bp = v:FindFirstChild("Backpack")
                local pws = ws:FindFirstChild(v.Name)
                if bp ~= nil then
                    if bp:FindFirstChild("Knife") ~= nil then
                        ESP.FillColor = Color3.fromRGB(255, 0, 0)
                        ESP.OutlineColor = Color3.fromRGB(255, 0, 0)
                        nameColour = Color3.fromRGB(255, 0, 0)
                    end
                    if bp:FindFirstChild("Gun") ~= nil then
                        ESP.FillColor = Color3.fromRGB(0, 0, 255)
                        ESP.OutlineColor = Color3.fromRGB(0, 0, 255)
                        nameColour = Color3.fromRGB(0, 0, 255)
                    end
                end
                if pws ~= nil then
                    if pws:FindFirstChild("Knife") ~= nil then
                        ESP.FillColor = Color3.fromRGB(255, 0, 0)
                        ESP.OutlineColor = Color3.fromRGB(255, 0, 0)
                        nameColour = Color3.fromRGB(255, 0, 0)
                    end
                    if pws:FindFirstChild("Gun") ~= nil then
                        ESP.FillColor = Color3.fromRGB(0, 0, 255)
                        ESP.OutlineColor = Color3.fromRGB(0, 0, 255)
                        nameColour = Color3.fromRGB(0, 0, 255)
                    end
                end
                end)
            end


            local nameGUI = game:GetService('CoreGui'):FindFirstChild(v.Name .. " espscriptlol")
            if nameGUI then
                nameGUI:Destroy()
                nameGUI = nil
            end
            local folder = Instance.new('Folder',game:GetService('CoreGui'))
            folder.Name = v.Name .. " espscriptlol"
            if v.Character then
                if v.Character:FindFirstChild('Head') then
                    local gui = Instance.new('BillboardGui',folder)
                    gui.Adornee = v.Character.Head
                    gui.AlwaysOnTop = true
                    gui.LightInfluence = 0
                    gui.Size = UDim2.new(10,0,2,0)
                    gui.StudsOffset=Vector3.new(0,3,0)
                    local text = Instance.new('TextLabel',gui)
                    text.BackgroundTransparency = 1
                    text.TextColor3 = nameColour
                    text.BorderSizePixel = 2
                    text.Size = UDim2.new(1,0,1,0)
                    text.TextScaled = false
                    if useDisplayNames == true then
                        text.Text = v.DisplayName
                    else
                        text.Text = v.Name
                    end
                    text.TextSize = 16
                    text.TextYAlignment = Enum.TextYAlignment.Top
                    text.Font = Enum.Font.SourceSansBold
                end
            end

            
                    
        end

        
    end
    task.wait(1)
end

