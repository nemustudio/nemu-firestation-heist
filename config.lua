Config = {}

-- General Settings
Config.Debug = false
Config.CooldownTime = 30 * 60 * 1000 -- 30 minutes in milliseconds
Config.MinimumPolice = 0 -- Minimum online police required to start heist
Config.PoliceJobs = {'police'} -- Police job names

-- Dispatch Settings
Config.UseDispatch = false -- Set to true if you have ps-dispatch installed (may require custom setup)

-- Reward Settings
Config.Reward = 20000000 -- $20,000,000 default reward

-- Locations
Config.StartLocation = {
    coords = vector4(1968.2419, 4623.5181, 41.0795, 144.6653),
    model = 's_m_y_dealer_01',
    label = 'Suspicious Person'
}

Config.FinishLocation = {
    coords = vector4(-2330.9053, 4128.7041, 26.1879, 69.4482),
    model = 's_m_m_ammucountry',
    label = 'Buyer'
}

-- Loot Locations (where players search for rewards)
Config.LootLocations = {
    {coords = vector4(-374.5352, 6118.2739, 31.4396, 32.8709), looted = false},
    {coords = vector4(-370.9165, 6113.5518, 31.4396, 233.4665), looted = false},
    {coords = vector4(-366.3812, 6106.8486, 31.4396, 252.2876), looted = false},
    {coords = vector4(-367.7601, 6103.7261, 31.4396, 152.9246), looted = false},
    {coords = vector4(-375.1682, 6112.6865, 31.4396, 75.6972), looted = false},
    {coords = vector4(-369.5491, 6111.3013, 35.4395, 26.4268), looted = false},
    {coords = vector4(-372.0988, 6108.8218, 35.4395, 46.2130), looted = false}
}

-- Enemy Spawn Locations (separate from loot locations)
Config.EnemySpawnLocations = {
    {coords = vector4(-365.9249, 6109.5659, 31.4396, 96.7629)},
    {coords = vector4(-372.3505, 6108.8066, 31.4396, 284.0140)},
    {coords = vector4(-378.9794, 6114.3169, 31.4396, 350.3973)},
    {coords = vector4(-394.3223, 6115.6235, 31.3071, 36.2349)},
    {coords = vector4(-370.4313, 6127.6768, 31.4405, 27.4188)},
    {coords = vector4(-362.9953, 6118.3325, 31.4396, 51.1450)},
    {coords = vector4(-373.9993, 6097.2852, 31.4448, 249.5950)},
    {coords = vector4(-356.3154, 6098.0640, 31.4448, 21.8533)},
    {coords = vector4(-370.8896, 6103.4204, 35.4398, 48.9958)},
    {coords = vector4(-374.8504, 6117.5552, 35.4397, 5.4888)},
    {coords = vector4(-358.9396, 6144.1123, 31.4653, 65.6267)}
}

-- Enemy Settings
Config.EnemyModels = {
    'g_m_y_lost_01',
    'g_m_y_lost_02',
    'g_m_y_lost_03'
}

Config.EnemyWeapons = {
    'WEAPON_PISTOL',
    'WEAPON_SMG',
    'WEAPON_ASSAULTRIFLE'
}

Config.EnemiesPerLocation = 1 -- Enemies spawned per spawn location (11 locations = 11 enemies total)

-- Animation Settings
Config.LootingTime = 15000 -- 15 seconds per location
Config.LootingAnimation = {
    dict = 'anim@gangops@facility@servers@',
    anim = 'hotwire',
    flag = 16
}

-- Visual Settings
Config.CircleRadius = 1.5 -- Radius of the ground marker circle
Config.CircleColor = {r = 255, g = 0, b = 0, a = 200} -- Bright red circle with high opacity

-- Language
Config.Lang = {
    start_heist = 'Press ~g~[E]~w~ to start the heist',
    heist_started = 'Heist started! Go to the marked locations',
    not_enough_police = 'Not enough police online (Required: %s)',
    cooldown_active = 'This heist is on cooldown. Wait %s minutes',
    looting = 'Looting... (%s seconds remaining)',
    loot_complete = 'Location cleared! Move to the next one',
    all_locations_looted = 'All locations cleared! Deliver the goods to the buyer',
    deliver_goods = 'Press ~g~[E]~w~ to deliver the goods',
    heist_complete = 'Heist completed! Received $%s',
    heist_in_progress = 'A heist is already in progress'
}
