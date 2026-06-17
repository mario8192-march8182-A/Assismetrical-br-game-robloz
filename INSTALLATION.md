# Guia de Instalação - Kit Assimétrico Roblox

## 📦 Requisitos

- Roblox Studio
- Conhecimento básico de Lua
- Um jogo Roblox aberto no Studio

## 🚀 Passo a Passo

### 1. Estrutura de Pastas

Crie a seguinte estrutura em seu jogo Roblox:

```
ReplicatedStorage/
├── WeaponData.lua
├── Constants.lua
└── (Scripts compartilhados)

ServerScriptService/
└── WeaponHandler (Script)

StarterPlayer/
└── StarterCharacterScripts/
    └── ClientScripts (Pasta)
        ├── InputHandler.lua
        ├── WeaponAnimator.lua
        └── CombatEffects.lua
```

### 2. Copiar Scripts

1. **ReplicatedStorage:**
   - Copie `WeaponData.lua` e `Constants.lua` para ReplicatedStorage
   - Certifique-se de que são ModuleScripts

2. **ServerScriptService:**
   - Copie `WeaponHandler.lua` como um Script normal
   - Isso será executado no servidor

3. **StarterCharacterScripts:**
   - Copie `InputHandler.lua`, `WeaponAnimator.lua` e `CombatEffects.lua`
   - Certifique-se de que são Scripts normais (não ModuleScripts)

### 3. Criar RemoteEvents

No **ReplicatedStorage**, crie os seguintes RemoteEvents:

- `AttackEvent` - Para enviar ataques do cliente para o servidor
- `WeaponChangeEvent` - Para trocar armas
- `ApplyEffectEvent` - Para aplicar efeitos
- `UpdateHealthEvent` - Para atualizar vida

```lua
-- Exemplo de criação via script:
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local AttackEvent = Instance.new("RemoteEvent")
AttackEvent.Name = "AttackEvent"
AttackEvent.Parent = ReplicatedStorage

-- Repita para os outros eventos
```

### 4. Configurar Humanóide

Certifique-se de que seus personagens têm:
- Um `Humanoid` com saúde
- Um `HumanoidRootPart` como raiz

### 5. Testar

1. Coloque um Script de teste em `ServerScriptService`:

```lua
local WeaponData = require(game.ReplicatedStorage:WaitForChild("WeaponData"))

-- Printar informações de armas
for weaponName, weaponData in pairs(WeaponData.Weapons) do
    print(weaponName .. ": Dano=" .. weaponData.Damage .. ", Speed=" .. weaponData.AttackSpeed)
end
```

2. Execute o jogo no Studio (F5)
3. Verifique o console para erros

## 🎮 Controles de Teste

- **Clique Esquerdo**: Atacar
- **1-5**: Trocar para armas 1-5

## 🔧 Personalização

### Ajustar Dano

Em `WeaponData.lua`, modifique a propriedade `Damage` de cada arma:

```lua
["EspadaPesada"] = {
    Damage = 35,  -- Altere este valor
    -- ...
}
```

### Ajustar Velocidade de Ataque

Modifique a propriedade `AttackSpeed`:

```lua
AttackSpeed = 1.5,  -- Segundos entre ataques
```

### Adicionar Nova Arma

1. Adicione uma entrada em `WeaponData.Weapons`:

```lua
["MinhaArma"] = {
    Name = "Minha Arma",
    Damage = 20,
    AttackSpeed = 1.0,
    Range = 5,
    CritChance = 0.15,
    CritMultiplier = 1.5,
    Knockback = 15,
    Description = "Uma arma customizada",
    Color = Color3.fromRGB(255, 0, 0),
    Animation = "MyAttack"
}
```

2. Adicione a animação correspondente em `WeaponAnimator.lua`:

```lua
AnimationIds = {
    -- ...
    MyAttack = "rbxassetid://XXXXXX"  -- Use o ID da sua animação
}
```

## 🐛 Solução de Problemas

### "Module not found"
- Verifique se os ModuleScripts estão em ReplicatedStorage
- Verifique os nomes exatos dos arquivos

### Ataques não funcionam
- Verifique se os RemoteEvents foram criados
- Verifique o console do servidor para erros
- Certifique-se de que o personagem tem Humanoid e HumanoidRootPart

### Efeitos não aparecem
- Verifique se as IDs de animação e sons estão corretas
- Verifique os IDs de ativos no Roblox

## 📚 Próximos Passos

1. Implementar sistema completo de RemoteEvents
2. Adicionar UI de seleção de armas
3. Criar NPCs inimigos
4. Implementar sistema de experiência e níveis
5. Adicionar mais armas e efeitos

## 📞 Suporte

Se encontrar problemas:
1. Verifique o console (View > Output)
2. Leia as mensagens de erro com atenção
3. Certifique-se de que todos os scripts estão no local correto
4. Teste os scripts individualmente

---

**Boa sorte criando seu kit assimétrico! 🎮**