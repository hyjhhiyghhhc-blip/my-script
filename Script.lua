-- Utopia BlockSpin Elite v9.4
-- DEMO UI ONLY

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "UtopiaDemo"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(620,400)
main.Position = UDim2.new(.5,-310,.5,-200)
main.BackgroundColor3 = Color3.fromRGB(8,8,14)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,14)

local outline = Instance.new("UIStroke",main)
outline.Thickness = 3

task.spawn(function()
	while main.Parent do
		for _,c in ipairs({
			Color3.fromRGB(0,255,255),
			Color3.fromRGB(180,0,255),
			Color3.fromRGB(255,0,180),
			Color3.fromRGB(255,220,0)
		}) do
			TweenService:Create(
				outline,
				TweenInfo.new(.5),
				{Color=c}
			):Play()
			task.wait(.5)
		end
	end
end)

local title = Instance.new("TextLabel",main)
title.BackgroundTransparency = 1
title.Position = UDim
