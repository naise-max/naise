local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ContentProvider = game:GetService("ContentProvider")

local localPlayer = Players.LocalPlayer

-- Fungsi untuk membuat efek sebelum kick
local function kickDenganEfek(pesan)
	if not localPlayer then return end

	local playerGui = localPlayer:WaitForChild("PlayerGui")

	-- 1. Buat layar hitam (ScreenGui)
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "KickEffectGui"
	screenGui.IgnoreGuiInset = true
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999 -- Memastikan layar hitam menutupi semua UI lain
	screenGui.Parent = playerGui

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 1, 0)
	frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	frame.BackgroundTransparency = 1
	frame.Parent = screenGui

	-- 2. Buat dan muat suara terlebih dahulu agar tidak delay
	local sound = Instance.new("Sound")
	sound.SoundId = "rbxassetid://2958525572"
	sound.Volume = 1.5 -- Bisa diatur antara 0 sampai 10
	sound.Parent = screenGui

	ContentProvider:PreloadAsync({sound})
	sound:Play()

	-- 3. Animasi layar perlahan menjadi gelap (1.5 detik)
	local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local tween = TweenService:Create(frame, tweenInfo, {BackgroundTransparency = 0})
	tween:Play()

	-- Tunggu animasi selesai, lalu kick
	tween.Completed:Wait()
	task.wait(0.3)

	localPlayer:Kick(pesan)
end

-- Panggil fungsinya
kickDenganEfek("\n\nMANTAP BRO.\nKamu telah dikeluarkan karena pakai auto refund.")
