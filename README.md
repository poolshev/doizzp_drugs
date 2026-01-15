# Script de Venda de Drogas do DOIZZP FiveM

## 📌 Descrição
Este é um **script standalone para FiveM** que implementa um sistema avançado e imersivo de venda de drogas. Ele é totalmente independente de frameworks específicos, com compatibilidade plug-and-play para **Creative, QBCore, ESX, OxCore ou inventários customizados**. O foco é em alta performance (resmon máximo de 0.2), modularidade e fácil configuração.

### 🎯 Funcionalidades Principais
- **Três métodos de venda**: Venda direta para NPCs (abordagem), venda por bancada (passiva) e venda veicular (porta-malas).
- **Interação dinâmica com NPCs**: Spawn sob demanda, comportamento realista e cleanup automático.
- **Sistema de bônus**: Multiplicador de venda baseado na diversidade de drogas (4+ tipos para 2.0x a 2.5x).
- **Economia balanceada**: Valores configuráveis, pagamento em dinheiro sujo (dollars2) e validação server-side.
- **Risco policial**: Alertas configuráveis com verificação de policiais online.
- **UI imersiva**: Interface NUI para gerenciamento da bancada.
- **Performance otimizada**: Threads dinâmicas, spawn sob demanda e controle rigoroso de entidades.

### ⚠️ Avisos Importantes
- **Uso Ético**: Este script é destinado exclusivamente para servidores de roleplay FiveM. Não promova ou incentive atividades ilegais no mundo real. Use apenas em ambientes controlados e com consentimento de todos os envolvidos.
- **Compatibilidade**: Testado em FiveM com GTA V. Requer `ox_lib` para notificações (opcional, mas recomendado).
- **Responsabilidade**: O desenvolvedor não se responsabiliza por mau uso, exploits ou problemas em servidores. Sempre faça backups antes de instalar.

## 📋 Requisitos
- **FiveM Server**: Versão atualizada (recomendado build 2944+).
- **Dependências**:
  - `ox_lib` (para notificações e prompts; instale via GitHub ou Tebex).
- **Frameworks Suportados**: QBCore, ESX, OxCore, Creative ou customizados (via adapter).
- **Conhecimento Básico**: Lua scripting e configuração de servidores FiveM.

## 🚀 Instalação
1. **Baixe o Script**:
   - Copie todos os arquivos fornecidos em uma pasta local (ex.: `drug_sales_script`).
   - Compacte em um arquivo ZIP e extraia na pasta `resources/` do seu servidor FiveM (ex.: `resources/drug_sales`).

2. **Adicione ao Server.cfg**:
   - Abra o arquivo `server.cfg` na raiz do seu servidor.
   - Adicione a linha: `start drug_sales` (substitua pelo nome da pasta se diferente).

3. **Instale Dependências**:
   - Baixe e instale `ox_lib` em `resources/ox_lib` e adicione `start ox_lib` ao `server.cfg`.
   - Se não usar `ox_lib`, remova as referências em `client/npc_sales.lua`, `client/table_sales.lua` e `client/vehicle_sales.lua` (substitua por notificações nativas do FiveM).

4. **Reinicie o Servidor**:
   - Execute `restart drug_sales` no console do servidor ou reinicie completamente.
   - Verifique o console por erros (ex.: "Could not load resource drug_sales").

5. **Teste Inicial**:
   - Entre no servidor e verifique se NPCs spawnam e interações funcionam.
   - Use comandos como `/resmon` para confirmar resmon ≤ 0.2.

## ⚙️ Configuração
Edite o arquivo `config.lua` para personalizar o script. Todas as configurações são centralizadas aqui para facilitar ajustes.

### Exemplo de Configuração Básica
```lua
Config = {
    -- Drogas disponíveis (itens no inventário)
    Drugs = {
        'weed', 'cocaine', 'meth', 'heroin'  -- Adicione/remova conforme seu servidor
    },

    -- Valores de venda
    Sale = {
        MinUnits = 3,  -- Quantidade mínima por venda
        MaxUnits = 5,  -- Quantidade máxima por venda
        MinPrice = 180,  -- Preço mínimo por unidade (dinheiro sujo)
        MaxPrice = 200,  -- Preço máximo por unidade (dinheiro sujo)
        BonusMultiplier = {2.0, 2.5},  -- Multiplicador se 4+ tipos de drogas
        MinDrugTypesForBonus = 4  -- Tipos mínimos para bônus
    },

    -- NPCs
    NPCs = {
        Models = {'a_m_m_business_01', 'a_f_m_business_02'},  -- Modelos de ped
        SpawnDistance = 50.0,  -- Distância para spawn/desaparecer
        WalkSpeed = 1.0,  -- Velocidade de caminhada
        AlertChance = 0.2  -- Chance de alerta policial (0.2 = 20%)
    },

    -- Bancada
    Table = {
        Prop = 'prop_table_01',  -- Prop da bancada (deve existir no jogo)
        Item = 'drug_table',  -- Item no inventário para usar a bancada
        MaxDrugs = 10  -- Máximo de drogas na bancada
    },

    -- Veículo
    Vehicle = {
        TrunkDistance = 2.0,  -- Distância para interagir com porta-malas
        NPCVehicleModels = {'sultan', 'baller'},  -- Veículos dos NPCs
        DisappearDistance = 200.0  -- Distância para desaparecer
    },

    -- Polícia
    Police = {
        MinOnline = 2,  -- Mínimo de policiais online para vendas
        AlertMessage = 'Alerta: Venda de drogas suspeita!'  -- Mensagem de alerta
    },

    -- Locais de spawn (áreas da cidade)
    SpawnLocations = {
        {x = 100.0, y = 200.0, z = 10.0},  -- Exemplo: Downtown
        {x = -500.0, y = -300.0, z = 20.0}  -- Exemplo: Subúrbio
    },

    -- Animações
    Animations = {
        Negotiate = {dict = 'misscarsteal4@actor', anim = 'actor_berating_loop'},  -- Animação de negociação
        Buy = {dict = 'mp_common', anim = 'givetake1_a'}  -- Animação de compra
    },

    -- UI (NUI)
    UI = {
        Title = 'Bancada de Drogas',
        AddButton = 'Adicionar Droga',
        RemoveButton = 'Remover Droga'
    }
}
```

### Dicas de Configuração
- **Drogas**: Adicione itens do seu inventário (ex.: 'joint' para QBCore).
- **Valores**: Ajuste preços para equilibrar economia (ex.: aumente para servidores hardcore).
- **NPCs**: Use modelos variados para imersão; teste distâncias para evitar lag.
- **Polícia**: Configure `MinOnline` baseado no tamanho do servidor (ex.: 5 para grandes comunidades).
- **Locais**: Adicione coordenadas reais do seu mapa (use `/getpos` no jogo).

## 🔌 Integração com Frameworks
O script usa um **Inventory Adapter** em `server/inventory_adapter.lua` para compatibilidade. Substitua as funções placeholders pelas do seu framework.

### Para QBCore
```lua
function HasItem(src, item, amount)
    local Player = QBCore.Functions.GetPlayer(src)
    return Player.Functions.GetItemByName(item) and Player.Functions.GetItemByName(item).amount >= amount
end

function RemoveItem(src, item, amount)
    local Player = QBCore.Functions.GetPlayer(src)
    Player.Functions.RemoveItem(item, amount)
end

function AddMoney(src, amount)
    local Player = QBCore.Functions.GetPlayer(src)
    Player.Functions.AddMoney('dirty', amount)  -- Ou 'cash' se não usar dinheiro sujo
end
```

### Para ESX
```lua
function HasItem(src, item, amount)
    local xPlayer = ESX.GetPlayerFromId(src)
    return xPlayer.getInventoryItem(item).count >= amount
end

function RemoveItem(src, item, amount)
    local xPlayer = ESX.GetPlayerFromId(src)
    xPlayer.removeInventoryItem(item, amount)
end

function AddMoney(src, amount)
    local xPlayer = ESX.GetPlayerFromId(src)
    xPlayer.addAccountMoney('black_money', amount)  -- Ou 'money' para normal
end
```

### Para OxCore
```lua
function HasItem(src, item, amount)
    return exports.ox_inventory:GetItemCount(src, item) >= amount
end

function RemoveItem(src, item, amount)
    exports.ox_inventory:RemoveItem(src, item, amount)
end

function AddMoney(src, amount)
    exports.ox_inventory:AddItem(src, 'money', amount)  -- Ajuste para dinheiro sujo se necessário
end
```

### Para Inventários Customizados
- Substitua pelas funções do seu sistema (ex.: `MyInventory.HasItem(src, item, amount)`).
- Para dinheiro sujo, use contas customizadas (ex.: `dollars2`).

### Verificação de Policiais
Em `server/police_check.lua`, adapte `PoliceCheck()`:
- Para QBCore: `if Player.PlayerData.job.name == 'police'`
- Para ESX: `if xPlayer.job.name == 'police'`
- Teste para garantir contagem correta.

## 🎮 Como Usar
1. **Venda Direta para NPC**:
   - Aproxime-se de um NPC spawnado.
   - Pressione [E] para negociar.
   - Venda automática ocorre (3-5 unidades aleatórias).

2. **Venda por Bancada**:
   - Use o item 'drug_table' no inventário.
   - Abra a UI para adicionar/remover drogas.
   - NPCs chegam automaticamente e compram.

3. **Venda Veicular**:
   - Entre em um veículo e pare.
   - Aproxime-se do porta-malas e pressione [E].
   - NPCs em veículos chegam e compram.

- **Bônus**: Tenha 4+ tipos de drogas para multiplicador automático.
- **Risco**: Vendas podem alertar a polícia se NPCs recusarem.

## ⚡ Ajustes de Performance
O script é otimizado para resmon ≤ 0.2. Monitore com `/resmon` no jogo.

### Otimizações Implementadas
- **Threads Dinâmicas**: Loops com `Wait()` altos (5-10s) para evitar processamento constante.
- **Spawn Sob Demanda**: NPCs/veículos criados apenas quando necessários e deletados após uso.
- **Cleanup Rigoroso**: Entidades removidas fora do raio de visão.
- **Controle de Distância**: Verificações baseadas em posição do player.

### Ajustes Recomendados
- **Reduza NPCs Ativos**: Em `client/npc_sales.lua`, mude `#activeNPCs < 3` para `< 1` em servidores pequenos.
- **Aumente Waits**: Em threads, aumente `Wait(5000)` para `Wait(10000)` se resmon alto.
- **Limite Locais**: Reduza `SpawnLocations` para áreas específicas.
- **Teste em Produção**: Use ferramentas como `vMenu` para monitorar entidades.

## 🎨 Customização
### Drogas, NPCs e Valores
- **Drogas**: Adicione/remova em `Config.Drugs`. Certifique-se de que os itens existam no inventário.
- **NPCs**: Mude modelos em `Config.NPCs.Models` (use hashes ou nomes válidos do GTA V).
- **Valores**: Ajuste `Sale.MinPrice/MaxPrice` para economia. Ex.: Para inflação, multiplique por 1.5.
- **Animações**: Substitua dicionários/animações em `Config.Animations` (teste no jogo).
- **UI**: Edite `ui/index.html`, `ui/style.css` e `ui/script.js` para personalizar a bancada (ex.: adicione mais botões).

### Adicionando Novos Métodos
- Para novos métodos, crie arquivos em `client/` e `server/`, seguindo a estrutura modular.
- Exemplo: Venda em prédio – adicione spawn de NPCs internos.

### Eventos Customizados
- Use `TriggerEvent('drugSales:customEvent')` para integrações (ex.: logs de vendas).

## 🐛 Solução de Problemas
- **Script Não Carrega**: Verifique `fxmanifest.lua` por erros de sintaxe. Use `refresh` no console.
- **NPCs Não Spawnam**: Confirme coordenadas em `SpawnLocations` (use `/getpos`).
- **Inventário Não Funciona**: Verifique `inventory_adapter.lua` – teste funções manualmente.
- **Resmon Alto**: Reduza threads ou distâncias. Desative se necessário.
- **Alertas Policiais Não Aparecem**: Ajuste `PoliceCheck()` para seu job system.
- **UI Não Abre**: Certifique-se de que `ox_lib` está carregado. Substitua por `DrawText` nativo se erro.
- **Erros no Console**: Compartilhe logs para debug (ex.: "attempt to index nil value").

## 📈 Changelog
- **v1.0.0**: Lançamento inicial com todos os métodos, bônus e risco policial.

## 🤝 Contribuição
Contribuições são bem-vindas! Abra issues no repositório (se aplicável) ou envie PRs com melhorias.

## 📜 Licença
Este script é distribuído sob a licença MIT. Use livremente, mas cite o autor.

Para dúvidas, entre em contato via Discord ou fóruns FiveM. Boa sorte com seu servidor! 🚀
