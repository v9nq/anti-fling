-- LocalScript inside StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local noclip = false

local hitbox = workspace:WaitForChild("NoClipZone")

-- Noclip function
RunService.Stepped:Connect(function()
	if noclip then
		for _, part in pairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

-- Function to check if player is in the hitbox
local function checkHitbox()
	local connection
	connection = RunService.Heartbeat:Connect(function()
		if character and humanoidRootPart then
			if (humanoidRootPart.Position - hitbox.Position).Magnitude <= (hitbox.Size.Magnitude / 2) then
				noclip = true
			else
				noclip = false
			end
		end
	end)
end

-- Watch for character respawn
player.CharacterAdded:Connect(function(char)
	character = char
	humanoidRootPart = character:WaitForChild("HumanoidRootPart")
	checkHitbox()
end)

-- Start checking
checkHitbox()
