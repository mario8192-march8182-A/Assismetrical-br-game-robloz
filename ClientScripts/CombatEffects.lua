--[[
	CombatEffects.lua
	Efeitos visuais e de áudio para combate
]]

local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Constants = require(ReplicatedStorage:WaitForChild("Constants"))
local WeaponData = require(ReplicatedStorage:WaitForChild("WeaponData"))

local CombatEffects = {}

-- Reproduzir som de ataque
function CombatEffects:PlayAttackSound(weaponName)
	local weapon = WeaponData.Weapons[weaponName]
	if not weapon then return end
	
	local sound = Instance.new("Sound")
	sound.SoundId = Constants.Sounds.SWORD_SWING
	sound.Volume = 0.5
	sound.Parent = workspace
	
	sound:Play()
	game:GetService("Debris"):AddItem(sound, 2)
end

-- Reproduzir som de crítico
function CombatEffects:PlayCriticalSound()
	local sound = Instance.new("Sound")
	sound.SoundId = Constants.Sounds.CRITICAL_HIT
	sound.Volume = 0.7
	sound.Parent = workspace
	
	sound:Play()
	game:GetService("Debris"):AddItem(sound, 2)
end

-- Reproduzir som de dano ao jogador
function CombatEffects:PlayPlayerDamageSound()
	local sound = Instance.new("Sound")
	sound.SoundId = Constants.Sounds.PLAYER_DAMAGE
	sound.Volume = 0.6
	sound.Parent = workspace
	
	sound:Play()
	game:GetService("Debris"):AddItem(sound, 2)
end

-- Reproduzir som de efeito de congelamento
function CombatEffects:PlayFreezeSound()
	local sound = Instance.new("Sound")
	sound.SoundId = Constants.Sounds.FREEZE_EFFECT
	sound.Volume = 0.5
	sound.Parent = workspace
	
	sound:Play()
	game:GetService("Debris"):AddItem(sound, 2)
end

-- Criar explosão visual
function CombatEffects:CreateExplosion(position, size, color)
	local explosion = Instance.new("Part")
	explosion.Shape = Enum.PartType.Ball
	explosion.Size = Vector3.new(1, 1, 1)
	explosion.Color = color
	explosion.CanCollide = false
	explosion.CFrame = CFrame.new(position)
	explosion.TopSurface = Enum.SurfaceType.Smooth
	explosion.BottomSurface = Enum.SurfaceType.Smooth
	explosion.Parent = workspace
	
	-- Animar expansão
	for i = 1, size do
		explosion.Size = Vector3.new(i, i, i)
		explosion.Transparency = i / size
		task.wait(0.02)
	end
	
	explosion:Destroy()
end

-- Criar rastro de movimento
function CombatEffects:CreateMotionTrail(character, weaponName)
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end
	
	local weapon = WeaponData.Weapons[weaponName]
	
	-- Criar múltiplas partes de rastro
	for i = 1, 5 do
		local trail = Instance.new("Part")
		trail.Shape = Enum.PartType.Block
		trail.Size = Vector3.new(0.5, 0.5, 0.5)
		trail.Color = weapon.Color
		trail.CanCollide = false
		trail.CFrame = humanoidRootPart.CFrame
		trail.TopSurface = Enum.SurfaceType.Smooth
		trail.BottomSurface = Enum.SurfaceType.Smooth
		trail.Parent = workspace
		
		-- Animar desaparecimento
		task.spawn(function()
			for t = 0, 1, 0.1 do
				trail.Transparency = t
				task.wait(0.02)
			end
			trail:Destroy()
		end)
		
		task.wait(0.02)
	end
end

-- Criar aura ao redor do personagem
function CombatEffects:CreateAura(character, color, duration)
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end
	
	local aura = Instance.new("Part")
	aura.Shape = Enum.PartType.Ball
	aura.Size = Vector3.new(4, 4, 4)
	aura.Color = color
	aura.Material = Enum.Material.Neon
	aura.CanCollide = false
	aura.CFrame = humanoidRootPart.CFrame
	aura.TopSurface = Enum.SurfaceType.Smooth
	aura.BottomSurface = Enum.SurfaceType.Smooth
	aura.Transparency = 0.5
	aura.Parent = workspace
	
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = humanoidRootPart
	weld.Part1 = aura
	weld.Parent = aura
	
	-- Remover após duração
	task.wait(duration)
	aura:Destroy()
end

-- Criar flashbang visual (para atordoamento)
function CombatEffects:PlayFlashbang()
	local screenGui = Instance.new("ScreenGui")
	screenGui.ResetOnSpawn = false
	screenGui.Parent = game.Players.LocalPlayer.PlayerGui
	
	local whiteFrame = Instance.new("Frame")
	whiteFrame.Size = UDim2.new(1, 0, 1, 0)
	whiteFrame.BackgroundColor3 = Color3.new(1, 1, 1)
	whiteFrame.BorderSizePixel = 0
	whiteFrame.Parent = screenGui
	
	-- Fade out do branco
	for i = 0, 1, 0.05 do
		whiteFrame.BackgroundTransparency = i
		task.wait(0.05)
	end
	
	screenGui:Destroy()
end

-- Ativar "bullet time" leve
function CombatEffects:ActivateBulletTime(duration)
	local originalTimeScale = game:GetService("RunService").HeartbeatInterval
	
	-- Diminuir velocidade do jogo levemente
	task.wait(duration * 0.5)
	
	-- Voltar ao normal
end

return CombatEffects