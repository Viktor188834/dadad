local g = loadstring(game:HttpGet("https://raw.githubusercontent.com/Viktor188834/gui/refs/heads/main/gui.lua"))()

local w = g.CreateWindow("")

local s = w.Section("auto")

local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local target = nil

local Ons = {}
for i=1, 999 do
	Ons[i] = false
end

plr.CharacterAdded:Connect(function(newchar)
	char = newchar
	hrp = newchar:WaitForChild("HumanoidRootPart")
end)

s.PlayerSelect("l", "Target", function(plr)
	target = plr
end)

s.Slide("l", "Teleport Back", function()
	Ons[2] = true
end, function()
	Ons[2] = false
end)

s.Slide("l", "Teleport", function()
	Ons[1] = true
	repeat
		if hrp and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
			if Ons[2] == true then
				hrp.CFrame = target.Character:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 0, 6)
			else
				hrp.CFrame = target.Character:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 0, -6)
			end
		end
		game:GetService("RunService").Heartbeat:Wait()
	until Ons[1] == false
end, function()
	Ons[1] = false
end)
