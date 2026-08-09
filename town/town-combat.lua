if not game:IsLoaded() then
    game.Loaded:Wait()
end

local me = game:GetService("Players").LocalPlayer
local UserInputService = game:GetService("UserInputService")

function applyGunMods()

    for _, Module in next, getgc(true) do
        if type(Module) == "table" and rawget(Module, "waittime") then
            Module.AimSpeed = 0.01
            Module.maxammo = math.huge
            Module.ReloadSpeed = 0.1
            Module.auto = true
            Module.waittime = 0.06
            Module.scatter = 99
            Module.GunRecoil = 0
            Module.GunRecoilX = 0
        end
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
	if gameProcessedEvent then return end
	
	if input.KeyCode == Enum.KeyCode.K then
		applyGunMods()
        game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "TOWN-COMBAT",
                Text = "APPLIED GUN MODS TO INVENTORY"
        })
	end
end)


game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "TOWN-COMBAT",
		Text = "EXECUTED. PRESS K TO MOD INVENTORY"
})
