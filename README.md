# Kit Assimétrico para Roblox

Um sistema de armas assimétrico completo para Roblox, com armas e habilidades únicas e desbalanceadas propositalmente para criar gameplay variado e interessante.

## 📋 Características

- **Armas Únicas**: Cada arma tem características distintas
- **Sistema de Cooldown**: Habilidades com tempos de recarga
- **Dano Variável**: Diferentes tipos de dano para cada arma
- **Animações**: Sistema de animação integrado
- **Sincronização de Rede**: Compatível com RemoteEvents

## 🎮 Armas Incluídas

1. **Espada Pesada** - Alto dano, ataque lento
2. **Adaga Rápida** - Baixo dano, ataque muito rápido
3. **Arco e Flecha** - Alcance, dano médio
4. **Machado** - Dano crítico, ataque com cooldown
5. **Martelo de Gelo** - Congela inimigos

## 📁 Estrutura do Projeto

```
roblox-asymmetric-kit/
├── ServerScripts/
│   ├── WeaponHandler.lua
│   ├── DamageManager.lua
│   └── PlayerStats.lua
├── ClientScripts/
│   ├── InputHandler.lua
│   ├── WeaponAnimator.lua
│   └── CombatEffects.lua
└── Shared/
    ├── WeaponData.lua
    └── Constants.lua
```

## 🚀 Como Usar

1. Copie os scripts para suas respectivas pastas
2. Configure as RemoteEvents no ReplicatedStorage
3. Ajuste os valores de dano e cooldown conforme desejado
4. Teste em estúdio do Roblox

---

**Versão**: 1.0  
**Compatibilidade**: Roblox Lua