integer lj_selector = 0
constant string ALLIANCE_ID = "alliance"
constant string HORDE_ID = "horde"
constant string UNDEAD_ID = "undead"
constant string NIGHTELF_ID = "nightelf"
constant string DEMON_ID = "demon"
constant string RANDOM_RACE_ID = "random"
integer TALENTS_COUNT = 0
string TALENTS_HASH = "TalentsHashId"
constant string TALENT_CAT_ARMY = "army"
constant string TALENT_CAT_RESOURCES = "resources"
constant string TALENT_CAT_HERO = "hero"
constant real TIMELORD_TIME = 3.
constant integer SOLOHERO_LVL = 3
constant integer HOLODOMOR_LIMIT = 12
constant integer HOLODOMOR_ELITE_LIMIT = 6
constant integer HOLODOMOR_MAX_FOOD = 15
constant real GOLDEN_HORDE_PERIODIC = 30.
constant integer GOLDEN_HORDE_GOLD = 1
constant integer ELITARY_LIMIT = 22
constant real ELITARY_PRICE_COEF = 0.75
constant integer CAPITALIST_GOLD_START = 300
constant integer CAPITALIST_GOLD_MEDIUM = 1000
constant integer CAPITALIST_GOLD_END = 2000
constant integer SUICIDE_SQUAD_DAMAGE = 30
constant string SUICIDE_SQUAD_EFFECT_PATH = "Objects\\Spawnmodels\\Human\\FragmentationShards\\FragBoomSpawn.mdl"
constant integer MINER_COEF = 2
constant integer DISGUSTING_SIXES_FOOD = 30
constant integer FUNGI_FROM_YUGGOTH_UNIT_ID = 'n00U'
constant integer FUNGI_FROM_YUGGOTH_BUILD_ID = 'n00V'
constant real COMMANDER_COEF = 0.4
constant real PROLETARIAN_DICTATURE_TIME = 2
constant string SOLOHERO_ID = "solohero"
constant string TEAMPLAY_ID = "teamplay"
constant string BOOKWORM_ID = "bookworm"
constant string HOLODOMOR_ID = "holodomor"
constant string GOLDENHORDE_ID = "goldenhorde"
constant string ELITARY_ID = "elitary"
constant string DALARAN_TOWERS_ID = "dalarantowers"
constant string CAPITALIST_ID = "capitalist"
constant string LICH_KING_ID = "lichking"
constant string SUICIDE_SQUAD_ID = "suicidesquad"
constant string MINER_ID = "miner"
constant string PANDORA_BOX_ID = "pandorabox"
constant string PROLETARIAN_ID = "proletarian"
constant string DISGUSTING_SIXES_ID = "disgustingsixes"
constant string FUNGI_FROM_YUGGOTH_ID = "fungifromyuggoth"
constant string ZOMBIE_APOCALYPSIS_ID = "zombieapocalypsis"
constant string MEGUMIN_ID = "megumin"
constant string AQUA_ID = "aqua"
constant string RANDOM_TALENT_ID = "random"
integer heroDeathSignal = 0
integer unitDeathSignal = 0
integer castleDamaged = 0
integer castleReceiveDamageAtLowHP = 0
timer bj_timer = null
integer PERIODIC_SPELLS_COUNT = 0
integer SPELLS_COUNT = 0
unit lj_casterUnit
unit lj_unit
integer currentIncome = 0
integer incomeUser = 0
boolean incomeForTeam = false
unit incomeBuilding = null
integer eliteUnitsCount = 0
constant string DAMAGE_FROM_HAND = "damageFromHand"
string lj_damageType = ""
boolean lj_isDamagePhysic = false
integer currentUserId = - 1
integer CUSTOM_SPELLS_COUNT = 0
integer CUSTOM_UI_ELEMENTS_COUNT = 0
boolean GAME_START = false
constant string VALOR_SHIELD_ID = "valorShield"
constant integer LORD_BLOOD_RAMPAGE_BUFF_ID = 'B00G'
constant integer MEGUMIN_KEY = 34
constant real MAZOKU_DAMAGE = 3
constant real MAZOKU_RANGE = 300
constant real MAZOKU_TIME = 10.
constant integer MAZOKU_KEY = 35
constant integer MAZOKUU_KEY = 36
hashtable hash = InitHashtable()
gamecache cache = InitGameCache("cache")
integer lj_int = 0
integer lj_int2 = 0
integer lj_int3 = 0
group lj_group = null
real lj_real = 0.
real lj_real2 = 0.
constant string STUN_EFFECT_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderclapTarget.mdl"
constant integer HERO_LIFES = 3
constant integer RANDOM_RACE_GOLD = 75
constant integer RANDOM_TALENT_GOLD = 75
constant integer PICK_FRAMES_COUNT = 32
string LOG_LEVEL = "errors"
constant string EMPTY_ID = "empty"
constant string TALENT_ACTIVE_STATE = "active"
constant string TALENT_ON_UPDATE_STATE = "onupdate"
integer INIT_INCOME = 1
string REJIME = "teams"
string TIME = "winter"
integer QRCode
unit EndTrans
unit EndTransT
constant integer MAX_TALENT_CAT_SLOTS = 12
constant real SNOWSTORM_DURATION = 60.
boolean SNOWSTORM = false
constant integer giftId = 'I00O'
constant integer snowmanId = 'n013'
constant integer christmasTreeId = 'n014'
constant integer snowId = 'Nsnw'
string array RaceChoosePath[32]
string array RaceId[32]
string array RaceTitle[32]
string array RaceDesc[32]
string array TalentsChoosePath[64]
string array TalentsTitle[64]
string array TalentsDesc[64]
string array TalentsId[64]
string array TalentsState[64]
integer array eliteUnits[100]
integer array playerRace[6]
integer array playerTalent[6]
integer array playerGold[6]
integer array playerUnits[6]
unit array Bit[8]
