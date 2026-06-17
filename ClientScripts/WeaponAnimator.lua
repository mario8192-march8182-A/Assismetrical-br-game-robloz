--[[
	WeaponAnimator.lua
	Script cliente para animar armas e efeitos visuais
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local WeaponData = require(ReplicatedStorage:WaitForChild("WeaponData"))
local Constants = require(ReplicatedStorage:WaitForChild("Constants"))

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local WeaponAnimator = {}

-- Tabela de IDs de animação (você precisa substituir pelos IDs reais)
local AnimationIds = {
	HeavySwordAttack = "rbxassetid://0000000001",
	DaggerAttack = "rbxassetid://0000000002",
	BowAttack = "rbxassetid://0000000003",
	AxeAttack = "rbxassetid://0000000004",
	HammerAttack = "rbxassetid://0000000005"
}

-- Armazenar animações carregadas
local loadedAnimations = {}

-- Carregar animação
local function loadAnimation(animationName)
	if loadedAnimations[animationName] then
		return loadedAnimations[animationName]
	end
	
	local animationId = AnimationIds[animationName]
	if not animationId then
		print("Animação não encontrada: " .. animationName)
		return nil
	end
	
	local animation = Instance.new("Animation")
	animation.AnimationId = animationId
	
	local track = humanoid:LoadAnimation(animation)
	loadedAnimations[animationName] = track
	
	return track
end

-- Reproduzir animação de ataque
function WeaponAnimator:PlayAttackAnimation(weaponName)
	local weapon = WeaponData.Weapons[weaponName]
	if not weapon or not weapon.Animation then
		return
	end
	
	local track = loadAnimation(weapon.Animation)
	if track then
		track:Play()
		return track
	end
end

-- Criar efeito de número de dano
function WeaponAnimator:CreateDamageNumber(position, damage, isCritical)
	local textLabel = Instance.new("TextLabel")
	textLabel.Name = "DamageNumber"
	textLabel.Size = UDim2.new(0, 100, 0, 50)
	textLabel.Position = UDim2.new(0, position.X, 0, position.Y)
	textLabel.BackgroundTransparency = 1
	textLabel.TextScaled = true
	textLabel.Font = Enum.Font.GothamBold
	
	-- Texto e cor baseado em crítico
	if isCritical then
		textLabel.Text = damage .. "!"
		textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
	else
		textLabel.Text = damage
		textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
	
	textLabel.Parent = game.Players.LocalPlayer.PlayerGui:FindFirstChild("DamageGui") or
		Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
	
	-- Animar número flutuante
	local startTime = tick()
	local duration = Constants.Time.DAMAGE_NUMBER_DURATION
	
	task.spawn(function()
		while tick() - startTime < duration and textLabel.Parent do
			local progress = (tick() - startTime) / duration
			textLabel.Position = textLabel.Position + UDim2.new(0, 0, 0, -50 * game:GetService("RunService").Heartbeat:Wait() / (1/60))
			textLabel.TextTransparency = progress
			task.wait()
		end
		textLabel:Destroy()
	end)
end

-- Criar efeito de partícula
function WeaponAnimator:CreateParticleEffect(position, effectName, color)
	local attachment = Instance.new("Attachment")
	attachment.Parent = character:FindFirstChild("HumanoidRootPart")
	
	local particle = Instance.new("ParticleEmitter")
	particle.Parent = attachment
	particle.Color = ColorSequence.new(color)
	particle.Rate = 50
	particle.Lifetime = NumberRange.new(0.5, 1)
	particle.Speed = NumberRange.new(20, 40)
	
	-- Parar emissão após um tempo
	task.wait(0.2)
	particle.Enabled = false
	
	game:GetService("Debris"):AddItem(attachment, 1)
end

-- Animar arma aparecendo/desaparecendo
function WeaponAnimator:PlayWeaponSwitch(weaponName)
	local weapon = WeaponData.Weapons[weaponName]
	
	-- Efeito visual de mudança de arma
	print("Equipando: " .. weapon.Name)
	
	-- Você pode adicionar efeitos visuais aqui
	-- Por exemplo, fade out/fade in da arma
end

-- Animar congelamento
function WeaponAnimator:PlayFreezeEffect(character)
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end
	
	-- Mudar cor do personagem para azul
	for _, part in pairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Color = Color3.fromRGB(173, 216, 230)
		end
	end
	
	-- Criar efeito de partícula de gelo
	self:CreateParticleEffect(humanoidRootPart.Position, "Freeze", Color3.fromRGB(173, 216, 230))
end

-- Animar queimadura
function WeaponAnimator:PlayBurnEffect(character)
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end
	
	-- Criar efeito de fogo
	self:CreateParticleEffect(humanoidRootPart.Position, "Burn", Color3.fromRGB(255, 100, 0))
end

-- Toque de câmera ao ataque crítico
function WeaponAnimator:CriticalHitShake()
	local camera = workspace.CurrentCamera
	local originalCFrame = camera.CFrame
	
	for i = 1, 3 do
		camera.CFrame = originalCFrame * CFrame.new(math.random(-2, 2)/10, math.random(-2, 2)/10, 0)
		task.wait(0.05)
	end
	
	camera.CFrame = originalCFrame
end

return WeaponAnimator