--[[
	WeaponData.lua
	Define as características de cada arma no kit assimétrico
]]

local WeaponData = {}

WeaponData.Weapons = {
	["EspadaPesada"] = {
		Name = "Espada Pesada",
		Damage = 35,
		AttackSpeed = 1.5, -- segundos entre ataques
		Range = 5,
		CritChance = 0.1, -- 10%
		CritMultiplier = 1.5,
		Knockback = 20,
		Description = "Uma espada pesada que causa alto dano, mas ataque lento",
		Color = Color3.fromRGB(100, 100, 100),
		Animation = "HeavySwordAttack"
	},
	
	["AdagaRápida"] = {
		Name = "Adaga Rápida",
		Damage = 12,
		AttackSpeed = 0.4, -- ataque muito rápido
		Range = 3,
		CritChance = 0.25, -- 25%
		CritMultiplier = 1.3,
		Knockback = 5,
		Description = "Uma adaga veloz com ataques rápidos e críticos frequentes",
		Color = Color3.fromRGB(200, 200, 200),
		Animation = "DaggerAttack"
	},
	
	["ArcoFlecha"] = {
		Name = "Arco e Flecha",
		Damage = 25,
		AttackSpeed = 0.8,
		Range = 50, -- maior alcance
		CritChance = 0.15,
		CritMultiplier = 2.0,
		Knockback = 10,
		Description = "Projétil de longo alcance com dano crítico elevado",
		Color = Color3.fromRGB(139, 69, 19),
		Animation = "BowAttack",
		IsProjectile = true,
		ProjectileSpeed = 100
	},
	
	["Machado"] = {
		Name = "Machado",
		Damage = 40,
		AttackSpeed = 2.0,
		Range = 6,
		CritChance = 0.3, -- 30%
		CritMultiplier = 1.8,
		Knockback = 30,
		Description = "Um machado letal com alto dano crítico, mas muito lento",
		Color = Color3.fromRGB(139, 0, 0),
		Animation = "AxeAttack",
		AbilityName = "CriticalStrike",
		AbilityCooldown = 5
	},
	
	["MartelloGelo"] = {
		Name = "Martelo de Gelo",
		Damage = 30,
		AttackSpeed = 1.8,
		Range = 7,
		CritChance = 0.05,
		CritMultiplier = 1.2,
		Knockback = 25,
		Description = "Um martelo que congela inimigos ao impacto",
		Color = Color3.fromRGB(173, 216, 230),
		Animation = "HammerAttack",
		Effect = "Freeze",
		EffectDuration = 2.5
	}
}

-- Configurações globais
WeaponData.GlobalSettings = {
	MaxHealth = 100,
	HealthRegenRate = 0.5, -- HP por segundo
	DefaultAttackRange = 5,
	CriticalTextColor = Color3.fromRGB(255, 0, 0), -- Vermelho para crítico
	NormalDamageColor = Color3.fromRGB(255, 255, 255), -- Branco para dano normal
}

-- Efeitos especiais
WeaponData.Effects = {
	["Freeze"] = {
		Duration = 2.5,
		SlowMultiplier = 0.3, -- 30% de velocidade normal
		Color = Color3.fromRGB(100, 200, 255)
	},
	["Burn"] = {
		Duration = 3,
		DamagePerSecond = 5,
		Color = Color3.fromRGB(255, 100, 0)
	},
	["Poison"] = {
		Duration = 5,
		DamagePerSecond = 3,
		Color = Color3.fromRGB(0, 200, 0)
	}
}

return WeaponData