Config = {}

Config.Debug = false

-- Requisitos generales
Config.MinPolice = {
    store = 0,
    ammu  = 0,
    --flecca = 0,
    jewelry = 0,
    yacht = 0,
    atm = 0,
}

-- Cooldown por tipo (segundos)
Config.Cooldown = {
    store = 20 * 60,
    ammu  = 25 * 60,
    --flecca = 45 * 60,
    jewelry = 60 * 60,
    yacht = 45 * 60,
    atm = 10 * 60,
}

-- Distancias
Config.IntimidateDistance = 7.0
Config.SafeLootDistance = 2.0
Config.StartDistance = 2.0

-- Tiempo “actuado” del ped abriendo caja
Config.PedWalkTimeoutMs = 12000
Config.SafeOpenAnimTimeMs = 4500

-- Arma mínima para intimidar (opcional)
-- Si está en true, exige al menos pistola (WEAPON_PISTOL) o superior.
Config.RequireWeapon = true
Config.RequireAtLeastPistol = true

-- Items requeridos por tipo (si pones nil o {}, no exige)
Config.RequiredItems = {
    --flecca = { "thermite" },       -- ejemplo
    jewelry = { },                 -- solo arma para romper vitrinas
    yacht = { "lockpick" },        -- ejemplo
    atm = { "drill" },             -- ejemplo
}

-- Recompensas (server-side)
Config.Rewards = {
    store = { cashMin = 1500, cashMax = 4500 },
    ammu  = { cashMin = 2000, cashMax = 5500 },
    --flecca = { cashMin = 15000, cashMax = 35000 },
    jewelry = { item = "diamond_ring", min = 2, max = 8 },
    yacht = { cashMin = 8000, cashMax = 18000, item = "goldbar", min = 1, max = 2 },
    atm = { cashMin = 800, cashMax = 2500 },
}

-- Modelos de ped por tipo
Config.PedModels = {
    store = "mp_m_shopkeep_01",
    ammu  = "s_m_y_ammucity_01",
}

-- Dispatch (opcional)
Config.Dispatch = {
    enabled = true,
    prefer = "ps-dispatch",  -- "ps-dispatch" o "qb-dispatch" o "none"
}

-- LOCACIONES
-- Para tiendas/ammu: ped = vector4, safe = vector3
-- Para otros: start = vector3, loot = {vector3,...}
Config.Locations = {
    -- TIENDAS 24/7 
    {
        id = "store_247_carwash",
        type = "store",
        label = "24/7 CarWash",
        ped = vector4(24.45, -1346.65, 29.50, 270.0),   -- vitrina principal (ajusta)
        safe = vector3(28.25, -1339.25, 29.50),         -- caja fuerte (ajusta)
    },

    {
        id = "store_247_vinewood",
        type = "store",
        label = "24/7 Vinewood",
        ped = vector4(372.48, 327.34, 103.57, 258.6),   
        safe = vector3(378.11, 333.36, 103.57),         
    },

    {
        id = "store_247_ineseno",
        type = "store",
        label = "24/7 Ineseno",
        ped = vector4(-3039.74, 584.22, 7.91, 20.52),   
        safe = vector3(-3047.75, 585.47, 7.91),         
    },

        {
        id = "store_247_barbareno",
        type = "store",
        label = "24/7 Barbareno",
        ped = vector4(-3243.06, 999.99, 12.83, 355.94),   
        safe = vector3(-3249.95, 1004.23, 12.83),         
    },

        {
        id = "store_247_harmony",
        type = "store",
        label = "24/7 Harmony",
        ped = vector4(549.23, 2670.55, 42.16, 101.0),   
        safe = vector3(546.61, 2662.93, 42.16),         
    },

        {
        id = "store_247_grandsonora",
        type = "store",
        label = "24/7 Grand Sonora",
        ped = vector4(2677.25, 3279.78, 55.24, 331.26),   
        safe = vector3(2672.7, 3286.43, 55.24),         
    },

        {
        id = "store_247_sandy",
        type = "store",
        label = "24/7 Sandy",
        ped = vector4(1959.66, 3740.63, 32.34, 303.61),   
        safe = vector3(1959.11, 3748.78, 32.34),         
    },

        {
        id = "store_247_mountchilliad",
        type = "store",
        label = "24/7 Mount Chilliad",
        ped = vector4(1728.23, 6416.13, 35.04, 248.42),   
        safe = vector3(1734.65, 6420.87, 35.04),         
    },

    {
        id = "store_247_tataviam",
        type = "store",
        label = "24/7 Tataviam",
        ped = vector4(2556.51, 380.78, 108.62, 3.38),   
        safe = vector3(2549.34, 384.76, 108.62),         
    },

    -- TIENDAS LTD
    {
        id = "store_ltd_grove",
        type = "store",
        label = "LTD Grove",
        ped = vector4(-47.20, -1758.90, 29.42, 50.0),
        safe = vector3(-43.45, -1748.30, 29.42),
    },

        {
        id = "store_ltd_central",
        type = "store",
        label = "LTD Central",
        ped = vector4(-705.89, -914.78, 19.22, 90.61),
        safe = vector3(-709.71, -904.16, 19.22),
    },

        {
        id = "store_ltd_grapeseed",
        type = "store",
        label = "LTD Grapeseed",
        ped = vector4(1697.5, 4923.25, 42.06, 325.27),
        safe = vector3(1707.78, 4920.36, 42.06),
    },

    

    -- AMMU-NATION Arreglar caja fuerte para poder robar (pueden ser armas, chaleco blindado, balas, etc)
    --{
        --id = "ammu_central",
        --type = "ammu",
        --label = "Ammu-Nation Central",
        --ped = vector4(22.39, -1105.23, 29.8, 160.99),
        --safe = vector3(6.57, -1100.23, 29.8),
    --},

    --{
        --id = "ammu_vinewood",
        --type = "ammu",
        --label = "Ammu-Nation Vinewood",
        --ped = vector4(254.27, -49.36, 69.94, 72.54),
        --safe = vector3(253.07, -52.93, 69.94),
    --},

    -- FLECCA (simple: iniciar + loot)
    --{
        --id = "flecca_legion",
        --type = "flecca",
        --label = "Flecca Legion",
        --start = vector3(148.80, -1046.12, 29.37),
        --loot = {
            --vector3(150.10, -1049.60, 29.37),
            --vector3(146.85, -1048.95, 29.37),
        --}
    --},

    --- JOYERÍA (Vangelico) simple: vitrinas loot
    {
        id = "jewelry_vangelico",
        type = "jewelry",
        label = "Vangelico",
        start = vector3(-630.40, -238.65, 38.05),
        loot = {
            vector3(-626.70, -238.55, 38.05),
            vector3(-625.75, -237.35, 38.05),
            vector3(-624.35, -231.10, 38.05),
            vector3(-619.90, -234.90, 38.05),
        }
    },

    -- YATE (simple)
    {
        id = "yacht_rob",
        type = "yacht",
        label = "Yate",
        start = vector3(-2085.90, -1018.20, 12.78),
        loot = {
            vector3(-2089.10, -1015.90, 12.78),
            vector3(-2083.50, -1011.40, 12.78),
        }
    },

    -- ATM (simple)
    {
        id = "atm_cubos",
        type = "atm",
        label = "ATM Plaza Cubos",
        start = vector3(147.35, -1035.75, 29.34),
        loot = { vector3(147.35, -1035.75, 29.34) }
    },

        {
        id = "atm_cubos",
        type = "atm",
        label = "ATM Plaza Cubos",
        start = vector3(146.16, -1034.96, 29.34),
        loot = { vector3(146.16, -1034.96, 29.34) }
    },

    --Licoreria

        {
        id = "robsliquor_murrieta",
        type = "store",
        label = "Robs Liquor Murrieta",
        ped = vector4(1134.1, -981.95, 46.42, 278.85),   
        safe = vector3(1126.62, -980.32, 45.42),         
    },

    {
        id = "robsliquor_vespucci",
        type = "store",
        label = "Robs Liquor Vespucci",
        ped = vector4(-1221.58, -908.13, 12.33, 39.26),
        safe = vector3(-1220.73, -916.1, 11.33),        
    },

    {
        id = "robsliquor_morningwood",
        type = "store",
        label = "Robs Liquor MorningWood",
        ped = vector4(-1485.95, -378.27, 40.16, 137.77),
        safe = vector3(-1479.26, -374.97, 39.16),
    },

       {
        id = "robsliquor_paciffic",
        type = "store",
        label = "Robs Liquor Paciffic",
        ped = vector4(-2966.39, 390.38, 15.04, 89.99),
        safe = vector3(-2959.48, 387.67, 14.04),
    } 
}
