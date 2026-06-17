--[[
	WeaponHandler.lua
	Script servidor para gerenciar armas e ataques
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")

local WeaponData = require(ReplicatedStorage:WaitForChild("WeaponData"))
local Constants = require(ReplicatedStorage:WaitForChild("Constants"))

-- Variables para rastrear cooldowns
local playerAttackCooldowns = {}
local playerWeapons = {}
local playerStats = {}

local WeaponHandler = {}

-- Inicializar um novo jogador
local function initializePlayer(player)
	playerAttackCooldowns[player.UserId] = {}
	playerWeapons[player.UserId] = "EspadaPesada" -- arma padrão
	playerStats[player.UserId] = {
		Health = WeaponData.GlobalSettings.MaxHealth,
		MaxHealth = WeaponData.GlobalSettings.MaxHealth,
		Effects = {}
	}
end

-- Verificar se o ataque está no cooldown
local function isOnCooldown(playerId, weaponName)
	local cooldowns = playerAttackCooldowns[playerId]
	if not cooldowns then return false end
	
	if cooldowns[weaponName] and tick() < cooldowns[weaponName] then
		return true
	end
	
	return false
end

-- Definir cooldown de ataque
local function setCooldown(playerId, weaponName)
	local weapon = WeaponData.Weapons[weaponName]
	if not weapon then return end
	
	if not playerAttackCooldowns[playerId] then
		playerAttackCooldowns[playerId] = {}
	end
	
	playerAttackCooldowns[playerId][weaponName] = tick() + weapon.AttackSpeed
end

-- Calcular dano com crítico
local function calculateDamage(weaponName)
	local weapon = WeaponData.Weapons[weaponName]
	if not weapon then return 0 end
	
	local baseDamage = weapon.Damage
	
	-- Verificar crítico
	if math.random() < weapon.CritChance then
		return baseDamage * weapon.CritMultiplier, true
	end
	
	return baseDamage, false
end

-- Tratar ataque de jogador
local function handlePlayerAttack(player, targetCharacter, weaponName)
	local playerId = player.UserId
	
	-- Verificar cooldown
	if isOnCooldown(playerId, weaponName) then
		return false, "Em cooldown"
	end
	
	-- Verificar se alvo existe
	if not targetCharacter or not targetCharacter:FindFirstChild("Humanoid") then
		return false, "Alvo inválido"
	end
	
	-- Calcular dano
	local damage, isCritical = calculateDamage(weaponName)
	
	-- Aplicar dano ao alvo
	targetCharacter.Humanoid:TakeDamage(damage)
	
	-- Aplicar knockback
	local weapon = WeaponData.Weapons[weaponName]
	local knockback = weapon.Knockback
	
	if targetCharacter:FindFirstChild("HumanoidRootPart") then
		local direction = (targetCharacter.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Unit
		local bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Velocity = direction * knockback
		bodyVelocity.Parent = targetCharacter.HumanoidRootPart
		game:GetService("Debris"):AddItem(bodyVelocity, 0.1)
	end
	
	-- Aplicar efeito especial se houver
	if weapon.Effect then
		applyEffect(targetCharacter, weapon.Effect, weapon.EffectDuration)
	end
	
	-- Definir cooldown
	setCooldown(playerId, weaponName)
	
	-- Retornar informações do ataque
	return true, {
		Damage = damage,
		IsCritical = isCritical,
		Weapon = weaponName,
		Target = targetCharacter.Name
	}
end

-- Aplicar efeito ao alvo
function applyEffect(character, effectName, duration)
	local effect = WeaponData.Effects[effectName]
	if not effect then return end
	
	if effectName == "Freeze" then
		-- Congelar movimento
		if character:FindFirstChild("Humanoid") then
			character.Humanoid.WalkSpeed = 0
			
			-- Restaurar velocidade após duração
			task.wait(duration)
			if character and character:FindFirstChild("Humanoid") then
				character.Humanoid.WalkSpeed = 16
			end
		end
	elseif effectName == "Burn" or effectName == "Poison" then
		-- Aplicar dano ao longo do tempo
		local tickCount = 0
		local tickInterval = 0.5
		local maxTicks = math.floor(duration / tickInterval)
		
		task.spawn(function()
			while tickCount < maxTicks and character and character:FindFirstChild("Humanoid") do
				character.Humanoid:TakeDamage(effect.DamagePerSecond * tickInterval)
				tickCount = tickCount + 1
				task.wait(tickInterval)
			end
		end)
	end
end

-- Trocar arma do jogador
local function changePlayerWeapon(player, weaponName)
	if not WeaponData.Weapons[weaponName] then
		return false, "Arma não existe"
	end
	
	playerWeapons[player.UserId] = weaponName
	return true, "Arma trocada: " .. WeaponData.Weapons[weaponName].Name
end

-- Obter arma atual do jogador
local function getPlayerWeapon(player)
	return playerWeapons[player.UserId] or "EspadaPesada"
end

-- Quando um jogador entra no jogo
Players.PlayerAdded:Connect(function(player)
	initializePlayer(player)
	print("Jogador " .. player.Name .. " inicializado")
end)

-- Quando um jogador sai do jogo
Players.PlayerRemoving:Connect(function(player)
	playerAttackCooldowns[player.UserId] = nil
	playerWeapons[player.UserId] = nil
	playerStats[player.UserId] = nil
end)

-- Exportar funções
WeaponHandler.handlePlayerAttack = handlePlayerAttack
WeaponHandler.changePlayerWeapon = changePlayerWeapon
WeaponHandler.getPlayerWeapon = getPlayerWeapon
WeaponHandler.applyEffect = applyEffect

return WeaponHandler