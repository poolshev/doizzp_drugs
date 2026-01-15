Config = {
    -- Drogas disponíveis (itens no inventário)
    Drugs = {
        'weed', 'cocaine', 'meth', 'heroin'  -- Adicione mais conforme necessário
    },

    -- Valores de venda
    Sale = {
        MinUnits = 3,  -- Quantidade mínima por venda
        MaxUnits = 5,  -- Quantidade máxima por venda
        MinPrice = 180,  -- Preço mínimo por unidade (dinheiro sujo)
        MaxPrice = 200,  -- Preço máximo por unidade (dinheiro sujo)
        BonusMultiplier = {2.0, 2.5},  -- Multiplicador se 4+ tipos de drogas (min, max)
        MinDrugTypesForBonus = 4  -- Tipos mínimos para bônus
    },

    -- NPCs
    NPCs = {
        Models = {'a_m_m_business_01', 'a_f_m_business_02'},  -- Modelos aleatórios
        SpawnDistance = 50.0,  -- Distância para spawn/desaparecer
        WalkSpeed = 1.0,  -- Velocidade de caminhada
        AlertChance = 0.2  -- Chance de alerta policial (20%)
    },

    -- Bancada
    Table = {
        Prop = 'prop_table_01',  -- Prop da bancada
        Item = 'drug_table',  -- Item para usar a bancada
        MaxDrugs = 10  -- Máximo de drogas na bancada
    },

    -- Veículo
    Vehicle = {
        TrunkDistance = 2.0,  -- Distância para abrir porta-malas
        NPCVehicleModels = {'sultan', 'baller'},  -- Veículos dos NPCs
        DisappearDistance = 200.0  -- Distância para desaparecer
    },

    -- Polícia
    Police = {
        MinOnline = 2,  -- Mínimo de policiais online para risco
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