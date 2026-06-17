--[[
	InputHandler.lua
	Script cliente para gerenciar entrada do jogador
]]

local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local WeaponData = require(ReplicatedStorage:WaitForChild("WeaponData"))
local Constants = require(ReplicatedStorage:WaitForChild("Constants"))

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Variáveis de estado
local selectedWeapon = "EspadaPesada"
local isAttacking = false
local lastAttackTime = 0

local InputHandler = {}

-- Função para realizar ataque
local function performAttack()
	if isAttacking then return end
	
	local weapon = WeaponData.Weapons[selectedWeapon]
	if not weapon then return end
	
	-- Verificar cooldown local (feedback visual rápido)
	local currentTime = tick()
	if currentTime - lastAttackTime < weapon.AttackSpeed then
		return
	end
	
	isAttacking = true
	lastAttackTime = currentTime
	
	-- Aqui você enviaria um RemoteEvent para o servidor
	-- Exemplo: AttackEvent:FireServer(selectedWeapon, mouse.Target)
	
	print("Ataque realizado com: " .. weapon.Name)
	
	isAttacking = false
end

-- Função para trocar arma
local function switchWeapon(weaponIndex)
	local weapons = {}
	for weaponName, _ in pairs(WeaponData.Weapons) do
		table.insert(weapons, weaponName)
	end
	
	if weaponIndex > 0 and weaponIndex <= #weapons then
		selectedWeapon = weapons[weaponIndex]
		local weapon = WeaponData.Weapons[selectedWeapon]
		print("Arma trocada para: " .. weapon.Name)
		
		-- Aqui você enviaria um RemoteEvent para o servidor
		-- Exemplo: ChangeWeaponEvent:FireServer(selectedWeapon)
	end
end

-- Configurar input
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	-- Ataque com Mouse1 (clique esquerdo)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		performAttack()
	end
	
	-- Trocar arma com números 1-5
	if input.UserInputType == Enum.UserInputType.Keyboard then
		local keyCode = input.KeyCode
		
		if keyCode == Enum.KeyCode.One then
			switchWeapon(1)
		elseif keyCode == Enum.KeyCode.Two then
			switchWeapon(2)
		elseif keyCode == Enum.KeyCode.Three then
			switchWeapon(3)
		elseif keyCode == Enum.KeyCode.Four then
			switchWeapon(4)
		elseif keyCode == Enum.KeyCode.Five then
			switchWeapon(5)
		end
	end
end)

-- Mostrar informações da arma selecionada
local function displayWeaponInfo()
	local weapon = WeaponData.Weapons[selectedWeapon]
	if not weapon then return end
	
	print("=== " .. weapon.Name .. " ===")
	print("Dano: " .. weapon.Damage)
	print("Velocidade de Ataque: " .. weapon.AttackSpeed .. "s")
	print("Alcance: " .. weapon.Range)
	print("Chance de Crítico: " .. (weapon.CritChance * 100) .. "%")
	print("Descrição: " .. weapon.Description)
end

-- Exportar funções
InputHandler.performAttack = performAttack
InputHandler.switchWeapon = switchWeapon
InputHandler.displayWeaponInfo = displayWeaponInfo
InputHandler.getSelectedWeapon = function() return selectedWeapon end

return InputHandler