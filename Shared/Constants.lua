--[[
	Constants.lua
	Constantes globais para o kit assimétrico
]]

local Constants = {}

-- Constantes de eventos
Constants.Events = {
	PLAYER_ATTACK = "PlayerAttack",
	PLAYER_HIT = "PlayerHit",
	APPLY_DAMAGE = "ApplyDamage",
	APPLY_EFFECT = "ApplyEffect",
	UPDATE_HEALTH = "UpdateHealth",
	WEAPON_CHANGE = "WeaponChange",
	ABILITY_USED = "AbilityUsed",
	CRITICAL_HIT = "CriticalHit"
}

-- Constantes de tags
Constants.Tags = {
	PLAYER = "Player",
	ENEMY = "Enemy",
	WEAPON = "Weapon",
	PROJECTILE = "Projectile",
	INVULNERABLE = "Invulnerable"
}

-- Constantes de estados
Constants.States = {
	IDLE = "Idle",
	ATTACKING = "Attacking",
	FROZEN = "Frozen",
	DEAD = "Dead",
	STUNNED = "Stunned"
}

-- Constantes de debug
Constants.Debug = {
	ENABLED = true,
	SHOW_DAMAGE_NUMBERS = true,
	SHOW_HITBOXES = false,
	SHOW_RANGES = false
}

-- Constantes de física
Constants.Physics = {
	GRAVITY = 196.2,
	DEFAULT_FRICTION = 0.7,
	DEFAULT_ELASTICITY = 0.3
}

-- Constantes de tempo
Constants.Time = {
	DAMAGE_NUMBER_DURATION = 1.5,
	EFFECT_UPDATE_INTERVAL = 0.1,
	NETWORK_UPDATE_INTERVAL = 0.05
}

-- Constantes de som
Constants.Sounds = {
	SWORD_SWING = "rbxassetid://12345678",
	CRITICAL_HIT = "rbxassetid://87654321",
	FREEZE_EFFECT = "rbxassetid://11111111",
	PLAYER_DAMAGE = "rbxassetid://22222222"
}

return Constants