

globals
    //globals from antiSave:
    timer SaveBlockTimer = CreateTimer()
    dialog PreventSave___Dialog = DialogCreate()
    //endglobals from antiSave
    //globals from libCraft:
    integer array libCraft___CRAFTS
    integer libCraft___CRAFT_COUNTER = 0
    integer array libCraft___ITEMS
    //endglobals from libCraft
    //globals from libFrame:
    //endglobals from libFrame
    //globals from libFrameAttribute:
    constant integer libFrameAttribute___START = 1800
    constant integer libFrameAttribute___SIZE = 100
    integer libFrameAttribute___CUR_INDEX = 0
    constant string libFrameAttribute___HASH_ID = "FrameAttributeStruct"
    constant string libFrameAttribute___TEXT_FRAME_TYPE = "ChatText3"
    constant string libFrameAttribute___ICON_FRAME_TYPE = "HeroBackdrop"
    //endglobals from libFrameAttribute
    //globals from libFrameBackground:
    constant integer libFrameBackground__START = 2100
    constant integer libFrameBackground__SIZE = 100
    integer libFrameBackground__CUR_INDEX = 0
    constant string libFrameBackground__HASH_ID = "FrameBackgroundStruct"
    constant string libFrameBackground__FRAME_TYPE = "ChatHistoryBackdrop"
    //endglobals from libFrameBackground
    //globals from libFrameBoldText:
    constant integer libFrameBoldText___START = 1700
    constant integer libFrameBoldText___SIZE = 100
    integer libFrameBoldText___CUR_INDEX = 0
    constant string libFrameBoldText___HASH_ID = "FrameBoldTextStruct"
    constant string libFrameBoldText___FRAME_TYPE = "ChatText3"
    //endglobals from libFrameBoldText
    //globals from libFrameButton:
    //endglobals from libFrameButton
    //globals from libFrameIcon:
    //endglobals from libFrameIcon
    //globals from libFrameSelector:
    constant integer libFrameSelector__START = 2000
    constant integer libFrameSelector__SIZE = 100
    integer libFrameSelector__CUR_INDEX = 0
    constant string libFrameSelector__HASH_ID = "FrameSelectorStruct"
    constant string libFrameSelector__FRAME_TYPE = "Selector4"
    integer lj_selector = 0
    //endglobals from libFrameSelector
    //globals from libFrameText:
    //endglobals from libFrameText
    //globals from libFrameTitle:
    constant integer libFrameTitle___START = 1500
    constant integer libFrameTitle___SIZE = 100
    integer libFrameTitle___CUR_INDEX = 0
    constant string libFrameTitle___HASH_ID = "FrameTitleStruct"
    constant string libFrameTitle___FRAME_TYPE = "ChatText2"
    //endglobals from libFrameTitle
    //globals from libGroup:
    //endglobals from libGroup
    //globals from libHash:
    //endglobals from libHash
    //globals from libMath:
    //endglobals from libMath
    //globals from libPlayer:
    //endglobals from libPlayer
    //globals from libPreload:
    //endglobals from libPreload
    //globals from libRace:
    //endglobals from libRace
    //globals from libRaces:
    constant string ALLIANCE_ID = "alliance"
    constant string HORDE_ID = "horde"
    constant string UNDEAD_ID = "undead"
    constant string NIGHTELF_ID = "nightelf"
    constant string DEMON_ID = "demon"

    constant string RANDOM_RACE_ID = "random"
    constant integer AVAILABLE_RACES = 5
    //endglobals from libRaces
    //globals from libShield:
    constant string libShield__EFFECT_PATH = ""
    constant string libShield__ATTACH = "overhead"
    //endglobals from libShield
    //globals from libStats:
    //endglobals from libStats
    //globals from libSummon:
    //endglobals from libSummon
    //globals from libTalent:
    integer TALENTS_COUNT = 0
    string TALENTS_HASH = "TalentsHashId"

    constant string TALENT_CAT_ARMY = "army"
    constant string TALENT_CAT_RESOURCES = "resources"
    constant string TALENT_CAT_HERO = "hero"
    integer lj_talent
    //endglobals from libTalent
    //globals from libTalents:
    constant real TIMELORD_TIME = 3.
    constant integer SOLOHERO_LVL = 3
    constant real BOOKWORM_XP_BUFF = 0.4
    constant integer HOLODOMOR_LIMIT = 12
    constant integer HOLODOMOR_ELITE_LIMIT = 6
    constant integer HOLODOMOR_MAX_FOOD = 15
    constant real GOLDEN_HORDE_PERIODIC = 30.
    constant integer GOLDEN_HORDE_GOLD = 1
    constant integer ELITARY_LIMIT = 22
    constant real ELITARY_PRICE_COEF = 0.75
    constant integer CAPITALIST_GOLD_START = 300
    constant integer CAPITALIST_GOLD_MEDIUM = 1000
    constant real CAPITALIST_WAIT_TIME_MEDIUM = 900.
    constant integer CAPITALIST_GOLD_END = 2000
    constant real CAPITALIST_WAIT_TIME_END = 1800.
    constant integer SUICIDE_SQUAD_DAMAGE = 30
    constant real SUICIDE_SQUAD_RANGE = 175.
    constant string SUICIDE_SQUAD_EFFECT_PATH = "Objects\\Spawnmodels\\Human\\FragmentationShards\\FragBoomSpawn.mdl"
    constant integer MINER_COEF = 2
    constant integer DISGUSTING_SIXES_FOOD = 30
    constant integer FUNGI_FROM_YUGGOTH_UNIT_ID = 'n00U'
    constant integer FUNGI_FROM_YUGGOTH_BUILD_ID = 'n00V'
    constant real FUNGI_FROM_YUGGOTH_RANGE = 600.
    constant real FUNGI_FROM_YUGGOTH_TIME = 1.5
    constant string FUNGI_FROM_YUGGOTH_EFFECT_PATH = "Abilities\\Spells\\Items\\TomeOfRetraining\\TomeOfRetrainingCaster.mdl"
    constant integer ZOMBIE_APOCALYPSIS_HERO_ID = 'U00D'
    constant integer ZOMBIE_APOCALYPSIS_UNIT_ID = 'n00W'
    constant integer ZOMBIE_APOCALYPSIS_SPAWN_TIME = 5
    constant real COMMANDER_COEF = 0.4
    constant real PROLETARIAN_DICTATURE_TIME = 2
    constant integer PROLETARIAN_BUILDER_LIMIT = 4

    constant string TIMELORD_ID = "timelord"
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
    constant string COMMANDER_ID = "commander"
    constant string PROLETARIAN_DICTATURE_ID = "proletariandictature"
    constant string AQUA_ID = "aqua"

    constant string RANDOM_TALENT_ID = "random"
    //endglobals from libTalents
    //globals from libTextTag:
    //endglobals from libTextTag
    //globals from libUtils:
    //endglobals from libUtils
    //globals from racesData:
    // processed:         string array  RaceChoosePath[31]
    // processed:         string array  RaceId[31]
    // processed:         string array  RaceTitle[31]
    // processed:         string array  RaceDesc[31]
    //endglobals from racesData
    //globals from signalsList:
    integer heroDeathSignal = 0
    integer unitDeathSignal = 0
    integer castleDamaged = 0
    integer castleReceiveDamageAtLowHP = 0
    integer onTalentPickedSignal = 0
    integer onTalentHoveredSignal = 0

    integer onRacePickedSignal = 0
    integer onRaceHoveredSignal = 0
    //endglobals from signalsList
    //globals from talentsData:
    // processed:         string array TitleTalents[3]
    // processed:         integer array FrameTalents[3]
    // processed:         string array  TalentsChoosePath[64]
    // processed:         string array  TalentsTitle[64]
    // processed:         string array  TalentsDesc[64]
    // processed:         string array  TalentsId[64]
    // processed:         string array  TalentsState[64] // active, disabled, empty
    //endglobals from talentsData
    //globals from libPeriodicSpell:
    timer bj_timer = null
    integer PERIODIC_SPELLS_COUNT = 0
    //endglobals from libPeriodicSpell
    //globals from libSignal:
    //endglobals from libSignal
    //globals from libSpell:
    integer SPELLS_COUNT = 0
    //endglobals from libSpell
    //globals from libSplitedString:
    //endglobals from libSplitedString
    //globals from libVector:
    //endglobals from libVector
    //globals from libCircleEffect:
    //endglobals from libCircleEffect
    //globals from libEffect:
    //endglobals from libEffect
    //globals from libStun:
    //endglobals from libStun
    //globals from libUnit:
    unit lj_casterUnit
    unit lj_unit
    //endglobals from libUnit
    //globals from goldAura:
    constant integer goldAura___SPELL_ID = 'S002'
    constant integer goldAura___BUFF_ID = 'B00L'

    constant real GOLD_AURA_GOLD_COEF = 0.55
    //endglobals from goldAura
    //globals from libAbility:
    //endglobals from libAbility
    //globals from libEvent:
    group libEvent__EVERY_FRAME_GROUP = CreateGroup()
    boolexpr libEvent__EVERY_FRAME_FILTER = null
    integer libEvent__HEALTH_CHANGED_TRIGGERS_COUNT = 0
    //endglobals from libEvent
    //globals from libGrades:
    constant real libGrades___ARMY_ROTATION_PERIODIC_BUFF = 1.

    constant integer libGrades___GOLD_DIGGER_ID = 'R007'
    constant integer libGrades___ARMY_ROTATION_ID = 'R00D'
    constant integer libGrades___ALIANCE_RECRUTION_ID = 'R005'
    constant integer libGrades___ALIANCE_SNIPER_ID = 'R006'
    constant integer libGrades___POWER_OF_THE_DAMNED_ID = 'R002'
    constant integer libGrades___NECROMANCER_INITIATION_ID = 'R00I'
    constant integer libGrades___DOOMGUARD_GRADE_ID = 'R00U'
    constant integer libGrades___LORD_GRADE_ID = 'R00X'
    constant integer libGrades___WARLOCK_GRADE_ID = 'R00W'
    constant integer libGrades___HELLDOG_GRADE_ID = 'R00Y'
    constant integer libGrades___FULL_BELLY_ID = 'R00J'
    constant integer libGrades___HEALER_INITIATION_ID = 'R004'
    constant integer libGrades___HEROIZM_ID = 'R00Q'
    constant integer libGrades___ORC_POWER_ID = 'R008'
    constant integer libGrades___HUNTRESS_GRADE_ID = 'R00L'
    constant integer libGrades___HEAD_HUNTER_GRADE_ID = 'R009'
    constant integer libGrades___ORC_TOWER_GUN_ID = 'R00Z'

    constant integer libGrades___TOWER_FIRST_ABILITY_ID = 'R00S'
    constant integer libGrades___TOWER_SECOND_ABILITY_ID = 'R00K'
    constant integer libGrades___TOWER_THIRD_ABILITY_ID = 'R00R'
    constant integer libGrades___TOWER_FOURTH_ABILITY_ID = 'R00E'
    //endglobals from libGrades
    //globals from libIncome:
    // processed:         integer array libIncome___buildings[100]
    // processed:         integer array libIncome___goldCount[100]
    // processed:         boolean array libIncome___isForTeam[100]
    integer libIncome___size = 0
    integer libIncome___pickedUnitId = 0
    constant integer libIncome___LIB_INCOME_KEY = 12
    constant integer libIncome___INCOME_EVENT_KEY = 14
    integer libIncome___INCOME_TRIGGERS_COUNT = 0
    integer currentIncome = 0
    integer incomeUser = 0
    boolean incomeForTeam = false
    unit incomeBuilding = null
    //endglobals from libIncome
    //globals from libSpawn:
    // processed:         integer array eliteUnits[100]
    integer eliteUnitsCount = 0

    // processed:         integer array libSpawn___barracks[100]
    integer libSpawn___size = 0
    //endglobals from libSpawn
    //globals from libUser:
    //endglobals from libUser
    //globals from noobNative:
    //endglobals from noobNative
    //globals from libDamage:
    constant string DAMAGE_FROM_HAND = "damageFromHand"
    string lj_damageType = ""
    boolean lj_isDamagePhysic = false
    constant trigger libDamage__STARTUP_TRIGGER = CreateTrigger()
    constant trigger libDamage__ON_DAMAGE_TRIGGER = CreateTrigger()
    constant trigger libDamage__ON_MAP_ENTERED_TRIGGER = CreateTrigger()
    integer libDamage__ANY_DAMAGE_TRIGGERS_COUNT = 0
    integer libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT = 0
    integer libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT = 0
    integer libDamage__SPELL_DAMAGE_TRIGGERS_COUNT = 0
    //endglobals from libDamage
    //globals from libHTTP:
    //endglobals from libHTTP
    //globals from libReward:
    constant integer libReward__SUMMON_GOLD_REWARD = 2
    constant integer libReward__SUMMON_XP_REWARD = 6
    constant integer libReward__UNIT_GOLD_REWARD = 7
    constant integer libReward__UNIT_XP_REWARD = 18
    constant integer libReward__BUILD_GOLD_REWARD = 25
    constant integer libReward__BUILD_XP_REWARD = 80
    constant integer libReward__HERO_GOLD_REWARD_PER_LEVEL = 10
    constant integer libReward__HERO_XP_REWARD_PER_LEVEL = 30
    constant integer libReward__ELITE_GOLD_REWARD = 14
    constant integer libReward__ELITE_XP_REWARD = 36
    constant real libReward__TEAM_XP_RANGE = 1200
    constant real libReward__TEAM_XP_COEF = 0.3
    constant real libReward__BUILD_KILLER_GOLD_COEF = 1.1
    constant real libReward__BUILD_KILLER_XP_COEF = 1.1

    constant real libReward__GOLD_DIGGER_LEVEL_BUFF = 0.2
    constant real libReward__SOLO_HERO_XP_BUFF = 1.
    constant real libReward__SOLO_HERO_GOLD_BUFF = 0.5
    constant real libReward__TEAMPLAY_COEF = 1.
    constant real libReward__TEAMPLAY_RANGE = 999999999.
    constant real libReward__BOOKWORM_BUFF = 1.4
    constant real libReward__HEROIZM_XP_BUFF = 1.15
    //endglobals from libReward
    //globals from libSetup:
    //endglobals from libSetup
    //globals from libTime:
    integer GAME_TIME = 0
    integer libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT = 0
    integer timeUI = 0
    integer periodicSpellCountUI = 0
    integer spellCountUI = 0
    //endglobals from libTime
    //globals from RaceMethods:
    integer RaceMethods___currentUserId = - 1
    constant integer RaceMethods___TOWER_SPELL_ID = 'A058'
    //endglobals from RaceMethods
    //globals from holyArmor:
    constant real holyArmor___CHANCE_PER_LEVEL = 0.05
    constant real holyArmor___MIN_CHANCE = 0.05
    constant real holyArmor___SPELL_TIME = 5.
    constant real holyArmor___HEAL_COEF = 0.2

    constant trigger HOLY_ARMOR_ON_DAMAGE_TRIGGER = CreateTrigger()
    //endglobals from holyArmor
    //globals from libTrigger:
    //endglobals from libTrigger
    //globals from Bristleback:
    constant integer Bristleback___DSPELL_ID = 'A02I'
    constant integer Bristleback___SPELL_ID = 'A02H'

    constant real Bristleback___CHANCE = .15
    //endglobals from Bristleback
    //globals from PoisonFeathers:
    constant integer PoisonFeathers___BUFF_ID = 'B003'
    constant integer PoisonFeathers___POISON_ID = 'B004'
    constant integer PoisonFeathers___SPELL_ID = 'A02E'

    constant real PoisonFeathers___DAMAGE = 8.

    constant real PoisonFeathers___PERIODIC = 1.


    constant integer PoisonFeathers___CASTER_KEY = 16
    constant integer PoisonFeathers___DAMAGER_KEY = 18
    //endglobals from PoisonFeathers
    //globals from TalentMethods:
    integer currentUserId = - 1
    //endglobals from TalentMethods
    //globals from darkArrow:
    constant integer darkArrow___UNIT_ID = 'u004'
    constant integer darkArrow___SPELL_ID = 'A01G'

    constant integer darkArrow___DEFAULT_DAMAGE = 10
    constant integer darkArrow___DEFAULT_HEALTH = 100
    constant integer darkArrow___DEFAULT_ARMOR = 1

    constant integer darkArrow___DAMAGE = 5
    constant integer darkArrow___HEALTH = 50
    constant integer darkArrow___ARMOR = 1
    constant real darkArrow___TIME = 30.

    constant string darkArrow___EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    //endglobals from darkArrow
    //globals from deathCoil:
    constant integer deathCoil___SPELL_ID = 'A02W'
    constant integer deathCoil___BASE_ALLY_HEAL = 10
    constant integer deathCoil___ALLY_HEAL_PER_LEVEL = 10
    constant integer deathCoil___BASE_DAMAGE = 40
    constant integer deathCoil___DAMAGE_PER_LEVEL = 10
    constant real deathCoil___BASE_ALLY_DAMAGE_BUFF = 1.5
    constant real deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL = 0.5
    constant real deathCoil___RANGE = 600.
    constant string deathCoil___EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
    //endglobals from deathCoil
    //globals from frostArmor:
    constant integer frostArmor___SPELL_ID = 'A02O'
    constant integer frostArmor___CAST_SPELL_ID = 'A02P'
    //endglobals from frostArmor
    //globals from godShield:
    constant integer godShield___SPELL_ID = 'A00I'
    constant integer godShield___TARGETS_PER_LEVEL = 3
    constant integer godShield___ARMOR = 5
    constant real godShield___RANGE = 350.
    constant string godShield___EFFECT_PATH = "Alliance\\Effect\\RighteousGuard.mdx"
    constant string godShield___SPELL_NAME = "godShield"
    //endglobals from godShield
    //globals from libCapture:
    // processed:         integer array libCapture__registeredBuilds[100]
    // processed:         boolean array libCapture__isBuildingTimed[100]
    integer libCapture__size = 0

    integer libCapture__timedCapturePS = 0

    constant string libCapture__EFFECT_PATH = "Abilities\\Weapons\\Mortar\\MortarMissile.mdl"
    //endglobals from libCapture
    //globals from libCustomSpell:
    integer CUSTOM_SPELLS_COUNT = 0
    //endglobals from libCustomSpell
    //globals from libCustomUi:
    integer CUSTOM_UI_ELEMENTS_COUNT = 0
    real UI_PERIODIC_TIME = .1
    //endglobals from libCustomUi
    //globals from libHero:
    integer heroReviveTextFrame = 0
    // processed:         Icon array playerHeroLifesFrame[10]
    //endglobals from libHero
    //globals from libTeam:
    //endglobals from libTeam
    //globals from miss:
    constant integer miss___SPELL_ID = 'A03F'
    constant integer miss___DEMON_ID = 'E005'
    constant integer miss___SPELL_DEMON_ID = 'A023'
    constant integer miss___BUFF_ID = 'A01X'
    constant real miss___BUFF_PER_LEVEL = 0.04
    constant real miss___BUFF_DEMON_BASE = 0.1
    constant real miss___BUFF_DEMON_PER_LEVEL = 0.05
    constant real miss___BASE_CHANCE = 0.1
    //endglobals from miss
    //globals from nightDamage:
    constant integer nightDamage___SPELL_ID = 'A022'
    constant real nightDamage___DAMAGE_COEF = .35
    //endglobals from nightDamage
    //globals from vampAura:
    constant integer vampAura__SPELL_ID = 'A04H'
    constant string vampAura__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

    constant real vampAura__DRAIN_HP_BASE = .05
    constant real vampAura__DRAIN_HP_PER_LEVEL = .1
    constant real vampAura__SOLOHERO_BUFF = 1.75
    //endglobals from vampAura
    //globals from libEndGame:
    //endglobals from libEndGame
    //globals from libStartGame:
    player libStartGame__pickedPlayer
    string libStartGame__pickedPlayerName

    // processed:         force array libStartGame__udg_PlayerGroup[2]
    trigger libStartGame__sgl_settingsTrigger = CreateTrigger()
    trigger libStartGame__sgl_setSettingsTrigger = CreateTrigger()
    trigger libStartGame__sgl_startGameTrigger = CreateTrigger()

    integer array libStartGame__centerBuilds
    integer libStartGame__size = 0

    boolean GAME_START = false

    location CENTER_POINT
    unit CENTER_UNIT
    //endglobals from libStartGame
    //globals from sync:
    trigger SYNC_TRIGGER = CreateTrigger()
    // processed:         string array TempTrans[1][7]
    //endglobals from sync
    constant integer alianceUltimate__SPELL_ID = 'A00W'
    constant real alianceUltimate__RANGE = 1000.
    constant integer alianceUltimate__DAMAGE_BUFF = 800
    constant real alianceUltimate__DAMAGE_BUFF_TIME = 10.

    constant string alianceUltimate__EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
    constant string alianceUltimate__REVIVE_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"
    constant integer hordeUltimate__SPELL_ID = 'A00X'
    constant integer hordeUltimate__SUMMON_ID = 'o005'
    constant real hordeUltimate__RANGE = 350.
    constant real hordeUltimate__TIME = 15.
    constant integer hordeUltimate__COUNT = 12
    constant integer undeadUltimate___SPELL_ID = 'A01K'
    constant integer undeadUltimate___UNIT_ID = 'u006'
    constant real undeadUltimate___RANGE = 1000.
    constant real undeadUltimate___TIME = 20.

    constant string undeadUltimate___REVIVE_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant string undeadUltimate___CONTROL_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"
    constant integer nightelfUltimate___SPELL_ID = 'A027'
    constant real nightelfUltimate___RANGE = 1000.
    constant real nightelfUltimate___DAMAGE = 2000.
    constant real nightelfUltimate___EFFECT_TIME = 5.

    constant string nightelfUltimate___DAMAGE_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"
    constant string nightelfUltimate___EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallCaster.mdl"
    constant integer daemonUltimate___SPELL_ID = 'A03N'
    constant integer pillage___SPELL_ID = 'A035'
    constant integer pillage___GOLD = 1
    constant string pillage___EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    constant integer fury___SPELL_ID = 'A00E'
    constant integer fury___BUFF_ID = 'A00F'
    constant real fury___HEAL = 35.
    constant real fury___DAMAGE_COEF = 0.3
    constant real fury___PERIODIC = 0.1
    constant integer trollRegen___SPELL_ID = 'A05B'
    constant real trollRegen___HEAL = 100.
    constant real trollRegen___COOLDOWN_TIME = 5

    constant integer ancientsHelp___SPELL_ID = 'A00Y'
    constant real ancientsHelp___RANGE = 450.
    constant string ancientsHelp___EFFECT_PATH = "Abilities\\Spells\\Orc\\AncestralSpirit\\AncestralSpiritCaster.mdl"
    constant integer disenchant___SPELL_ID = 'A030'
    constant real disenchant___RANGE = 250.
    constant real disenchant___TIME = 20.
    constant integer disenchant___ARMOR_BUFF = 2
    constant string disenchant___EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"
    constant real valorShield___DEFENSE_COEF = 0.5

    constant string VALOR_SHIELD_ID = "valorShield"
    constant real VALOR_SHIELD_HEAL_BUFF = 1.3

    constant string valorShield___ON_ORDER_ID = "defend"
    constant string valorShield___OFF_ORDER_ID = "undefend"
    constant integer valorShield___GRADE_LEVEL = 2
    constant integer valorShield___SPELL_ID = 'A00M'
    constant string valorShield___EFFECT_PATH = "Alliance\\Effect\\EmberShield.mdx"
    constant string valorShield___EFFECT_ATTACH = "hand,right"
    constant string heavyArmor___ON_ORDER_ID = "defend"
    constant string heavyArmor___OFF_ORDER_ID = "undefend"

    constant integer heavyArmor___GRADE_LEVEL = 3
    constant integer heavyArmor___SPELL_ID = 'AZ13'
    constant integer heavyArmor___BUFF_ID = 'AZ14'
    constant integer keenEye___SPELL_ID = 'A018'

    constant real keenEye___DISTANCE = 100.
    constant real keenEye___CHANCE_PER_DIST = 0.01
    constant real keenEye___MIN_CHANCE = 0.08
    constant real keenEye___DAMAGE_PER_DIST = 3.
    constant real keenEye___MIN_DAMAGE = 15.
    constant real keenEye___STUN_PER_DIST = 0.1
    constant real keenEye___MIN_STUN = 0.5
    constant integer heal___SPELL_ID = 'A000'
    constant real heal___HEAL = 100.
    constant integer spiritFire___SPELL_ID = 'A00S'
    constant integer spiritFire___CAST_SPELL_ID = 'A003'

    constant real spiritFire___CHANCE = 0.1
    constant real spiritFire___RANGE = 500.
    constant integer godHand___SPELL_ID = 'A02X'
    constant string godHand___EFFECT_PATH = "Abilities\\Spells\\NightElf\\FaerieDragonInvis\\FaerieDragon_Invis.mdl"
    constant integer raiseOfTheDead__SPELL_ID = 'A01N'
    constant integer raiseOfTheDead__SUMMON_ID = 'u00B'
    constant integer raiseOfTheDead__SECOND_SUMMON_ID = 'n00J'
    constant real raiseOfTheDead__TIME = 30.
    constant integer Bloodlust__SPELL_ID = 'A01L'
    constant real Bloodlust__BASE_HEAL_COEF = 0.15
    constant real Bloodlust__HEAL_COEF_PER_SHOT = 0.02
    constant real Bloodlust__MAX_HEAL_COEF = 0.5
    constant string Bloodlust__HASH_ID = "Bloodlust | Spell"

    constant string Bloodlust__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"
    constant integer ghoulefication__UNIT_ID = 'u009'
    constant integer ghoulefication__SPELL_ID = 'A038'

    constant string ghoulefication__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    constant integer ghoulRage__SPELL_ID = 'A039'
    constant integer ghoulRage__BUFF_SPELL_ID = 'A03A'
    constant integer Sadomasohism__SPELL_ID = 'A02J'
    constant integer Sadomasohism__DAMAGE = 3
    constant real Sadomasohism__TIME = 5.

    constant integer Sadomasohism__CASTER_KEY = 19
    constant integer freshMeat__SPELL_ID = 'A02K'
    constant real freshMeat__PERCENT = .5

    constant string freshMeat__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"
    constant integer fullBelly__SPELL_ID = 'A01O'
    constant integer fullBelly__UNIT_ID = 'u000'
    constant real fullBelly__DAMAGE = 75.
    constant real fullBelly__RANGE = 250.
    constant real fullBelly__TIME = 60.

    constant string fullBelly__EFFECT_PATH = "SpellBloodExplosive-Explosive.mdx"
    constant integer moonArmor__SPELL_ID = 'A056'
    constant integer moonArmor__DAMAGE = 30
    constant real moonArmor__CHANCE = .2
    constant real moonArmor__RANGE = 350.
    constant integer moonArmor__MAX_COUNT = 2

    constant string moonArmor__EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"
    constant integer spiritOwl___UNIT_ID = 'n012'
    constant integer spiritOwl___SPELL_ID = 'A057'
    constant real spiritOwl___CHANCE = .4
    constant real spiritOwl___TIME = 15.

    constant string spiritOwl___EFFECT_PATH = ""
    constant integer Troya___SPELL_ID = 'A02G'
    constant integer Troya___UNIT_COUNT = 3
    constant integer PunchRock___SPELL_ID = 'A03L'
    constant real PunchRock___STEAL_PERCENT = 0.2
    constant real PunchRock___STEAL_CHANCE = 0.3
    constant real PunchRock___TIME = 45.

    constant integer PunchRock___CASTER_KEY = 20
    constant integer PunchRock___TARGET_KEY = 21
    constant integer PunchRock___HP_KEY = 22
    constant integer PunchRock___MANA_KEY = 23
    constant integer DemonSummon___SUMMON_ID = 'n00O'
    constant real DemonSummon___TIME = 7.5

    constant integer DemonSummon___SPELL_ID = 'A03J'
    constant real DemonSummon___RANGE = 140.
    constant string DemonSummon___EFFECT_PATH = "Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl"
    constant integer Meteor__SPELL_ID = 'A03K'
    constant real Meteor__STUN_TIME = 1.5
    constant real Meteor__DAMAGE = 60.
    constant real Meteor__RANGE = 200.
    constant string Meteor__EFFECT_PATH = "Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl"
    constant string Meteor__METEOR_PATH = "Units\\Demon\\Infernal\\InfernalBirth.mdl"
    constant integer Meteor__UNIT_DEMON = 24
    constant integer Meteor__X_DEMON = 25
    constant integer Meteor__Y_DEMON = 26
    constant integer infection__ELITE_UNIT_ID = 'n00X'
    constant integer infection__ZOMBIE_UNIT_ID = 'n00W'
    constant integer infection__SPELL_ID = 'A03V'

    constant string infection__EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant integer cursedMark__BUFF_ID = 'B00E'

    constant real cursedMark__UP_DAMAGE_COEF = .25
    constant integer spawnBesov__BUFF_ID = 'B00E'
    constant integer spawnBesov__BES_UNIT_ID = 'n00Y'

    constant integer spawnBesov__SPAWN_BESOV_KEY = 27

    constant real spawnBesov__UP_DAMAGE_COEF = .2
    constant real spawnBesov__LIFE_DURATION = 45.
    constant real spawnBesov__CHANCE = .25

    constant string spawnBesov__EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"
    constant integer demonPower__SPELL_ID = 'A045'

    constant real demonPower__CLEAVE_RANGE = 250
    constant real demonPower__CLEAVE_COEF = 1.
    constant real demonPower__CLEAVE_CHANCE = .25

    constant string demonPower__EFFECT_PATH = ""
    constant integer bloodRampage___SPELL_ID = 'A046'
    constant integer LORD_BLOOD_RAMPAGE_BUFF_ID = 'B00G'
    constant real LORD_BLOOD_RAMPAGE_CHANCE = 0.45
    constant real bloodRampage___DAMAGE = 6
    constant real bloodRampage___PERIODIC = 0.1
    constant integer fireIce___SPELL_ID = 'A047'

    constant integer fireIce___SPELL_DUMMY_ID = 'A048'

    constant real fireIce___CHANCE = .15

    constant integer magicFire___SPELL_ID = 'A04E'

    constant real magicFire___DAMAGE_BASE = 35.
    constant real magicFire___CHANCE = .3
    constant real magicFire___MANA_COEF = .5

    constant string magicFire___LIGHTNING_PATH = "MBUR"
    constant string magicFire___EFFECT_PATH = "Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl"
    constant integer Repair___SPELL_ID = 'A058'

    constant real Repair___TIME = 25.
    constant real Repair___PERIODIC = 1
    constant real Repair___HEAL_PER_SECOND = 15.

    constant string Repair___EFFECT_PATH = "units\\human\\Peasant\\Peasant.mdx"
    constant integer explosiveShells___GRADE_LEVEL = 4
    constant integer explosiveShells___SPELL_ID = 'A00H'
    constant string explosiveShells___EFFECT_PATH = "Talent\\Effect\\FireNova.mdx"

    constant real explosiveShells___CHANCE = 0.2
    constant real explosiveShells___DAMAGE = 30.
    constant real explosiveShells___RANGE = 300.
    constant integer blink__SPELL_ID = 'A00R'
    constant real blink__RANGE = 1000.
    constant real blink__COOLDOWN = 60.

    constant string blink__EFFECT_START_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl"
    constant string blink__EFFECT_TARGET_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkTarget.mdl"
    constant integer fenixFire__SPELL_ID = 'A033'
    constant integer fenixFire__SUMMON_ID = 'h00X'
    constant real fenixFire__RANGE = 500.
    constant real fenixFire__TIME = 12.
    constant real fenixFire__PERIODIC = 0.03
    constant real fenixFire__SPEED = 5.
    constant integer speedUp__GRADE_LEVEL = 1
    constant integer speedUp__SPELL_ID = 'A04L'
    constant integer speedUp__CAST_ID = 'A04M'
    constant real speedUp__CHANCE = .15

    constant integer garrison__GRADE_LEVEL = 3
    constant integer garrison__SPELL_ID = 'A04K'
    constant integer garrison__FIRST_UNIT_ID = 'h005'
    constant integer garrison__SECOND_UNIT_ID = 'h00B'

    constant real garrison__FIRST_COUNT = 3.
    constant real garrison__SECOND_COUNT = 1.
    constant real garrison__NEED_DAMAGE = 400.

    constant integer garrison__GARRISON_KEY = 28
    constant integer hawkEye__GRADE_LEVEL = 2
    constant integer hawkEye__SPELL_ID = 'A04J'

    constant real hawkEye__DISTANCE = 50.
    constant real hawkEye__DAMAGE_PER_DIST = 2.5
    constant integer pillageTower__GRADE_LEVEL = 1
    constant integer pillageTower__SPELL_ID = 'A04Q'
    constant string pillageTower__EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    constant integer dealDevil__GRADE_LEVEL = 2
    constant integer dealDevil__SPELL_ID = 'A04R'
    constant real dealDevil__BASE_CHANCE = .07
    constant real dealDevil__CHANCE_PER_GOLD = 0.01
    constant real dealDevil__REQUIRED_GOLD = 30
    constant string dealDevil__EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    constant integer deathGold___GRADE_LEVEL = 4
    constant integer deathGold___SPELL_ID = 'A04S'

    constant integer deathGold___DRAIN_UNIT_GOLD = 2
    constant integer deathGold___DRAIN_HERO_GOLD = 10
    constant real deathGold___RANGE_BASE = 500.

    constant string deathGold___EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    constant integer hellFire___GRADE_LEVEL = 1
    constant integer hellFire___SPELL_ID = 'A04U'
    constant integer hellFire___SPELL_BUFF_ID = 'A04T'
    constant integer hellFire___BUFF_ID = 'B00M'

    constant real hellFire___NEED_STUCK = 3
    constant integer hellFire___HELL_FIRE = 29
    constant integer hellFire___HELL_TIMER = 30

    constant real hellFire___DAMAGE_PER_SECOND = 15
    constant real hellFire___DAMAGE_EXPLOSION = 50

    constant real hellFire___RANGE = 300.
    constant real hellFire___PERIODIC = 0.1

    constant string hellFire___EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"
    constant integer desiccation___GRADE_LEVEL = 1
    constant integer desiccation___SPELL_ID = 'A04W'
    constant integer desiccation___SPELL_BUFF_ID = 'A04V'
    constant integer desiccation___BUFF_ID = 'B00N'
    constant integer desiccation___UNIT_ID = 'u00B'

    constant real desiccation___DAMAGE_PER_SECOND = 15
    constant real desiccation___TIME = 15.

    constant real desiccation___PERIODIC = 0.1

    constant string desiccation___EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    constant integer obsession__GRADE_LEVEL = 2
    constant integer obsession__SPELL_ID = 'A04Y'
    constant real obsession__BASE_CHANCE = .12
    constant real obsession__COOLDOWN_TIME = 3.
    constant string obsession__EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"
    constant integer occultism__SPELL_ID = 'AZ11'
    constant integer occultism__SUMMON_ID = 'n00I'
    constant real occultism__SPAWN_PERIODIC = 0.3
    constant real occultism__SUMMON_TIME = 30.
    constant integer occultism__COUNT = 5
    constant real occultism__RANGE = 400.
    constant string occultism__EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant integer cruelNature__SPELL_ID = 'AZ12'
    constant real cruelNature__RANGE = 900
    constant integer cruelNature__GRADE_LEVEL = 4
    constant real cruelNature__DAMAGE = 2000.

    constant string cruelNature__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    constant string cruelNature__NAME = "cruelNature"
    constant integer Control__ATTACK_ID = 'A00T'
    constant integer Control__MOVE_ID = 'A00U'
    constant integer Control__KEEP_ID = 'A00V'
    constant integer ressurection___SPELL_ID = 'A00N'
    constant string ressurection___SPELL_NAME = "ressurection"

    constant integer ressurection___ARMOR_START_BUFF = 1
    constant integer ressurection___ARMOR_PER_LEVEL = 1
    constant real ressurection___RANGE = 600.
    constant real ressurection___RESPAWN_TIME = 3.

    constant string ressurection___RESPAWN_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"
    constant string ressurection___RESPAWN_WAIT_EFFECT_PATH = "Abilities\\Spells\\Orc\\Reincarnation\\ReincarnationTarget.mdl"
    constant string ressurection___EFFECT_PATH = "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl"
    constant integer Zap___SPELL_ID = 'A00D'
    constant real Zap___STUN_TIME_PER_LEVEL = 0.5
    constant real Zap___DAMAGE_PER_LEVEL = 30.
    constant real Zap___BUILD_DAMAGE_COEF = 0.5
    constant real Zap___RANGE = 350.
    constant string Zap___EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
    constant integer ThunderCloud__MIN_DAMAGE_PER_LEVEL = 2
    constant integer ThunderCloud__MAX_DAMAGE_PER_LEVEL = 4
    constant real ThunderCloud__RANGE = 550.
    constant real ThunderCloud__TIME = 5.
    constant real ThunderCloud__TIME_COEF_PER_LEVEL = .5
    constant real ThunderCloud__TIME_PERIODIC = 0.5
    constant string ThunderCloud__LIGHTNING_NAME = "CLPB"
    constant string ThunderCloud__EFFECT_PATH = "Abilities\\Weapons\\ChimaeraLightningMissile\\ChimaeraLightningMissile.mdl"
    constant integer Storm__SPELL_ID = 'A00Q'
    constant string Storm__ORDER_ID = "invisibility"
    constant real Storm__MIN_DAMAGE = 50.
    constant real Storm__DAMAGE_PER_LEVEL = 70.
    constant real Storm__RANGE_DAMAGE_COEF = 0.4
    constant real Storm__RANGE_DAMAGE_BUFF_PER_LEVEL = 0.1
    constant real Storm__BUILD_DAMAGE_COEF = 0.25
    constant real Storm__PERIODIC = 1.
    constant real Storm__RANGE = 750.
    constant real Storm__AROUND_DAMAGE_RANGE = 200.

    constant string Storm__EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
    constant string Storm__STOMP_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl"
    constant string Storm__RAIN_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonRain.mdl"
    constant integer arrowHail___SPELL_ID = 'A01D'
    constant integer arrowHail___DARK_ARROW_ABILITY_ID = 'A01G'
    constant integer arrowHail___DEFAULT_ARROWS_COUNT = 4
    constant integer arrowHail___ARROWS_PER_LEVEL = 2

    constant real arrowHail___BUILD_DAMAGE_COEF = 0.25
    constant real arrowHail___DEFAULT_DAMAGE = 15.
    constant real arrowHail___DAMAGE_PER_LEVEL = 5.
    constant real arrowHail___RANGE = 125.
    constant real arrowHail___DAMAGE_RANGE = 125.
    constant real arrowHail___SPEED = 35.


    constant string arrowHail___DEFAULT_EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
    constant string arrowHail___DEFAULT_ARROW_PATH = "Abilities\\Weapons\\Arrow\\ArrowMissile.mdl"
    constant string arrowHail___DARK_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant string arrowHail___DARK_ARROW_PATH = "Abilities\\Spells\\Other\\BlackArrow\\BlackArrowMissile.mdl"

    integer arrowHail___counter = 0
    constant integer Charm___SUMMON_ID = 'u004'
    constant real Charm___TIME = 20.

    constant integer Charm___SPELL_ID = 'A01F'
    constant real Charm___TIME_PER_LEVEL = 3.
    constant real Charm___ELITE_UNIT_TIME_COEF = 3.
    constant real Charm___RANGE = 250.
    constant string Charm___EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"
    constant string Charm___BUFF_EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"
    constant integer tumblestone__SPELL_ID = 'A03E'
    constant integer tumblestone__SUMMON_ID = 'u004'
    constant integer tumblestone__BUFFED_SUMMON_ID = 'n00K'
    constant integer tumblestone__BUILD_ID = 'u00A'
    constant real tumblestone__TIME = 20.
    constant real tumblestone__SUMMON_TIME = 45.
    constant real tumblestone__RANGE = 750.
    constant real tumblestone__PERIODIC = 2.
    constant integer tumblestone__BASE_DEAD_SPAWN_LIMIT = 3
    constant integer tumblestone__DEAD_SPAWN_LIMIT_PER_LEVEL = 1
    constant integer tumblestone__SKELETON_SPAWN_LIMIT_PER_LEVEL = 1

    constant string tumblestone__SUMMON_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant string tumblestone__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    constant integer immolation__SPELL_ID = 'A025'
    constant integer immolation__DEMON_ID = 'E005'
    constant integer immolation__SPELL_DEMON_ID = 'A023'

    constant real immolation__MANA_BASE = 4.
    constant real immolation__MANA_PER_LEVEL = 2.
    constant real immolation__SOLOHERO_PERCENT = .15

    constant real immolation__DAMAGE_BASE = 8.
    constant real immolation__DAMAGE_DEMON_BASE_COEF = 0.2
    constant real immolation__DAMAGE_DEMON_COEF = 0.1
    constant real immolation__DAMAGE_PER_LEVEL = 3.

    constant real immolation__COOLDOWN = 1.

    constant real immolation__RANGE = 200.

    constant string immolation__EFFECT_PATH = "Abilities\\Spells\\NightElf\\Immolation\\ImmolationDamage.mdl"
    constant integer magictouch__SPELL_ID = 'A028'


    constant real magictouch__MANA_PER_LEVEL = 20.
    constant real magictouch__MANA_BASE = 35.
    constant real magictouch__DAMAGE_BASE = 45.
    constant real magictouch__DAMAGE_PER_LEVEL = 25.
    constant real magictouch__TARGET_BASE = 1

    constant real magictouch__SOLOHERO_PERCENT = .2

    constant real magictouch__RANGE = 250.

    constant string magictouch__LIGHTNING_PATH = "MBUR"
    constant string magictouch__EFFECT_PATH = "Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl"
    constant integer morph___DEMON_ID = 'E005'

    constant real morph___HEAL = 0.1
    constant string morph___EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"
    constant integer callOfTheCold___SPELL_ID = 'A02Q'
    constant integer callOfTheCold___SUMMON_ID = 'u007'
    constant integer callOfTheCold___GRADE_ID = 'R00P'
    constant real callOfTheCold___TIME = 60.
    constant integer blizzard___SPELL_ID = 'A02U'
    constant integer blizzard___BASE_STUN_TIME = 1
    constant integer blizzard___BASE_DAMAGE = 25
    constant integer blizzard___STUN_TIME_PER_LEVEL = 1
    constant integer blizzard___DAMAGE_PER_LEVEL = 25
    constant real blizzard___SPEED = 20.
    constant real blizzard___PERIODIC = 0.03
    constant real blizzard___HERO_COEF = 0.25
    constant real blizzard___DISTANCE = 650.
    constant real blizzard___RANGE = 200.
    constant string blizzard___EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl"
    constant integer sleep__SPELL_ID = 'A041'
    constant string sleep__SPELL_NAME = "sleep"
    constant real sleep__TIME = 20.
    constant real sleep__PERIODIC = 1.
    constant real sleep__LIFE_BASE = 0.
    constant real sleep__LIFE_PER_LEVEL = 5.
    constant real sleep__MANA_BASE = 10.
    constant real sleep__MANA_PER_LEVEL = 5.
    constant string sleep__EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"
    constant string miniExplosion__SPELL_TEXT_ID = "miniExplosion"
    constant integer miniExplosion__SPELL_ID = 'A03X'
    constant integer miniExplosion__RANGE_PER_LEVEL = 25
    constant real miniExplosion__RANGE = 275.
    constant string miniExplosion__EFFECT_PATH = "Talent\\Effect\\FireNova.mdx"
    constant real miniExplosion__DAMAGE_COEF_BASE = 0.25
    constant real miniExplosion__MANA_COEF = 0.15
    constant real miniExplosion__DAMAGE_COEF_PER_LEVEL = 0.05
    constant real miniExplosion__DAMAGE_BASE = 40
    constant real miniExplosion__DAMAGE_PER_LEVEL = 10
    constant real miniExplosion__MAX_DAMAGE_BASE = 225
    constant real miniExplosion__MAX_DAMAGE_PER_LEVEL = 25
    constant real miniExplosion__TIME_CAST = 4.0
    constant integer miniExplosion__MAX_COUNT = 22
    constant integer miniExplosion__MEG_X = 31
    constant integer miniExplosion__MEG_Y = 32
    constant integer chomusukeFirst__SPELL_ID = 'A03W'
    constant integer chomusukeFirst__UNIT_ID = 'o006'

    constant integer chomusukeFirst__COUNT = 1
    constant integer chomusukeFirst__MIN_DAMAGE = 14
    constant integer chomusukeFirst__DAMAGE_PER_LEVEL = 5
    constant integer chomusukeFirst__MIN_HEALTH = 315
    constant integer chomusukeFirst__HEALTH_PER_LEVEL = 35
    constant integer chomusukeFirst__MIN_ARMOR = 5
    constant integer CHOMUSUKE_KEY = 33
    constant integer MEGUMIN_KEY = 34
    constant real chomusukeFirst__BASE_CHANCE = 0.5

    constant real chomusukeFirst__RANGE = 300.
    constant string chomusukeFirst__EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"
    constant integer chomusukeSecond___SPELL_ID = 'A05I'
    constant integer chomusukeSecond___UNIT_ID = 'o006'
    constant real chomusukeSecond___DAMAGE = 15.
    constant real chomusukeSecond___RANGE = 250.
    constant real chomusukeSecond___NEED_MANA = 85.

    //private constant string EFFECT_PATH = "SpellBloodExplosive-Explosive.mdx"
    constant integer redMazoku___SPELL_ID = 'A03Y'
    constant integer redMazoku___BUFF_ID = 'A044'
    constant real redMazoku___MANA_PER_LEVEL = 60
    constant real redMazoku___MANA_REGEN_PER_LEVEL = 1
    constant real MAZOKU_DAMAGE = 3
    constant real redMazoku___MAZOKU_DAMAGE_HAND_COEF = 1.5
    constant real MAZOKU_RANGE = 300
    constant real MAZOKU_TIME = 10.
    constant integer MAZOKU_KEY = 35
    constant integer MAZOKUU_KEY = 36
    constant real redMazoku___PERIODIC = 0.5
    constant integer Explosion___SPELL_ID = 'A040'
    constant string Explosion___SPELL_NAME = "Explosion"
    constant real Explosion___RANGE = 600
    constant real Explosion___STUN_TIME = 5.
    constant real Explosion___DAMAGE = 150.
    constant real Explosion___DAMAGE_LEVEL_COEF = 250
    constant real Explosion___BUILD_DMG_COEF = 0.75
    constant real Explosion___TIME_CAST = 7.
    constant real Explosion___TIME_SLEEP = 15.
    constant real Explosion___MEGA_EXPLOSION_COEF = 2.
    constant string Explosion___EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"
    constant integer oversaturation___SPELL_ID = 'A04B'

    constant real oversaturation___DRAIN_HEAL = 5
    constant real oversaturation___DRAIN_HEAL_PER_LEVEL = 5
    constant real oversaturation___DRAIN_MANA = 2
    constant real oversaturation___RANGE = 550.
    constant real oversaturation___PERIODIC = 0.5
    constant real oversaturation___DURATION_BASE = 30

    constant integer oversaturation___TIMER_KEY = 38
    constant integer oversaturation___TIMEREND_KEY = 39
    constant integer oversaturation___UNIT_KEY = 40
    constant integer oversaturation___HEAL_KEY = 41
    constant integer oversaturation___MANA_KEY = 42

    constant real oversaturation___DRAIN_COEF = .35

    constant string oversaturation___EFFECT_PATH = "Abilities\\Spells\\Human\\Banish\\BanishTarget.mdl"
    constant integer pentagram___SPELL_ID = 'A04C'
    constant integer pentagram___BUFF_ID = 'A04F'

    constant real pentagram___DRAIN_BASE = 5
    constant real pentagram___DRAIN_PER_LEVEL = 3
    constant real pentagram___RANGE_BASE = 320.
    constant real pentagram___RANGE_PER_LEVEL = 30.
    constant real pentagram___PERIODIC = 0.1
    constant real pentagram___DURATION_BASE = 20
    constant real pentagram___DURATION_DEBAFF = 10

    constant integer pentagram___MAX_COUNT = 22

    constant integer pentagram___TIMER_KEY = 43
    constant integer pentagram___UNIT_KEY = 44
    constant integer pentagram___DRAIN_KEY = 45
    constant integer pentagram___RANGE_KEY = 46
    constant integer pentagram___X_KEY = 47
    constant integer pentagram___Y_KEY = 48
    constant integer pentagram___GROUP_KEY = 49
    constant integer pentagram___DEBUFF_KEY = 50
    constant integer pentagram___REGEN_KEY = 51

    constant real pentagram___SOLOHERO_DRAIN_COEF = .35
    constant real pentagram___SOLOHERO_BASE_HP = 250.
    constant integer pentagram___SOLOHERO_BASE_DMG = 25
    constant real pentagram___SOLOHERO_BASE_ARM = 2.
    constant real pentagram___SOLOHERO_DURATION = 60.
    constant integer pentagram___SOLOHERO_UNIT_ID = 'n00Z'
    constant integer pentagram___SOLOHERO_HP_KEY = 52
    constant integer pentagram___SOLOHERO_DMG_KEY = 53
    constant integer pentagram___SOLOHERO_ARM_KEY = 54
    constant string pentagram___SOLOHERO_EFFECT_PATH = "Abilities\\Spells\\Undead\\Darksummoning\\DarkSummonTarget.mdl"
    constant string pentagram___SOLOHERO_EFFECT_TARGET = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"

    constant string pentagram___EFFECT_PENT = "Abilities\\Spells\\Undead\\DarkSummoning\\DarkSummonMissile.mdl"
    constant string pentagram___EFFECT_PENTAGRAM = "DRAL"
    unit lifeSteal__cast
    unit lifeSteal__target
    real lifeSteal__unitx
    real lifeSteal__unity
    real lifeSteal__unitax
    real lifeSteal__unitay
    constant real lifeSteal__BBlCOTA = 100.
    constant integer lifeSteal__SPELL_ID = 'A04D'
    constant integer lifeSteal__MAX_COUNT = 3
    constant real lifeSteal__TIME = 10.
    constant real lifeSteal__PERIODIC = 0.05
    constant real lifeSteal__DRAIN_BASE = 9
    constant real lifeSteal__DRAIN_PER_LEVEL = 3
    constant real lifeSteal__MAX_DISTANCE = 1400
    constant real lifeSteal__RANGE = 300.


    constant integer lifeSteal__SOLOHERO_MAX_COUNT = 5
    constant real lifeSteal__SOLOHERO_DRAIN_COEF = 1.3
    constant integer waterPunch___SPELL_ID = 'A05C'
    constant integer waterPunch___BASE_DAMAGE = 20
    constant integer waterPunch___DAMAGE_PER_LEVEL = 20
    constant integer waterPunch___BASE_HEAL = 20
    constant integer waterPunch___HEAL_PER_LEVEL = 20
    constant real waterPunch___SPEED = 30.
    constant real waterPunch___DAMAGE_UNDEAD_COEF = 2
    constant real waterPunch___PERIODIC = 0.03
    constant real waterPunch___DISTANCE = 600.
    constant real waterPunch___RANGE = 200.
    constant string waterPunch___EFFECT_PATH = "Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveMissile.mdl"
    constant integer blessing___SPELL_ID = 'A05D'
    constant integer blessing___BASE_HEAL = 35
    constant integer blessing___HEAL_PER_LEVEL = 35
    constant integer blessing___BASE_MAX_COUNT = 2
    constant integer blessing___MAX_COUNT_LEVEL = 2
    constant real blessing___RANGE = 400.
    constant real blessing___RES_COEF = .5
    constant string blessing___EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
    constant string blessing___RES_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"
    constant integer waterSurface___SPELL_ID = 'A05F'
    constant string waterSurface___EFFECT_PATH = "Aqua\\Effect\\ArcaneExplosion.mdx"
    constant string waterSurface___WARNING_EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"
    constant real waterSurface___BASE_DAMAGE = 20
    constant real waterSurface___DAMAGE_PER_LEVEL = 12
    constant real waterSurface___HEAL_PER_LEVEL = 16
    constant real waterSurface___DAMAGE_UNDEAD_COEF = 1.5
    constant real waterSurface___RANGE = 400
    constant integer waterSurface___BOOL_KEY = 55
    constant real waterSurface___END = 2
    constant real waterSurface___SCALE = 1.75
    constant real waterSurface___PERIODIC = 5
    hashtable hash = InitHashtable()
    gamecache cache = InitGameCache("cache")

    integer lj_int = 0
    integer lj_int2 = 0
    integer lj_int3 = 0
    group lj_group = null
    real lj_real = 0.
    real lj_real2 = 0.
    boolean lj_bool = false
    boolean lj_bool2 = false
    constant string STUN_EFFECT_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderclapTarget.mdl"
    constant string FREEZE_EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathTargetArt.mdl"
    constant integer CANCEL_ORDER = 851976
    constant real DEFAULT_SPAWN_PERIODIC = 12
    constant real ELITE_SPAWN_PERIODIC = 16.
    constant integer SPAWN_LIMIT = 36
    constant integer ELITE_UNITS_LIMIT = 12
    constant integer TOWERS_LIMIT = 4
    constant integer DEFAULT_HERO_LEVEL = 1
    constant integer HERO_LIFES = 3
    constant real CENTER_CAPTURE_TIME = 180.
    constant real CENTER_CAPTURE_RJ_TIME = 360.
    constant real CENTER_CAPTURE_DAMAGE = 0.4
    constant real CENTER_CAPTURE_DAMAGE_RANGE = 900.
    constant integer RANDOM_RACE_GOLD = 75
    constant integer RANDOM_TALENT_GOLD = 75
    constant real CAMERA_ZOOM = 2700.
    constant integer PICK_FRAMES_COUNT = 32

    string LOG_LEVEL = "errors"
    constant string EMPTY_ID = "empty"
    constant string TALENT_ACTIVE_STATE = "active"
    constant string TALENT_DISABLED_STATE = "disabled"
    constant string TALENT_ON_UPDATE_STATE = "onupdate"

    real PICK_TIME = 180.
    real INCOME_PERIODIC = 2.00
    integer INIT_GOLD_COUNT = 0
    integer INIT_INCOME = 1
    integer BANNED_RACES = 0
    integer BANNED_TALANTS = 0
    string REJIME = "teams"
    string CHOICE_REJIME = "std"
    boolean RACE_LIMIT = true
    string TIME = "winter"
    string GAME_TYPE = "prod"
    constant integer miner___MINER_KEY = 56
    constant integer capitalistTalent__GOLD_START = 300
    constant integer capitalistTalent__GOLD_MEDIUM = 1000
    constant integer capitalistTalent__GOLD_END = 2000
    constant real capitalistTalent__WAIT_TIME_END = 1800
    constant real capitalistTalent__WAIT_TIME_MEDIUM = 900
    boolean KeySpan
    integer ChooseBackdrop
    // processed:         integer array Choose[31]
    // processed:         integer array ChooseBut[31]

    // processed:         string array TitlePick[1]
    // processed:         integer array FramePick[1]

    // processed:         integer array playerRace[6]
    // processed:         integer array playerTalent[6]
    // processed:         integer array playerName[6]
    // processed:         integer array playerGoldIcon[6]
    // processed:         integer array playerGold[6]
    // processed:         integer array playerUnitsIcon[6]
    // processed:         integer array playerUnits[6]
    // processed:         integer array playerHeroLifes[10]

    integer QRCode
    integer heroReviveText

    // processed:         unit array Bit[8]
    unit EndTrans
    unit EndTransT

    constant integer bladeAzzinoth__ITEM_ID = 'I00K'
    constant real bladeAzzinoth__NEED_DAMAGE = 3
    constant integer bladeAzzinoth__HashString = 57
    constant real bladeAzzinoth__DAMAGE_COEF = 1.25
    constant real bladeAzzinoth__SOLOHERO_COEF = .3
    constant integer godHummer__ITEM_ID = 'I003'
    constant real godHummer__HEAL_COEF = 1.5
    constant real godHummer__DAMAGE_COEF = .5
    constant real godHummer__DAMAGE_RANGE = 150.
    constant real godHummer__UNDEAD_DAMAGE_COEF = 1.25
    constant integer Thunderer___SPELL_ID = 'A02N'
    constant integer Thunderer___UNIT_ID = 'o003'

    constant integer Thunderer___COUNT = 1
    constant integer Thunderer___MIN_DAMAGE = 20
    constant integer Thunderer___DAMAGE_PER_LEVEL = 2
    constant integer Thunderer___MIN_HEALTH = 250
    constant integer Thunderer___HEALTH_PER_LEVEL = 25
    constant integer Thunderer___MIN_ARMOR = 2
    constant real Thunderer___ARMOR_PER_LEVEL = 0.5

    constant real Thunderer___RANGE = 300.
    constant real Thunderer___TIME = 40.
    constant string Thunderer___EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
    constant integer thrallThundererItem___ITEM_ID = 'I004'
    constant real thrallThundererItem___MANA_COEF = 0.3
    constant real thrallThundererItem___NEED_MANA = 80.
    constant real thrallThundererItem___DAMAGE_COEF = 0.3

    constant string thrallThundererItem___BURN_EFFECT_PATH = "Abilities\\Spells\\Human\\Feedback\\SpellBreakerAttack.mdl"
    constant string thrallThundererItem___LIGHTNING_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
    constant string thrallThundererItem___STOMP_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl"
    constant integer darkRanger___ITEM_ID = 'I00A'
    constant real darkRanger___DAMAGE_PER_SHOT = 3.
    constant integer lichKingCrown___ITEM_ID = 'I00Q'
    constant integer lichKingCrown___SPELL_ID = 'A02V'
    constant integer lichKingCrown___SUMMON_ID = 'n00I'
    constant real lichKingCrown___SPAWN_PERIODIC = 0.3
    constant real lichKingCrown___SUMMON_TIME = 45.
    constant integer lichKingCrown___MAX_STRENGTH = 25
    constant string lichKingCrown___EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
    constant integer nathrezimSphere___ITEM_ID = 'I00W'
    constant integer nathrezimSphere___SPELL_ID = 'A03M'
    constant integer nathrezimSphere___BUFF_ID = 'A04O'

    integer nathrezimSphere___SUMMON_ID
    constant integer nathrezimSphere___BASE_SUMMON_ID = 'e007'

    constant real nathrezimSphere___DAMAGE_PER_SECOND = 6.
    constant real nathrezimSphere___PERIODIC = 0.1

    constant string nathrezimSphere___EFFECT_PATH = "Abilities\\Spells\\Undead\\Darksummoning\\DarkSummonTarget.mdl"
    constant integer cloakOfPuryfication__ITEM_ID = 'I00E'
    constant real cloakOfPuryfication__DAMAGE = 30.
    constant real cloakOfPuryfication__DAMAGE_RANGE = 300.

    constant real cloakOfPuryfication__AURA_EFFECT_SCALE = 5.925
    constant string cloakOfPuryfication__EFFECT_PATH = "Abilities\\Spells\\Human\\Feedback\\SpellBreakerAttack.mdl"
    constant string cloakOfPuryfication__AURA_PATH = "Ambition_Aura_standardBlue.mdx"
    constant integer dispelWand__SPELL_ID = 'A019'
    constant integer dispelWand__SPELL_ID_2 = 'A03C'
    constant integer dispelWand__SPELL_ID_3 = 'A03D'

    constant real dispelWand__RANGE = 250.
    constant real dispelWand__RANGE_2 = 500.
    constant real dispelWand__RANGE_3 = 350.
    constant integer kenariusHorn__SPELL_ID = 'A04G'

    constant string kenariusHorn__RANGE_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl"
    constant string kenariusHorn__TARGET_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl"
    constant string kenariusHorn__EFFECT_PATH = "buildings\\other\\HornOfCenarius\\HornOfCenarius.mdl"

    constant real kenariusHorn__TIME = 20.
    constant real kenariusHorn__RANGE = 750.
    constant real kenariusHorn__HP_REGEN = 15.
    constant real kenariusHorn__PERIODIC = 0.25
    constant integer combatClaw__ITEM_ID = 'I00Y'
    constant real combatClaw__DAMAGE_UP = 3
    constant integer totemInvisibility___SPELL_ID = 'A052'
    constant integer totemInvisibility___BUFF_ID = 'A051'

    constant string totemInvisibility___RANGE_EFFECT_PATH = "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl"
    constant string totemInvisibility___TARGET_EFFECT_PATH = "Abilities\\Spells\\Human\\Invisibility\\InvisibilityTarget.mdl"
    constant string totemInvisibility___EFFECT_PATH = "buildings\\nightelf\\MoonWell\\MoonWell.mdl"

    constant real totemInvisibility___TIME = 20.
    constant real totemInvisibility___RANGE = 500.
    constant real totemInvisibility___PERIODIC = 0.1
    constant integer zeusLightning___SPELL_ID = 'A999'
    constant real zeusLightning___PERIODIC = 1.
    constant real zeusLightning___TIME = 10.
    constant real zeusLightning___DAMAGE = 50.
    constant string zeusLightning___EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
    constant integer crossOfRebirth___ITEM_ID = 'IZ01'
    constant integer crossOfRebirth___SPELL_ID = 'AZ07'
    constant real crossOfRebirth___HEAL = .15
    constant real crossOfRebirth___TIME = 4.
    constant integer runeOfInvulnerability___SPELL_ID = 'AZ08'
    constant real runeOfInvulnerability___TIME = 15.
    constant integer giftItem___ITEM_ID = 'I00O'
    constant integer giftItem___GHOST_ID = 'h00I'
    constant integer giftItem___STAFF_ID = 'I00P'

    integer array giftItem___ITEM_RANDOM
    string array giftItem___EFFECT_PATHS
    integer giftItem___MAX_ITEM

    constant integer giftItem___MAX_GOLD = 100
    constant integer giftItem___MIN_GOLD = 40
    constant integer giftItem___MAX_EXP = 400
    constant integer giftItem___MIN_EXP = 100

    constant integer giftItem___DAMAGE_UP = 3
    constant real giftItem___HP_UP = 35
    constant integer inferno__SPELL_ID = 'A036'
    constant real inferno__PERIODIC = 0.03
    constant real inferno__BASE_DAMAGE = 0.1
    constant real inferno__DAMAGE_PER_ITERATION = 0.01
    constant real inferno__DAMAGE_PER_LEVEL = 0.1
    constant real inferno__TIME = 10.
    constant string inferno__EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilMissile.mdl"
    constant string inferno__EFFECT_END_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
    constant integer tombRider__SPELL_ID = 'A037'
    location array TOWER_POINT
    unit array TOWER_UNIT




    string dalbaebAchievement___TITLE = "Долбоеб"
    string dalbaebAchievement___REWARD = "Награда: Смерть героя приносит 25 ед. золота."
    string dalbaebAchievement___ICON = "ReplaceableTextures\\CommandButtons\\BTNSpiritLink.blp"
    string dalbaebAchievement___TASK = "Погибнуть героем 10 раз (0/10)."
    quest dalbaebAchievement___QUEST = null
    questitem dalbaebAchievement___TASK_ITEM = null
    string cannibalAchievement___TITLE = "Людоед"
    string cannibalAchievement___REWARD = "Награда: Смерть юнита приносит 1 ед. золота."
    string cannibalAchievement___ICON = "ReplaceableTextures\\CommandButtons\\BTNCannibalize.blp"
    string cannibalAchievement___TASK = "Потерять 200 юнитов (0/200)."
    quest cannibalAchievement___QUEST = null
    questitem cannibalAchievement___TASK_ITEM = null
    constant integer MAX_TALENT_CAT_SLOTS = 12
    integer ARMY_TALENTS_COUNT = 0
    integer RESOURCES_TALENTS_COUNT = 0
    integer HERO_TALENTS_COUNT = 0
    constant string StatsUI___UNKNOWN_ICON = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
    constant string StatsUI___UNITS_ICON = "ReplaceableTextures\\CommandButtons\\BTNFootman.blp"
    constant string StatsUI___KILLS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSteelMelee.blp"
    constant string StatsUI___DEATHS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSkeletonWarrior.blp"
    constant string WaitForPlayersUI___WAIT_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
    constant string WaitForPlayersUI___DISABLED_PLAYER_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNCancel.blp"
    constant string WaitForPlayersUI___READY_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSkillz.blp"
    constant real GIFTS_SPAWN_PERIODIC = 45.
    constant real SNOWMAN_SPAWN_PERIODIC = 30.
    constant real SNOWSTORM_SPAWN_PERIODIC = 120.
    constant real SNOW_SPAWN_PERIODIC = 2.5
    constant real SNOWSTORM_DURATION = 60.
    constant real SNOW_DURATION = 160.
    boolean SNOWSTORM = false
    constant real CHRISTMAS_TREE_PERIODIC = 25.

    timer timerWinter = null
    timer timerSnowman = null
    constant integer giftId = 'I00O'
    constant integer iceSpellId = 'A05J'
    constant integer iceBuffId = 'B00O'
    constant integer snowmanId = 'n013'
    constant integer christmasTreeId = 'n014'
    constant integer snowId = 'Nsnw'
    constant real snowStormChance = .5
    constant real iceSnowman__PERIODIC = 0.5

    constant integer iceSnowman__X_SNOWMAN = 59
    constant integer iceSnowman__Y_SNOWMAN = 60
    constant integer iceSnowman__TERRAIN_SNOWMAN = 61
    constant integer iceSnowman__SNOWMAN = 62
    constant real snowStorm__PERIODIC = 0.15

    constant integer snowStorm__X_SNOWMAN = 63
    constant integer snowStorm__Y_SNOWMAN = 64
    constant integer snowStorm__TERRAIN_SNOWMAN = 65
    constant integer snowBase__X_SNOWMAN = 67
    constant integer snowBase__Y_SNOWMAN = 68
    constant integer snowBase__TERRAIN_SNOWMAN = 69


    //JASSHelper struct globals:
    integer si__Attribute_F = 0
    integer si__Attribute_I = 0
    integer array si__Attribute_V
    string array s__Attribute_id
    integer array s__Attribute_index
    integer array s__Attribute_iconIndex
    integer array s__Attribute_frame
    integer array s__Attribute_iconFrame
    string array s__Attribute_text
    string array s__Attribute_texture
    integer array s__Attribute_pos
    integer array s__Attribute_iconPos
    integer array s__Attribute_iconSize
    integer si__Background_F = 0
    integer si__Background_I = 0
    integer array si__Background_V
    string array s__Background_id
    integer array s__Background_index
    integer array s__Background_frame
    integer array s__Background_pos
    integer array s__Background_size
    integer si__BoldText_F = 0
    integer si__BoldText_I = 0
    integer array si__BoldText_V
    string array s__BoldText_id
    integer array s__BoldText_index
    integer array s__BoldText_frame
    string array s__BoldText_text
    integer array s__BoldText_pos
    integer si__Button_F = 0
    integer si__Button_I = 0
    integer array si__Button_V
    string array s__Button_id
    integer array s__Button_index
    integer array s__Button_frame
    string array s__Button_texture
    integer array s__Button_pos
    integer array s__Button_size
    string s__Button_HASH_ID = "ButtonStruct"
    string s__Button_FRAME_TYPE = "ButtonChat"
    integer s__Button_START = 2200
    integer s__Button_CUR_INDEX = 0
    integer s__Button_SIZE = 100
    integer si__Icon_F = 0
    integer si__Icon_I = 0
    integer array si__Icon_V
    string array s__Icon_id
    integer array s__Icon_index
    integer array s__Icon_frame
    string array s__Icon_texture
    integer array s__Icon_pos
    integer array s__Icon_size
    string s__Icon_HASH_ID = "FrameIconStruct"
    string s__Icon_FRAME_TYPE = "HeroBackdrop"
    integer s__Icon_START = 1900
    integer s__Icon_CUR_INDEX = 0
    integer s__Icon_SIZE = 100
    integer si__Selector_F = 0
    integer si__Selector_I = 0
    integer array si__Selector_V
    string array s__Selector_id
    integer array s__Selector_index
    integer array s__Selector_frame
    integer array s__Selector_pos
    integer array s__Selector_size
    integer si__Text_F = 0
    integer si__Text_I = 0
    integer array si__Text_V
    string array s__Text_id
    integer array s__Text_index
    integer array s__Text_frame
    string array s__Text_text
    integer array s__Text_pos
    string s__Text_HASH_ID = "FrameTextStruct"
    string s__Text_FRAME_TYPE = "ChatText1"
    integer s__Text_START = 1600
    integer s__Text_CUR_INDEX = 0
    integer s__Text_SIZE = 100
    integer si__Title_F = 0
    integer si__Title_I = 0
    integer array si__Title_V
    string array s__Title_id
    integer array s__Title_index
    integer array s__Title_frame
    string array s__Title_text
    integer array s__Title_pos
    integer si__Race_F = 0
    integer si__Race_I = 0
    integer array si__Race_V
    string array s__Race_id
    integer array s__Race_unitId
    integer array s__Race_baseId
    integer array s__Race_towerId
    integer array s__Race_barrackId
    integer si__Shield_F = 0
    integer si__Shield_I = 0
    integer array si__Shield_V
    unit array s__Shield_target
    real array s__Shield_value
    real array s__Shield_maxValue
    effect array s__Shield_eff
    integer si__Stats_F = 0
    integer si__Stats_I = 0
    integer array si__Stats_V
    integer array s__Stats_id
    integer array s__Stats_heroDeaths
    integer array s__Stats_heroKills
    integer array s__Stats_unitsSpawned
    integer array s__Stats_unitsKilled
    integer array s__Stats_unitsDead
    integer array s__Stats_buildingsCaptured
    real array s__Stats_damageTaken
    real array s__Stats_damageDealed
    real array s__Stats_healTaken
    real array s__Stats_healDealed
    integer si__Talent_F = 0
    integer si__Talent_I = 0
    integer array si__Talent_V
    integer array si__Talent_type
    trigger array st__Talent_onDestroy
    string array s__Talent_id
    string array s__Talent_category
    string array s__Talent_name
    string array s__Talent_description
    string array s__Talent_icon
    boolean array s__Talent_isActive
    boolean array s__Talent_isAlreadyPicked
    boolean array s__Talent_hasLinkedRace
    trigger array st__Talent_isResource
    trigger array st__Talent_isArmy
    trigger array st__Talent_isHero
    trigger array st__Talent_is
    trigger array st__Talent_getIcon
    trigger array st__Talent_onPick
    trigger array st__Talent_pick
    trigger array st__Talent_onGameInit
    integer si__TalentManager_F = 0
    integer si__TalentManager_I = 0
    integer array si__TalentManager_V
    integer si__periodicSpell_F = 0
    integer si__periodicSpell_I = 0
    integer array si__periodicSpell_V
    integer array s__periodicSpell_spellStruct
    integer si__Signal_F = 0
    integer si__Signal_I = 0
    integer array si__Signal_V
    string array s__Signal_id
    string array s___Signal_triggers
    integer array s__Signal_triggers
    integer array s__Signal_size
    integer si__Spell_F = 0
    integer si__Spell_I = 0
    integer array si__Spell_V
    string array s__Spell_name
    unit array s__Spell_caster
    unit array s__Spell_target
    unit array s__Spell_dummy
    effect array s__Spell_missle
    integer array s__Spell_unitId
    integer array s__Spell_summonId
    player array s__Spell_owner
    integer array s__Spell_ownerId
    integer array s__Spell_handleId
    real array s__Spell_chance
    real array s__Spell_heal
    real array s__Spell_mana
    real array s__Spell_damage
    real array s__Spell_stunTime
    integer array s__Spell_armor
    integer array s__Spell_level
    integer array s__Spell_count
    real array s__Spell_defaultTime
    real array s__Spell_periodic
    real array s__Spell_time
    boolean array s__Spell_isExpired
    boolean array s__Spell_isOnce
    boolean array s__Spell_isPercent
    boolean array s__Spell_isDispersible
    integer array s__Spell_dispersibleId
    group array s__Spell_excludedGroup
    real array s__Spell_distance
    real array s__Spell_maxDistance
    real array s__Spell_angle
    real array s__Spell_speed
    real array s__Spell_range
    real array s__Spell_startX
    real array s__Spell_startY
    real array s__Spell_targetX
    real array s__Spell_targetY
    real array s__Spell_x
    real array s__Spell_y
    integer array s__Spell_vector
    timer array s__Spell_t
    group array s__Spell_g
    effect array s__Spell_eff
    lightning array s__Spell_light
    texttag array s__Spell_tt
    string array s__Spell_effectPath
    string array s__Spell_orderId
    string array s__Spell_spellId
    integer array s__Spell_effectId
    boolexpr array s__Spell_filter
    string array s__Spell_onCastMethod
    string array s__Spell_onLoopMethod
    string array s__Spell_onDamageMethod
    string array s__Spell_onEndMethod
    string array s__Spell_onDoActionMethod
    integer si__SplitedString_F = 0
    integer si__SplitedString_I = 0
    integer array si__SplitedString_V
    string array s___SplitedString_parts
    integer array s__SplitedString_parts
    integer si__Vector2_F = 0
    integer si__Vector2_I = 0
    integer array si__Vector2_V
    unit array s__Vector2_target
    real array s__Vector2_targetX
    real array s__Vector2_targetY
    integer si__circleEffect_F = 0
    integer si__circleEffect_I = 0
    integer array si__circleEffect_V
    effect array s___circleEffect_effects
    integer array s__circleEffect_effects
    timer array s__circleEffect_t
    integer array s__circleEffect_vector
    string array s__circleEffect_path
    integer array s__circleEffect_count
    real array s__circleEffect_range
    boolean array s__circleEffect_isSpinning
    integer si__User_F = 0
    integer si__User_I = 0
    integer array si__User_V
    integer array s__User_id
    string array s__User_defaultName
    player array s__User_playerObj
    real array s__User_startLocX
    real array s__User_startLocY
    string array s__User_raceId
    string array s__User_talentId
    integer array s__User_talent
    string array s__User_prePickedTalentId
    string array s__User_prePickedRaceId
    real array s__User_spawnTime
    real array s__User_eliteSpawnTime
    integer array s__User_currentUnit
    boolean array s__User_canSpawnUnits
    boolean array s__User_canUseBarrack
    boolean array s__User_hasHero
    boolean array s__User_isUltimateUsed
    unit array s__User_base
    unit array s__User_hero
    unit array s__User_barrack
    integer array s__User_heroLifes
    integer array s__User_heroLevelAtHeroizmStart
    integer array s__User_maxUnits
    integer array s__User_maxEliteUnits
    integer array s__User_stats
    integer si__spellData_F = 0
    integer si__spellData_I = 0
    integer array si__spellData_V
    integer array s__spellData_abilityId
    integer array s__spellData_level
    unit array s__spellData_caster
    unit array s__spellData_target
    integer array s__spellData_casterPos
    integer array s__spellData_targetPos
    integer array s__spellData_pointPos
    integer array s__spellData_user
    boolean array s__spellData_isTargetAlly
    integer si__customSpell_F = 0
    integer si__customSpell_I = 0
    integer array si__customSpell_V
    integer array si__customSpell_type
    trigger array st__customSpell_onDestroy
    integer array s__customSpell_abilityId
    boolean array s__customSpell_isPeriodic
    boolean array s__customSpell_needAbilityForDeath
    real array s__customSpell_periodicTime
    real array s__customSpell_currentPeriodicTime
    trigger array st__customSpell_onCast
    trigger array st__customSpell_onEndCast
    trigger array st__customSpell_conditions
    trigger array st__customSpell_periodicConditions
    trigger array st__customSpell_onPeriodic
    trigger array st__customSpell_deathConditions
    trigger array st__customSpell_onDeath
    integer si__uiElement_F = 0
    integer si__uiElement_I = 0
    integer array si__uiElement_V
    integer array si__uiElement_type
    trigger array st__uiElement_onDestroy
    string array s__uiElement_id
    integer array s__uiElement_parent
    boolean array s__uiElement_isHovering
    boolean array s__uiElement_isPreviousHovered
    boolean array s__uiElement_isPeriodic
    trigger array st__uiElement_isHovered
    trigger array st__uiElement_onHover
    trigger array st__uiElement_onUnhover
    trigger array st__uiElement_onClick
    trigger array st__uiElement_hide
    trigger array st__uiElement_show
    trigger array st__uiElement_onUIInit
    trigger array st__uiElement_onPeriodic
    integer array s__holyBolt_BASE_HEAL
    integer array s__holyBolt_BASE_DAMAGE
    integer array s__holyBolt_HEAL_PER_LEVEL
    integer array s__holyBolt_DAMAGE_PER_LEVEL
    real array s__holyBolt_RANGE_EFFECT_COEF
    real array s__holyBolt_RANGE
    real array s__holyBolt_UNDEAD_COEF
    string array s__holyBolt_EFFECT_PATH
    real array s__holyBolt_SOLOHERO_COEF
    real array s__electroShield_BASE_DAMAGE
    real array s__electroShield_DAMAGE_PER_LEVEL
    real array s__electroShield_RANGE
    real array s__electroShield_TIME
    string s__electroShield_GENERATOR_EFF_PATH = "Abilities\\Spells\\Orc\\LightningShield\\LightningShieldTarget.mdl"
    string s__electroShield_EFFECT_PATH = "Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl"
    integer array s__obelisk_BASE_DAMAGE
    integer array s__obelisk_DAMAGE_PER_LEVEL
    real array s__obelisk_RANGE
    real array s__obelisk_DEFAULT_TIME
    real array s__obelisk_PERIODIC
    string array s__obelisk_EFFECT_PATH
    real array s__obelisk_EFFECT_SCALE
    string array s__obelisk_HASH_ID
    integer array s__obelisk_SUMMON_ID
    integer array s__obelisk_UNIT_SUMMON_ID
    real array s__obelisk_INVUL_TIME
    real s__obelisk_UNIT_SUMMON_TIME = 15.
    real s__obelisk_TIME_PER_UNIT = 1.
    real s__obelisk_TIME_PER_HERO = 5.
    string s__obelisk_DAMAGE_EFFECT_PATH = "Abilities\\Spells\\Other\\BreathOfFire\\BreathOfFireDamage.mdl"
    integer array s__manaExp_BASE_DAMAGE
    integer array s__manaExp_DAMAGE_PER_LEVEL
    real array s__manaExp_RANGE
    string array s__manaExp_EFFECT_PATH
    string array s__manaExp_TARGET_EFFECT_PATH
    integer array s__wonderfulStream_BASE_DAMAGE
    integer array s__wonderfulStream_DAMAGE_PER_LEVEL
    real array s__wonderfulStream_RANGE
    string array s__wonderfulStream_EFFECT_PATH
    string array s__wonderfulStream_WEAPON_EFFECT_PATH
    integer array s__monolith_SUMMON_ID
    real array s__monolith_RANGE
    string array s__monolith_SPELL_HASH
    integer array s__QRCodeUI_url
    integer array s__QRCodeUI_qrcode
    integer array s__TalentButtonUI_icon
    integer array s__TalentButtonUI_btn
    integer array s__TalentButtonUI_talentId
    string s__TalentButtonUI_objType = "Talent"
    integer array s__TalentsUI_header
    integer array s__TalentsUI_attBg
    integer array s__TalentsUI_resBg
    integer array s__TalentsUI_heroBg
    integer array s__TalentsUI_footer
    integer array s__TalentsUI_attTitle
    integer array s__TalentsUI_resTitle
    integer array s__TalentsUI_heroTitle
    integer array s__TalentsUI_title
    integer array s__TalentsUI_name
    integer array s__TalentsUI_description
    integer array s___TalentsUI_btns
    integer array s__TalentsUI_btns
    integer si__TalentsUI_arrI = 0
    integer si__TalentsUI_arrN = 0
    integer array si__TalentsUI_arr
    integer array si__TalentsUI_arrV
    integer array s__RacesUI_bg
    integer array s__RacesUI_title
    integer array s__RacesUI_name
    integer array s__RacesUI_description
    integer array s___RacesUI_btns
    integer array s__RacesUI_btns
    integer si__RacesUI_arrI = 0
    integer si__RacesUI_arrN = 0
    integer array si__RacesUI_arr
    integer array si__RacesUI_arrV
    integer array s__RaceButtonUI_icon
    integer array s__RaceButtonUI_btn
    integer array s__RaceButtonUI_raceId
    integer array s__PickTimerUI_bg
    integer array s__PickTimerUI_title
    integer array s__PickTimerUI_timerui
    integer array s__TimerUI_text
    real array s__TimerUI_time
    integer array s__TimerUI_timeout
    integer array s__StatsUI_nickname
    integer array s__StatsUI_talent
    integer array s__StatsUI_talentBtn
    integer array s__StatsUI_units
    integer array s__StatsUI_killed
    integer array s__StatsUI_lost
    integer array s__WaitForPlayersUI_bg
    integer array s__WaitForPlayersUI_title
    integer array s___WaitForPlayersUI_playersNicks
    integer array s__WaitForPlayersUI_playersNicks
    integer si__WaitForPlayersUI_arrI = 0
    integer si__WaitForPlayersUI_arrN = 0
    integer array si__WaitForPlayersUI_arr
    integer array si__WaitForPlayersUI_arrV
    integer array s___WaitForPlayersUI_playersIcons
    integer array s__WaitForPlayersUI_playersIcons
    integer array s___WaitForPlayersUI_playersTalent
    integer array s__WaitForPlayersUI_playersTalent
    integer array s___WaitForPlayersUI_playersRace
    integer array s__WaitForPlayersUI_playersRace
    integer array s__WaitForPlayersUI_repickTooltip
    string array s__RaceChoosePath
    string array s__RaceId
    string array s__RaceTitle
    string array s__RaceDesc
    string array s__TitleTalents
    string array s__TalentsChoosePath
    string array s__TalentsTitle
    string array s__TalentsDesc
    string array s__TalentsId
    string array s__TalentsState
    integer array s__libIncome___buildings
    integer array s__libIncome___goldCount
    boolean array s__libIncome___isForTeam
    integer array s__eliteUnits
    integer array s__libSpawn___barracks
    integer array s__libCapture__registeredBuilds
    boolean array s__libCapture__isBuildingTimed
    integer array s__playerHeroLifesFrame
    force array s__libStartGame__udg_PlayerGroup
    string array s__TempTrans
    integer array s__Choose
    integer array s__playerRace
    integer array s__playerTalent
    integer array s__playerName
    integer array s__playerGoldIcon
    integer array s__playerGold
    integer array s__playerUnitsIcon
    integer array s__playerUnits
    unit array s__Bit
    trigger st__periodicSpell_destroy
    trigger st__Signal_make
    trigger st__Spell_make
    trigger st__Spell_destroy
    trigger st__Vector2_makeFromPoint
    trigger st__Vector2_getX
    trigger st__Vector2_getY
    trigger st__Vector2_destroy
    trigger st__circleEffect_fromTimer
    trigger st__User_get
    trigger st__User_isUnitPlayerBase
    trigger st__User_decreaseSpawnTime
    trigger st__User_getUnitSpawnTime
    trigger st__User_canBuildUnits
    trigger st__User_canBuildEliteUnit
    trigger st__User_isTalentPicked
    trigger st__User_hasHolodomor
    trigger st__User_hasElitary
    trigger st__User_hasDoubleIncomeFromTownHall
    trigger st__wonderfulStream_setSpellStatus
    trigger st__TalentButtonUI_createFrame
    trigger st__TalentButtonUI_make
    trigger st__TalentsUI_getByStrId
    trigger st__TalentsUI_updateInfo
    trigger st__RacesUI_getByStrId
    trigger st__RaceButtonUI_make
    trigger st__PickTimerUI_createFrame
    trigger st__PickTimerUI_getByStrId
    trigger st__PickTimerUI_make
    trigger st__TimerUI_createFrame
    trigger st__TimerUI_stop
    trigger st__TimerUI_make
    trigger st__StatsUI_getByStrId
    trigger st__WaitForPlayersUI_clearUserPick
    trigger st__WaitForPlayersUI_getByStrId
    trigger array st___prototype205
    real f__result_real
    string f__arg_string1
    integer f__arg_integer1
    integer f__arg_integer2
    real f__arg_real1
    real f__arg_real2
    unit f__arg_unit1
    boolean f__arg_boolean1
    integer f__arg_this
    boolean f__result_boolean
    string f__result_string
    integer f__result_integer
endglobals



//Generated allocator of Attribute
function s__Attribute__allocate takes nothing returns integer
    local integer this_ = si__Attribute_F
    if this_ != 0 then
        set si__Attribute_F = si__Attribute_V[this_]
    else
        set si__Attribute_I = si__Attribute_I + 1
        set this_ = si__Attribute_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Attribute_V[this_] = -1
    return this_
endfunction

//Generated destructor of Attribute
function s__Attribute_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Attribute_V[this_] != -1 then
        return
    endif
    set si__Attribute_V[this_] = si__Attribute_F
    set si__Attribute_F = this_
endfunction

//Generated allocator of Background
function s__Background__allocate takes nothing returns integer
    local integer this_ = si__Background_F
    if this_ != 0 then
        set si__Background_F = si__Background_V[this_]
    else
        set si__Background_I = si__Background_I + 1
        set this_ = si__Background_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Background_V[this_] = -1
    return this_
endfunction

//Generated destructor of Background
function s__Background_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Background_V[this_] != -1 then
        return
    endif
    set si__Background_V[this_] = si__Background_F
    set si__Background_F = this_
endfunction

//Generated allocator of BoldText
function s__BoldText__allocate takes nothing returns integer
    local integer this_ = si__BoldText_F
    if this_ != 0 then
        set si__BoldText_F = si__BoldText_V[this_]
    else
        set si__BoldText_I = si__BoldText_I + 1
        set this_ = si__BoldText_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__BoldText_V[this_] = -1
    return this_
endfunction

//Generated destructor of BoldText
function s__BoldText_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__BoldText_V[this_] != -1 then
        return
    endif
    set si__BoldText_V[this_] = si__BoldText_F
    set si__BoldText_F = this_
endfunction

//Generated allocator of Button
function s__Button__allocate takes nothing returns integer
    local integer this_ = si__Button_F
    if this_ != 0 then
        set si__Button_F = si__Button_V[this_]
    else
        set si__Button_I = si__Button_I + 1
        set this_ = si__Button_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Button_V[this_] = -1
    return this_
endfunction

//Generated destructor of Button
function s__Button_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Button_V[this_] != -1 then
        return
    endif
    set si__Button_V[this_] = si__Button_F
    set si__Button_F = this_
endfunction

//Generated allocator of Icon
function s__Icon__allocate takes nothing returns integer
    local integer this_ = si__Icon_F
    if this_ != 0 then
        set si__Icon_F = si__Icon_V[this_]
    else
        set si__Icon_I = si__Icon_I + 1
        set this_ = si__Icon_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Icon_V[this_] = -1
    return this_
endfunction

//Generated destructor of Icon
function s__Icon_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Icon_V[this_] != -1 then
        return
    endif
    set si__Icon_V[this_] = si__Icon_F
    set si__Icon_F = this_
endfunction

//Generated allocator of Selector
function s__Selector__allocate takes nothing returns integer
    local integer this_ = si__Selector_F
    if this_ != 0 then
        set si__Selector_F = si__Selector_V[this_]
    else
        set si__Selector_I = si__Selector_I + 1
        set this_ = si__Selector_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Selector_V[this_] = -1
    return this_
endfunction

//Generated destructor of Selector
function s__Selector_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Selector_V[this_] != -1 then
        return
    endif
    set si__Selector_V[this_] = si__Selector_F
    set si__Selector_F = this_
endfunction

//Generated allocator of Text
function s__Text__allocate takes nothing returns integer
    local integer this_ = si__Text_F
    if this_ != 0 then
        set si__Text_F = si__Text_V[this_]
    else
        set si__Text_I = si__Text_I + 1
        set this_ = si__Text_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Text_V[this_] = -1
    return this_
endfunction

//Generated destructor of Text
function s__Text_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Text_V[this_] != -1 then
        return
    endif
    set si__Text_V[this_] = si__Text_F
    set si__Text_F = this_
endfunction

//Generated allocator of Title
function s__Title__allocate takes nothing returns integer
    local integer this_ = si__Title_F
    if this_ != 0 then
        set si__Title_F = si__Title_V[this_]
    else
        set si__Title_I = si__Title_I + 1
        set this_ = si__Title_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Title_V[this_] = -1
    return this_
endfunction

//Generated destructor of Title
function s__Title_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Title_V[this_] != -1 then
        return
    endif
    set si__Title_V[this_] = si__Title_F
    set si__Title_F = this_
endfunction

//Generated allocator of Race
function s__Race__allocate takes nothing returns integer
    local integer this_ = si__Race_F
    if this_ != 0 then
        set si__Race_F = si__Race_V[this_]
    else
        set si__Race_I = si__Race_I + 1
        set this_ = si__Race_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Race_V[this_] = -1
    return this_
endfunction

//Generated destructor of Race
function s__Race_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Race_V[this_] != -1 then
        return
    endif
    set si__Race_V[this_] = si__Race_F
    set si__Race_F = this_
endfunction

//Generated allocator of Shield
function s__Shield__allocate takes nothing returns integer
    local integer this_ = si__Shield_F
    if this_ != 0 then
        set si__Shield_F = si__Shield_V[this_]
    else
        set si__Shield_I = si__Shield_I + 1
        set this_ = si__Shield_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Shield_V[this_] = -1
    return this_
endfunction

//Generated destructor of Shield
function s__Shield_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Shield_V[this_] != -1 then
        return
    endif
    set si__Shield_V[this_] = si__Shield_F
    set si__Shield_F = this_
endfunction

//Generated allocator of Stats
function s__Stats__allocate takes nothing returns integer
    local integer this_ = si__Stats_F
    if this_ != 0 then
        set si__Stats_F = si__Stats_V[this_]
    else
        set si__Stats_I = si__Stats_I + 1
        set this_ = si__Stats_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Stats_V[this_] = -1
    return this_
endfunction

//Generated destructor of Stats
function s__Stats_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Stats_V[this_] != -1 then
        return
    endif
    set si__Stats_V[this_] = si__Stats_F
    set si__Stats_F = this_
endfunction

//Generated method caller for Talent.isResource
function sc__Talent_isResource takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isResource[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for Talent.isResource
function sx__Talent_isResource takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isResource[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.isArmy
function sc__Talent_isArmy takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isArmy[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for Talent.isArmy
function sx__Talent_isArmy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isArmy[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.isHero
function sc__Talent_isHero takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isHero[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for Talent.isHero
function sx__Talent_isHero takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isHero[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.is
function sc__Talent_is takes integer this_, string id returns boolean
    set f__arg_this = this_
    set f__arg_string1 = id
    call TriggerEvaluate(st__Talent_is[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for Talent.is
function sx__Talent_is takes integer this_, string id returns nothing
    set f__arg_this = this_
    set f__arg_string1 = id
    call TriggerExecute(st__Talent_is[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.getIcon
function sc__Talent_getIcon takes integer this_ returns string
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_getIcon[si__Talent_type[this_]])
    return f__result_string
endfunction

//Generated method executor for Talent.getIcon
function sx__Talent_getIcon takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_getIcon[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.onPick
function sc__Talent_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_onPick[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.onPick
function sx__Talent_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerExecute(st__Talent_onPick[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.pick
function sc__Talent_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_pick[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.pick
function sx__Talent_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerExecute(st__Talent_pick[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.onGameInit
function sc__Talent_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onGameInit[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.onGameInit
function sx__Talent_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_onGameInit[si__Talent_type[this_]])
endfunction
//Generated destructor of Talent
function sc__Talent_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Talent_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onDestroy[si__Talent_type[this_]])
    set si__Talent_V[this_] = si__Talent_F
    set si__Talent_F = this_
endfunction

//Generated allocator of TalentManager
function s__TalentManager__allocate takes nothing returns integer
    local integer this_ = si__TalentManager_F
    if this_ != 0 then
        set si__TalentManager_F = si__TalentManager_V[this_]
    else
        set si__TalentManager_I = si__TalentManager_I + 1
        set this_ = si__TalentManager_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__TalentManager_V[this_] = -1
    return this_
endfunction

//Generated destructor of TalentManager
function s__TalentManager_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__TalentManager_V[this_] != -1 then
        return
    endif
    set si__TalentManager_V[this_] = si__TalentManager_F
    set si__TalentManager_F = this_
endfunction

//Generated method caller for periodicSpell.destroy
function sc__periodicSpell_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__periodicSpell_destroy)
endfunction

//Generated allocator of periodicSpell
function s__periodicSpell__allocate takes nothing returns integer
    local integer this_ = si__periodicSpell_F
    if this_ != 0 then
        set si__periodicSpell_F = si__periodicSpell_V[this_]
    else
        set si__periodicSpell_I = si__periodicSpell_I + 1
        set this_ = si__periodicSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__periodicSpell_spellStruct[this_] = 0
    set si__periodicSpell_V[this_] = -1
    return this_
endfunction

//Generated destructor of periodicSpell
function s__periodicSpell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__periodicSpell_V[this_] != -1 then
        return
    endif
    set si__periodicSpell_V[this_] = si__periodicSpell_F
    set si__periodicSpell_F = this_
endfunction

//Generated method caller for Signal.make
function sc__Signal_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__Signal_make)
    return f__result_integer
endfunction

//Generated allocator of Signal
function s__Signal__allocate takes nothing returns integer
    local integer this_ = si__Signal_F
    if this_ != 0 then
        set si__Signal_F = si__Signal_V[this_]
    else
        set si__Signal_I = si__Signal_I + 1
        set this_ = si__Signal_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__Signal_triggers[this_] = (this_ - 1) * 32
    set s__Signal_size[this_] = 0
    set si__Signal_V[this_] = -1
    return this_
endfunction

//Generated destructor of Signal
function s__Signal_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Signal_V[this_] != -1 then
        return
    endif
    set si__Signal_V[this_] = si__Signal_F
    set si__Signal_F = this_
endfunction

//Generated method caller for uiElement.isHovered
function sc__uiElement_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    //An error in the next line would mean declaration for uiElement.isHovered had a wrong default (false)
    set f__result_boolean = false
    call TriggerEvaluate(st__uiElement_isHovered[si__uiElement_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for uiElement.isHovered
function sx__uiElement_isHovered takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_isHovered[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onHover
function sc__uiElement_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onHover
function sx__uiElement_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onHover[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onUnhover
function sc__uiElement_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onUnhover
function sx__uiElement_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onUnhover[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onClick
function sc__uiElement_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onClick
function sx__uiElement_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onClick[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.hide
function sc__uiElement_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.hide
function sx__uiElement_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_hide[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.show
function sc__uiElement_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.show
function sx__uiElement_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_show[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onUIInit
function sc__uiElement_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onUIInit
function sx__uiElement_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onUIInit[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onPeriodic
function sc__uiElement_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onPeriodic
function sx__uiElement_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerExecute(st__uiElement_onPeriodic[si__uiElement_type[this_]])
endfunction
//Generated destructor of uiElement
function sc__uiElement_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__uiElement_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onDestroy[si__uiElement_type[this_]])
    set si__uiElement_V[this_] = si__uiElement_F
    set si__uiElement_F = this_
endfunction

//Generated method caller for customSpell.onCast
function sc__customSpell_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onCast
function sx__customSpell_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onCast[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.onEndCast
function sc__customSpell_onEndCast takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__customSpell_onEndCast[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onEndCast
function sx__customSpell_onEndCast takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__customSpell_onEndCast[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.conditions
function sc__customSpell_conditions takes integer this_ returns boolean
    set f__arg_this = this_
    //An error in the next line would mean declaration for customSpell.conditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_conditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for customSpell.conditions
function sx__customSpell_conditions takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__customSpell_conditions[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.periodicConditions
function sc__customSpell_periodicConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    //An error in the next line would mean declaration for customSpell.periodicConditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_periodicConditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for customSpell.periodicConditions
function sx__customSpell_periodicConditions takes integer this_, unit caster returns nothing
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerExecute(st__customSpell_periodicConditions[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.onPeriodic
function sc__customSpell_onPeriodic takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onPeriodic[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onPeriodic
function sx__customSpell_onPeriodic takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onPeriodic[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.deathConditions
function sc__customSpell_deathConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    //An error in the next line would mean declaration for customSpell.deathConditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_deathConditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method executor for customSpell.deathConditions
function sx__customSpell_deathConditions takes integer this_, unit caster returns nothing
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerExecute(st__customSpell_deathConditions[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.onDeath
function sc__customSpell_onDeath takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onDeath[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onDeath
function sx__customSpell_onDeath takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onDeath[si__customSpell_type[this_]])
endfunction
//Generated destructor of customSpell
function sc__customSpell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__customSpell_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__customSpell_onDestroy[si__customSpell_type[this_]])
    set si__customSpell_V[this_] = si__customSpell_F
    set si__customSpell_F = this_
endfunction

//Generated allocator of spellData
function s__spellData__allocate takes nothing returns integer
    local integer this_ = si__spellData_F
    if this_ != 0 then
        set si__spellData_F = si__spellData_V[this_]
    else
        set si__spellData_I = si__spellData_I + 1
        set this_ = si__spellData_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__spellData_V[this_] = -1
    return this_
endfunction

//Generated destructor of spellData
function s__spellData_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__spellData_V[this_] != -1 then
        return
    endif
    set si__spellData_V[this_] = si__spellData_F
    set si__spellData_F = this_
endfunction

//Generated method caller for User.get
function sc__User_get takes integer id returns integer
    return LoadInteger(hash, StringHash("PlayerStruct|" + I2S(id)), StringHash("PlayerStruct"))
endfunction

//Generated method caller for User.isUnitPlayerBase
function sc__User_isUnitPlayerBase takes integer this_, unit target returns boolean
    return target != null and target == s__User_base[this_]
endfunction

//Generated method caller for User.decreaseSpawnTime
function sc__User_decreaseSpawnTime takes integer this_, real value returns nothing
    set s__User_spawnTime[this_] = s__User_spawnTime[this_] - value
    set s__User_eliteSpawnTime[this_] = s__User_eliteSpawnTime[this_] - value
endfunction

//Generated method caller for User.getUnitSpawnTime
function sc__User_getUnitSpawnTime takes integer this_ returns real
    set f__arg_this = this_
    call TriggerEvaluate(st__User_getUnitSpawnTime)
    return f__result_real
endfunction

//Generated method caller for User.canBuildUnits
function sc__User_canBuildUnits takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__User_canBuildUnits)
    return f__result_boolean
endfunction

//Generated method caller for User.canBuildEliteUnit
function sc__User_canBuildEliteUnit takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__User_canBuildEliteUnit)
    return f__result_boolean
endfunction

//Generated method caller for User.isTalentPicked
function sc__User_isTalentPicked takes integer this_ returns boolean
    return s__User_talentId[this_] != null and s__User_talentId[this_] != ""
endfunction

//Generated method caller for User.hasHolodomor
function sc__User_hasHolodomor takes integer this_ returns boolean
    return s__User_talentId[this_] == HOLODOMOR_ID
endfunction

//Generated method caller for User.hasElitary
function sc__User_hasElitary takes integer this_ returns boolean
    return s__User_talentId[this_] == ELITARY_ID
endfunction

//Generated method caller for User.hasDoubleIncomeFromTownHall
function sc__User_hasDoubleIncomeFromTownHall takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__User_hasDoubleIncomeFromTownHall)
    return f__result_boolean
endfunction

//Generated allocator of User
function s__User__allocate takes nothing returns integer
    local integer this_ = si__User_F
    if this_ != 0 then
        set si__User_F = si__User_V[this_]
    else
        set si__User_I = si__User_I + 1
        set this_ = si__User_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__User_V[this_] = -1
    return this_
endfunction

//Generated destructor of User
function s__User_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__User_V[this_] != -1 then
        return
    endif
    set si__User_V[this_] = si__User_F
    set si__User_F = this_
endfunction

//Generated method caller for circleEffect.fromTimer

//Generated allocator of circleEffect
function s__circleEffect__allocate takes nothing returns integer
    local integer this_ = si__circleEffect_F
    if this_ != 0 then
        set si__circleEffect_F = si__circleEffect_V[this_]
    else
        set si__circleEffect_I = si__circleEffect_I + 1
        set this_ = si__circleEffect_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__circleEffect_effects[this_] = (this_ - 1) * 32
    set si__circleEffect_V[this_] = -1
    return this_
endfunction

//Generated destructor of circleEffect
function s__circleEffect_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__circleEffect_V[this_] != -1 then
        return
    endif
    set si__circleEffect_V[this_] = si__circleEffect_F
    set si__circleEffect_F = this_
endfunction

//Generated method caller for Vector2.makeFromPoint
function sc__Vector2_makeFromPoint takes real x, real y returns integer
    set f__arg_real1 = x
    set f__arg_real2 = y
    call TriggerEvaluate(st__Vector2_makeFromPoint)
    return f__result_integer
endfunction

//Generated method caller for Vector2.getX
function sc__Vector2_getX takes integer this_ returns real
    if s__Vector2_target[this_] != null then
        return GetUnitX(s__Vector2_target[this_])
    elseif s__Vector2_targetX[this_] != null then
        return s__Vector2_targetX[this_]
    endif
    return 0.
endfunction

//Generated method caller for Vector2.getY
function sc__Vector2_getY takes integer this_ returns real
    if s__Vector2_target[this_] != null then
        return GetUnitY(s__Vector2_target[this_])
    elseif s__Vector2_targetY[this_] != null then
        return s__Vector2_targetY[this_]
    endif
    return 0.
endfunction

//Generated method caller for Vector2.destroy
function sc__Vector2_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Vector2_destroy)
endfunction

//Generated allocator of Vector2
function s__Vector2__allocate takes nothing returns integer
    local integer this_ = si__Vector2_F
    if this_ != 0 then
        set si__Vector2_F = si__Vector2_V[this_]
    else
        set si__Vector2_I = si__Vector2_I + 1
        set this_ = si__Vector2_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Vector2_V[this_] = -1
    return this_
endfunction

//Generated destructor of Vector2
function s__Vector2_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Vector2_V[this_] != -1 then
        return
    endif
    set si__Vector2_V[this_] = si__Vector2_F
    set si__Vector2_F = this_
endfunction

//Generated allocator of SplitedString
function s__SplitedString__allocate takes nothing returns integer
    local integer this_ = si__SplitedString_F
    if this_ != 0 then
        set si__SplitedString_F = si__SplitedString_V[this_]
    else
        set si__SplitedString_I = si__SplitedString_I + 1
        set this_ = si__SplitedString_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__SplitedString_parts[this_] = (this_ - 1) * 32
    set si__SplitedString_V[this_] = -1
    return this_
endfunction

//Generated destructor of SplitedString
function s__SplitedString_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__SplitedString_V[this_] != -1 then
        return
    endif
    set si__SplitedString_V[this_] = si__SplitedString_F
    set si__SplitedString_F = this_
endfunction

//Generated method caller for Spell.make
function sc__Spell_make takes nothing returns integer
    call TriggerEvaluate(st__Spell_make)
    return f__result_integer
endfunction

//Generated method caller for Spell.destroy
function sc__Spell_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Spell_destroy)
endfunction

//Generated allocator of Spell
function s__Spell__allocate takes nothing returns integer
    local integer this_ = si__Spell_F
    if this_ != 0 then
        set si__Spell_F = si__Spell_V[this_]
    else
        set si__Spell_I = si__Spell_I + 1
        set this_ = si__Spell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__Spell_name[this_] = "DefaultName"
    set s__Spell_isOnce[this_] = true
    set si__Spell_V[this_] = -1
    return this_
endfunction

//Generated destructor of Spell
function s__Spell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Spell_V[this_] != -1 then
        return
    endif
    set si__Spell_V[this_] = si__Spell_F
    set si__Spell_F = this_
endfunction

//Generated method caller for WaitForPlayersUI.clearUserPick
function sc__WaitForPlayersUI_clearUserPick takes integer this_, integer uid returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = uid
    call TriggerEvaluate(st__WaitForPlayersUI_clearUserPick)
endfunction

//Generated method caller for WaitForPlayersUI.onPeriodic
function sc__WaitForPlayersUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[45])
endfunction

//Generated method caller for WaitForPlayersUI.onUIInit
function sc__WaitForPlayersUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[45])
endfunction

//Generated method caller for WaitForPlayersUI.show
function sc__WaitForPlayersUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[45])
endfunction

//Generated method caller for WaitForPlayersUI.hide
function sc__WaitForPlayersUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[45])
endfunction

//Generated method caller for WaitForPlayersUI.getByStrId
function sc__WaitForPlayersUI_getByStrId takes string id returns integer
    return LoadInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"))
endfunction

//Generated allocator of WaitForPlayersUI
function s__WaitForPlayersUI__allocate takes nothing returns integer
    local integer kthis
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 45
    if si__WaitForPlayersUI_arrN == 0 then
        set si__WaitForPlayersUI_arrI = si__WaitForPlayersUI_arrI + 1
        set kthis = si__WaitForPlayersUI_arrI
        if kthis > 1637 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__WaitForPlayersUI_arrV[si__WaitForPlayersUI_arrN]
        set si__WaitForPlayersUI_arrN = si__WaitForPlayersUI_arrN - 1
    endif
    set si__WaitForPlayersUI_arr[this_] = kthis
    set s__WaitForPlayersUI_playersNicks[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersIcons[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersTalent[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersRace[this_] = (kthis - 1) * 5
    set s__uiElement_isPeriodic[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for holyBolt.onCast
function sc__holyBolt_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[28])
endfunction

//Generated allocator of holyBolt
function s__holyBolt__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 28

    set s__holyBolt_BASE_HEAL[this_] = 80
    set s__holyBolt_BASE_DAMAGE[this_] = 50
    set s__holyBolt_HEAL_PER_LEVEL[this_] = 40
    set s__holyBolt_DAMAGE_PER_LEVEL[this_] = 20
    set s__holyBolt_RANGE_EFFECT_COEF[this_] = 0.3
    set s__holyBolt_RANGE[this_] = 300.
    set s__holyBolt_UNDEAD_COEF[this_] = 1.1
    set s__holyBolt_EFFECT_PATH[this_] = "Alliance\\Effect\\Holy Light.mdx"
    set s__holyBolt_SOLOHERO_COEF[this_] = 1.25
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for electroShield.onCast
function sc__electroShield_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[29])
endfunction

//Generated allocator of electroShield
function s__electroShield__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 29

    set s__electroShield_BASE_DAMAGE[this_] = 0.15
    set s__electroShield_DAMAGE_PER_LEVEL[this_] = 0.15
    set s__electroShield_RANGE[this_] = 150.
    set s__electroShield_TIME[this_] = 40.
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for obelisk.onCast
function sc__obelisk_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[30])
endfunction

//Generated allocator of obelisk
function s__obelisk__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 30

    set s__obelisk_BASE_DAMAGE[this_] = 10
    set s__obelisk_DAMAGE_PER_LEVEL[this_] = 5
    set s__obelisk_RANGE[this_] = 750.
    set s__obelisk_DEFAULT_TIME[this_] = 20.
    set s__obelisk_PERIODIC[this_] = 1.
    set s__obelisk_EFFECT_PATH[this_] = "Abilities\\Spells\\Other\\Andt\\Andt.mdl"
    set s__obelisk_EFFECT_SCALE[this_] = 1.25
    set s__obelisk_HASH_ID[this_] = "Obelisk"
    set s__obelisk_SUMMON_ID[this_] = 'uZ00'
    set s__obelisk_UNIT_SUMMON_ID[this_] = 'n00Y'
    set s__obelisk_INVUL_TIME[this_] = 10.
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for manaExp.onCast
function sc__manaExp_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[31])
endfunction

//Generated allocator of manaExp
function s__manaExp__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 31

    set s__manaExp_BASE_DAMAGE[this_] = 25
    set s__manaExp_DAMAGE_PER_LEVEL[this_] = 75
    set s__manaExp_RANGE[this_] = 400.
    set s__manaExp_EFFECT_PATH[this_] = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"
    set s__manaExp_TARGET_EFFECT_PATH[this_] = "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl"
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for wonderfulStream.onCast
function sc__wonderfulStream_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[32])
endfunction

//Generated method caller for wonderfulStream.onPeriodic
function sc__wonderfulStream_onPeriodic takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onPeriodic[32])
endfunction

//Generated method caller for wonderfulStream.setSpellStatus
function sc__wonderfulStream_setSpellStatus takes integer this_, unit caster, boolean status returns nothing
    call SaveBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"), status)
endfunction

//Generated method caller for wonderfulStream.periodicConditions
function sc__wonderfulStream_periodicConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerEvaluate(st__customSpell_periodicConditions[32])
    return f__result_boolean
endfunction

//Generated allocator of wonderfulStream
function s__wonderfulStream__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 32

    set s__customSpell_isPeriodic[this_] = true
    set s__customSpell_periodicTime[this_] = 5.
    set s__wonderfulStream_BASE_DAMAGE[this_] = 25
    set s__wonderfulStream_DAMAGE_PER_LEVEL[this_] = 75
    set s__wonderfulStream_RANGE[this_] = 400.
    set s__wonderfulStream_EFFECT_PATH[this_] = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"
    set s__wonderfulStream_WEAPON_EFFECT_PATH[this_] = "Abilities\\Spells\\Orc\\SpiritLink\\SpiritLinkTarget.mdl"
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for capitalist.onPick
function sc__capitalist_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_onPick[33])
endfunction

//Generated method caller for capitalist.onGameInit
function sc__capitalist_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onGameInit[33])
endfunction

//Generated method caller for capitalist.isArmy
function sc__capitalist_isArmy takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_ARMY
endfunction

//Generated method caller for capitalist.isResource
function sc__capitalist_isResource takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_RESOURCES
endfunction

//Generated method caller for capitalist.isHero
function sc__capitalist_isHero takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_HERO
endfunction

//Generated method caller for capitalist.is
function sc__capitalist_is takes integer this_, string id returns boolean
    return s__Talent_id[this_] == id
endfunction

//Generated method caller for capitalist.getIcon
function sc__capitalist_getIcon takes integer this_ returns string
    return "ReplaceableTextures\\CommandButtons\\" + s__Talent_icon[this_]
endfunction

//Generated method caller for capitalist.pick
function sc__capitalist_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_pick[33])
endfunction

//Generated allocator of capitalist
function s__capitalist__allocate takes nothing returns integer
    local integer this_ = si__Talent_F
    if this_ != 0 then
        set si__Talent_F = si__Talent_V[this_]
    else
        set si__Talent_I = si__Talent_I + 1
        set this_ = si__Talent_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__Talent_isActive[this_] = true
    set s__Talent_isAlreadyPicked[this_] = false
    set s__Talent_hasLinkedRace[this_] = false
    set si__Talent_type[this_] = 33

    set s__Talent_id[this_] = CAPITALIST_ID
    set s__Talent_category[this_] = TALENT_CAT_RESOURCES
    set s__Talent_name[this_] = "Капиталист"
    set s__Talent_description[this_] = "|c00FFFFFFВ начале игры вы получаете " + I2S(capitalistTalent__GOLD_START) + " ед. золота и " + I2S(capitalistTalent__GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(capitalistTalent__GOLD_END) + " ед. золота на 30 минуте игры.|r"
    set s__Talent_icon[this_] = "BTNChestOfGold.blp"
    set s__Talent_isActive[this_] = false
    set si__Talent_V[this_] = -1
    return this_
endfunction


//Generated method caller for monolith.onCast
function sc__monolith_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[34])
endfunction

//Generated method caller for monolith.deathConditions
function sc__monolith_deathConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerEvaluate(st__customSpell_deathConditions[34])
    return f__result_boolean
endfunction

//Generated method caller for monolith.onDeath
function sc__monolith_onDeath takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onDeath[34])
endfunction

//Generated allocator of monolith
function s__monolith__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 34

    set s__monolith_SUMMON_ID[this_] = 'hZ01'
    set s__monolith_RANGE[this_] = 1500.
    set s__monolith_SPELL_HASH[this_] = "Monolith | Spell"
    set s__customSpell_needAbilityForDeath[this_] = false
    set si__customSpell_V[this_] = -1
    return this_
endfunction


//Generated method caller for QRCodeUI.onUIInit
function sc__QRCodeUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[35])
endfunction

//Generated allocator of QRCodeUI
function s__QRCodeUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 35

    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for TalentButtonUI.createFrame
function sc__TalentButtonUI_createFrame takes nothing returns nothing
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

//Generated method caller for TalentButtonUI.onClick
function sc__TalentButtonUI_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[36])
endfunction

//Generated method caller for TalentButtonUI.onHover
function sc__TalentButtonUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[36])
endfunction

//Generated method caller for TalentButtonUI.onUnhover
function sc__TalentButtonUI_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[36])
endfunction

//Generated method caller for TalentButtonUI.isHovered
function sc__TalentButtonUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[36])
    return f__result_boolean
endfunction

//Generated method caller for TalentButtonUI.show
function sc__TalentButtonUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[36])
endfunction

//Generated method caller for TalentButtonUI.hide
function sc__TalentButtonUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[36])
endfunction

//Generated method caller for TalentButtonUI.make
function sc__TalentButtonUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__TalentButtonUI_make)
    return f__result_integer
endfunction

//Generated allocator of TalentButtonUI
function s__TalentButtonUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 36

    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for TalentsUI.onUIInit
function sc__TalentsUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[37])
endfunction

//Generated method caller for TalentsUI.getByStrId

//Generated method caller for TalentsUI.updateInfo
function sc__TalentsUI_updateInfo takes integer this_, integer talentId returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = talentId
    call TriggerEvaluate(st__TalentsUI_updateInfo)
endfunction

//Generated method caller for TalentsUI.show
function sc__TalentsUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[37])
endfunction

//Generated method caller for TalentsUI.hide
function sc__TalentsUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[37])
endfunction

//Generated allocator of TalentsUI
function s__TalentsUI__allocate takes nothing returns integer
    local integer kthis
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 37
    if si__TalentsUI_arrN == 0 then
        set si__TalentsUI_arrI = si__TalentsUI_arrI + 1
        set kthis = si__TalentsUI_arrI
        if kthis > 126 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__TalentsUI_arrV[si__TalentsUI_arrN]
        set si__TalentsUI_arrN = si__TalentsUI_arrN - 1
    endif
    set si__TalentsUI_arr[this_] = kthis
    set s__TalentsUI_btns[this_] = (kthis - 1) * 64
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for RacesUI.onUIInit
function sc__RacesUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[39])
endfunction

//Generated method caller for RacesUI.getByStrId

//Generated method caller for RacesUI.hide
function sc__RacesUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[39])
endfunction

//Generated method caller for RacesUI.show
function sc__RacesUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[39])
endfunction

//Generated allocator of RacesUI
function s__RacesUI__allocate takes nothing returns integer
    local integer kthis
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 39
    if si__RacesUI_arrN == 0 then
        set si__RacesUI_arrI = si__RacesUI_arrI + 1
        set kthis = si__RacesUI_arrI
        if kthis > 126 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__RacesUI_arrV[si__RacesUI_arrN]
        set si__RacesUI_arrN = si__RacesUI_arrN - 1
    endif
    set si__RacesUI_arr[this_] = kthis
    set s__RacesUI_btns[this_] = (kthis - 1) * 64
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for RaceButtonUI.onClick
function sc__RaceButtonUI_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[41])
endfunction

//Generated method caller for RaceButtonUI.onHover
function sc__RaceButtonUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[41])
endfunction

//Generated method caller for RaceButtonUI.onUnhover
function sc__RaceButtonUI_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[41])
endfunction

//Generated method caller for RaceButtonUI.isHovered
function sc__RaceButtonUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[41])
    return f__result_boolean
endfunction

//Generated method caller for RaceButtonUI.show
function sc__RaceButtonUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[41])
endfunction

//Generated method caller for RaceButtonUI.hide
function sc__RaceButtonUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[41])
endfunction

//Generated method caller for RaceButtonUI.make
function sc__RaceButtonUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__RaceButtonUI_make)
    return f__result_integer
endfunction

//Generated allocator of RaceButtonUI
function s__RaceButtonUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 41

    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for PickTimerUI.createFrame
function sc__PickTimerUI_createFrame takes string id, real time, integer pos returns integer
    set f__arg_string1 = id
    set f__arg_real1 = time
    set f__arg_integer1 = pos
    call TriggerEvaluate(st__PickTimerUI_createFrame)
    return f__result_integer
endfunction

//Generated method caller for PickTimerUI.show
function sc__PickTimerUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[42])
endfunction

//Generated method caller for PickTimerUI.hide
function sc__PickTimerUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[42])
endfunction

//Generated method caller for PickTimerUI.getByStrId

//Generated method caller for PickTimerUI.make
function sc__PickTimerUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__PickTimerUI_make)
    return f__result_integer
endfunction

//Generated allocator of PickTimerUI
function s__PickTimerUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 42

    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for TimerUI.onPeriodic
function sc__TimerUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[43])
endfunction

//Generated method caller for TimerUI.createFrame
function sc__TimerUI_createFrame takes string id, integer parent, real time, integer pos returns integer
    set f__arg_string1 = id
    set f__arg_integer1 = parent
    set f__arg_real1 = time
    set f__arg_integer2 = pos
    call TriggerEvaluate(st__TimerUI_createFrame)
    return f__result_integer
endfunction

//Generated method caller for TimerUI.stop
function sc__TimerUI_stop takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__TimerUI_stop)
endfunction

//Generated method caller for TimerUI.show
function sc__TimerUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[43])
endfunction

//Generated method caller for TimerUI.hide
function sc__TimerUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[43])
endfunction

//Generated method caller for TimerUI.make
function sc__TimerUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__TimerUI_make)
    return f__result_integer
endfunction

//Generated allocator of TimerUI
function s__TimerUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 43

    set s__uiElement_isPeriodic[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction


//Generated method caller for StatsUI.onPeriodic
function sc__StatsUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[44])
endfunction

//Generated method caller for StatsUI.onUIInit
function sc__StatsUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[44])
endfunction

//Generated method caller for StatsUI.onHover
function sc__StatsUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[44])
endfunction

//Generated method caller for StatsUI.show
function sc__StatsUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[44])
endfunction

//Generated method caller for StatsUI.isHovered
function sc__StatsUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[44])
    return f__result_boolean
endfunction

//Generated method caller for StatsUI.getByStrId

//Generated allocator of StatsUI
function s__StatsUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 44

    set s__uiElement_isPeriodic[this_] = true
    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

function sc___prototype205_execute takes integer i, unit a1 returns nothing
    set f__arg_unit1 = a1

    call TriggerExecute(st___prototype205[i])
endfunction
function sc___prototype205_evaluate takes integer i, unit a1 returns real
    set f__arg_unit1 = a1

    call TriggerEvaluate(st___prototype205[i])
    return f__result_real
endfunction

//library antiSave:


function PreventSave___Exit takes nothing returns nothing
    call DialogDisplay(GetLocalPlayer(), PreventSave___Dialog, false)
endfunction

function PreventSave___StopSave takes nothing returns boolean
    local boolean GameAllowSave = false

    if not GameAllowSave then
        call DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Крашай залупы, а не курсид вар, уродище тупорылое!)")
        call DialogDisplay(GetLocalPlayer(), PreventSave___Dialog, true)
    endif

    call TimerStart(SaveBlockTimer, 0.00, false, function PreventSave___Exit)

    return false
endfunction

function AntiSaveSystemInit takes nothing returns nothing
    local trigger AntiSaveLocalTrigger = CreateTrigger()
    call TriggerRegisterGameEvent(AntiSaveLocalTrigger, EVENT_GAME_SAVE)
    call TriggerAddCondition(AntiSaveLocalTrigger, Filter(function PreventSave___StopSave))
endfunction


//library antiSave ends
//library libCraft:


function libCraft___setCraft takes integer craftId, integer ing1, integer ing2, integer ing3, integer ing4, integer ing5, integer ing6 returns nothing
    set libCraft___CRAFTS[libCraft___CRAFT_COUNTER] = craftId
    set libCraft___CRAFT_COUNTER = libCraft___CRAFT_COUNTER + 1
    call SaveInteger(hash, craftId, StringHash("Craft_ing1"), ing1)
    call SaveInteger(hash, craftId, StringHash("Craft_ing2"), ing2)
    call SaveInteger(hash, craftId, StringHash("Craft_ing3"), ing3)
    call SaveInteger(hash, craftId, StringHash("Craft_ing4"), ing4)
    call SaveInteger(hash, craftId, StringHash("Craft_ing5"), ing5)
    call SaveInteger(hash, craftId, StringHash("Craft_ing6"), ing6)
endfunction

function libCraft___initCraft takes integer craftId, integer ing1, integer ing2, integer ing3, integer ing4, integer ing5, integer ing6 returns nothing
    call libCraft___setCraft(craftId , ing1 , ing2 , ing3 , ing4 , ing5 , ing6)
endfunction

// ==================== ПРЕДМЕТЫ ==================
function libCraft___initItems takes nothing returns nothing
    // крафт итема: 1 - скрафченный итем, 2,3,4,5,6,7 - ингредиенты
    call libCraft___setCraft('I00D' , 'I005' , 'I00B' , 0 , 0 , 0 , 0) // Таларии
    call libCraft___setCraft('I00E' , 'I00C' , 'I009' , 0 , 0 , 0 , 0) // Плащ очищения
    call libCraft___setCraft('I00J' , 'I00I' , 'I00H' , 'I00G' , 0 , 0 , 0) // Ключ Трех Лун
endfunction
//=================================================

function libCraft___setHeroCrafting takes unit target, boolean value returns nothing
    call SaveBoolean(hash, GetHandleId(target), StringHash("libBuy_isCrafting"), value)
endfunction

function libCraft___isHeroCrafting takes unit target returns boolean
    return LoadBoolean(hash, GetHandleId(target), StringHash("libBuy_isCrafting"))
endfunction

function libCraft___getCraftIngredient takes integer craftId, integer index returns integer
    return LoadInteger(hash, craftId, StringHash("Craft_ing" + I2S(index)))
endfunction

function getHeroItemBySlotId takes unit target, integer slotId returns item
    local integer index = 0
    local item slotItem = null

    loop
        exitwhen index > 5
        set slotItem = UnitItemInSlot(target, index)
        if slotItem != null and index == slotId then
            return slotItem
        endif
        set index = index + 1
    endloop

    return null
endfunction

function GetHeroItemById takes unit target, integer itemId returns item
    local integer index = 0
    local item slotItem = null

    loop
        exitwhen index > 5
        set slotItem = UnitItemInSlot(target, index)
        if slotItem != null and GetItemTypeId(slotItem) == itemId then
            return slotItem
        endif
        set index = index + 1
    endloop

    return null
endfunction

function heroHasItemById takes unit target, integer itemId returns boolean
    return GetHeroItemById(target , itemId) != null
endfunction

function dropHeroItemById takes unit target, integer itemId returns item
    local item slotItem = GetHeroItemById(target , itemId)
    call UnitDropItemPoint(target, slotItem, GetUnitX(target), GetUnitY(target))
    return slotItem
endfunction

function removeHeroItemById takes unit target, integer itemId returns nothing
    local item slotItem = GetHeroItemById(target , itemId)
    call RemoveItem(slotItem)
endfunction

function libCraft___craftItem takes unit target, integer craftIndex returns nothing
    call UnitAddItemById(target, libCraft___CRAFTS[craftIndex])
endfunction

function libCraft___clearCollectedItems takes nothing returns nothing
    local integer i = 1

    loop
        exitwhen i > 6
        set libCraft___ITEMS[i] = 0
        set i = i + 1
    endloop
endfunction

function libCraft___returnHeroItems takes unit target returns nothing
    local integer index = 1

    loop
        exitwhen index > 6
        call UnitAddItemById(target, libCraft___ITEMS[index])
        set index = index + 1
    endloop
endfunction

function libCraft___hasCraftIngredients takes unit target, integer craftId returns boolean
    local integer index = 1
    local integer ingId = 0

    loop
        exitwhen index > 6
        set ingId = libCraft___getCraftIngredient(craftId , index)

        if ingId != 0 then
            if heroHasItemById(target , ingId) then
                call removeHeroItemById(target , ingId)
                set libCraft___ITEMS[index] = ingId
            else
                set libCraft___ITEMS[index] = 0
                call libCraft___returnHeroItems(target)
                call libCraft___clearCollectedItems()
                return false
            endif
        endif

        set index = index + 1
    endloop

    call libCraft___clearCollectedItems()

    return true
endfunction

function libCraft___craftItemConditions takes nothing returns boolean
    return not libCraft___isHeroCrafting(GetTriggerUnit())
endfunction

function libCraft___craftItemActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer craftIndex = 0

    call libCraft___setHeroCrafting(target , true)

    loop
        exitwhen craftIndex > libCraft___CRAFT_COUNTER

        if libCraft___hasCraftIngredients(target , libCraft___CRAFTS[craftIndex]) then
            call libCraft___craftItem(target , craftIndex)
            set craftIndex = libCraft___CRAFT_COUNTER * 2
        endif

        set craftIndex = craftIndex + 1
    endloop

    call libCraft___setHeroCrafting(target , false)

endfunction

function libCraft___init takes nothing returns nothing
    local trigger craftTrig = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(craftTrig, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    call TriggerAddCondition(craftTrig, Condition(function libCraft___craftItemConditions))
    call TriggerAddAction(craftTrig, function libCraft___craftItemActions)

    call libCraft___initItems()
endfunction


//library libCraft ends
//library libFrame:



//library libFrame ends
//library libFrameAttribute:



function s__Attribute_setText takes integer this_, string text returns nothing
    set s__Attribute_text[this_] = text
    call SetFrameText(s__Attribute_frame[this_] , text)
endfunction

function s__Attribute_hide takes integer this_ returns nothing
    call HideCLayer(s__Attribute_frame[this_])
    call HideCLayer(s__Attribute_iconFrame[this_])
endfunction        

function s__Attribute_show takes integer this_ returns nothing
    call ShowCLayer(s__Attribute_frame[this_])
    call ShowCLayer(s__Attribute_iconFrame[this_])
endfunction     

function s__Attribute_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameAttribute___HASH_ID + "|" + id), StringHash(libFrameAttribute___HASH_ID))
endfunction

function s__Attribute_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameAttribute___HASH_ID + "|" + id), StringHash(libFrameAttribute___HASH_ID), obj)
endfunction

function s__Attribute_incIndex takes nothing returns nothing
    set libFrameAttribute___CUR_INDEX = libFrameAttribute___CUR_INDEX + 1
    if libFrameAttribute___CUR_INDEX > libFrameAttribute___START + libFrameAttribute___SIZE then
        set libFrameAttribute___CUR_INDEX = libFrameAttribute___START
    endif
endfunction

function s__Attribute_make takes string id, string text, string texture, integer pos, integer iconPos, integer iconSize returns integer
    local integer obj = s__Attribute__allocate()

    set s__Attribute_id[obj] = id
    set s__Attribute_index[obj] = libFrameAttribute___START + libFrameAttribute___CUR_INDEX
    set s__Attribute_frame[obj] = CreateCFrameByTagNameEx(libFrameAttribute___TEXT_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Attribute_index[obj])
    set s__Attribute_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Attribute_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Attribute_frame[obj] , text)
    call HideCLayer(s__Attribute_frame[obj])

    call s__Attribute_incIndex()

    set s__Attribute_iconIndex[obj] = libFrameAttribute___START + libFrameAttribute___CUR_INDEX
    set s__Attribute_iconFrame[obj] = CreateCFrameByTagNameEx(libFrameAttribute___ICON_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Attribute_iconIndex[obj])
    set s__Attribute_texture[obj] = texture
    set s__Attribute_iconPos[obj] = iconPos
    set s__Attribute_iconSize[obj] = iconSize

    call SetCBackDropFrameTexture(s__Attribute_iconFrame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Attribute_iconFrame[obj] , sc__Vector2_getX(iconSize) , sc__Vector2_getY(iconSize))
    call SetFrameAbsolutePoint(s__Attribute_iconFrame[obj] , 4 , sc__Vector2_getX(iconPos) , sc__Vector2_getY(iconPos))
    call HideCLayer(s__Attribute_iconFrame[obj])

    call s__Attribute_incIndex()
    call s__Attribute_setObj(id , obj)

    return obj
endfunction 




//library libFrameAttribute ends
//library libFrameBackground:



function s__Background_hide takes integer this_ returns nothing
    call HideCLayer(s__Background_frame[this_])
endfunction        

function s__Background_show takes integer this_ returns nothing
    call ShowCLayer(s__Background_frame[this_])
endfunction     

function s__Background_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameBackground__HASH_ID + "|" + id), StringHash(libFrameBackground__HASH_ID))
endfunction

function s__Background_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameBackground__HASH_ID + "|" + id), StringHash(libFrameBackground__HASH_ID), obj)
endfunction

function s__Background_incIndex takes nothing returns nothing
    set libFrameBackground__CUR_INDEX = libFrameBackground__CUR_INDEX + 1
    if libFrameBackground__CUR_INDEX > libFrameBackground__START + libFrameBackground__SIZE then
        set libFrameBackground__CUR_INDEX = libFrameBackground__START
    endif
endfunction

function s__Background_make takes string id, integer pos, integer size returns integer
    local integer obj = s__Background__allocate()

    set s__Background_id[obj] = id
    set s__Background_index[obj] = libFrameBackground__START + libFrameBackground__CUR_INDEX
    set s__Background_frame[obj] = CreateCFrameByTagNameEx(libFrameBackground__FRAME_TYPE , GetGameUI() , 0 , 0 , s__Background_index[obj])
    set s__Background_pos[obj] = pos
    set s__Background_size[obj] = size

    call SetCLayoutFrameSize(s__Background_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Background_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Background_frame[obj])

    call s__Background_incIndex()
    call s__Background_setObj(id , obj)

    return obj
endfunction 




//library libFrameBackground ends
//library libFrameBoldText:



function s__BoldText_setText takes integer this_, string text returns nothing
    set s__BoldText_text[this_] = text
    call SetFrameText(s__BoldText_frame[this_] , text)
endfunction

function s__BoldText_hide takes integer this_ returns nothing
    call HideCLayer(s__BoldText_frame[this_])
endfunction        

function s__BoldText_show takes integer this_ returns nothing
    call ShowCLayer(s__BoldText_frame[this_])
endfunction     

function s__BoldText_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameBoldText___HASH_ID + "|" + id), StringHash(libFrameBoldText___HASH_ID))
endfunction

function s__BoldText_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameBoldText___HASH_ID + "|" + id), StringHash(libFrameBoldText___HASH_ID), obj)
endfunction

function s__BoldText_incIndex takes nothing returns nothing
    set libFrameBoldText___CUR_INDEX = libFrameBoldText___CUR_INDEX + 1
    if libFrameBoldText___CUR_INDEX > libFrameBoldText___START + libFrameBoldText___SIZE then
        set libFrameBoldText___CUR_INDEX = libFrameBoldText___START
    endif
endfunction

function s__BoldText_make takes string id, string text, integer pos returns integer
    local integer obj = s__BoldText__allocate()

    set s__BoldText_id[obj] = id
    set s__BoldText_index[obj] = libFrameBoldText___START + libFrameBoldText___CUR_INDEX
    set s__BoldText_frame[obj] = CreateCFrameByTagNameEx(libFrameBoldText___FRAME_TYPE , ChooseBackdrop , 0 , 0 , s__BoldText_index[obj])
    set s__BoldText_pos[obj] = pos

    call SetFrameAbsolutePoint(s__BoldText_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__BoldText_frame[obj] , text)
    call HideCLayer(s__BoldText_frame[obj])

    call s__BoldText_incIndex()
    call s__BoldText_setObj(id , obj)

    return obj
endfunction 




//library libFrameBoldText ends
//library libFrameButton:



//Implemented from module frameMethodsModule:

function s__Button_hide takes integer this_ returns nothing
    call HideCLayer(s__Button_frame[this_])
endfunction        

function s__Button_show takes integer this_ returns nothing
    call ShowCLayer(s__Button_frame[this_])
endfunction     

function s__Button_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Button_HASH_ID + "|" + id), StringHash(s__Button_HASH_ID))
endfunction

function s__Button_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Button_HASH_ID + "|" + id), StringHash(s__Button_HASH_ID), obj)
endfunction

function s__Button_incIndex takes nothing returns nothing
    set s__Button_CUR_INDEX = s__Button_CUR_INDEX + 1
    if s__Button_CUR_INDEX > s__Button_START + s__Button_SIZE then
        set s__Button_CUR_INDEX = s__Button_START
    endif
endfunction

function s__Button_make takes string id, integer parent, string texture, integer pos, integer size returns integer
    local integer obj = s__Button__allocate()

    set s__Button_id[obj] = id
    set s__Button_index[obj] = s__Button_START + s__Button_CUR_INDEX
    set s__Button_frame[obj] = CreateCFrameByTagNameEx(s__Button_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Button_index[obj])
    set s__Button_texture[obj] = texture
    set s__Button_pos[obj] = pos
    set s__Button_size[obj] = size

    call SetCBackDropFrameTexture(s__Button_frame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Button_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Button_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetCLayerAlpha(s__Button_frame[obj] , 0)

    call s__Button_incIndex()
    call s__Button_setObj(id , obj)

    return obj
endfunction 




//library libFrameButton ends
//library libFrameIcon:



//Implemented from module frameMethodsModule:

function s__Icon_hide takes integer this_ returns nothing
    call HideCLayer(s__Icon_frame[this_])
endfunction        

function s__Icon_show takes integer this_ returns nothing
    call ShowCLayer(s__Icon_frame[this_])
endfunction     

function s__Icon_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Icon_HASH_ID + "|" + id), StringHash(s__Icon_HASH_ID))
endfunction

function s__Icon_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Icon_HASH_ID + "|" + id), StringHash(s__Icon_HASH_ID), obj)
endfunction

function s__Icon_incIndex takes nothing returns nothing
    set s__Icon_CUR_INDEX = s__Icon_CUR_INDEX + 1
    if s__Icon_CUR_INDEX > s__Icon_START + s__Icon_SIZE then
        set s__Icon_CUR_INDEX = s__Icon_START
    endif
endfunction

function s__Icon_setTexture takes integer this_, string value returns nothing
    call SetCBackDropFrameTexture(s__Icon_frame[this_] , value , false)
endfunction

function s__Icon_make takes string id, integer parent, string texture, integer pos, integer size returns integer
    local integer obj = s__Icon__allocate()

    set s__Icon_id[obj] = id
    set s__Icon_index[obj] = s__Icon_START + s__Icon_CUR_INDEX
    set s__Icon_frame[obj] = CreateCFrameByTagNameEx(s__Icon_FRAME_TYPE , parent , 0 , 0 , s__Icon_index[obj])
    set s__Icon_texture[obj] = texture
    set s__Icon_pos[obj] = pos
    set s__Icon_size[obj] = size

    call SetCBackDropFrameTexture(s__Icon_frame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Icon_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Icon_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Icon_frame[obj])

    call s__Icon_incIndex()
    call s__Icon_setObj(id , obj)

    return obj
endfunction 




//library libFrameIcon ends
//library libFrameSelector:



function s__Selector_hide takes integer this_ returns nothing
    call HideCLayer(s__Selector_frame[this_])
endfunction        

function s__Selector_show takes integer this_ returns nothing
    call ShowCLayer(s__Selector_frame[this_])
endfunction     

function s__Selector_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameSelector__HASH_ID + "|" + id), StringHash(libFrameSelector__HASH_ID))
endfunction

function s__Selector_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameSelector__HASH_ID + "|" + id), StringHash(libFrameSelector__HASH_ID), obj)
endfunction

function s__Selector_incIndex takes nothing returns nothing
    set libFrameSelector__CUR_INDEX = libFrameSelector__CUR_INDEX + 1
    if libFrameSelector__CUR_INDEX > libFrameSelector__START + libFrameSelector__SIZE then
        set libFrameSelector__CUR_INDEX = libFrameSelector__START
    endif
endfunction

function s__Selector_setPos takes integer this_, integer position returns nothing
    set s__Selector_pos[this_] = sc__Vector2_makeFromPoint(sc__Vector2_getX(position) , sc__Vector2_getY(position) + .05)
    call SetFrameAbsolutePoint(s__Selector_frame[this_] , 0 , sc__Vector2_getX(s__Selector_pos[this_]) , sc__Vector2_getY(s__Selector_pos[this_]))
endfunction

function s__Selector_make takes string id, integer pos, integer size returns integer
    local integer obj = s__Selector__allocate()

    set s__Selector_id[obj] = id
    set s__Selector_index[obj] = libFrameSelector__START + libFrameSelector__CUR_INDEX
    set s__Selector_frame[obj] = CreateCFrameByTagNameEx(libFrameSelector__FRAME_TYPE , GetGameUI() , 0 , 0 , s__Selector_index[obj])
    set s__Selector_pos[obj] = pos
    set s__Selector_size[obj] = size

    call SetCLayoutFrameSize(s__Selector_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Selector_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Selector_frame[obj])

    call s__Selector_incIndex()
    call s__Selector_setObj(id , obj)

    return obj
endfunction 




//library libFrameSelector ends
//library libFrameText:



//Implemented from module frameMethodsModule:

function s__Text_hide takes integer this_ returns nothing
    call HideCLayer(s__Text_frame[this_])
endfunction        

function s__Text_show takes integer this_ returns nothing
    call ShowCLayer(s__Text_frame[this_])
endfunction     

function s__Text_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Text_HASH_ID + "|" + id), StringHash(s__Text_HASH_ID))
endfunction

function s__Text_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Text_HASH_ID + "|" + id), StringHash(s__Text_HASH_ID), obj)
endfunction

function s__Text_incIndex takes nothing returns nothing
    set s__Text_CUR_INDEX = s__Text_CUR_INDEX + 1
    if s__Text_CUR_INDEX > s__Text_START + s__Text_SIZE then
        set s__Text_CUR_INDEX = s__Text_START
    endif
endfunction

function s__Text_setText takes integer this_, string text returns nothing
    set s__Text_text[this_] = text
    call SetFrameText(s__Text_frame[this_] , text)
endfunction

function s__Text_make takes string id, integer parent, string text, integer pos returns integer
    local integer obj = s__Text__allocate()

    set s__Text_id[obj] = id
    set s__Text_index[obj] = s__Text_START + s__Text_CUR_INDEX
    set s__Text_frame[obj] = CreateCFrameByTagNameEx(s__Text_FRAME_TYPE , parent , 0 , 0 , s__Text_index[obj])
    set s__Text_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Text_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Text_frame[obj] , text)
    call HideCLayer(s__Text_frame[obj])

    call s__Text_incIndex()
    call s__Text_setObj(id , obj)

    return obj
endfunction 




//library libFrameText ends
//library libFrameTitle:



function s__Title_setText takes integer this_, string text returns nothing
    set s__Title_text[this_] = text
    call SetFrameText(s__Title_frame[this_] , text)
endfunction

function s__Title_hide takes integer this_ returns nothing
    call HideCLayer(s__Title_frame[this_])
endfunction        

function s__Title_show takes integer this_ returns nothing
    call ShowCLayer(s__Title_frame[this_])
endfunction     

function s__Title_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameTitle___HASH_ID + "|" + id), StringHash(libFrameTitle___HASH_ID))
endfunction

function s__Title_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameTitle___HASH_ID + "|" + id), StringHash(libFrameTitle___HASH_ID), obj)
endfunction

function s__Title_incIndex takes nothing returns nothing
    set libFrameTitle___CUR_INDEX = libFrameTitle___CUR_INDEX + 1
    if libFrameTitle___CUR_INDEX > libFrameTitle___START + libFrameTitle___SIZE then
        set libFrameTitle___CUR_INDEX = libFrameTitle___START
    endif
endfunction

function s__Title_make takes string id, integer parent, string text, integer pos returns integer
    local integer obj = s__Title__allocate()

    set s__Title_id[obj] = id
    set s__Title_index[obj] = libFrameTitle___START + libFrameTitle___CUR_INDEX
    set s__Title_frame[obj] = CreateCFrameByTagNameEx(libFrameTitle___FRAME_TYPE , parent , 0 , 0 , s__Title_index[obj])
    set s__Title_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Title_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Title_frame[obj] , text)
    call HideCLayer(s__Title_frame[obj])

    call s__Title_incIndex()
    call s__Title_setObj(id , obj)

    return obj
endfunction 




//library libFrameTitle ends
//library libGroup:

function doActionInRange takes code action, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    call ForGroup(g, action)
    call DestroyGroup(g)

endfunction

function pickRandomUnitInRange takes real x, real y, real range, boolexpr filter returns unit
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    set dummy = GroupPickRandomUnit(g)
    call DestroyGroup(g)

    return dummy
endfunction

function pickFirstUnitInRange takes real x, real y, real range, boolexpr filter returns unit
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    set dummy = FirstOfGroup(g)
    call DestroyGroup(g)

    return dummy
endfunction


//library libGroup ends
//library libHash:

function saveUnitToUnit takes unit caster, string id, unit target returns nothing
    call SaveUnitHandle(hash, GetHandleId(caster), StringHash(id), target)
endfunction

function loadUnitFromUnit takes unit caster, string id returns unit
    return LoadUnitHandle(hash, GetHandleId(caster), StringHash(id))
endfunction


//library libHash ends
//library libMath:

function parabolaZ takes real h, real d, real x returns real
    return 4 * h / d * ( d - x ) * ( x / d )

endfunction

function distanceBetweenPoints takes real x, real y, real x1, real y1 returns real
    local real dx = x1 - x
    local real dy = y1 - y
    return SquareRoot(dx * dx + dy * dy)
endfunction

function getPitch takes real x1, real x2, real z1, real z2 returns real
    return 0.
endfunction

function Angle takes real x, real y, real x1, real y1 returns real
    return bj_RADTODEG * Atan2(y1 - y, x1 - x)
endfunction 

function polarX takes real x, real dist, real angle returns real
    return x + dist * Cos(angle * bj_DEGTORAD)
endfunction

function polarY takes real y, real dist, real angle returns real
    return y + dist * Sin(angle * bj_DEGTORAD)
endfunction

function GetRandomXInRect takes rect whichRect returns real
    return GetRandomReal(GetRectMinX(whichRect), GetRectMaxX(whichRect))
endfunction

function GetRandomYInRect takes rect whichRect returns real
    return GetRandomReal(GetRectMinY(whichRect), GetRectMaxY(whichRect))
endfunction

function getRandomXInRange takes real x, real range returns real
    return GetRandomReal(x - range * 0.5, x + range * 0.5)
endfunction


function Chance takes real chance returns boolean
    return GetRandomReal(0., 1.) <= chance
endfunction


//library libMath ends
//library libPlayer:

function playerAddGold takes player target, integer value returns nothing
    call AdjustPlayerStateBJ(value, target, PLAYER_STATE_RESOURCE_GOLD)
endfunction

function getPlayerGold takes integer targetId returns integer
    return GetPlayerState(Player(targetId), PLAYER_STATE_RESOURCE_GOLD)
endfunction

function isPlayerHasGold takes integer targetId, integer value returns boolean
    return GetPlayerState(Player(targetId), PLAYER_STATE_RESOURCE_GOLD) >= value
endfunction

function getOwner takes unit target returns player
    return GetOwningPlayer(target)
endfunction

function getOwnerId takes unit target returns integer
    return GetPlayerId(GetOwningPlayer(target))
endfunction

function getTriggerUnitOwner takes nothing returns player
    return GetOwningPlayer(GetTriggerUnit())
endfunction

function getStartLocX takes player target returns real
    return GetStartLocationX(GetPlayerStartLocation(target))
endfunction

function getStartLocY takes player target returns real
    return GetStartLocationY(GetPlayerStartLocation(target))
endfunction

function isNeutral takes player target returns boolean
    return target == Player(PLAYER_NEUTRAL_PASSIVE)
endfunction

function isAlly takes player caster, player target returns boolean
    return IsPlayerAlly(caster, target) and not isNeutral(caster) and not isNeutral(target)
endfunction


//library libPlayer ends
//library libPreload:

function libPreload__preload takes integer start, integer stop returns nothing
    local integer i = start

    loop
        exitwhen i > stop
        set bj_lastCreatedUnit = CreateUnit(Player(11), i, 0, 0, 0)
        call RemoveUnit(bj_lastCreatedUnit)
        set i = i + 1
    endloop
endfunction


function libPreload__init takes nothing returns nothing

    call libPreload__preload('h000' , 'h00Z')
    call libPreload__preload('H000' , 'H00Z')
    call libPreload__preload('o000' , 'o00Z')
    call libPreload__preload('O000' , 'O00Z')

    call libPreload__preload('u000' , 'u00Z')
    call libPreload__preload('U000' , 'U00Z')
    call libPreload__preload('e000' , 'e00Z')
    call libPreload__preload('E000' , 'E00Z')

endfunction


//library libPreload ends
//library libRace:


function s__Race_get takes string id returns integer
    return LoadInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"))
endfunction

function s__Race_make takes string id, integer unitId, integer baseId, integer towerId, integer barrackId returns integer
    local integer obj = s__Race__allocate()

    set s__Race_id[obj] = id
    set s__Race_unitId[obj] = unitId
    set s__Race_baseId[obj] = baseId
    set s__Race_towerId[obj] = towerId
    set s__Race_barrackId[obj] = barrackId

    call SaveInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"), obj)

    return obj
endfunction




//library libRace ends
//library libRaces:



//library libRaces ends
//library libShield:



function s__Shield_get takes unit target returns integer
    return LoadInteger(hash, GetHandleId(target), StringHash("ShieldStruct"))
endfunction

function s__Shield_make takes unit target, real value, real maxValue returns integer
    local integer obj = s__Shield__allocate()

    set s__Shield_target[obj] = target
    set s__Shield_value[obj] = value
    set s__Shield_maxValue[obj] = maxValue
    set s__Shield_eff[obj] = AddSpecialEffectTarget(libShield__EFFECT_PATH, target, libShield__ATTACH)

    call SaveInteger(hash, GetHandleId(target), StringHash("ShieldStruct"), obj)

    return obj
endfunction




//library libShield ends
//library libStats:




function s__Stats_get takes integer id returns integer
    return LoadInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"))
endfunction

function s__Stats_make takes integer id returns integer
    local integer user = s__Stats__allocate()

    set s__Stats_id[user] = id

    set s__Stats_heroDeaths[user] = 0
    set s__Stats_heroKills[user] = 0
    set s__Stats_unitsSpawned[user] = 0
    set s__Stats_unitsKilled[user] = 0
    set s__Stats_unitsDead[user] = 0
    set s__Stats_buildingsCaptured[user] = 0

    set s__Stats_damageTaken[user] = 0
    set s__Stats_damageDealed[user] = 0
    set s__Stats_healTaken[user] = 0
    set s__Stats_healDealed[user] = 0

    call SaveInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"), user)
    return user
endfunction



//library libStats ends
//library libSummon:

function summonUnit takes player owner, integer unitId, real x, real y, real facing, real time returns unit
    set bj_lastCreatedUnit = CreateUnit(owner, unitId, x, y, facing)
    call UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', time)
    call UnitAddType(bj_lastCreatedUnit, UNIT_TYPE_SUMMONED)
    return bj_lastCreatedUnit
endfunction

function makeUnitTemp takes unit target, real time returns nothing
    call UnitApplyTimedLife(target, 'BTLF', time)
endfunction


//library libSummon ends
//library libTalent:









function s__TalentManager_get takes integer id returns integer
    return LoadInteger(hash, StringHash(TALENTS_HASH), id)
endfunction

function s__TalentManager_getByStrId takes string id returns integer
    return LoadInteger(hash, StringHash(TALENTS_HASH), StringHash(id))
endfunction

function s__TalentManager_getRandom takes nothing returns integer
    local integer array availableTalents
    local integer index = 0
    local integer i = 0
    local integer talent

    loop
        set talent = s__TalentManager_get(i)
        exitwhen i > TALENTS_COUNT

        if s__Talent_isActive[talent] then
            set availableTalents[index] = talent
            set index = index + 1
        endif

        set i = i + 1
    endloop

    return availableTalents[GetRandomInt(0, index - 1)]
endfunction

function s__TalentManager_pick takes integer userId, string talentId returns nothing
    local integer user = sc__User_get(userId)
    local integer talent = 0

    if sc__User_isTalentPicked(user) then
        return
    endif

    if talentId == RANDOM_TALENT_ID then
        set talent = s__TalentManager_getRandom()
        call playerAddGold(s__User_playerObj[user] , RANDOM_TALENT_GOLD)
    else
        set talent = s__TalentManager_getByStrId(talentId)
    endif

    if talentId == AQUA_ID and s__User_defaultName[user] == "Sinamaru" then
        call SetPlayerName(s__User_playerObj[user], "Фута-демон")
    endif

    call sc__Talent_pick(talent, user)
endfunction




//library libTalent ends
//library libTalents:



//library libTalents ends
//library libTextTag:

function createTextTag takes string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, 0.0, 0.03)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createLocalTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, 0.0, 0.03)

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createRandomLocalTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, GetRandomReal(- 0.015, 0.015), GetRandomReal(- 0.015, 0.015))

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createLocalStaticTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, true)

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    return tt

endfunction

function createStaticTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha returns texttag
    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, true)

    return tt
endfunction

function createCaptureTextTag takes player target, real time, real x, real y returns texttag
    return createStaticTextTag(target , R2SW(time, 0, 1) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255)
endfunction

function createSpawnTextTag takes player target, real time, real x, real y returns texttag
    return createLocalStaticTextTag(target , R2SW(time, 0, 1) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255)
endfunction

function createGoldTextTag takes player target, integer value, real x, real y returns texttag
    return createLocalTextTag(target , "+" + I2S(value) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255 , 3.0)
endfunction

function createXpTextTag takes player target, integer value, real x, real y returns texttag
    return createLocalTextTag(target , "+" + I2S(value) + "xp" , 0.023 , x , y , 0 , 0 , 0 , 255 , 255 , 3.0)
endfunction

function createLocalInfoTextTag takes player target, string text, real x, real y returns texttag
    return createLocalTextTag(target , text , 0.023 , x , y , 0 , 150 , 255 , 150 , 255 , 3.0)
endfunction

function createInfoTextTag takes string text, real x, real y returns texttag
    return createTextTag(text , 0.023 , x , y , 0 , 150 , 255 , 150 , 255 , 3.0)
endfunction

function createMissTextTag takes unit whichUnit returns texttag
    return createTextTag("Промах!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 255 , 0 , 0 , 25 , 1.0)
endfunction

function createKillerTextTag takes unit whichUnit, string whichString returns texttag
    return createTextTag(whichString + "!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 55 , 255 , 55 , 25 , 1.0)
endfunction

function createCritTextTag takes unit whichUnit, real damage returns texttag
    return createTextTag(I2S(R2I(damage)) + "!" , 0.023 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 0 , 255 , 0 , 0 , 25 , 3.0)
endfunction

function createHealTextTag takes unit target, real value returns texttag
    return createRandomLocalTextTag(GetOwningPlayer(target) , "+" + R2SW(value, 2, 0) , 0.015 , GetUnitX(target) , GetUnitY(target) , 0 , 0 , 255 , 0 , 255 , 1.0)
endfunction


//library libTextTag ends
//library libUtils:

function logInfo takes string text returns nothing
    call BJDebugMsg(text)
endfunction

function info takes string text returns nothing
    if LOG_LEVEL == "all" or LOG_LEVEL == "info" then
        call BJDebugMsg("[INFO] " + text)
    endif
endfunction

function error takes string text returns nothing
    if LOG_LEVEL == "all" or LOG_LEVEL == "errors" then
        call BJDebugMsg("[ERROR] " + text)
    endif
endfunction


//library libUtils ends
//library racesData:


function racesData___init takes nothing returns nothing

    set s__RaceId[0] = ALLIANCE_ID
    set s__RaceChoosePath[0] = "BTNHumanCaptureFlag.blp"
    set s__RaceTitle[0] = "Альянс"
    set s__RaceDesc[0] = "|c00FFFFFFЭто союз людей, гномов и эльфов крови, они объединились для того чтобы дать отпор нежити и оркам, которые тероризировали на протяжении некоторого времени.|r"

    set s__RaceId[1] = HORDE_ID
    set s__RaceChoosePath[1] = "BTNOrcBattleStandard.blp"
    set s__RaceTitle[1] = "Орда"
    set s__RaceDesc[1] = "|c00FFFFFFЭто раса из мира Дренор. Орда истребила дренеев и вторглась в мир Азерота, неся с собой разрушение и гибель.|r"

    set s__RaceId[2] = UNDEAD_ID
    set s__RaceChoosePath[2] = "BTNSkeletonWarrior.blp"
    set s__RaceTitle[2] = "Нежить"
    set s__RaceDesc[2] = "|c00FFFFFFРаса, созданная Пылающим Легионом для сокрушения Азерота, перед вторжением, нежить вышла из-под его контроля. Она подчиняется Королю-личу — Нер’зулу, с которым впоследствии слился Артас.|r"

    set s__RaceId[3] = NIGHTELF_ID
    set s__RaceChoosePath[3] = "BTNArcher.blp"
    set s__RaceTitle[3] = "Ночные эльфы"
    set s__RaceDesc[3] = "|c00FFFFFFДо сих пор доподлинно неизвестно, от кого именно произошли Ночные эльфы. Тролли считают, что племя, нашедшее Колодец Вечности, было племенем троллей — и действительно, между двумя расами есть заметное внешнее сходство.|r"

    set s__RaceId[4] = DEMON_ID
    set s__RaceChoosePath[4] = "BTNCloakOfFlames.blp"
    set s__RaceTitle[4] = "Пылающий легион"
    set s__RaceDesc[4] = "|c00FFFFFFБесчисленная армия демонов, инферналов и падших рас, целью которой является уничтожение всего во Вселенной и воцарение хаоса. Они трижды вторгались на территорию Азерота, и каждой раз отбить атаку удавалось все большей ценой.|r"

    set s__RaceId[5] = EMPTY_ID
    set s__RaceChoosePath[5] = "BTNMetamorphosis.blp"
    set s__RaceTitle[5] = "Иллидари"
    set s__RaceDesc[5] = "|c00FFFFFFЯвляются фракцией Иллидана Ярость Бури, представляющей его слуг и особой элитной фракцией о его армии, состоящей из охотников на демонов. Под руководством охотника в нее вошли силы сломленных, нага, шиварры, и различные фракции, которые объединились под властью Предателя.|r"

    set s__RaceId[6] = EMPTY_ID
    set s__RaceChoosePath[6] = "BTNBansheeRanger.blp"
    set s__RaceTitle[6] = "Отрекшиеся"
    set s__RaceDesc[6] = "|c00FFFFFFФракция нежити, освободившаяся от влияния Плети и взявшая под контроль значительную часть Лордерона, опустошённого во время Третьей войны рыцарем смерти Артасом и его войсками. |r"

    set s__RaceId[7] = EMPTY_ID
    set s__RaceChoosePath[7] = "BTNFacelessOne.blp"
    set s__RaceTitle[7] = "Безликие"
    set s__RaceDesc[7] = "|c00FFFFFFТаинственные монстры, которые в основном обитают в Азжол-Нерубе и Ледяной Короне в Нордсколе. За прошедшие годы выяснилось, что они обитают во многих других местах. Всегда были связаны с разложением Пустоты или Древними богами и их творениями. Они сформированы из самой энергии и мясистых масс Древних богов.|r"

    set s__RaceId[8] = EMPTY_ID
    set s__RaceChoosePath[8] = "BTNForestTroll.blp"
    set s__RaceTitle[8] = "Лесные Тролли"
    set s__RaceDesc[8] = "|c00FFFFFFВпервые они появились в лесу - по крайней мере, в лесу не доминируют эльфы или другие мирные гуманоиды. Лесные тролли обвиняют других в неуважении, - особенно высших эльфов, которых они считают виновниками уничтожения их древней Родины. Они были в союзе с Ордой во времена Второй войны, отказавшись от ордынцев после их поражения. У лесных троллей культура племён, по началу такой же примитивной как и у их двоюродных братьев – тёмных троллей. Хотя, как отмечают многие, у лесных троллей репутация грозных воинов|r"

    set s__RaceId[9] = EMPTY_ID
    set s__RaceChoosePath[9] = "BTNChaosGrunt.blp"
    set s__RaceTitle[9] = "Орда Скверны"
    set s__RaceDesc[9] = "|c00FFFFFFРанее орки скверны и демоны подчинялись напрямую Магтеридону, который восседал в Черном Храме. Демонов привёл с собой в Дренор сам Магтеридон через врата, что открыл когда-то Нер'Зул. Почти всех тех орков, кто выжил, демоны принудили выпить своей крови, а те, кто её выпил ранее с радостью пошли служить демонам|r"

    set s__RaceId[10] = EMPTY_ID
    set s__RaceChoosePath[10] = "BTNNagaMyrmidon.blp"
    set s__RaceTitle[10] = "Наги"
    set s__RaceDesc[10] = "|c00FFFFFFЗмееподобный народ, обитающий в океанах и на побережьях Азерота. Мастера колдовства, умелые ремесленники, многочисленные и жестокие воины, наги, ведомые своей бессмертной королевой Азшарой, создали на дне океана великую Империю Назжатар и известны как одна из самых влиятельных независимых сил в Азероте. Несмотря на внешний вид, наги имеют общую родословную с современными ночными и кровавыми эльфами. Наги - Высокорожденные, составлявшие двор королевы Азшары ещё до Войны Древних, и их потомки, изменённые губительным влиянием Древних богов.|r"

    set s__RaceId[11] = EMPTY_ID
    set s__RaceChoosePath[11] = "BTNBandit.blp"
    set s__RaceTitle[11] = "Братство Справедливости"
    set s__RaceDesc[11] = "|c00FFFFFFСборище отморозков со всех восточных королевств. Им не составит труда ограбить королевский караван и победить в бою любого воина|r"

    set s__RaceId[12] = EMPTY_ID
    set s__RaceChoosePath[12] = "BTNSatyr.blp"
    set s__RaceTitle[12] = "Сатиры"
    set s__RaceDesc[12] = "|c00FFFFFFСатиры некогда были Высокорожденными ночными эльфами, приближенными королевы Азшары. В результате союза с Пылающим Легионом во времена Войны древних некоторые из этих эльфов превратились в козлоподобных существ первым из которых стал Ксавий.|r"

    set s__RaceId[13] = EMPTY_ID
    set s__RaceChoosePath[13] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[13] = "Неизвестно"
    set s__RaceDesc[13] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[14] = EMPTY_ID
    set s__RaceChoosePath[14] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[14] = "Неизвестно"
    set s__RaceDesc[14] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[15] = EMPTY_ID
    set s__RaceChoosePath[15] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[15] = "Неизвестно"
    set s__RaceDesc[15] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[16] = EMPTY_ID
    set s__RaceChoosePath[16] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[16] = "Неизвестно"
    set s__RaceDesc[16] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[17] = EMPTY_ID
    set s__RaceChoosePath[17] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[17] = "Неизвестно"
    set s__RaceDesc[17] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[18] = EMPTY_ID
    set s__RaceChoosePath[18] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[18] = "Неизвестно"
    set s__RaceDesc[18] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[19] = EMPTY_ID
    set s__RaceChoosePath[19] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[19] = "Неизвестно"
    set s__RaceDesc[19] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[20] = EMPTY_ID
    set s__RaceChoosePath[20] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[20] = "Неизвестно"
    set s__RaceDesc[20] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[21] = EMPTY_ID
    set s__RaceChoosePath[21] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[21] = "Неизвестно"
    set s__RaceDesc[21] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[22] = EMPTY_ID
    set s__RaceChoosePath[22] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[22] = "Неизвестно"
    set s__RaceDesc[22] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[23] = EMPTY_ID
    set s__RaceChoosePath[23] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[23] = "Неизвестно"
    set s__RaceDesc[23] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[24] = EMPTY_ID
    set s__RaceChoosePath[24] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[24] = "Неизвестно"
    set s__RaceDesc[24] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[25] = EMPTY_ID
    set s__RaceChoosePath[25] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[25] = "Неизвестно"
    set s__RaceDesc[25] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[26] = EMPTY_ID
    set s__RaceChoosePath[26] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[26] = "Неизвестно"
    set s__RaceDesc[26] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[27] = EMPTY_ID
    set s__RaceChoosePath[27] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[27] = "Неизвестно"
    set s__RaceDesc[27] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[28] = EMPTY_ID
    set s__RaceChoosePath[28] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[28] = "Неизвестно"
    set s__RaceDesc[28] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[29] = EMPTY_ID
    set s__RaceChoosePath[29] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[29] = "Неизвестно"
    set s__RaceDesc[29] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[30] = EMPTY_ID
    set s__RaceChoosePath[30] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[30] = "Неизвестно"
    set s__RaceDesc[30] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set s__RaceId[31] = RANDOM_RACE_ID
    set s__RaceChoosePath[31] = "BTNSelectHeroOn.blp"
    set s__RaceTitle[31] = "Случайная раса"
    set s__RaceDesc[31] = "|c00FFFFFFВы получаете случайную расу и бонус в виде " + I2S(RANDOM_RACE_GOLD) + " ед. начального золота.|r"
endfunction


//library racesData ends
//library signalsList:


function signalsList__init takes nothing returns nothing
    set heroDeathSignal = sc__Signal_make("heroDeath")
    set unitDeathSignal = sc__Signal_make("unitDeath")
    set castleDamaged = sc__Signal_make("castleDamaged")
    set castleReceiveDamageAtLowHP = sc__Signal_make("castleReceiveDamageAtLowHP")
    set onTalentPickedSignal = sc__Signal_make("onTalentPicked")
    set onTalentHoveredSignal = sc__Signal_make("onTalentHovered")

    set onRacePickedSignal = sc__Signal_make("onRacePicked")
    set onRaceHoveredSignal = sc__Signal_make("onRaceHovered")
endfunction


//library signalsList ends
//library talentsData:



function talentsData__init takes nothing returns nothing
    set s__TitleTalents[0] = "Атака:"
    set s__TitleTalents[1] = "Защита:"
    set s__TitleTalents[2] = "Ресурсы:"
    set s__TitleTalents[3] = "Герои:"

    set s__TalentsId[0] = TIMELORD_ID
    set s__TalentsChoosePath[0] = "BTNFarSight.blp"
    set s__TalentsTitle[0] = "Повелитель Времени"
    set s__TalentsDesc[0] = "|c00FFFFFFДанный талант уменьшает время производства абсолютно всех воинов на " + R2SW(TIMELORD_TIME, 1, 2) + " секунды|r"
    set s__TalentsState[0] = TALENT_ACTIVE_STATE

    set s__TalentsId[1] = HOLODOMOR_ID
    set s__TalentsChoosePath[1] = "BTNMonsterLure.blp"
    set s__TalentsTitle[1] = "Голодомор"
    set s__TalentsDesc[1] = "|c00FFFFFFПонижает лимит воинов до " + I2S(HOLODOMOR_LIMIT) + ", лимит элитных воинов до " + I2S(HOLODOMOR_ELITE_LIMIT) + ", однако, повышает скорость ваших воинов на 25%, а при убийстве врагов они будут полностью восстанавливать здоровье. Повышение лимита от Ротации также будет ослаблено до 2 ед.|r"
    set s__TalentsState[1] = TALENT_ACTIVE_STATE

    set s__TalentsId[2] = ELITARY_ID
    set s__TalentsChoosePath[2] = "BTNDarkSummoning.blp"
    set s__TalentsTitle[2] = "Элитарий"
    set s__TalentsDesc[2] = "|c00FFFFFFВам сразу открывается доступ к элитным юнитам, а их лимит увеличивается до " + I2S(ELITARY_LIMIT) + " ед.Цена на элиту снижается на " + I2S(R2I(100 - ELITARY_PRICE_COEF * 100)) + "%.|r"
    set s__TalentsState[2] = TALENT_ACTIVE_STATE

    set s__TalentsId[3] = DALARAN_TOWERS_ID
    set s__TalentsChoosePath[3] = "BTNDalaranGuardTower.blp"
    set s__TalentsTitle[3] = "Даларанские башни"
    set s__TalentsDesc[3] = "|c00FFFFFFЗаменяет ваши башни на даларанские. При захвате здания, вокруг него будут появляться 4 мини-башни.|r"
    set s__TalentsState[3] = TALENT_ACTIVE_STATE

    set s__TalentsId[4] = SUICIDE_SQUAD_ID
    set s__TalentsChoosePath[4] = "BTNGoblinSapper.blp"
    set s__TalentsTitle[4] = "Отряд самоубийц"
    set s__TalentsDesc[4] = "|c00FFFFFFПри смерти ваши воины будут взрываться, не оставляя трупа и нанося всем противникам поблизости " + I2S(SUICIDE_SQUAD_DAMAGE) + " ед. урона.|r"
    set s__TalentsState[4] = TALENT_ACTIVE_STATE

    set s__TalentsId[5] = PROLETARIAN_ID
    set s__TalentsChoosePath[5] = "BTNPeasant.blp"
    set s__TalentsTitle[5] = "Пролетарий"
    set s__TalentsDesc[5] = "|c00FFFFFFПозволяет тренировать в главном здании рабочих, способных чинить и возводить башни.|r"
    set s__TalentsState[5] = TALENT_ACTIVE_STATE

    set s__TalentsId[6] = DISGUSTING_SIXES_ID
    set s__TalentsChoosePath[6] = "BTNBandit.blp"
    set s__TalentsTitle[6] = "Омерзительные шестерки"
    set s__TalentsDesc[6] = "|c00FFFFFFВы получаете доступ к усиленным наемникам, обычные же наемники становятся сильнее, а ваш лимит пищи повышается на " + I2S(DISGUSTING_SIXES_FOOD) + " ед, но при этом вы больше не можете производить армию.|r|n|nШавка +15"
    set s__TalentsState[6] = TALENT_ACTIVE_STATE

    set s__TalentsId[7] = FUNGI_FROM_YUGGOTH_ID
    set s__TalentsChoosePath[7] = "BTNSludgeCreature.blp"
    set s__TalentsTitle[7] = "Грибы с Юггота"
    set s__TalentsDesc[7] = "|c00FFFFFFВы теряете героя, но теперь при смерти вашего воина превращает случайного воина поблизости в монстра.|r|n|nНад ленгом, где скалистые вершины..."
    set s__TalentsState[7] = TALENT_ACTIVE_STATE

    set s__TalentsId[8] = ZOMBIE_APOCALYPSIS_ID
    set s__TalentsChoosePath[8] = "BTNZombie.blp"
    set s__TalentsTitle[8] = "Зомби Апокалипсис"
    set s__TalentsDesc[8] = "|c00FFFFFFЗаменяет вашего героя и всю вашу армию на более сильных зомби, способных заражать других, понижает время производства воинов на " + I2S(ZOMBIE_APOCALYPSIS_SPAWN_TIME) + " сек.|r|n|nА где блины..."
    set s__TalentsState[8] = TALENT_ACTIVE_STATE

    set s__TalentsId[9] = COMMANDER_ID
    set s__TalentsChoosePath[9] = "BTNHoldPosition.blp"
    set s__TalentsTitle[9] = "Полководец"
    set s__TalentsDesc[9] = "|c00FFFFFFПовышает здоровье всех ваших воинов и зданий на " + I2S(R2I(COMMANDER_COEF * 100.)) + "%.|r"
    set s__TalentsState[9] = TALENT_ACTIVE_STATE

    set s__TalentsId[10] = PROLETARIAN_DICTATURE_ID
    set s__TalentsChoosePath[10] = "BTNCommand.blp"
    set s__TalentsTitle[10] = "Диктатура пролетариата"
    set s__TalentsDesc[10] = "|c00FFFFFFВы теряете героя, но ваши юниты начинают выходить на " + R2SW(PROLETARIAN_DICTATURE_TIME, 1, 2) + " сек. раньше, а также прокачивают все базовые улучшения на 1 уровень.|r"
    set s__TalentsState[10] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[11] = EMPTY_ID
    set s__TalentsChoosePath[11] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[11] = "Неизвестно"
    set s__TalentsDesc[11] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[11] = EMPTY_ID

    //==========================================================

    set s__TalentsId[12] = TEAMPLAY_ID
    set s__TalentsChoosePath[12] = "BTNSpiritLink.blp"
    set s__TalentsTitle[12] = "Тимплей"
    set s__TalentsDesc[12] = "|c00FFFFFFКогда вы убиваете врага, все союзные герои на карте получают 100% опыта вместо 30% в ограниченной области.|r"
    set s__TalentsState[12] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[13] = GOLDENHORDE_ID
    set s__TalentsChoosePath[13] = "BTNGrunt.blp"
    set s__TalentsTitle[13] = "Золотая орда"
    set s__TalentsDesc[13] = "|c00FFFFFFКаждые " + I2S(R2I(GOLDEN_HORDE_PERIODIC)) + " секунд вы получаете " + I2S(GOLDEN_HORDE_GOLD) + " золота за каждого живого воина.|r"
    set s__TalentsState[13] = TALENT_ACTIVE_STATE

    set s__TalentsId[14] = CAPITALIST_ID
    set s__TalentsChoosePath[14] = "BTNChestOfGold.blp"
    set s__TalentsTitle[14] = "Капиталист"
    set s__TalentsDesc[14] = "|c00FFFFFFВ начале игры вы получаете " + I2S(CAPITALIST_GOLD_START) + " ед. золота и " + I2S(CAPITALIST_GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(CAPITALIST_GOLD_END) + " ед. золота на 30 минуте игры.|r"
    set s__TalentsState[14] = TALENT_ACTIVE_STATE

    set s__TalentsId[15] = MINER_ID
    set s__TalentsChoosePath[15] = "BTNGoldMine.blp"
    set s__TalentsTitle[15] = "Майнер"
    set s__TalentsDesc[15] = "|c00FFFFFFПовышает добычу золота с рудников и доход главного здания в " + I2S(MINER_COEF) + " раза, каждую 2 добычу золота.|r"
    set s__TalentsState[15] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[16] = EMPTY_ID
    set s__TalentsChoosePath[16] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[16] = "Неизвестно"
    set s__TalentsDesc[16] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[16] = EMPTY_ID

    set s__TalentsId[17] = EMPTY_ID
    set s__TalentsChoosePath[17] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[17] = "Неизвестно"
    set s__TalentsDesc[17] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[17] = EMPTY_ID

    set s__TalentsId[18] = EMPTY_ID
    set s__TalentsChoosePath[18] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[18] = "Неизвестно"
    set s__TalentsDesc[18] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[18] = EMPTY_ID

    set s__TalentsId[19] = EMPTY_ID
    set s__TalentsChoosePath[19] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[19] = "Неизвестно"
    set s__TalentsDesc[19] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[19] = EMPTY_ID

    set s__TalentsId[20] = EMPTY_ID
    set s__TalentsChoosePath[20] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[20] = "Неизвестно"
    set s__TalentsDesc[20] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[20] = EMPTY_ID

    set s__TalentsId[21] = EMPTY_ID
    set s__TalentsChoosePath[21] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[21] = "Неизвестно"
    set s__TalentsDesc[21] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[21] = EMPTY_ID

    set s__TalentsId[22] = EMPTY_ID
    set s__TalentsChoosePath[22] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[22] = "Неизвестно"
    set s__TalentsDesc[22] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[22] = EMPTY_ID

    set s__TalentsId[23] = EMPTY_ID
    set s__TalentsChoosePath[23] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[23] = "Неизвестно"
    set s__TalentsDesc[23] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[23] = EMPTY_ID

    //============================================

    set s__TalentsId[24] = SOLOHERO_ID
    set s__TalentsChoosePath[24] = "BTNReincarnation.blp"
    set s__TalentsTitle[24] = "Один в поле воин"
    set s__TalentsDesc[24] = "|c00FFFFFFВы теряете возможность производить армию. Взамен ваш герой становится значительно сильнее, а награда за убийство возрастает на 50%. Начальный уровень героя: " + I2S(SOLOHERO_LVL) + "|r"
    set s__TalentsState[24] = TALENT_ACTIVE_STATE

    set s__TalentsId[25] = BOOKWORM_ID
    set s__TalentsChoosePath[25] = "BTNTomeOfRetraining.blp"
    set s__TalentsTitle[25] = "Книжный червь"
    set s__TalentsDesc[25] = "|c00FFFFFFПовышает опыт, получаемый героем за убийство, на " + I2S(R2I(BOOKWORM_XP_BUFF * 100.)) + "%.|r"
    set s__TalentsState[25] = TALENT_ACTIVE_STATE

    set s__TalentsId[26] = LICH_KING_ID
    set s__TalentsChoosePath[26] = "BTNLichKing.blp"
    set s__TalentsTitle[26] = "Король Лич"
    set s__TalentsDesc[26] = "|c00FFFFFFВаш герой заменяется на более сильного Короля Лича.|r"
    set s__TalentsState[26] = TALENT_ACTIVE_STATE

    set s__TalentsId[27] = MEGUMIN_ID
    set s__TalentsChoosePath[27] = "BTNMegumin.blp"
    set s__TalentsTitle[27] = "Девочка-курседочка"
    set s__TalentsDesc[27] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Мегумин.|r"
    set s__TalentsState[27] = TALENT_ACTIVE_STATE

    set s__TalentsId[28] = AQUA_ID
    set s__TalentsChoosePath[28] = "BTNAqua.blp"
    set s__TalentsTitle[28] = "Бесполезногиня"
    set s__TalentsDesc[28] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Акву.|r"
    set s__TalentsState[28] = TALENT_ACTIVE_STATE

    set s__TalentsId[29] = PANDORA_BOX_ID
    set s__TalentsChoosePath[29] = "BTNMagicVault.blp"
    set s__TalentsTitle[29] = "Ящик Пандоры"
    set s__TalentsDesc[29] = "|c00FFFFFFВаш герой дополнительно получает случайный, но очень мощный предмет.|r"
    set s__TalentsState[29] = TALENT_ACTIVE_STATE

    set s__TalentsId[30] = EMPTY_ID
    set s__TalentsChoosePath[30] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[30] = "Неизвестно"
    set s__TalentsDesc[30] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[30] = EMPTY_ID

    set s__TalentsId[31] = EMPTY_ID
    set s__TalentsChoosePath[31] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[31] = "Неизвестно"
    set s__TalentsDesc[31] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[31] = EMPTY_ID

    set s__TalentsId[32] = EMPTY_ID
    set s__TalentsChoosePath[32] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[32] = "Неизвестно"
    set s__TalentsDesc[32] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[32] = EMPTY_ID

    set s__TalentsId[33] = EMPTY_ID
    set s__TalentsChoosePath[33] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[33] = "Неизвестно"
    set s__TalentsDesc[33] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[33] = EMPTY_ID

    set s__TalentsId[34] = EMPTY_ID
    set s__TalentsChoosePath[34] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[34] = "Неизвестно"
    set s__TalentsDesc[34] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[34] = EMPTY_ID

    set s__TalentsId[35] = EMPTY_ID
    set s__TalentsChoosePath[35] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[35] = "Неизвестно"
    set s__TalentsDesc[35] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[35] = EMPTY_ID

    set s__TalentsId[36] = RANDOM_TALENT_ID
    set s__TalentsChoosePath[36] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[36] = "Случайный талант"
    set s__TalentsDesc[36] = "|c00FFFFFFВы получаете случайный талант и бонус в виде " + I2S(RANDOM_TALENT_GOLD) + " ед. начального золота.|r"
    set s__TalentsState[36] = TALENT_ACTIVE_STATE

endfunction


//library talentsData ends
//library libPeriodicSpell:



function s__periodicSpell_structToTimer takes integer this_, timer t returns nothing
    call SaveInteger(hash, GetHandleId(t), StringHash("periodicSpell"), this_)
endfunction

function s__periodicSpell_structFromTimer takes timer t returns integer
    return LoadInteger(hash, GetHandleId(t), StringHash("periodicSpell"))
endfunction

function s__periodicSpell_getCurrentStruct takes nothing returns integer
    return s__periodicSpell_structFromTimer(bj_timer)
endfunction

function s__periodicSpell_toUnit takes integer this_, unit target, string id returns nothing
    call SaveInteger(hash, GetHandleId(target), StringHash(id), this_)
endfunction

function s__periodicSpell_fromUnit takes unit target, string id returns integer
    return LoadInteger(hash, GetHandleId(target), StringHash(id))
endfunction

function s__periodicSpell_clearUnit takes integer this_, unit target, string id returns nothing
    if target == null and s__Spell_handleId[s__periodicSpell_spellStruct[this_]] > 0 then
        call SaveInteger(hash, s__Spell_handleId[s__periodicSpell_spellStruct[this_]], StringHash(id), 0)
    else
        call SaveInteger(hash, GetHandleId(target), StringHash(id), 0)
    endif
endfunction

function s__periodicSpell_saveToDispersibleList takes integer this_ returns nothing
    local integer handleId = GetHandleId(s__Spell_target[s__periodicSpell_spellStruct[this_]])
    local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1

    set s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] = i
    call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), this_)
    call SaveInteger(hash, handleId, StringHash("Dispersible | Count"), i)
endfunction

function s__periodicSpell_removeFromDispersibleList takes integer this_ returns nothing
    local integer handleId = GetHandleId(s__Spell_target[s__periodicSpell_spellStruct[this_]])
    local integer count = LoadInteger(hash, handleId, StringHash("Dispersible | Count"))
    local integer i = s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] + 1
    local integer ps = 0

    call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]])), 0)

    loop
        exitwhen i > count
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
        if ps != 0 then
            set s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]] = s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]] - 1
        endif

        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
        call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), ps)
        set i = i + 1
    endloop

    set i = s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] + 1

    loop
        exitwhen i > count
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)))
        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]])), ps)
        call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), 0)
        set i = i + 1
    endloop
endfunction

function s__periodicSpell_dispelAll takes unit target returns nothing
    local integer handleId = GetHandleId(target)
    local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1
    local integer ps = 0

    loop
        exitwhen i <= 0
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
        if ps != 0 then
            call sc__periodicSpell_destroy(ps)
        endif
        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
        set i = i - 1
    endloop
endfunction

function s__periodicSpell_onLoop takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(GetExpiredTimer())

    if s__periodicSpell_spellStruct[spell] == 0 then
        call error("Empty Spell struct at periodicSpell")
        return
    endif

    if s__Spell_isExpired[s__periodicSpell_spellStruct[spell]] then
        set s__Spell_time[s__periodicSpell_spellStruct[spell]] = s__Spell_time[s__periodicSpell_spellStruct[spell]] - s__Spell_periodic[s__periodicSpell_spellStruct[spell]]
    endif

    if s__Spell_time[s__periodicSpell_spellStruct[spell]] > 0. then
        set lj_unit = s__Spell_caster[s__periodicSpell_spellStruct[spell]]
        set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[spell]]
        call ExecuteFunc(s__Spell_onLoopMethod[s__periodicSpell_spellStruct[spell]])
    else
        if s__Spell_isOnce[s__periodicSpell_spellStruct[spell]] then
            call sc__periodicSpell_destroy(spell)
        else
            set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[spell]]
            call ExecuteFunc(s__Spell_onEndMethod[s__periodicSpell_spellStruct[spell]])
        endif
    endif
endfunction

function s__periodicSpell_reload takes integer this_, real newTime, real newPeriodic, boolean isExpired returns nothing
    if s__periodicSpell_spellStruct[this_] == 0 then
        call error("Empty Spell struct at periodicSpell")
        return
    endif

    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]]))
    call DestroyTimer(s__Spell_t[s__periodicSpell_spellStruct[this_]])

    set s__Spell_time[s__periodicSpell_spellStruct[this_]] = newTime
    set s__Spell_periodic[s__periodicSpell_spellStruct[this_]] = newPeriodic
    set s__Spell_isExpired[s__periodicSpell_spellStruct[this_]] = isExpired

    set s__Spell_t[s__periodicSpell_spellStruct[this_]] = CreateTimer()
    call s__periodicSpell_structToTimer(this_, s__Spell_t[s__periodicSpell_spellStruct[this_]])
    call TimerStart(s__Spell_t[s__periodicSpell_spellStruct[this_]], newPeriodic, true, function s__periodicSpell_onLoop)
endfunction 

function s__periodicSpell_newWithStruct takes integer spell returns integer
    local integer obj = s__periodicSpell__allocate()

    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT + 1

    set s__periodicSpell_spellStruct[obj] = spell

    set s__Spell_t[s__periodicSpell_spellStruct[obj]] = CreateTimer()
    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[obj]]
    call s__periodicSpell_structToTimer(obj, s__Spell_t[s__periodicSpell_spellStruct[obj]])

    if s__Spell_isDispersible[spell] and s__Spell_target[spell] != null then
        call s__periodicSpell_saveToDispersibleList(obj)
    endif

    call ExecuteFunc(s__Spell_onCastMethod[spell])

    call TimerStart(s__Spell_t[s__periodicSpell_spellStruct[obj]], s__Spell_periodic[spell], true, function s__periodicSpell_onLoop)
    return obj
endfunction

function s__periodicSpell_destroy takes integer this_ returns nothing
    local integer timerHandle = GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]])

    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT - 1

    if s__periodicSpell_spellStruct[this_] == 0 then
        call error(s__Spell_name[s__periodicSpell_spellStruct[this_]] + " - Empty Spell struct at periodicSpell")
    endif

    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[this_]]
    if s__Spell_isDispersible[s__periodicSpell_spellStruct[this_]] then
        call s__periodicSpell_removeFromDispersibleList(this_)
    endif
    call sc__Spell_destroy(s__periodicSpell_spellStruct[this_])
    call SaveInteger(hash, timerHandle, StringHash("periodicSpell"), 0)

    set s__periodicSpell_spellStruct[this_] = 0

    call s__periodicSpell_deallocate(this_)
endfunction


function startPeriodicSpellWithStruct takes integer spell returns integer
    return s__periodicSpell_newWithStruct(spell)
endfunction


//library libPeriodicSpell ends
//library libSignal:



function s__Signal_emit takes integer this_ returns nothing
    local integer i = 0

    loop
        exitwhen s___Signal_triggers[s__Signal_triggers[this_] + i] == null or i > s__Signal_size[this_]
        call ExecuteFunc(s___Signal_triggers[s__Signal_triggers[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__Signal_connect takes integer this_, string trig returns nothing
    set s___Signal_triggers[s__Signal_triggers[this_] + s__Signal_size[this_]] = trig
    set s__Signal_size[this_] = s__Signal_size[this_] + 1
    if s__Signal_size[this_] >= 32 then
        call error("Signal " + s__Signal_id[this_] + " array is full")
    endif
endfunction

function s__Signal_get takes string id returns integer
    return LoadInteger(hash, StringHash("Signal|" + id), StringHash("SignalObj"))
endfunction

function s__Signal_make takes string id returns integer
    local integer obj = s__Signal__allocate()

    set s__Signal_id[obj] = id

    call SaveInteger(hash, StringHash("Signal|" + id), StringHash("Signal"), obj)
    return obj
endfunction



//library libSignal ends
//library libSpell:










function s__Spell_makeFromPointAbilityCast takes nothing returns integer
    local integer spell = sc__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_targetX[spell] = GetSpellTargetX()
    set s__Spell_targetY[spell] = GetSpellTargetY()
    set s__Spell_owner[spell] = GetOwningPlayer(s__Spell_caster[spell])

    return spell
endfunction

function s__Spell_makeFromTargetAbilityCast takes nothing returns integer
    local integer spell = sc__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_targetX[spell] = GetUnitX(s__Spell_target[spell])
    set s__Spell_targetY[spell] = GetUnitY(s__Spell_target[spell])
    set s__Spell_owner[spell] = GetOwningPlayer(s__Spell_caster[spell])

    return spell
endfunction


function s__Spell_isSavedWithUnit takes unit u, string name returns boolean
    return LoadInteger(hash, GetHandleId(u), StringHash(name)) > 0
endfunction

function s__Spell_toUnit takes integer this_, unit u, string name returns nothing
    local integer old = s__periodicSpell_fromUnit(u , name)
    if old > 0 then
        call sc__Spell_destroy(old)
    endif
    call SaveInteger(hash, GetHandleId(u), StringHash(name), this_)
endfunction

function s__Spell_deleteStructWithUnit takes integer this_, unit u, string name returns nothing
    call SaveInteger(hash, GetHandleId(u), StringHash(name), 0)
endfunction

function s__Spell_make takes nothing returns integer
    local integer spell = s__Spell__allocate()
    set SPELLS_COUNT = SPELLS_COUNT + 1
    return spell
endfunction

function s__Spell_destroy takes integer this_ returns nothing
    call ExecuteFunc(s__Spell_onEndMethod[this_])

    set SPELLS_COUNT = SPELLS_COUNT - 1

    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[this_]))

    if s__Spell_vector[this_] != 0 then
        call sc__Vector2_destroy(s__Spell_vector[this_])
    endif

    call KillUnit(s__Spell_dummy[this_])
    call DestroyTimer(s__Spell_t[this_])
    call DestroyGroup(s__Spell_g[this_])
    call DestroyEffect(s__Spell_eff[this_])
    call DestroyEffect(s__Spell_missle[this_])
    call DestroyTextTag(s__Spell_tt[this_])
    call DestroyLightning(s__Spell_light[this_])
    call DestroyBoolExpr(s__Spell_filter[this_])
    call DestroyGroup(s__Spell_excludedGroup[this_])

    set s__Spell_name[this_] = ""
    set s__Spell_armor[this_] = 0
    set s__Spell_level[this_] = 0
    set s__Spell_unitId[this_] = 0
    set s__Spell_ownerId[this_] = 0
    set s__Spell_summonId[this_] = 0
    set s__Spell_handleId[this_] = 0
    set s__Spell_effectPath[this_] = ""
    set s__Spell_orderId[this_] = ""
    set s__Spell_spellId[this_] = ""
    set s__Spell_effectId[this_] = 0
    set s__Spell_distance[this_] = 0.
    set s__Spell_defaultTime[this_] = 0.
    set s__Spell_maxDistance[this_] = 0.
    set s__Spell_heal[this_] = 0.
    set s__Spell_mana[this_] = 0.
    set s__Spell_angle[this_] = 0.
    set s__Spell_speed[this_] = 0.
    set s__Spell_range[this_] = 0.
    set s__Spell_count[this_] = 0
    set s__Spell_startX[this_] = 0.
    set s__Spell_startY[this_] = 0.
    set s__Spell_targetX[this_] = 0.
    set s__Spell_targetY[this_] = 0.
    set s__Spell_x[this_] = 0.
    set s__Spell_y[this_] = 0.
    set s__Spell_vector[this_] = 0
    set s__Spell_onCastMethod[this_] = ""
    set s__Spell_onLoopMethod[this_] = ""
    set s__Spell_onDamageMethod[this_] = ""
    set s__Spell_onEndMethod[this_] = ""
    set s__Spell_onDoActionMethod[this_] = ""

    set s__Spell_isOnce[this_] = true
    set s__Spell_isDispersible[this_] = false
    set s__Spell_dispersibleId[this_] = 0

    set s__Spell_t[this_] = null
    set s__Spell_g[this_] = null
    set s__Spell_tt[this_] = null
    set s__Spell_eff[this_] = null
    set s__Spell_dummy[this_] = null
    set s__Spell_owner[this_] = null
    set s__Spell_light[this_] = null
    set s__Spell_filter[this_] = null
    set s__Spell_target[this_] = null
    set s__Spell_missle[this_] = null
    set s__Spell_caster[this_] = null
    set s__Spell_excludedGroup[this_] = null

    call s__Spell_deallocate(this_)
endfunction





//library libSpell ends
//library libSplitedString:


function s__SplitedString_make takes string text, string sep returns integer
    local integer self = s__SplitedString__allocate()
    local integer len = StringLength(text)
    local integer last = 0
    local string sub = ""
    local integer ai = 0
    local integer i = 0

    loop
        exitwhen i >= len
        set sub = SubString(text, i, i + 1)

        if sub == sep then
            set s___SplitedString_parts[s__SplitedString_parts[self] + ai] = SubString(text, last, i)
            call error(s___SplitedString_parts[s__SplitedString_parts[self] + ai])
            set ai = ai + 1
            set last = i + 1
        endif

        set i = i + 1
    endloop

    set s___SplitedString_parts[s__SplitedString_parts[self] + ai] = SubString(text, last, i)
    call error(s___SplitedString_parts[s__SplitedString_parts[self] + ai])

    return self
endfunction 



//library libSplitedString ends
//library libVector:


function s__Vector2_makeFromUnit takes unit target returns integer
    local integer vector = s__Vector2__allocate()

    set s__Vector2_target[vector] = target

    return vector
endfunction

function s__Vector2_makeFromPoint takes real x, real y returns integer
    local integer vector = s__Vector2__allocate()

    set s__Vector2_targetX[vector] = x
    set s__Vector2_targetY[vector] = y

    return vector
endfunction

function s__Vector2_fromXY takes real x, real y returns integer
    return s__Vector2_makeFromPoint(x , y)
endfunction



function s__Vector2__get_x takes integer this_ returns real
    return sc__Vector2_getX(this_)
endfunction

function s__Vector2__get_y takes integer this_ returns real
    return sc__Vector2_getY(this_)
endfunction

function s__Vector2_getPolarX takes integer this_, real range, real angle returns real
    return polarX(sc__Vector2_getX(this_) , range , angle)
endfunction

function s__Vector2_getPolarY takes integer this_, real range, real angle returns real
    return polarY(sc__Vector2_getY(this_) , range , angle)
endfunction

function s__Vector2_destroy takes integer this_ returns nothing
    set s__Vector2_target[this_] = null
    set s__Vector2_targetX[this_] = 0.
    set s__Vector2_targetY[this_] = 0.

    call s__Vector2_deallocate(this_)
endfunction



//library libVector ends
//library libCircleEffect:

// Хранение списка эффектов


function s__circleEffect_onLoop takes nothing returns nothing
    local integer eff = LoadInteger(hash, GetHandleId(GetExpiredTimer()), StringHash("circleEffect|Struct"))
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    loop
        exitwhen i >= s__circleEffect_count[eff]
        set angle = GetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i])
        set eX = polarX(sc__Vector2_getX(s__circleEffect_vector[eff]) , s__circleEffect_range[eff] , angle)
        set eY = polarY(sc__Vector2_getY(s__circleEffect_vector[eff]) , s__circleEffect_range[eff] , angle)

        call SetEffectX(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , eX)
        call SetEffectY(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , angle + 1.)
        set i = i + 1
    endloop
endfunction


function s__circleEffect_toTimer takes integer this_ returns nothing
    call SaveInteger(hash, GetHandleId(s__circleEffect_t[this_]), StringHash("circleEffect|Struct"), this_)
endfunction

function s__circleEffect_make takes string path, integer count, integer vector, real range, boolean isSpinning returns integer
    local integer eff = s__circleEffect__allocate()
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    set s__circleEffect_path[eff] = path
    set s__circleEffect_count[eff] = count
    set s__circleEffect_range[eff] = range
    set s__circleEffect_isSpinning[eff] = isSpinning
    set s__circleEffect_vector[eff] = vector

    set angle = 360. / count

    loop
        exitwhen i >= s__circleEffect_count[eff]
        set eX = polarX(sc__Vector2_getX(vector) , range , angle * i)
        set eY = polarY(sc__Vector2_getY(vector) , range , angle * i)
        set s___circleEffect_effects[s__circleEffect_effects[eff] + i] = AddSpecialEffect(path, eX, eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , angle * i)
        set i = i + 1
    endloop

    if isSpinning then
        set s__circleEffect_t[eff] = CreateTimer()
        call s__circleEffect_toTimer(eff)
    endif

    call TimerStart(s__circleEffect_t[eff], 0.04, true, function s__circleEffect_onLoop)

    return eff
endfunction

// Метод для перемещения всех эффектов
function s__circleEffect_setPosition takes integer this_, integer vector returns nothing
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    set angle = 360. / s__circleEffect_count[this_]

    loop
        exitwhen i >= s__circleEffect_count[this_]
        set eX = polarX(sc__Vector2_getX(vector) , s__circleEffect_range[this_] , angle * i)
        set eY = polarY(sc__Vector2_getY(vector) , s__circleEffect_range[this_] , angle * i)
        call SetEffectX(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , eX)
        call SetEffectY(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , angle * i)
        set i = i + 1
    endloop
endfunction

// Метод для удаления всех эффектов
function s__circleEffect_destroyEffects takes integer this_ returns nothing
    local integer i = 0
    loop
        exitwhen i >= s__circleEffect_count[this_]
        call DestroyEffect(s___circleEffect_effects[s__circleEffect_effects[this_] + i])
        set i = i + 1
    endloop
    set s__circleEffect_count[this_] = 0 // Сбрасываем счетчик эффектов
endfunction

// Метод для уничтожения блока эффектов
function s__circleEffect_destroy takes integer this_ returns nothing
    call s__circleEffect_destroyEffects(this_)

    call DestroyTimer(s__circleEffect_t[this_])

    set s__circleEffect_vector[this_] = 0
    set s__circleEffect_isSpinning[this_] = false
    set s__circleEffect_t[this_] = null

    call s__circleEffect_deallocate(this_)
endfunction



//library libCircleEffect ends
//library libEffect:

function unitEffect takes string path, unit target, string attach returns nothing
    local effect eff = AddSpecialEffectTarget(path, target, attach)
    call DestroyEffect(eff)
endfunction

function libEffect_onEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[spell]] , false)
endfunction

function timedEffect takes string path, real x, real y, real time, real scale returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedSpecEffect"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect(path, x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function timedEffectTarget takes string path, unit target, string attach, real time, real scale returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedSpecEffectTarget"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffectTarget(path, target, attach)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function instantEffect takes string path, real x, real y, real scale returns nothing
    set bj_lastCreatedEffect = AddSpecialEffect(path, x, y)
    call SetEffectScale(bj_lastCreatedEffect , scale)
    call DestroyEffect(bj_lastCreatedEffect)
endfunction

function instantEffectTarget takes string path, unit target, string attach, real scale returns nothing
    set bj_lastCreatedEffect = AddSpecialEffectTarget(path, target, attach)
    call SetEffectScale(bj_lastCreatedEffect , scale)
    call DestroyEffect(bj_lastCreatedEffect)
endfunction

function timedAlarm takes unit caster, integer red, integer green, integer blue, real x, real y, real time, real scale, string spellname returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedAlarm"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect("Effect\\Alarm.mdx", x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)
    call SetEffectColourEx(s__Spell_eff[spellStruct] , red , green , blue , 255)

    call s__Spell_toUnit(spellStruct, caster , spellname)
    call s__periodicSpell_newWithStruct(spellStruct)

endfunction

function timedLightning takes string codeName, boolean checkVisibility, real x, real y, real z, real x1, real y1, real z1, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedLightning"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_light[spellStruct] = AddLightningEx(codeName, checkVisibility, x, y, z, x1, y1, z1)
    set s__Spell_isExpired[spellStruct] = true

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function timedLightningTarget takes string codeName, boolean checkVisibility, unit caster, unit target, real time returns nothing
    call timedLightning(codeName , checkVisibility , GetUnitX(caster) , GetUnitY(caster) , GetUnitFlyHeight(caster) , GetUnitX(target) , GetUnitY(target) , GetUnitFlyHeight(target) , time)
endfunction

function instantLightning takes string codeName, boolean checkVisibility, real x, real y, real z, real x1, real y1, real z1 returns nothing
    local lightning light = AddLightningEx(codeName, checkVisibility, x, y, z, x1, y1, z1)
    call TriggerSleepAction(0.05)
    call DestroyLightning(light)
endfunction


//library libEffect ends
//library libStun:

function libStun_unStunUnit takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call UnitSetStunFlag(s__Spell_target[s__periodicSpell_spellStruct[ps]] , false)

    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , s__Spell_spellId[s__periodicSpell_spellStruct[ps]])
endfunction

function stunUnitEx takes string spellId, string path, string anchor, unit target, real time returns nothing
    local integer spell = s__Spell_make()
    local integer ps = s__periodicSpell_fromUnit(target , spellId)

    if ps == 0 then
        set s__Spell_name[spell] = "Stun"
        set s__Spell_target[spell] = target
        set s__Spell_eff[spell] = AddSpecialEffectTarget(path, target, anchor)
        set s__Spell_time[spell] = time
        set s__Spell_periodic[spell] = time
        set s__Spell_isExpired[spell] = true
        set s__Spell_spellId[spell] = spellId
        set s__Spell_onEndMethod[spell] = "libStun_unStunUnit"

        call UnitSetStunFlag(target , true)

        set ps = s__periodicSpell_newWithStruct(spell)
        call s__periodicSpell_toUnit(ps, target , spellId)
    else
        call s__periodicSpell_reload(ps, time , time , true)
    endif
endfunction

function stunUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , time)
endfunction

function freezeUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , FREEZE_EFFECT_PATH , "origin" , target , time)
endfunction

// Если разные айдишники ставить то есть вероятность что кастанешь ты заморозку и стан а они блядь вместе наложатся и 
// потом криво стан будет сниматься, один снимется, второй - нет 


//library libStun ends
//library libUnit:


function isUnitElite takes integer unitId returns boolean
    return LoadInteger(hash, unitId, StringHash("ElitePrice")) > 0
endfunction

function setUnitHealth takes unit target, real health returns nothing
    call SetUnitState(target, UNIT_STATE_LIFE, health)
endfunction

function setUnitMana takes unit target, real mana returns nothing
    call SetUnitState(target, UNIT_STATE_MANA, mana)
endfunction

function getUnitMana takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MANA)
endfunction

function addUnitMana takes unit target, real mana returns nothing
    call SetUnitState(target, UNIT_STATE_MANA, GetUnitState(target, UNIT_STATE_MANA) + mana)
endfunction

function getUnitMaxMana takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MAX_MANA)
endfunction

function getUnitMaxHealth takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function getUnitHealth takes unit target returns real
    return GetUnitState(target, UNIT_STATE_LIFE)
endfunction

function addUnitHealth takes unit target, real health returns nothing
    call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + health)
endfunction

function getUnitManaPercent takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MANA) / GetUnitState(target, UNIT_STATE_MAX_MANA)
endfunction

function getUnitHealthPercent takes unit target returns real
    return GetUnitState(target, UNIT_STATE_LIFE) / GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function unitHasFullHealth takes unit target returns boolean
    return GetUnitState(target, UNIT_STATE_LIFE) >= GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function healUnit takes unit caster, unit target, real value, boolean isPercent, boolean wait, boolean showTextTag returns nothing
    local real health = GetUnitState(target, UNIT_STATE_LIFE)
    local real maxHealth = GetUnitState(target, UNIT_STATE_MAX_LIFE)

    if s__Spell_isSavedWithUnit(target , VALOR_SHIELD_ID) then
        set value = value * VALOR_SHIELD_HEAL_BUFF
    endif

    if isUnitElite(GetUnitTypeId(target)) then
        set value = value * 1.15
    endif

    if isPercent then
        set value = GetUnitState(target, UNIT_STATE_MAX_LIFE) * value
    endif

    if health + value > maxHealth then
        set value = maxHealth - health
    endif

    if showTextTag then
        call createHealTextTag(target , value)
    endif

    if wait then
        call TriggerSleepAction(0.)
    endif

    call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + value)
endfunction

function healUnitAround takes unit caster, real value, boolean isPercent, string effectPath, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call healUnit(caster , dummy , value , isPercent , false , true)
        call instantEffectTarget(effectPath , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function isUnitMechanical takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_MECHANICAL)
endfunction

function isUnitHero takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_HERO)
endfunction

function isUnitSummon takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_SUMMONED)
endfunction

function isUnitBuilding takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_STRUCTURE)
endfunction

function isUnitUndead takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_UNDEAD)
endfunction

function isUnitAlive takes unit target returns boolean
    return GetUnitTypeId(target) != 0 and not IsUnitType(target, UNIT_TYPE_DEAD)
endfunction

function isUnitAlly takes unit caster, unit target returns boolean
    return isAlly(GetOwningPlayer(caster) , GetOwningPlayer(target))
endfunction

function isUnitInvul takes unit caster returns boolean
    return GetUnitAbilityLevel(caster, 'Avul') > 0
endfunction





function unitHasAbility takes unit u, integer id returns boolean
    return GetUnitAbilityLevel(u, id) > 0
endfunction

function getEliteUnitPrice takes integer unitId returns integer
    return LoadInteger(hash, unitId, StringHash("ElitePrice"))
endfunction

function allyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and isUnitAlly(lj_casterUnit , f)
    return result
endfunction

function allyAliveOrganicFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and isUnitAlly(lj_casterUnit , f) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function enemyAliveOrganicFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and not isUnitAlly(lj_casterUnit , f) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction 

function enemyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and not isUnitAlly(lj_casterUnit , f)
    return result
endfunction

function anyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f)
    return result
endfunction

function allyLifeFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit
    return result
endfunction

function enemyLifeFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f)
    return result
endfunction

function enemyFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = isUnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f)
    return result
endfunction


function enemyBuildingFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = isUnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f) and IsUnitType(f, UNIT_TYPE_STRUCTURE)
    return result
endfunction

function allyAliveFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = isUnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit
    return result
endfunction

function enemyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not isUnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED)
    return result
endfunction

function enemyOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and isUnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function allyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not isUnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function anyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not isUnitAlive(f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED)
    return result
endfunction

function enemySummonFilter takes nothing returns boolean
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and isUnitAlive(GetFilterUnit()) and not isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function allySummonFilter takes nothing returns boolean
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and isUnitAlive(GetFilterUnit()) and isUnitAlly(lj_unit , GetFilterUnit())
endfunction


function enemyJustUnitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and isUnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function allyUnitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and isUnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function unitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and isUnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitInvul(GetFilterUnit())
endfunction

function isUnitJustUnit takes unit target returns boolean
    return not IsUnitType(target, UNIT_TYPE_SUMMONED) and not IsUnitType(target, UNIT_TYPE_STRUCTURE) and not IsUnitType(target, UNIT_TYPE_HERO)
endfunction

function onUnitTimedArmorEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call AddUnitArmour(s__Spell_target[s__periodicSpell_spellStruct[spell]] , - s__Spell_armor[s__periodicSpell_spellStruct[spell]])
endfunction

function unitAddTimedArmor takes unit target, integer armor, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_armor[spellStruct] = armor
    set s__Spell_onEndMethod[spellStruct] = "onUnitTimedArmorEnd"

    call AddUnitArmour(target , armor)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function onUnitTimedBonusDamageEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call AddUnitBonusDamage(s__Spell_target[s__periodicSpell_spellStruct[spell]] , R2I(- s__Spell_damage[s__periodicSpell_spellStruct[spell]]))
endfunction

function unitAddTimedBonusDamage takes unit target, integer damage, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_damage[spellStruct] = damage
    set s__Spell_onEndMethod[spellStruct] = "onUnitTimedBonusDamageEnd"

    call AddUnitBonusDamage(target , damage)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function onTimedInvulEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call SetUnitInvulnerable(s__Spell_target[s__periodicSpell_spellStruct[spell]], false)
endfunction

function setTimedInvul takes unit target, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_eff[spellStruct] = AddSpecialEffectTarget("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl", target, "origin")
    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "onTimedInvulEnd"

    call SetUnitInvulnerable(target, true)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function reviveUnit takes unit target, string effectPath returns unit
    set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(target), GetUnitTypeId(target), GetUnitX(target), GetUnitY(target), GetUnitFacing(target))
    call timedEffect(effectPath , GetUnitX(bj_lastCreatedUnit) , GetUnitY(bj_lastCreatedUnit) , 5. , 1.)
    call ShowUnit(target, false)
    return bj_lastCreatedUnit
endfunction

function onHexEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , GetUnitY(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , 1.)
    call UnitApplySilence(s__Spell_target[s__periodicSpell_spellStruct[spell]] , false)
    call UnitDisableAttack(s__Spell_target[s__periodicSpell_spellStruct[spell]])
    call SetUnitModel(s__Spell_target[s__periodicSpell_spellStruct[spell]] , GetUnitBaseModel(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , true)
endfunction

function hexUnit takes unit target, real time returns nothing
    local integer spellStruct = s__Spell_make()

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(target) , GetUnitY(target) , 1.)
    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "onHexEnd"

    call SetUnitModel(target , "units\\critters\\Frog\\Frog.mdl" , true)
    call UnitApplySilence(target , true)
    call UnitEnableAttack(target)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction


//library libUnit ends
//library goldAura:


function goldAuraOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), goldAura___SPELL_ID)
    local boolean result = level > lj_int and not isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getGoldAuraBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function goldAuraOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getGoldAuraBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, goldAura___BUFF_ID) == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getGoldAuraBuffOwner(target), goldAura___SPELL_ID)
endfunction

function hasGoldAuraBuff takes unit target returns boolean
    return getGoldAuraBuffLevel(target) > 0
endfunction


//library goldAura ends
//library libAbility:


function vampAuraOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A04H')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getVampAuraBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function vampAuraOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getVampAuraBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B00J') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getVampAuraBuffOwner(target), 'A04H')
endfunction

function hasVampAuraBuff takes unit target returns boolean
    return getVampAuraBuffLevel(target) > 0
endfunction

function holyArmorOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A00C')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getHolyArmorBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function holyArmorOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getHolyArmorBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B001') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getHolyArmorBuffOwner(target), 'A00C')
endfunction

function hasHolyArmorBuff takes unit target returns boolean
    return getHolyArmorBuffLevel(target) > 0
endfunction

function thunderCloudOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A00O')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getThunderCloudBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function thunderCloudOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 650. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getThunderCloudBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B008') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getThunderCloudBuffOwner(target), 'A00O')
endfunction

function hasThunderCloudBuff takes unit target returns boolean
    return getThunderCloudBuffLevel(target) > 0
endfunction

function hasValorShieldUp takes unit target returns boolean
    return s__Spell_isSavedWithUnit(target , VALOR_SHIELD_ID)
endfunction

function hasFrostArmorBuff takes unit target returns boolean
    return GetUnitAbilityLevel(target, 'B009') > 0
endfunction


//library libAbility ends
//library libEvent:

function addOnDamageEvent takes trigger trig, unit target returns nothing
    call TriggerRegisterUnitEvent(trig, target, EVENT_UNIT_DAMAGED)
endfunction

function addPeriodicEvent takes trigger trig, real periodic returns nothing
    call TriggerRegisterTimerEvent(trig, periodic, true)
endfunction

function addTimeEvent takes trigger trig, real time returns nothing
    call TriggerRegisterTimerEvent(trig, time, false)
endfunction

function addOnRectEnteredEvent takes trigger trig, rect target returns nothing
    call TriggerRegisterEnterRectSimple(trig, target)
endfunction


function addOnHealthChangedEvent takes trigger trig, real value, boolean isPercentage, boolean isLower, integer abilId returns nothing
    call SaveTriggerHandle(hash, StringHash("libEvent"), StringHash("healthChangedTrigger" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), trig)
    call SaveReal(hash, StringHash("libEvent"), StringHash("healthChangedTriggerValue" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), value)
    call SaveBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsPercentage" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), isPercentage)
    call SaveBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsLower" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), isLower)
    call SaveInteger(hash, StringHash("libEvent"), StringHash("healthChangedTriggerAbilId" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), abilId)
    set libEvent__HEALTH_CHANGED_TRIGGERS_COUNT = libEvent__HEALTH_CHANGED_TRIGGERS_COUNT + 1
endfunction

function healthChangedFilter takes nothing returns boolean
    local real hpPercent = getUnitHealthPercent(GetFilterUnit())
    local real hp = GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE)

    if GetUnitAbilityLevel(GetFilterUnit(), lj_int) == 0 then
        return false
    endif

    if lj_bool then // Percent
        if lj_bool2 then // Lower
            return hpPercent <= lj_real
        else
            return hpPercent >= lj_real
        endif
    else
        if lj_bool2 then
            return hp <= lj_real
        else
            return hp >= lj_real
        endif
    endif
endfunction

function libEvent__onEveryFrameAction takes nothing returns nothing
    local unit dummy = null
    local trigger t = null
    local integer i = 0

    loop
        exitwhen i == libEvent__HEALTH_CHANGED_TRIGGERS_COUNT
        set lj_bool = LoadBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsPercentage" + I2S(i)))
        set lj_bool2 = LoadBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsLower" + I2S(i)))
        set lj_real = LoadReal(hash, StringHash("libEvent"), StringHash("healthChangedTriggerValue" + I2S(i)))
        set lj_int = LoadInteger(hash, StringHash("libEvent"), StringHash("healthChangedTriggerAbilId" + I2S(i)))
        set libEvent__EVERY_FRAME_FILTER = Filter(function healthChangedFilter)
        set t = LoadTriggerHandle(hash, StringHash("libEvent"), StringHash("healthChangedTrigger" + I2S(i)))

        call GroupEnumUnitsInRect(libEvent__EVERY_FRAME_GROUP, bj_mapInitialPlayableArea, libEvent__EVERY_FRAME_FILTER)
        loop
            set dummy = FirstOfGroup(libEvent__EVERY_FRAME_GROUP)
            exitwhen dummy == null

            set lj_unit = dummy
            if TriggerEvaluate(t) then
                call TriggerExecute(t)
            endif

            call GroupRemoveUnit(libEvent__EVERY_FRAME_GROUP, dummy)
        endloop

        call DestroyBoolExpr(libEvent__EVERY_FRAME_FILTER)
        set i = i + 1
    endloop

endfunction

function libEvent__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.15, true)
    call TriggerAddAction(t, function libEvent__onEveryFrameAction)
endfunction


//library libEvent ends
//library libGrades:


function getPlayerTechLevel takes player target, integer techId returns integer
    return GetPlayerTechCount(target, techId, true)
endfunction

function getGoldDiggerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___GOLD_DIGGER_ID, true)
endfunction

function getAlianceRecrutionLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ALIANCE_RECRUTION_ID, true)
endfunction

function getArmyRotationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ARMY_ROTATION_ID, true)
endfunction

function getAlianceSniperLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ALIANCE_SNIPER_ID, true)
endfunction

function getOrcPowerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ORC_POWER_ID, true)
endfunction

function getUndeadPowerOfTheDamnedLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___POWER_OF_THE_DAMNED_ID, true)
endfunction

function getNecromancerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___NECROMANCER_INITIATION_ID, true)
endfunction

function getUndeadFullBelly takes player target returns integer
    return GetPlayerTechCount(target, libGrades___FULL_BELLY_ID, true)
endfunction

function getDemonDoomGuard takes player target returns integer
    return GetPlayerTechCount(target, libGrades___DOOMGUARD_GRADE_ID, true)
endfunction

function getDemonLord takes player target returns integer
    return GetPlayerTechCount(target, libGrades___LORD_GRADE_ID, true)
endfunction

function getWarlock takes player target returns integer
    return GetPlayerTechCount(target, libGrades___WARLOCK_GRADE_ID, true)
endfunction

function getHellDog takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HELLDOG_GRADE_ID, true)
endfunction

function getHuntress takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HUNTRESS_GRADE_ID, true)
endfunction

function getHordeHeadHunter takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HEAD_HUNTER_GRADE_ID, true)
endfunction

function getHealerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HEALER_INITIATION_ID, true)
endfunction

function hasHeroizm takes player target returns boolean
    return GetPlayerTechCount(target, libGrades___HEROIZM_ID, true) > 0
endfunction

function towerHasAbility takes unit target, integer level returns boolean
    if level == 1 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_FIRST_ABILITY_ID, true) > 0
    endif

    if level == 2 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_SECOND_ABILITY_ID, true) > 0
    endif

    if level == 3 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_THIRD_ABILITY_ID, true) > 0
    endif

    if level == 4 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_FOURTH_ABILITY_ID, true) > 0
    endif
    return false
endfunction




function libGrades___onFinish takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer tech = GetResearched()

    if tech == libGrades___ARMY_ROTATION_ID then
        call sc__User_decreaseSpawnTime(user, libGrades___ARMY_ROTATION_PERIODIC_BUFF)
        if sc__User_hasHolodomor(user) then
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 2
        else
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 6
        endif
    endif

    if tech == libGrades___TOWER_SECOND_ABILITY_ID then

        call SetPlayerTechResearched(GetTriggerPlayer(), libGrades___ORC_TOWER_GUN_ID, 1)

    endif

    if tech == libGrades___HEROIZM_ID then
        //call SetHeroLevel(hero[userId], GetHeroLevel(hero[userId]) + 2, true)
        //set HEROIZM_BLOCK_RES_TIME_LEVEL[userId] = GetHeroLevel(hero[userId])
        call SetHeroLevel(s__User_hero[user], GetHeroLevel(s__User_hero[user]) + 2, true)
        set s__User_heroLevelAtHeroizmStart[user] = GetHeroLevel(s__User_hero[user])
    endif

endfunction

function libGrades___init takes nothing returns nothing
    local trigger finish = CreateTrigger()

    call TriggerRegisterAnyUnitEventBJ(finish, EVENT_PLAYER_UNIT_RESEARCH_FINISH)
    call TriggerAddAction(finish, function libGrades___onFinish)

endfunction


//library libGrades ends
//library libIncome:


function addOnIncomeEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, libIncome___LIB_INCOME_KEY, libIncome___INCOME_EVENT_KEY + libIncome___INCOME_TRIGGERS_COUNT, t)
    set libIncome___INCOME_TRIGGERS_COUNT = libIncome___INCOME_TRIGGERS_COUNT + 1
endfunction

function libIncome___setupIncomeBuilding takes integer unitId, integer value, boolean teamIncome returns nothing
    set s__libIncome___buildings[libIncome___size] = unitId
    set s__libIncome___goldCount[libIncome___size] = value
    set s__libIncome___isForTeam[libIncome___size] = teamIncome
    set libIncome___size = libIncome___size + 1
endfunction

//============================= _________ ============================
function libIncome___setupIncomeBuildings takes nothing returns nothing

    call libIncome___setupIncomeBuilding('h003' , INIT_INCOME , false) // Ратуша, Альянс
    call libIncome___setupIncomeBuilding('n000' , 1 , false) // Рудник 1
    call libIncome___setupIncomeBuilding('n001' , 2 , false) // Рудник 2
    call libIncome___setupIncomeBuilding('n002' , 3 , false) // Рудник 3
    call libIncome___setupIncomeBuilding('n003' , 4 , false) // Рудник 4 
    call libIncome___setupIncomeBuilding('n004' , 5 , false) // Рудник 5 
    call libIncome___setupIncomeBuilding('h00A' , INIT_INCOME , false) // Дом вождей, Орда
    call libIncome___setupIncomeBuilding('h00O' , INIT_INCOME , false) // Чертоги Мертвых, Нежить
    call libIncome___setupIncomeBuilding('h00U' , INIT_INCOME , false) // Древо Жизни, Ночные эльфы
    call libIncome___setupIncomeBuilding('n006' , 1 , true) // Большой рудник
    call libIncome___setupIncomeBuilding('h00Z' , INIT_INCOME , false) // ГЗ ДЕМОНОВ
endfunction
//====================================================================

function libIncome___checkUnits takes nothing returns boolean
    return libIncome___pickedUnitId == GetUnitTypeId(GetFilterUnit())
endfunction

function libIncome___income takes nothing returns nothing
    local group g = CreateGroup()
    local integer user = 0
    local integer index = 0
    local integer i = 0
    local integer gold
    local unit dummy
    local boolexpr f
    local player p
    local trigger trig = null

    loop
        exitwhen index > libIncome___size

        set libIncome___pickedUnitId = s__libIncome___buildings[index]
        set gold = s__libIncome___goldCount[index]
        set f = Filter(function libIncome___checkUnits)
        call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, f)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set gold = s__libIncome___goldCount[index]
            if isUnitAlive(dummy) then
                set user = sc__User_get(getOwnerId(dummy))
                set incomeUser = user
                set currentIncome = gold
                set incomeForTeam = s__libIncome___isForTeam[index]
                set incomeBuilding = dummy

                if sc__User_isUnitPlayerBase(user, dummy) and sc__User_hasDoubleIncomeFromTownHall(user) then
                    set currentIncome = currentIncome + 1
                endif

                set i = 0
                loop
                    exitwhen i == libIncome___INCOME_TRIGGERS_COUNT
                    set trig = LoadTriggerHandle(hash, libIncome___LIB_INCOME_KEY, libIncome___INCOME_EVENT_KEY + i)
                    if TriggerEvaluate(trig) then
                        call TriggerExecute(trig)
                    endif
                    set i = i + 1
                endloop

                if incomeForTeam then
                    set i = 0
                    loop
                        exitwhen i > 5
                        set p = Player(i)
                        if isAlly(s__User_playerObj[user] , p) then
                            call createGoldTextTag(p , currentIncome , GetUnitX(dummy) , GetUnitY(dummy))
                            call playerAddGold(p , currentIncome)
                        endif
                        set i = i + 1
                    endloop
                else
                    call createGoldTextTag(s__User_playerObj[user] , currentIncome , GetUnitX(dummy) , GetUnitY(dummy))
                    call playerAddGold(s__User_playerObj[user] , currentIncome)
                endif
            endif

            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyBoolExpr(f)

        set index = index + 1
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(f)

endfunction

function initIncome takes nothing returns nothing
    local trigger t = CreateTrigger()
    call libIncome___setupIncomeBuildings()

    call TriggerRegisterTimerEvent(t, INCOME_PERIODIC, true)
    call TriggerAddAction(t, function libIncome___income)

endfunction


//library libIncome ends
//library libSpawn:


function libSpawn___setupBarrack takes integer unitId returns nothing
    set s__libSpawn___barracks[libSpawn___size] = unitId
    set libSpawn___size = libSpawn___size + 1
endfunction

function libSpawn___setupEliteUnit takes integer unitId, integer price returns nothing
    call SaveInteger(hash, unitId, StringHash("ElitePrice"), price)
    set s__eliteUnits[eliteUnitsCount] = unitId
    set eliteUnitsCount = eliteUnitsCount + 1
endfunction

//============================= Настройка ========================
function libSpawn___setupBarracks takes nothing returns nothing
    call libSpawn___setupBarrack('h007') // Барак людей
    call libSpawn___setupBarrack('h008') // Барак орды
    call libSpawn___setupBarrack('h00Q') // Барак нежити
    call libSpawn___setupBarrack('h00V') // Барак ночных эльфов
    call libSpawn___setupBarrack('h010') // Барак пылающего легиона
    call libSpawn___setupBarrack('n00Q') // Барак пылающего легиона

    call libSpawn___setupEliteUnit('h00K' , 35) // Минотавр
    call libSpawn___setupEliteUnit('h00L' , 35) // Рыцарь
    call libSpawn___setupEliteUnit('u003' , 35) // Поганище
    call libSpawn___setupEliteUnit('n00H' , 35) // Совинный медведь
    call libSpawn___setupEliteUnit('u006' , 35) // Скелет
    call libSpawn___setupEliteUnit('u007' , 35) // Сафирон
    call libSpawn___setupEliteUnit('n00N' , 50) // Привратник Ада
    call libSpawn___setupEliteUnit('h00G' , 100) // Горный великан
    call libSpawn___setupEliteUnit('h012' , 100) // Самоходная мортира
    call libSpawn___setupEliteUnit('h00S' , 100) // Предвестник хаоса
    call libSpawn___setupEliteUnit('o004' , 100) // Вагонетка помощи
    call libSpawn___setupEliteUnit('h00Y' , 100) // Рабочий
    call libSpawn___setupEliteUnit('h01A' , 100) // Антимагичесий голем
endfunction
//================================================================

function libSpawn___spawn takes integer ownerId returns nothing
    local integer user = sc__User_get(ownerId)
    local location loc = GetUnitRallyPoint(s__User_barrack[user])
    local integer ps = lj_int
    local real spawnX = GetUnitX(s__Spell_caster[s__periodicSpell_spellStruct[ps]])
    local real spawnY = GetUnitY(s__Spell_caster[s__periodicSpell_spellStruct[ps]])
    local real barrackX = GetUnitX(s__User_barrack[user])
    local real barrackY = GetUnitY(s__User_barrack[user])
    local real targetX = GetLocationX(loc)
    local real targetY = GetLocationY(loc)
    local unit target
    local unit dummy

    set target = GetUnitRallyUnit(s__User_barrack[user])
    set dummy = CreateUnit(s__User_playerObj[user], s__User_currentUnit[user], spawnX, spawnY, 270)
    call SetUnitManaPercentBJ(dummy, 100.)

    if target != null and target != s__User_barrack[user] and target != s__Spell_target[s__periodicSpell_spellStruct[ps]] then
        if IsUnitType(target, UNIT_TYPE_STRUCTURE) then
            call IssuePointOrder(dummy, "attack", GetUnitX(target), GetUnitY(target))
        else
            call IssueTargetOrder(dummy, "patrol", target)
        endif
    else
        if targetX != 0 and targetY != 0 and targetX != barrackX and targetY != barrackY then
            call IssuePointOrder(dummy, "attack", targetX, targetY)
        endif
    endif

    call RemoveLocation(loc)
endfunction

function libSpawn_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer user = sc__User_get(s__Spell_ownerId[s__periodicSpell_spellStruct[ps]])
    local real price = 0

    if sc__User_canBuildUnits(user) then
        if isUnitElite(s__User_currentUnit[user]) then
            if not sc__User_hasElitary(user) then
                set price = getEliteUnitPrice(s__User_currentUnit[user])
            else
                set price = getEliteUnitPrice(s__User_currentUnit[user]) * ELITARY_PRICE_COEF
            endif

            if sc__User_canBuildEliteUnit(user) then
                set lj_int = ps
                call libSpawn___spawn(s__User_id[user])
                call AdjustPlayerStateBJ(- R2I(price), s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
            endif
        else
            set lj_int = ps
            call libSpawn___spawn(s__User_id[user])
        endif
    endif

    set s__Spell_time[s__periodicSpell_spellStruct[ps]] = sc__User_getUnitSpawnTime(user)
    call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[ps]], "0.0", 0.030)

    set ps = 0
endfunction

function libSpawn_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[ps]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[ps]], 0, 1), 0.030)

    if not isUnitAlive(s__Spell_target[s__periodicSpell_spellStruct[ps]]) or s__Spell_ownerId[s__periodicSpell_spellStruct[ps]] != getOwnerId(s__Spell_target[s__periodicSpell_spellStruct[ps]]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function startSpawn takes unit caster, unit target returns nothing
    local integer user = sc__User_get(getOwnerId(caster))
    local integer ps = 0
    local integer spell = 0

    set ps = s__periodicSpell_fromUnit(target , "SpawnUnit | Spawner")
    if ps != 0 then
        call s__periodicSpell_destroy(ps)
    endif

    set spell = s__Spell_make()

    set s__Spell_name[spell] = "UnitSpawn"
    set s__Spell_caster[spell] = caster
    set s__Spell_target[spell] = target
    set s__Spell_time[spell] = sc__User_getUnitSpawnTime(user)
    set s__Spell_tt[spell] = createSpawnTextTag(s__User_playerObj[user] , s__Spell_time[spell] , GetUnitX(caster) , GetUnitY(caster))
    set s__Spell_ownerId[spell] = s__User_id[user]
    set s__Spell_periodic[spell] = 0.1
    set s__Spell_isExpired[spell] = true
    set s__Spell_isOnce[spell] = false
    set s__Spell_onLoopMethod[spell] = "libSpawn_onLoop"
    set s__Spell_onEndMethod[spell] = "libSpawn_onEnd"

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, target , "SpawnUnit | Spawner")

    set ps = 0
    set spell = 0
endfunction

function libSpawn___switchUnit takes nothing returns nothing
    local unit barrack = GetTriggerUnit()
    local integer trained = GetTrainedUnitType()
    local integer ps = s__periodicSpell_fromUnit(barrack , "SpawnUnit | Spawner")
    local integer user = sc__User_get(getOwnerId(barrack))

    if s__User_currentUnit[user] != trained then
        call createLocalTextTag(s__User_playerObj[user] , "Смена юнита" , 0.023 , GetUnitX(barrack) , GetUnitY(barrack) , 0 , 150 , 255 , 150 , 255 , 3.0)
        set s__User_currentUnit[user] = trained
        set s__Spell_time[s__periodicSpell_spellStruct[ps]] = sc__User_getUnitSpawnTime(user)
    endif
    call IssueImmediateOrderById(barrack, CANCEL_ORDER)

    set ps = 0
endfunction

//========================================================
function libSpawn___checkUnitType takes nothing returns boolean
    local integer index = 0
    local integer id = GetUnitTypeId(GetTriggerUnit())

    loop
        exitwhen index > libSpawn___size
        if id == s__libSpawn___barracks[index] then
            return true
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libSpawn___init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call libSpawn___setupBarracks()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_TRAIN_START)
    call TriggerAddCondition(t, Condition(function libSpawn___checkUnitType))
    call TriggerAddAction(t, function libSpawn___switchUnit)

endfunction



//library libSpawn ends
//library libUser:








function s__User_make takes integer id returns integer
    local integer user = s__User__allocate()
    local player p = Player(id)

    set s__User_id[user] = id
    set s__User_defaultName[user] = GetPlayerName(p)
    set s__User_playerObj[user] = Player(id)
    set s__User_startLocX[user] = GetPlayerStartLocationX(s__User_playerObj[user])
    set s__User_startLocY[user] = GetPlayerStartLocationY(s__User_playerObj[user])

    set s__User_raceId[user] = ""
    set s__User_talentId[user] = ""
    set s__User_currentUnit[user] = 0
    set s__User_spawnTime[user] = DEFAULT_SPAWN_PERIODIC
    set s__User_eliteSpawnTime[user] = ELITE_SPAWN_PERIODIC
    set s__User_canSpawnUnits[user] = true
    set s__User_canUseBarrack[user] = true
    set s__User_hasHero[user] = true
    set s__User_isUltimateUsed[user] = false

    set s__User_base[user] = null
    set s__User_hero[user] = null
    set s__User_barrack[user] = null
    set s__User_heroLifes[user] = HERO_LIFES
    set s__User_heroLevelAtHeroizmStart[user] = 0
    set s__User_maxUnits[user] = SPAWN_LIMIT
    set s__User_maxEliteUnits[user] = ELITE_UNITS_LIMIT

    set s__User_stats[user] = s__Stats_make(id)

    call SaveInteger(hash, StringHash("PlayerStruct|" + I2S(id)), StringHash("PlayerStruct"), user)
    return user
endfunction

function s__User_disableUnits takes integer this_ returns nothing
    set s__User_maxUnits[this_] = 0
    set s__User_currentUnit[this_] = 0
    set s__User_maxEliteUnits[this_] = 0
    set s__User_canSpawnUnits[this_] = false
    call KillUnit(s__User_barrack[this_])
endfunction

function s__User_disableEliteUnits takes integer this_ returns nothing
    local integer i = 0

    set s__User_maxEliteUnits[this_] = 0

    call SetPlayerTechMaxAllowed(s__User_playerObj[this_], 'R00F', 0)
    loop
        exitwhen i > eliteUnitsCount
        call SetPlayerTechMaxAllowed(s__User_playerObj[this_], s__eliteUnits[i], 0)
        set i = i + 1
    endloop
endfunction

function s__User_disableHero takes integer this_ returns nothing
    set s__User_hasHero[this_] = false
endfunction

function s__User_disableFood takes integer this_ returns nothing
    call SetPlayerState(s__User_playerObj[this_], PLAYER_STATE_RESOURCE_FOOD_CAP, 0)
endfunction

function s__User_setMaxFood takes integer this_, integer value returns nothing
    call SetPlayerState(s__User_playerObj[this_], PLAYER_STATE_RESOURCE_FOOD_CAP, value)
endfunction

function s__User_disableArmyControlSpells takes integer this_ returns nothing
    call SetPlayerAbilityAvailable(s__User_playerObj[this_], 'A00T', false)
    call SetPlayerAbilityAvailable(s__User_playerObj[this_], 'A00U', false)
    call SetPlayerAbilityAvailable(s__User_playerObj[this_], 'A00V', false)
endfunction

function s__User_isOnAngle takes integer this_ returns boolean
    return s__User_id[this_] != 1 and s__User_id[this_] != 4
endfunction

function s__User_isBaseAlive takes integer this_ returns boolean
    return s__User_base[this_] != null and isUnitAlive(s__User_base[this_])
endfunction


function s__User_isHeroHasLifes takes integer this_ returns boolean
    return s__User_heroLifes[this_] > 0
endfunction

function s__User_getHeroReviveTime takes integer this_ returns real
    local integer level = GetHeroLevel(s__User_hero[this_]) - 1
    local real baseResTime = 10.
    local real resTimePerLevel = 4.

    if s__User_heroLevelAtHeroizmStart[this_] > 0 then
        set level = s__User_heroLevelAtHeroizmStart[this_] - 1
    endif

    return baseResTime + resTimePerLevel * level
endfunction

function s__User_isLocalPlayer takes integer this_ returns boolean
    return GetLocalPlayer() == s__User_playerObj[this_]
endfunction

function s__User_decreaseHeroLifes takes integer this_ returns nothing
    set s__User_heroLifes[this_] = s__User_heroLifes[this_] - 1
endfunction


function s__User_getUnitSpawnTime takes integer this_ returns real
    if isUnitElite(s__User_currentUnit[this_]) then
        return s__User_eliteSpawnTime[this_]
    else
        return s__User_spawnTime[this_]
    endif
endfunction

function s__User_getUnitsCount takes integer this_ returns integer
    local boolexpr filter = Filter(function unitFilter)
    local group g = CreateGroup()
    local integer count = 0
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, s__User_playerObj[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set count = count + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)


    return count
endfunction

function s__User_getEliteUnitsCount takes integer this_ returns integer
    local boolexpr filter = Filter(function unitFilter)
    local group g = CreateGroup()
    local integer count = 0
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, s__User_playerObj[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if isUnitElite(GetUnitTypeId(dummy)) then
            set count = count + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)


    return count
endfunction

function s__User_canBuildUnits takes integer this_ returns boolean
    return s__User_getUnitsCount(this_) < s__User_maxUnits[this_]
endfunction

function s__User_canBuildEliteUnit takes integer this_ returns boolean
    local integer price = getEliteUnitPrice(s__User_currentUnit[this_])

    if isPlayerHasGold(s__User_id[this_] , price) and s__User_getEliteUnitsCount(this_) < s__User_maxEliteUnits[this_] then
        return true
    endif

    return false
endfunction

function s__User_isActive takes integer this_ returns boolean
    return GetPlayerSlotState(s__User_playerObj[this_]) == PLAYER_SLOT_STATE_PLAYING
endfunction

function s__User_isDead takes integer this_ returns boolean
    return not s__User_isBaseAlive(this_) or not s__User_isActive(this_)
endfunction

function s__User_isAlive takes integer this_ returns boolean
    return s__User_isBaseAlive(this_) and s__User_isActive(this_)
endfunction

function s__User_kill takes integer this_ returns nothing
    local group g = CreateGroup()
    local unit dummy = null

    call GroupEnumUnitsOfPlayer(g, s__User_playerObj[this_], null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call KillUnit(dummy)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function s__User_isVip takes integer this_ returns boolean
    local string array vipNames
    local integer i = 1

    set vipNames[1] = "loliconshik3"
    set vipNames[2] = "Ram"
    set vipNames[3] = "Daniil1"
    set vipNames[4] = "ImNoobTarenas"
    set vipNames[5] = "ValeraVarulll"
    set vipNames[6] = "Fortnite2281338"
    set vipNames[7] = "ruswirex"
    set vipNames[8] = "i_luzer"
    set vipNames[9] = "sdlvt"
    set vipNames[10] = "WorldEdit"
    set vipNames[11] = "Zokeron"
    set vipNames[12] = "Sirikon04"
    set vipNames[13] = "Sinamaru"
    set vipNames[14] = "ValraVarulll"

    loop
        exitwhen vipNames[i] == "" or vipNames[i] == null
        if s__User_defaultName[this_] == vipNames[i] then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

function s__User_getColorHex takes integer this_ returns string
    if s__User_id[this_] == 0 then
        return "|c00FF0303"
    elseif s__User_id[this_] == 1 then
        return "|c000042FF"
    elseif s__User_id[this_] == 2 then
        return "|c001CE6B9"
    elseif s__User_id[this_] == 3 then
        return "|c00540081"
    elseif s__User_id[this_] == 4 then
        return "|c00FFFC01"
    elseif s__User_id[this_] == 5 then
        return "|c00fEBA0E"
    endif
    return ""
endfunction

function s__User_isRacePicked takes integer this_ returns boolean
    return s__User_raceId[this_] != null and s__User_raceId[this_] != ""
endfunction


function s__User_isRacePrePicked takes integer this_ returns boolean
    return s__User_prePickedRaceId[this_] != null and s__User_prePickedRaceId[this_] != ""
endfunction

function s__User_isTalentPrePicked takes integer this_ returns boolean
    return s__User_prePickedTalentId[this_] != null and s__User_prePickedTalentId[this_] != ""
endfunction

function s__User_isReady takes integer this_ returns boolean
    return s__User_isTalentPrePicked(this_) and s__User_isRacePrePicked(this_)
endfunction

function s__User_hasSoloHero takes integer this_ returns boolean
    return s__User_talentId[this_] == SOLOHERO_ID
endfunction

function s__User_hasTeamPlay takes integer this_ returns boolean
    return s__User_talentId[this_] == TEAMPLAY_ID
endfunction

function s__User_hasBookWorm takes integer this_ returns boolean
    return s__User_talentId[this_] == BOOKWORM_ID
endfunction


function s__User_hasGoldenHorde takes integer this_ returns boolean
    return s__User_talentId[this_] == GOLDENHORDE_ID
endfunction


function s__User_hasDalaranTowers takes integer this_ returns boolean
    return s__User_talentId[this_] == DALARAN_TOWERS_ID
endfunction

function s__User_hasCapitalist takes integer this_ returns boolean
    return s__User_talentId[this_] == CAPITALIST_ID
endfunction

function s__User_hasLichKing takes integer this_ returns boolean
    return s__User_talentId[this_] == LICH_KING_ID
endfunction

function s__User_hasSuicideSquad takes integer this_ returns boolean
    return s__User_talentId[this_] == SUICIDE_SQUAD_ID
endfunction

function s__User_hasMiner takes integer this_ returns boolean
    return s__User_talentId[this_] == MINER_ID
endfunction

function s__User_hasPandoraBox takes integer this_ returns boolean
    return s__User_talentId[this_] == PANDORA_BOX_ID
endfunction

function s__User_hasDisgustingSixes takes integer this_ returns boolean
    return s__User_talentId[this_] == DISGUSTING_SIXES_ID
endfunction

function s__User_hasFungiFromYuggoth takes integer this_ returns boolean
    return s__User_talentId[this_] == FUNGI_FROM_YUGGOTH_ID
endfunction

function s__User_hasZombieApocalypsis takes integer this_ returns boolean
    return s__User_talentId[this_] == ZOMBIE_APOCALYPSIS_ID
endfunction

function s__User_hasMegumin takes integer this_ returns boolean
    return s__User_talentId[this_] == MEGUMIN_ID
endfunction

function s__User_hasProletarian takes integer this_ returns boolean
    return s__User_talentId[this_] == PROLETARIAN_ID
endfunction

function s__User_hasAqua takes integer this_ returns boolean
    return s__User_talentId[this_] == AQUA_ID
endfunction

function s__User_hasDoubleIncomeFromTownHall takes integer this_ returns boolean
    return s__User_hasDisgustingSixes(this_) or s__User_hasCapitalist(this_)
endfunction




//library libUser ends
//library noobNative:


function isDay takes nothing returns boolean
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY) >= 6. and GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 18.
endfunction


function CreateTimedPentagram takes real x, real y, real distance, string light, string eff, real time returns nothing
    local real array xStar
    local real array yStar
    local integer vertexStar = 360 / 5
    local real randAngle = GetRandomReal(- 360, 360)
    local integer i = 0
    local integer k

    loop
        exitwhen i > 5
        set xStar[i] = x + distance * Cos(vertexStar * i * bj_DEGTORAD + randAngle)
        set yStar[i] = y + distance * Sin(vertexStar * i * bj_DEGTORAD + randAngle)


        set i = i + 1
    endloop

    set i = 0

    loop
        exitwhen i > 5
        set k = i + 2

        if k > 5 then
            set k = k - 5
        endif

        call timedEffect(eff , xStar[i] , yStar[i] , time , 1.)
        call timedLightning(light , true , xStar[i] , yStar[i] , 0 , xStar[k] , yStar[k] , 0 , time)

        set i = i + 1
    endloop

    set i = 0

    loop
        exitwhen i > 5
        set k = i + 1

        if k > 5 then
            set k = k - 5
        endif

        call timedLightning(light , true , xStar[i] , yStar[i] , 0 , xStar[k] , yStar[k] , 0 , time)

        set i = i + 1
    endloop

endfunction

//добавить ландшафт

function SetTerrainRectMatching takes rect re, integer terrainType, integer terrainTypeCurrent returns nothing


    local real r = 128.00
    local real x = GetRectMinX(re)
    local real y
    local real maxx = GetRectMaxX(re)
    local real maxy = GetRectMaxY(re)

    loop
        exitwhen x > maxx
        set y = GetRectMinY(re)
        loop
            exitwhen y > maxy
            if terrainTypeCurrent == GetTerrainType(x, y) then
                call SetTerrainType(x, y, terrainType, - 1, 1, 1)
            endif
            set y = y + r
        endloop
        set x = x + r
    endloop


endfunction

function timedEffectReturn takes string path, real x, real y, real time, real scale returns effect
    local integer spellStruct = s__Spell_make()

    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect(path, x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)

    return s__Spell_eff[spellStruct]
endfunction


//library noobNative ends
//library libDamage:


function dealSpellDamage takes unit caster, unit target, real damage returns boolean
    if isUnitElite(GetUnitTypeId(target)) then
        set damage = damage * 0.85
    endif

    return UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, null)
endfunction

function dealHandDamage takes unit caster, unit target, real damage returns boolean
    return UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)
endfunction

function isDamageCritical takes unit target, real damage returns boolean
    return GetUnitState(target, UNIT_STATE_LIFE) - damage < 0.405
endfunction

function isDamageFromHand takes nothing returns boolean
    return lj_damageType == DAMAGE_FROM_HAND or lj_isDamagePhysic
endfunction

function dealSpellDamageAround takes unit caster, real damage, boolean isPercent, string effectPath, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if isPercent then
            call dealSpellDamage(caster , dummy , GetUnitState(dummy, UNIT_STATE_MAX_LIFE) * damage)
        else
            call dealSpellDamage(caster , dummy , damage)
        endif

        if effectPath != "" then
            call instantEffectTarget(effectPath , dummy , "origin" , 1.)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction


function libDamage__onDamage takes unit source, unit target, real damage, string dmgType, integer trigCount returns nothing
    local trigger trig = null
    local integer i = 0

    loop
        exitwhen i == trigCount
        set trig = LoadTriggerHandle(hash, StringHash("libDamage"), StringHash(dmgType + "DamageTrigger" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function setEventDamage takes real damage returns nothing
    call BlzSetEventDamage(damage)
endfunction

function onUnitDamagedHandler takes unit source, unit target, real dmg returns nothing
    if BlzGetEventIsAttack() then // Non-Spell Damage
        set lj_isDamagePhysic = true
        call libDamage__onDamage(source , target , dmg , "physic" , libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT)
        if BlzGetEventAttackType() == ATTACK_TYPE_MAGIC then
            call libDamage__onDamage(source , target , dmg , "magic" , libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT)
        endif
        set lj_isDamagePhysic = false
    else
        call libDamage__onDamage(source , target , dmg , "spell" , libDamage__SPELL_DAMAGE_TRIGGERS_COUNT)
    endif
endfunction

function libDamage__onAnyDamage takes nothing returns nothing
    local unit source = GetEventDamageSource()
    local real damage = GetEventDamage()
    local unit target = GetTriggerUnit()
    local trigger trig = null
    local integer i = 0

    call onUnitDamagedHandler(source , target , damage)

    loop
        exitwhen i == libDamage__ANY_DAMAGE_TRIGGERS_COUNT
        set trig = LoadTriggerHandle(hash, StringHash("libDamage"), StringHash("anyDamageTrigger" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function onAnyDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("anyDamageTrigger" + I2S(libDamage__ANY_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__ANY_DAMAGE_TRIGGERS_COUNT = libDamage__ANY_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function onPhysicDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("physicDamageTrigger" + I2S(libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT = libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function onMagicDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("magicDamageTrigger" + I2S(libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT = libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function onSpellDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("spellDamageTrigger" + I2S(libDamage__SPELL_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__SPELL_DAMAGE_TRIGGERS_COUNT = libDamage__SPELL_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function libDamage__onMapEntered takes nothing returns nothing
    local unit target = GetTriggerUnit()

    call TriggerRegisterUnitEvent(libDamage__ON_DAMAGE_TRIGGER, target, EVENT_UNIT_DAMAGED)

endfunction

function libDamage__addUnits takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call TriggerRegisterUnitEvent(libDamage__ON_DAMAGE_TRIGGER, dummy, EVENT_UNIT_DAMAGED)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function libDamage__init takes nothing returns nothing
    call TriggerRegisterTimerEvent(libDamage__STARTUP_TRIGGER, 0.1, false)
    call TriggerAddAction(libDamage__STARTUP_TRIGGER, function libDamage__addUnits)

    call TriggerRegisterEnterRectSimple(libDamage__ON_MAP_ENTERED_TRIGGER, bj_mapInitialPlayableArea)
    call TriggerAddAction(libDamage__ON_MAP_ENTERED_TRIGGER, function libDamage__onMapEntered)

    call TriggerAddAction(libDamage__ON_DAMAGE_TRIGGER, function libDamage__onAnyDamage)
endfunction


//library libDamage ends
//library libHTTP:

function playersNamesToArgs takes nothing returns string
    local integer i = 0
    local integer user = sc__User_get(0)
    local string args = ""
    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if GetPlayerSlotState(s__User_playerObj[user]) == PLAYER_SLOT_STATE_PLAYING then
            set args = args + "&slot" + I2S(i) + "=" + s__User_defaultName[user]
        else
            set args = args + "&slot" + I2S(i) + "=bot"
        endif
        set i = i + 1
    endloop
    return args
endfunction

function getActivePlayersCountArg takes nothing returns string
    local integer i = 0
    local integer user = sc__User_get(0)
    local integer count = 0
    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if GetPlayerSlotState(s__User_playerObj[user]) == PLAYER_SLOT_STATE_PLAYING then
            set count = count + 1
        endif
        set i = i + 1
    endloop
    return "?count=" + I2S(count)
endfunction

function getEndGameArgs takes boolean isWin1, boolean isWin2, boolean isWin3, boolean isWin4, boolean isWin5, boolean isWin6 returns string
    local integer i = 0
    local string slotStatuses = ""
    local boolean array slots
    set slots[0] = isWin1
    set slots[1] = isWin2
    set slots[2] = isWin3
    set slots[3] = isWin4
    set slots[4] = isWin5
    set slots[5] = isWin6
    loop
        exitwhen i > 5
        if slots[i] then
            set slotStatuses = slotStatuses + "&slot" + I2S(i) + "Status=win"
        else
            set slotStatuses = slotStatuses + "&slot" + I2S(i) + "Status=defeat"
        endif
        set i = i + 1
    endloop
    return getActivePlayersCountArg() + playersNamesToArgs() + slotStatuses
endfunction


// =============================== ИНИЦИАЛИЗАЦИЯ =====================================

function initCURL takes nothing returns nothing
    call ExportFileFromMPQ("curl.mix" , "curl.exe")
    call ExportFileFromMPQ("curl-ca-bundle.mix" , "curl-ca-bundle.crt")
endfunction

// =============================== СИНХРОНИЗАЦИЯ =====================================

function SyncString takes player p, string cat, string whichKey, string val returns string
    if GetLocalPlayer() == p then
        call StoreString(cache, cat, whichKey, val)
    endif

    call TriggerSyncStart()

    if GetLocalPlayer() == p then
        call SyncStoredString(cache, cat, whichKey)
    endif

    call TriggerSleepAction(1.)
    call TriggerSyncReady()

    return GetStoredString(cache, cat, whichKey)
endfunction

// =============================== РАБОТА С СЕРВЕРОМ =================================

function sendEndGameInfo takes boolean isWin1, boolean isWin2, boolean isWin3, boolean isWin4, boolean isWin5, boolean isWin6 returns nothing
    call ShellExecute("open" , "curl.exe" , "http://82.153.138.12:6969/end" + getEndGameArgs(isWin1 , isWin2 , isWin3 , isWin4 , isWin5 , isWin6))
endfunction

function sendStartGameInfo takes nothing returns nothing
    call ShellExecute("open" , "curl.exe" , "http://82.153.138.12:6969/start" + (getActivePlayersCountArg() + playersNamesToArgs()))
endfunction

function downloadMapInfo takes nothing returns nothing
    // ОБЯЗАТЕЛЬНО ЖДАТЬ ПОСЛЕ ВЫПОЛНЕНИЯ 1-2 СЕК ЧТОБЫ ФАЙЛ СОХРАНИЛСЯ (ЛУЧЕ БОЛШЕ)
    call ShellExecute("open" , "curl.exe" , "http://82.153.138.12:6969/vips --output cwrinfo.ini")
endfunction

function getVipNicknames takes nothing returns string
    return ReadStringFromFile("cwrinfo.ini" , "INFO" , "VIPS" , "Ошибка чтения .ini файла")
endfunction

function getLastMapVersion takes nothing returns string
    return ReadStringFromFile("cwrinfo.ini" , "INFO" , "VERSION" , "Ошибка чтения .ini файла")
endfunction


//library libHTTP ends
//library libReward:


function libReward__teamShareXp takes player owner, real xp, real x, real y returns nothing
    local integer user = sc__User_get(GetPlayerId(owner))
    local real range = libReward__TEAM_XP_RANGE
    local real coef = libReward__TEAM_XP_COEF
    local integer i = 0

    if s__User_hasTeamPlay(user) then
        set range = libReward__TEAMPLAY_RANGE
        set coef = libReward__TEAMPLAY_COEF
    endif

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if owner != Player(i) and isAlly(owner , Player(i)) then
            if distanceBetweenPoints(x , y , GetUnitX(s__User_hero[user]) , GetUnitY(s__User_hero[user])) <= range then
                call AddHeroXP(s__User_hero[user], R2I(xp * coef), true)
                call createXpTextTag(s__User_playerObj[user] , R2I(xp * coef) , GetUnitX(s__User_hero[user]) , GetUnitY(s__User_hero[user]))
            endif
        endif
        set i = i + 1
    endloop
endfunction

function libReward__onUnitDie takes nothing returns nothing
    local unit killer = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(killer))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local integer gold = 0
    local integer xp = 0

    if IsUnitType(target, UNIT_TYPE_SUMMONED) then
        set gold = libReward__SUMMON_GOLD_REWARD
        set xp = libReward__SUMMON_XP_REWARD
    elseif isUnitElite(GetUnitTypeId(target)) then
        set gold = libReward__ELITE_GOLD_REWARD
        set xp = libReward__ELITE_XP_REWARD
    elseif IsUnitType(target, UNIT_TYPE_STRUCTURE) then
        set gold = libReward__BUILD_GOLD_REWARD
        set xp = libReward__BUILD_XP_REWARD
    elseif IsUnitType(target, UNIT_TYPE_HERO) then
        set gold = libReward__HERO_GOLD_REWARD_PER_LEVEL * GetHeroLevel(target)
        set xp = libReward__HERO_XP_REWARD_PER_LEVEL * GetHeroLevel(target)
    else
        set gold = libReward__UNIT_GOLD_REWARD
        set xp = libReward__UNIT_XP_REWARD
    endif

    if IsUnitType(killer, UNIT_TYPE_STRUCTURE) then
        set gold = R2I(gold * libReward__BUILD_KILLER_GOLD_COEF)
        set xp = R2I(xp * libReward__BUILD_KILLER_XP_COEF)
    endif

    if hasGoldAuraBuff(killer) then
        set gold = R2I(gold * GOLD_AURA_GOLD_COEF)
    endif

    set gold = gold + R2I(gold * ( GetPlayerTechCount(s__User_playerObj[user], libGrades___GOLD_DIGGER_ID, true) * libReward__GOLD_DIGGER_LEVEL_BUFF ))

    if s__User_hasSoloHero(user) then
        set gold = gold + R2I(gold * libReward__SOLO_HERO_GOLD_BUFF)
        set xp = xp + R2I(xp * libReward__SOLO_HERO_XP_BUFF)
    endif

    if s__User_hasBookWorm(user) then
        set xp = xp + R2I(xp * libReward__BOOKWORM_BUFF)
    endif

    if hasHeroizm(s__User_playerObj[user]) then
        set xp = R2I(xp * libReward__HEROIZM_XP_BUFF)
    endif

    call createGoldTextTag(s__User_playerObj[user] , gold , x , y)
    call createXpTextTag(s__User_playerObj[user] , xp , x + 75 , y)
    call AdjustPlayerStateBJ(gold, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
    call AddHeroXP(s__User_hero[user], xp, true)
    call libReward__teamShareXp(s__User_playerObj[user] , xp , x , y)

endfunction

function libReward__checkUnit takes nothing returns boolean
    return GetKillingUnit() != null and GetTriggerUnit() != null and IsUnitEnemy(GetTriggerUnit(), GetOwningPlayer(GetKillingUnit()))
endfunction

function libReward__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
    call TriggerAddCondition(t, Condition(function libReward__checkUnit))
    call TriggerAddAction(t, function libReward__onUnitDie)
endfunction


//library libReward ends
//library libSetup:

function libSetup__actions takes nothing returns nothing

    local integer i = 0
    loop
        exitwhen i > 11
        call CreateFogModifierRectBJ(true, Player(i), FOG_OF_WAR_VISIBLE, gg_rct_CenterVision)
        call SetPlayerAbilityAvailable(Player(i), 'A014', false) // Угловая база КЗ
        call SetPlayerAbilityAvailable(Player(i), 'A01B', false) // Голодомор КЗ
        set i = i + 1
    endloop
    set i = 0

    loop
        exitwhen i > 5
        if GetPlayerSlotState(Player(i)) == PLAYER_SLOT_STATE_EMPTY then
            call CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), 'n00Q', GetPlayerStartLocationX(Player(i)), GetPlayerStartLocationY(Player(i)), 270.)
        endif
        call s__User_make(i)

        if GetPlayerName(Player(i)) == "Tarkow" then
            call CustomDefeatBJ(Player(i), "Вы изгнаны из игры!")
        endif

        call SetPlayerTechMaxAllowed(Player(i), 'n00F', TOWERS_LIMIT - 2) // Даларанская Башня
        call SetPlayerTechMaxAllowed(Player(i), 'e000', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h011', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h00P', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h004', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h009', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'n010', TOWERS_LIMIT + 2) // Башня Ростовщиков

        set i = i + 1
    endloop

endfunction

//===========================================================================
function libSetup__init takes nothing returns nothing

    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.01, false)
    call TriggerAddAction(t, function libSetup__actions)

endfunction


//library libSetup ends
//library libTime:


function updateTime takes nothing returns nothing
    local integer minutes = GAME_TIME / 60
    local integer seconds = GAME_TIME - minutes * 60

    local string minutesStr = I2S(minutes)
    local string secondsStr = I2S(seconds)

    if minutes < 10 then
        set minutesStr = "0" + minutesStr
    endif

    if seconds < 10 then
        set secondsStr = "0" + secondsStr
    endif

    call s__Text_setText(timeUI, minutesStr + ":" + secondsStr)
    call s__Text_setText(periodicSpellCountUI, I2S(PERIODIC_SPELLS_COUNT))
    call s__Text_setText(spellCountUI, I2S(SPELLS_COUNT))
    //call SetFrameText(TimeFrame, minutesStr+":"+secondsStr)
    //call HideFrame(TimeFrame)
endfunction

function updatePlayersGold takes nothing returns nothing
    local integer i = 0

    loop
        exitwhen i == 6
        call SetFrameText(s__playerGold[i] , "|c00FFFFFF" + I2S(getPlayerGold(i)) + "|r")
        set i = i + 1
    endloop
endfunction

function updatePlayersUnits takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i == 6
        set user = sc__User_get(i)
        call SetFrameText(s__playerUnits[i] , "|c00FFFFFF" + I2S(s__User_getUnitsCount(user)) + "/" + I2S(s__User_maxUnits[user]) + "|r")
        set i = i + 1
    endloop
endfunction

function onEverySecondEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libTime"), StringHash("everySecondEvent" + I2S(libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT)), t)
    set libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT = libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT + 1
endfunction

function libTime___onPeriodic takes nothing returns nothing
    local trigger trig = null
    local integer i = 0

    if timeUI == 0 then
        set timeUI = s__Text_make("gameTime" , GetGameUI() , "00:00" , s__Vector2_makeFromPoint(.775 , .575))
        call s__Text_show(timeUI)
        set periodicSpellCountUI = s__Text_make("periodicSpellCount" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.780 , .565))
        call s__Text_show(periodicSpellCountUI)
        set spellCountUI = s__Text_make("spellCount" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.780 , .555))
        call s__Text_show(spellCountUI)
    endif

    set GAME_TIME = GAME_TIME + 1
    call updateTime()
    call updatePlayersGold()
    call updatePlayersUnits()

    loop
        exitwhen i == libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT
        set trig = LoadTriggerHandle(hash, StringHash("libTime"), StringHash("everySecondEvent" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function libTime___init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call TriggerAddAction(t, function libTime___onPeriodic)
    call TriggerRegisterTimerEvent(t, 1.0, true)

endfunction


//library libTime ends
//library RaceMethods:


function initRace takes string raceId, integer baseId, integer towerId, integer barrackId, integer unitId returns nothing
    call s__Race_make(raceId , unitId , baseId , towerId , barrackId)
endfunction

function initRaceHero takes string raceId, integer heroId, integer itemId returns nothing
    local integer raceHash = StringHash(raceId)
    local integer heroCount = LoadInteger(hash, raceHash, StringHash(raceId + "|heroCount"))
    call SaveInteger(hash, raceHash, StringHash(raceId + "|hero|" + I2S(heroCount)), heroId)
    call SaveInteger(hash, raceHash, StringHash(I2S(heroId) + "|heroItem|"), itemId)
    call SaveInteger(hash, raceHash, StringHash(raceId + "|heroCount"), heroCount + 1)
endfunction

//============================= НОВЫЕ РАСЫ =========================
function RaceMethods___initRaces takes nothing returns nothing
    call s__Race_make(ALLIANCE_ID , 'h005' , 'h003' , 'h004' , 'h007') // айди, база, башня, барак, базовый юнит
    call s__Race_make(HORDE_ID , 'h00C' , 'h00A' , 'h009' , 'h008')
    call s__Race_make(UNDEAD_ID , 'u000' , 'h00O' , 'h00P' , 'h00Q')
    call s__Race_make(NIGHTELF_ID , 'e002' , 'h00U' , 'e000' , 'h00V')
    call s__Race_make(DEMON_ID , 'n00L' , 'h00Z' , 'h011' , 'h010')
endfunction
//============================= НОВЫЕ ГЕРОИ ========================
function RaceMethods___initHeroes takes nothing returns nothing
    call initRaceHero(ALLIANCE_ID , 'H00F' , 'I003') // альянс, утер, молот света
    //call initRaceHero(ALLIANCE_ID,  'H01C', 'IZ00') // альянс, джайна, волшебный посох
    call initRaceHero(HORDE_ID , 'O000' , 'I004') // орда, тролл, громовержец
    call initRaceHero(UNDEAD_ID , 'N00D' , 'I00A') // нежить, сильвана, темный охотник
    call initRaceHero(NIGHTELF_ID , 'E001' , 'I00K') // ночные эльфы, иллидан, клинки аззинота
    call initRaceHero(DEMON_ID , 'U00C' , 'I00W') // демон, тикондрус, клинки аззинота
endfunction
//==================================================================

function setPlayerRaceIcon takes integer id, string path returns nothing
    call SetCBackDropFrameTexture(s__playerRace[id] , path , false)
endfunction

function getRaceIcon takes string id returns string
    local integer i = 0

    loop
        exitwhen i == 32
        if s__RaceId[i] == id then
            return "ReplaceableTextures\\CommandButtons\\" + s__RaceChoosePath[i]
        endif
        set i = i + 1
    endloop

    return ""
endfunction

function getRaceRandomHero takes string raceId returns integer
    local integer count = LoadInteger(hash, StringHash(raceId), StringHash(raceId + "|heroCount")) - 1
    return LoadInteger(hash, StringHash(raceId), StringHash(raceId + "|hero|" + I2S(GetRandomInt(0, count))))
endfunction

function getHeroItem takes string raceId, integer heroId returns integer
    return LoadInteger(hash, StringHash(raceId), StringHash(I2S(heroId) + "|heroItem|"))
endfunction


function RaceMethods___createBuildings takes integer userId, string raceId returns nothing
    local integer user = sc__User_get(userId)
    local integer raceObj = s__Race_get(raceId)
    local integer heroId = 0
    local integer itemId = 0
    local unit dummy
    local group g

    set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h002')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamageAround(dummy , 99999. , false , null , GetUnitX(dummy) , GetUnitY(dummy) , 600. , null)
        set s__User_base[user] = ReplaceUnitBJ(dummy, s__Race_baseId[raceObj], bj_UNIT_STATE_METHOD_RELATIVE)
        call UnitAddAbility(s__User_base[user], 'A05A')
        call UnitAddAbility(s__User_base[user], 'A059')
        call UnitRemoveAbility(s__User_base[user], 'ARal')
        //============ Создать геоя ==========
        set heroId = getRaceRandomHero(raceId)
        set itemId = getHeroItem(raceId , heroId)

        if s__User_hasLichKing(user) then
            set heroId = 'H00W' // Король Лич
            set itemId = 'I00Q' // Шлем Господства
        endif

        if s__User_hasMegumin(user) then
            set heroId = 'H015' // Мегумин
            call s__User_disableUnits(user)
            call s__User_disableEliteUnits(user)
            call s__User_disableArmyControlSpells(user)
        endif

        if s__User_hasAqua(user) then
            set heroId = 'H01D' // Аква
            //call user.disableUnits()
            //call user.disableEliteUnits()
            //call user.disableArmyControlSpells()
        endif

        if s__User_hasZombieApocalypsis(user) then
            set heroId = ZOMBIE_APOCALYPSIS_HERO_ID
        endif

        if s__User_hasHero[user] then
            set s__User_hero[user] = CreateUnit(s__User_playerObj[user], heroId, GetUnitX(s__User_base[user]), GetUnitY(s__User_base[user]), 270)
            call UnitAddItemById(s__User_hero[user], itemId)
        endif

        if s__User_hasPandoraBox(user) then
            set lj_int = GetRandomInt(1, 2)
            if lj_int == 1 then
                call UnitAddItemById(s__User_hero[user], 'I00T') // Inferno
            elseif lj_int == 2 then
                call UnitAddItemById(s__User_hero[user], 'I00U') // Tomb Rider
            endif
        endif

        if s__User_hasSoloHero(user) then
            call SetHeroLevel(s__User_hero[user], SOLOHERO_LVL, true)
        endif
        if DEFAULT_HERO_LEVEL > 1 then
            call SetHeroLevel(s__User_hero[user], DEFAULT_HERO_LEVEL, true)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)

    //======= Башни ========
    set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h001')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if s__User_hasDalaranTowers(user) then
            set lj_unit = ReplaceUnitBJ(dummy, 'n00F', bj_UNIT_STATE_METHOD_RELATIVE)
        else
            set lj_unit = ReplaceUnitBJ(dummy, s__Race_towerId[raceObj], bj_UNIT_STATE_METHOD_RELATIVE)
        endif

        call UnitAddAbility(lj_unit, RaceMethods___TOWER_SPELL_ID) // Ремонтировать [Башни]

        if s__User_isOnAngle(user) then
            call UnitAddAbility(lj_unit, 'A014') // Книга заклинаний [Угловая база]
        endif

        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    //======================

    if s__User_canSpawnUnits[user] then
        set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h000')
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set s__User_barrack[user] = ReplaceUnitBJ(dummy, s__Race_barrackId[raceObj], bj_UNIT_STATE_METHOD_RELATIVE)
            if not s__User_canUseBarrack[user] then
                call PauseUnit(s__User_barrack[user], true)
            endif
            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyGroup(g)
    elseif s__User_hasDisgustingSixes(user) then
        set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h000')
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set s__User_barrack[user] = ReplaceUnitBJ(dummy, 'n00T', bj_UNIT_STATE_METHOD_RELATIVE)
            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyGroup(g)
    endif

    // ============= Магазин Расходники ==============
    set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h00R')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call ReplaceUnitBJ(dummy, 'n00E', bj_UNIT_STATE_METHOD_RELATIVE)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    // ====================================

    // ============= Магазин Постоянное ==============
    set g = GetUnitsOfPlayerAndTypeId(s__User_playerObj[user], 'h019')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call ReplaceUnitBJ(dummy, 'n011', bj_UNIT_STATE_METHOD_RELATIVE)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    // ====================================

    if sc__User_hasHolodomor(user) then
        call s__User_setMaxFood(user, HOLODOMOR_MAX_FOOD)
        //call user.disableFood()
    endif

endfunction

function pickRace takes integer userId, string raceId returns nothing
    local integer user = sc__User_get(userId)
    local integer raceObj = 0

    if not s__User_isRacePicked(user) then
        if raceId == RANDOM_RACE_ID then
            set raceId = s__RaceId[GetRandomInt(0, AVAILABLE_RACES - 1)]
            call playerAddGold(s__User_playerObj[user] , RANDOM_RACE_GOLD)
        endif
        set raceObj = s__Race_get(raceId)

        set s__User_raceId[user] = raceId
        set s__User_currentUnit[user] = s__Race_unitId[raceObj]
        if s__User_hasZombieApocalypsis(user) then
            set s__User_currentUnit[user] = ZOMBIE_APOCALYPSIS_UNIT_ID
        endif

        set RaceMethods___currentUserId = userId
        call setPlayerRaceIcon(userId , getRaceIcon(raceId))
        call RaceMethods___createBuildings(userId , raceId)
        if s__User_canSpawnUnits[user] then
            call startSpawn(s__User_base[user] , s__User_barrack[user])
        endif
        call ExecuteFunc("RaceMethods_" + raceId)
        set RaceMethods___currentUserId = - 1
    endif

endfunction 




function RaceMethods___init takes nothing returns nothing
    call RaceMethods___initRaces()
    call RaceMethods___initHeroes()
endfunction


//library RaceMethods ends
//library holyArmor:


function holyArmor_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    call sc__User_get(getOwnerId(getHolyArmorBuffOwner(target)))



    call healUnit(target , target , holyArmor___HEAL_COEF , true , false , true)
    call setTimedInvul(target , holyArmor___SPELL_TIME)

endfunction

function holyArmor___conditions takes nothing returns boolean
    local integer level = getHolyArmorBuffLevel(GetTriggerUnit())
    local integer user = sc__User_get(getOwnerId(getHolyArmorBuffOwner(GetTriggerUnit())))
    local real chance = holyArmor___MIN_CHANCE + holyArmor___CHANCE_PER_LEVEL * level

    if s__User_hasSoloHero(user) then
        set chance = chance * 1.5
    endif

    return level > 0 and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and Chance(chance) and not isUnitElite(GetUnitTypeId(GetTriggerUnit()))
endfunction

function holyArmor___init takes nothing returns nothing
    call TriggerAddCondition(HOLY_ARMOR_ON_DAMAGE_TRIGGER, Condition(function holyArmor___conditions))
    call TriggerAddAction(HOLY_ARMOR_ON_DAMAGE_TRIGGER, function holyArmor_actions)
    call onAnyDamageEvent(HOLY_ARMOR_ON_DAMAGE_TRIGGER)
endfunction


//library holyArmor ends
//library libTrigger:

function createTrigger takes code actionFunc, code conditionFunc returns trigger
    local trigger t = CreateTrigger()
    call TriggerAddCondition(t, Condition(conditionFunc))
    call TriggerAddAction(t, actionFunc)
    return t
endfunction

function addIncomeTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call addOnIncomeEvent(t)
endfunction

function addHealthChangedTrigger takes code actionFunc, code conditionFunc, real value, boolean isPercentage, boolean isLower, integer abilId returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call addOnHealthChangedEvent(t , value , isPercentage , isLower , abilId)
endfunction

function addOnMapEnteredTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterEnterRectSimple(t, bj_mapInitialPlayableArea)
endfunction

function addLeaveTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    local integer i = 0

    loop
        exitwhen i > 5
        call TriggerRegisterPlayerEvent(t, Player(i), EVENT_PLAYER_LEAVE)
        set i = i + 1
    endloop

endfunction

function addItemDropTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DROP_ITEM)
endfunction

function addItemPickupTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_PICKUP_ITEM)
endfunction

function addItemUsedTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_USE_ITEM)
endfunction

function addTimeTrigger takes code actionFunc, code conditionFunc, real time returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterTimerEvent(t, time, false)
endfunction

function addPeriodicTrigger takes code actionFunc, code conditionFunc, real periodic returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterTimerEvent(t, periodic, true)
endfunction

function addOrderTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_ISSUED_ORDER)
endfunction

function addCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_EFFECT)
endfunction

function addLearnTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_HERO_SKILL)
endfunction

function addSummonTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SUMMON)
endfunction

function addStartCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_CAST)
endfunction

function addFinishCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_FINISH)
endfunction

function addCancelCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_ENDCAST)
endfunction

function addAttackTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_ATTACKED)
endfunction

function addDeathTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
endfunction

function addOnAnyDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onAnyDamageEvent(t)
endfunction

function addOnPhysicDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onPhysicDamageEvent(t)
endfunction

function addOnMagicDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onMagicDamageEvent(t)
endfunction

function addOnSpellDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onSpellDamageEvent(t)
endfunction



//library libTrigger ends
//library Bristleback:


function Bristleback___onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    if Chance(Bristleback___CHANCE) then
        call CastAbilityTargetWidget(Bristleback___DSPELL_ID , caster , caster , 1 , true)
    endif

endfunction

function Bristleback___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Bristleback___SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE) and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), 'R00O', true) > 1
endfunction

function Bristleback___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bristleback___onDamageActions , function Bristleback___onDamageConditions)
endfunction


//library Bristleback ends
//library PoisonFeathers:


function PoisonFeathers___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers___CASTER_KEY)
    local unit damage = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers___DAMAGER_KEY)

    if GetUnitAbilityLevel(damage, PoisonFeathers___POISON_ID) > 0 then
        call dealSpellDamage(caster , damage , PoisonFeathers___DAMAGE)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers___onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit damage = GetEventDamageSource()
    local timer t = CreateTimer()

    if GetUnitAbilityLevel(damage, PoisonFeathers___POISON_ID) < 1 then
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers___DAMAGER_KEY, damage)
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers___CASTER_KEY, caster)
        call CastAbilityTargetWidget(PoisonFeathers___SPELL_ID , damage , damage , 1 , true)

        call TimerStart(t, PoisonFeathers___PERIODIC, true, function PoisonFeathers___periodic)
    else
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), PoisonFeathers___BUFF_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE)
endfunction

function PoisonFeathers___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PoisonFeathers___onDamageActions , function PoisonFeathers___onDamageConditions)
endfunction


//library PoisonFeathers ends
//library TalentMethods:


function setPlayerTalentIcon takes integer id, string path returns nothing
    call SetCBackDropFrameTexture(s__playerTalent[id] , path , false)
endfunction

function getTalentIcon takes string id returns string
    local integer i = 0

    loop
        exitwhen i == 38
        if s__TalentsId[i] == id then
            return "ReplaceableTextures\\CommandButtons\\" + s__TalentsChoosePath[i]
        endif
        set i = i + 1
    endloop

    return ""
endfunction

function getRandomTalent takes nothing returns string
    local string array availableTalents
    local integer index = 0
    local integer i = 0
    local string state
    local string id

    loop
        set state = s__TalentsState[i]
        set id = s__TalentsId[i]
        exitwhen id == EMPTY_ID

        if state == TALENT_ACTIVE_STATE then
            set availableTalents[index] = id
            set index = index + 1
        endif

        set i = i + 1
    endloop

    return availableTalents[GetRandomInt(0, index - 1)]
endfunction

function pickTalent takes integer userId, string talentId returns nothing
    local integer user = sc__User_get(userId)

    if sc__User_isTalentPicked(user) then
        return
    endif

    if talentId == RANDOM_TALENT_ID then
        set talentId = getRandomTalent()
        call playerAddGold(s__User_playerObj[user] , RANDOM_TALENT_GOLD)
    endif

    if talentId == AQUA_ID and GetPlayerName(s__User_playerObj[user]) == "Sinamaru" then
        call SetPlayerName(s__User_playerObj[user], "Фута-демон")
    endif

    set s__User_talentId[user] = talentId
    set currentUserId = userId
    call setPlayerTalentIcon(userId , getTalentIcon(talentId))
    //call ExecuteFunc("TalentMethods_" + talentId)
    call ExecuteFunc(talentId + "_start")
    set currentUserId = - 1
endfunction 


//library TalentMethods ends
//library darkArrow:


function createDarkSkeleton takes player owner, integer level, real x, real y returns unit
    set bj_lastCreatedUnit = summonUnit(owner , darkArrow___UNIT_ID , x , y , 270. , darkArrow___TIME)
    call instantEffectTarget(darkArrow___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

    call SetUnitMaxLife(bj_lastCreatedUnit , darkArrow___DEFAULT_HEALTH + darkArrow___HEALTH * level)
    call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, darkArrow___DEFAULT_HEALTH + darkArrow___HEALTH * level)
    call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , darkArrow___DEFAULT_DAMAGE + darkArrow___DAMAGE * level)
    call SetUnitArmour(bj_lastCreatedUnit , darkArrow___DEFAULT_ARMOR + darkArrow___ARMOR * level)
    return bj_lastCreatedUnit
endfunction 

function darkArrow___deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer level = GetUnitAbilityLevel(caster, darkArrow___SPELL_ID) - 1
    local integer count = 1

    if s__User_hasSoloHero(user) then
        set count = 2
    endif

    call ShowUnit(target, false)
    loop
        exitwhen count == 0

        call createDarkSkeleton(s__User_playerObj[user] , level , x , y)

        set count = count - 1
    endloop

endfunction

//============================================
function darkArrow___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), darkArrow___SPELL_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function darkArrow___init takes nothing returns nothing
    call addDeathTrigger(function darkArrow___deathActions , function darkArrow___deathConditions)
endfunction


//library darkArrow ends
//library deathCoil:


function deathCoil___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, deathCoil___SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , deathCoil___BASE_DAMAGE + deathCoil___DAMAGE_PER_LEVEL * level + counter * ( deathCoil___BASE_ALLY_DAMAGE_BUFF + deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL * level ))
        call instantEffectTarget(deathCoil___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call healUnit(caster , dummy , deathCoil___BASE_ALLY_HEAL + deathCoil___ALLY_HEAL_PER_LEVEL * level + counter * ( deathCoil___BASE_ALLY_DAMAGE_BUFF + deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL * level ) , false , false , true)
        call instantEffectTarget(deathCoil___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function deathCoil___conditions takes nothing returns boolean
    return GetSpellAbilityId() == deathCoil___SPELL_ID
endfunction

function deathCoil___init takes nothing returns nothing
    call addCastTrigger(function deathCoil___actions , function deathCoil___conditions)
endfunction


//library deathCoil ends
//library frostArmor:


function frostArmor___onDamageActions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local unit u = GetEventDamageSource()
    local integer level = GetUnitAbilityLevel(c, frostArmor___SPELL_ID)

    if level == 0 then
        set level = 5
    endif

    call CastAbilityTargetWidget(frostArmor___CAST_SPELL_ID , c , u , level , true)

endfunction

function frostArmor___onDamageConditions takes nothing returns boolean
    return hasFrostArmorBuff(GetTriggerUnit()) and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource())
endfunction

function frostArmor___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function frostArmor___onDamageActions , function frostArmor___onDamageConditions)
endfunction


//library frostArmor ends
//library godShield:


function addGodShield takes unit caster, unit target, integer armor returns nothing
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_armor[spell] = armor
        set s__Spell_eff[spell] = AddSpecialEffectTarget(godShield___EFFECT_PATH, target, "origin")
        call s__Spell_toUnit(spell, target , godShield___SPELL_NAME)
    else
        set s__Spell_armor[spell] = s__Spell_armor[spell] + armor
    endif

    set spell = 0
endfunction

function isUnitHasGodShield takes unit target returns boolean
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell != 0 and s__Spell_armor[spell] > 0 then
        return true
    endif
    return false
endfunction

function destroyGodShield takes unit target returns nothing
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, s__Spell_target[spell] , godShield___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif
endfunction

function godShield___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    set s__Spell_armor[spell] = s__Spell_armor[spell] - 1
    call BlzSetEventDamage(0.)
    if s__Spell_armor[spell] <= 0 then
        call s__Spell_deleteStructWithUnit(spell, s__Spell_target[spell] , godShield___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

    set spell = 0
endfunction

function godShield___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, godShield___SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    local integer maxCount = level * godShield___TARGETS_PER_LEVEL
    local integer armor = godShield___ARMOR
    local real range = godShield___RANGE

    if s__User_hasSoloHero(user) then
        set maxCount = maxCount + 3
        set range = range + 200.
    endif

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call addGodShield(caster , caster , armor)

    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or counter >= maxCount

        call addGodShield(caster , dummy , armor)
        set counter = counter + 1

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function godShield___onDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , godShield___SPELL_NAME)

    call s__Spell_deleteStructWithUnit(spell, GetTriggerUnit() , godShield___SPELL_NAME)
    call s__Spell_destroy(spell)

    set spell = 0
endfunction

//===========================================================================
function godShield___onDeathConditions takes nothing returns boolean
    return isUnitHasGodShield(GetTriggerUnit())
endfunction

function godShield___onDamageConditions takes nothing returns boolean
    return s__Spell_isSavedWithUnit(GetTriggerUnit() , godShield___SPELL_NAME) and GetEventDamage() >= 5.
endfunction

function godShield___conditions takes nothing returns boolean
    return GetSpellAbilityId() == godShield___SPELL_ID
endfunction

function godShield___init takes nothing returns nothing
    call addCastTrigger(function godShield___actions , function godShield___conditions)
    call addOnAnyDamageTrigger(function godShield___onDamageActions , function godShield___onDamageConditions)
    call addDeathTrigger(function godShield___onDeathActions , function godShield___onDeathConditions)
endfunction


//library godShield ends
//library libCapture:


function regCapturableBuilding takes integer unitId, boolean isTimed returns nothing
    set s__libCapture__registeredBuilds[libCapture__size] = unitId
    set s__libCapture__isBuildingTimed[libCapture__size] = isTimed
    set libCapture__size = libCapture__size + 1
endfunction

function libCapture__regBuildings takes nothing returns nothing
    call regCapturableBuilding('n000' , false) // Рудник 1/5
    call regCapturableBuilding('n001' , false) // Рудник 2/5
    call regCapturableBuilding('n002' , false) // Рудник 3/5
    call regCapturableBuilding('n003' , false) // Рудник 4/5
    call regCapturableBuilding('n004' , false) // Рудник 5/5
    call regCapturableBuilding('n006' , true) // Общий рудник
    call regCapturableBuilding('n007' , true) // Чистилище
    call regCapturableBuilding('n00C' , true) // Фонтанчик
    call regCapturableBuilding('n00Q' , false) // Призывной пункт (нет игрока)
    call regCapturableBuilding(christmasTreeId , true) // Новогодняя елка 
endfunction


function libCapture__win takes nothing returns nothing
    if IsPlayerAlly(GetEnumPlayer(), GetOwningPlayer(s__Spell_target[s__periodicSpell_spellStruct[libCapture__timedCapturePS]])) then
        call CustomVictoryBJ(GetEnumPlayer(), true, true)
    else
        call CustomDefeatBJ(GetEnumPlayer(), "Вы проиграли!")
    endif
endfunction

function libCapture_onCaptureEnd takes nothing returns nothing
    local unit dummy = s__Spell_target[s__periodicSpell_spellStruct[libCapture__timedCapturePS]]
    local boolexpr filter = null
    local integer l__lj_int

    if REJIME != "capture" then
        set lj_unit = dummy
        set filter = Filter(function allyAliveFilter)

        call healUnit(null , dummy , 1. , true , false , false)
        call dealSpellDamageAround(dummy , CENTER_CAPTURE_DAMAGE , true , libCapture__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , CENTER_CAPTURE_DAMAGE_RANGE , filter)
        call SetUnitOwner(dummy, Player(PLAYER_NEUTRAL_AGGRESSIVE), true)

        call DestroyBoolExpr(filter)
        set l__lj_int = 0
        loop
            exitwhen l__lj_int > 4
            call KillUnit(loadUnitFromUnit(dummy , "DalaranTower" + I2S(l__lj_int)))
            set l__lj_int = l__lj_int + 1
        endloop
    else
        call ForForce(bj_FORCE_ALL_PLAYERS, function libCapture__win)
    endif

    set libCapture__timedCapturePS = 0
endfunction

function libCapture_onCaptureLoop takes nothing returns nothing
    if REJIME != "capture" then
        call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], 0, 1), 0.030)
    else
        call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], 0, 1) + " до победы!", 0.030)
    endif
endfunction

function libCapture__makeCaptureTimed takes unit target returns nothing
    local integer spell = 0
    local real time = CENTER_CAPTURE_TIME
    local location loc
    if REJIME == "capture" then
        set time = CENTER_CAPTURE_RJ_TIME
    endif

    if libCapture__timedCapturePS == 0 then
        if REJIME == "capture" then
            call DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "|c0000FF00Центр был захвачен!|r")
            set loc = GetRectCenter(gg_rct_Center)
            call PingMinimapLocForForceEx(bj_FORCE_ALL_PLAYERS, loc, 2.00, bj_MINIMAPPINGSTYLE_ATTACK, 100, 0.00, 0.00)
            call RemoveLocation(loc)
        endif
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "TimedCapture"
        set s__Spell_tt[spell] = createCaptureTextTag(GetOwningPlayer(target) , time , GetUnitX(target) , GetUnitY(target))
        set s__Spell_target[spell] = target
        set s__Spell_time[spell] = time
        set s__Spell_periodic[spell] = 0.1
        set s__Spell_isExpired[spell] = true
        set s__Spell_onLoopMethod[spell] = "libCapture_onCaptureLoop"
        set s__Spell_onEndMethod[spell] = "libCapture_onCaptureEnd"

        set libCapture__timedCapturePS = s__periodicSpell_newWithStruct(spell)
    else
        call s__periodicSpell_reload(libCapture__timedCapturePS, time , 0.1 , true)
    endif

    set spell = 0
endfunction

function libCapture__isBuildingCaptureTimed takes unit target returns boolean
    local integer unitId = GetUnitTypeId(target)
    local integer index = 0

    loop
        exitwhen s__libCapture__registeredBuilds[index] == 0
        if unitId == s__libCapture__registeredBuilds[index] then
            if s__libCapture__isBuildingTimed[index] then
                return true
            else
                return false
            endif
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libCapture__onBuildingDestroyed takes nothing returns nothing
    local unit dummy = GetTriggerUnit()
    local integer unitId = GetUnitTypeId(dummy)
    local integer user = sc__User_get(getOwnerId(GetEventDamageSource()))
    local real x = 0
    local real y = 0

    local boolean isTargetAlly = isUnitAlly(dummy , GetEventDamageSource())

    call BlzSetEventDamage(0.)
    call healUnit(null , dummy , 1. , true , false , false)
    call SetUnitOwner(dummy, s__User_playerObj[user], true)
    call setTimedInvul(dummy , 3.)
    call createTextTag(GetPlayerName(s__User_playerObj[user]) , 0.023 , GetUnitX(dummy) , GetUnitY(dummy) , 0 , 150 , 255 , 150 , 255 , 3.0)

    if unitId == 'n00Q' and s__User_canSpawnUnits[user] then
        call startSpawn(dummy , dummy)
    endif

    if not isTargetAlly and libCapture__isBuildingCaptureTimed(dummy) then
        call libCapture__makeCaptureTimed(dummy)
    endif

    set lj_int = 0
    loop
        exitwhen lj_int > 4
        call KillUnit(loadUnitFromUnit(dummy , "DalaranTower" + I2S(lj_int)))
        set lj_int = lj_int + 1
    endloop

    if s__User_hasDalaranTowers(user) then
        set lj_int = 0
        loop
            exitwhen lj_int >= 4
            set x = polarX(GetUnitX(dummy) , 450. , 45. * ( lj_int + 1 ) + lj_int * 45.)
            set y = polarY(GetUnitY(dummy) , 450. , 45. * ( lj_int + 1 ) + lj_int * 45.)
            set lj_unit = summonUnit(s__User_playerObj[user] , 'n00G' , x , y , 270. , 999999999.)
            call saveUnitToUnit(dummy , "DalaranTower" + I2S(lj_int) , lj_unit)
            set lj_int = lj_int + 1
        endloop
    endif

endfunction

function libCapture__onDeath takes nothing returns nothing
    local integer unitId = GetUnitTypeId(GetTriggerUnit())
    local real posX = GetUnitX(GetTriggerUnit())
    local real posY = GetUnitY(GetTriggerUnit())

    set lj_int = 0
    loop
        exitwhen lj_int > 4
        call KillUnit(loadUnitFromUnit(GetTriggerUnit() , "DalaranTower" + I2S(lj_int)))
        set lj_int = lj_int + 1
    endloop

    call RemoveUnit(GetTriggerUnit())
    call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), unitId, posX, posY, 270.)

    if libCapture__timedCapturePS != 0 then
        call s__periodicSpell_destroy(libCapture__timedCapturePS)
        set libCapture__timedCapturePS = 0
    endif
endfunction

//=========================================================

function libCapture__checkBuilding takes nothing returns boolean
    local integer unitId = GetUnitTypeId(GetTriggerUnit())
    local integer index = 0

    if not isDamageCritical(GetTriggerUnit() , GetEventDamage()) then
        return false
    endif

    loop
        exitwhen s__libCapture__registeredBuilds[index] == 0
        if unitId == s__libCapture__registeredBuilds[index] then
            return true
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libCapture__init takes nothing returns nothing
    call libCapture__regBuildings()
    call addOnAnyDamageTrigger(function libCapture__onBuildingDestroyed , function libCapture__checkBuilding)
    call addDeathTrigger(function libCapture__onDeath , function libCapture__checkBuilding)
endfunction


//library libCapture ends
//library libCustomSpell:







function libCustomSpell___onCastActions takes nothing returns nothing
    local integer spell = 0
    local integer data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if GetSpellAbilityId() == s__customSpell_abilityId[spell] and sc__customSpell_conditions(spell) then

            set data = s__spellData__allocate()
            set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
            set s__spellData_caster[data] = GetTriggerUnit()
            set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
            set s__spellData_target[data] = GetSpellTargetUnit()
            set s__spellData_casterPos[data] = s__Vector2_makeFromUnit(s__spellData_caster[data])
            set s__spellData_targetPos[data] = s__Vector2_makeFromUnit(s__spellData_target[data])
            set s__spellData_pointPos[data] = s__Vector2_makeFromPoint(GetSpellTargetX() , GetSpellTargetY())
            set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))
            set s__spellData_isTargetAlly[data] = isUnitAlly(s__spellData_caster[data] , s__spellData_target[data])

            call sc__customSpell_onCast(spell, data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell___hasSpellFilter takes nothing returns boolean
    return GetUnitAbilityLevel(GetFilterUnit(), lj_int) > 0
endfunction

function libCustomSpell___onPeriodicActions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter = null
    local integer spell = 0
    local integer data = 0
    local integer i = 0
    local unit dummy

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if s__customSpell_isPeriodic[spell] then
            set s__customSpell_currentPeriodicTime[spell] = s__customSpell_currentPeriodicTime[spell] - 0.1
            if s__customSpell_currentPeriodicTime[spell] <= 0 then
                set s__customSpell_currentPeriodicTime[spell] = s__customSpell_periodicTime[spell]

                set lj_int = s__customSpell_abilityId[spell]
                set filter = Filter(function libCustomSpell___hasSpellFilter)
                call GroupEnumUnitsInRange(g, 0, 0, 999999999, filter)
                loop
                    set dummy = FirstOfGroup(g)
                    exitwhen dummy == null
                    if sc__customSpell_periodicConditions(spell, dummy) then
                        set data = s__spellData__allocate()
                        set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
                        set s__spellData_caster[data] = dummy
                        set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
                        set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))

                        call sc__customSpell_onPeriodic(spell, data)
                    endif
                    call GroupRemoveUnit(g, dummy)
                endloop
            endif
        endif
        set i = i + 1
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function libCustomSpell___onDeathActions takes nothing returns nothing
    local integer spell = 0
    local integer data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if not s__customSpell_needAbilityForDeath[spell] or GetUnitAbilityLevel(GetTriggerUnit(), s__customSpell_abilityId[spell]) > 0 and sc__customSpell_deathConditions(spell, GetTriggerUnit()) then

            set data = s__spellData__allocate()
            set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
            set s__spellData_caster[data] = GetTriggerUnit()
            set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
            set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))

            call sc__customSpell_onDeath(spell, data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell___init takes nothing returns nothing
    call addCastTrigger(function libCustomSpell___onCastActions , null)
    call addPeriodicTrigger(function libCustomSpell___onPeriodicActions , null , 0.1)
    call addDeathTrigger(function libCustomSpell___onDeathActions , null)
endfunction


//library libCustomSpell ends
//library libCustomUi:






function libCustomUi__onPeriodicActions takes nothing returns nothing
    local integer el = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI" + "|" + I2S(i)), StringHash("customUIObj"))
        if s__uiElement_isPeriodic[el] then
            call sc__uiElement_onPeriodic(el, UI_PERIODIC_TIME)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomUi__makeSyncUnits takes nothing returns nothing
    local real x = 4948
    local real y = 2898
    local integer i = 0

    loop
        exitwhen i == 8
        set s__Bit[i] = CreateUnit(Player(13), 'hfoo', x, y, 0)
        set i = i + 1
    endloop
    set EndTrans = CreateUnit(Player(13), 'hfoo', x, y, 0)
    set EndTransT = CreateUnit(Player(13), 'hfoo', x, y, 0)
endfunction

function libCustomUi__onInitUI takes nothing returns nothing
    local integer el = 0
    local integer i = 0

    call LoadTOCFile("uitoc.toc")
    call libCustomUi__makeSyncUnits()

    loop
        exitwhen i >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI" + "|" + I2S(i)), StringHash("customUIObj"))
        call sc__uiElement_onUIInit(el)
        set i = i + 1
    endloop
endfunction

function libCustomUi__mouseActions takes nothing returns nothing
    //.36 
    local integer el = 0
    local integer pid = 0
    local integer eid = 0

    loop
        exitwhen eid >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI|" + I2S(eid)), StringHash("customUIObj"))
        set pid = 0
        loop
            exitwhen pid == 6
            if GetLocalPlayer() == Player(pid) then
                if sc__uiElement_isHovered(el) then
                    set lj_int3 = pid
                    set s__uiElement_isPreviousHovered[el] = true
                    call sc__uiElement_onHover(el)

                    if IsKeyPressed(0x01) and KeySpan then
                        set lj_int3 = pid
                        call sc__uiElement_onClick(el)
                        set KeySpan = false
                    endif

                elseif s__uiElement_isPreviousHovered[el] then
                    set s__uiElement_isPreviousHovered[el] = false
                    call sc__uiElement_onUnhover(el)
                endif
            endif
            set pid = pid + 1
        endloop

        set eid = eid + 1
    endloop

    set pid = 0
    loop
        exitwhen pid == 6
        if GetLocalPlayer() == Player(pid) then
            if IsKeyPressed(0x01) then
                set KeySpan = false
            else
                set KeySpan = true
            endif
        endif
        set pid = pid + 1
    endloop

endfunction

function libCustomUi__init takes nothing returns nothing
    call addPeriodicTrigger(function libCustomUi__onPeriodicActions , null , UI_PERIODIC_TIME)
    call addTimeTrigger(function libCustomUi__onInitUI , null , 0.1)
    call addPeriodicTrigger(function libCustomUi__mouseActions , null , .065)
endfunction


//library libCustomUi ends
//library libHero:


function libHero__showHeroLifes takes integer playerId returns nothing
    local integer user = sc__User_get(playerId)
    local integer i = 0

    loop
        exitwhen i > HERO_LIFES
        if i >= s__User_heroLifes[user] then
            if s__User_isLocalPlayer(user) then
                call s__Icon_hide(s__playerHeroLifesFrame[i])
            endif
        else
            if s__User_isLocalPlayer(user) then
                call s__Icon_show(s__playerHeroLifesFrame[i])
            endif
        endif
        set i = i + 1
    endloop
endfunction

function libHero__checkUnitType takes nothing returns boolean
    return IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function libHero_onReviveEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(s__Spell_ownerId[spell])

    call ReviveHero(s__Spell_target[spell], s__User_startLocX[user], s__User_startLocY[user], true)

    if s__User_isLocalPlayer(user) then
        call s__Title_hide(heroReviveTextFrame)
    endif
endfunction

function libHero_reviveLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(s__Spell_ownerId[spell])
    local string text = I2S(R2I(s__Spell_time[spell]))

    if isUnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
        return
    endif

    if s__Spell_time[spell] < 10 then
        set text = "0" + I2S(R2I(s__Spell_time[spell]))
    endif

    if s__User_isLocalPlayer(user) then
        call s__Title_setText(heroReviveTextFrame, "|c00FFFFFF" + text + "|r")
    endif
endfunction

function libHero__StartRev takes nothing returns nothing
    local integer spell = s__Spell_make()
    local unit u = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(u))
    local string nameKiller = GetPlayerName(GetOwningPlayer(GetKillingUnit()))
    local real resTime = s__User_getHeroReviveTime(user)

    if resTime <= 0 then
        call error(GetPlayerName(GetOwningPlayer(u)) + " Incorrect res time: " + R2S(resTime))
    endif

    call createKillerTextTag(u , nameKiller)

    if not s__User_isBaseAlive(user) then
        if GetKillingUnit() != null then
            call s__User_decreaseHeroLifes(user)
        endif
        call createLocalTextTag(s__User_playerObj[user] , "Осталось жизней: " + I2S(s__User_heroLifes[user]) , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        call libHero__showHeroLifes(s__User_id[user])
    endif

    if s__User_isBaseAlive(user) or s__User_isHeroHasLifes(user) then
        if s__User_isLocalPlayer(user) then
            call s__Title_show(heroReviveTextFrame)
            call s__Title_setText(heroReviveTextFrame, "|c00FFFFFF" + I2S(R2I(resTime)) + "|r")
        endif

        set s__Spell_name[spell] = "HeroRevive"
        set s__Spell_ownerId[spell] = s__User_id[user]
        set s__Spell_target[spell] = u
        set s__Spell_time[spell] = resTime
        set s__Spell_isExpired[spell] = true
        set s__Spell_periodic[spell] = 1.
        set s__Spell_onLoopMethod[spell] = "libHero_reviveLoop"
        set s__Spell_onEndMethod[spell] = "libHero_onReviveEnd"

        call s__periodicSpell_newWithStruct(spell)
    else
        call s__Spell_destroy(spell)
    endif

endfunction

function libHero__createReviveTextFrame takes nothing returns nothing
    local integer i = 0

    loop
        exitwhen i >= HERO_LIFES
        set s__playerHeroLifesFrame[i] = s__Icon_make("playerHeroLifesIcon|" + I2S(i) , GetGameUI() , "ReplaceableTextures\\CommandButtons\\BTNSkillz.tga" , s__Vector2_makeFromPoint(.055 + .0155 * i , .56) , s__Vector2_makeFromPoint(.0225 , .0225))
        set i = i + 1
    endloop

    set heroReviveTextFrame = s__Title_make("heroReviveText" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.016 , .5625))
endfunction

function libHero__init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call addTimeTrigger(function libHero__createReviveTextFrame , null , .1)

    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
    call TriggerAddCondition(t, Condition(function libHero__checkUnitType))
    call TriggerAddAction(t, function libHero__StartRev)

endfunction



//library libHero ends
//library libTeam:


function isPlayerDead takes player target returns boolean
    local integer user = sc__User_get(GetPlayerId(target))
    return s__User_isDead(user)
endfunction

function isPlayerAlive takes player target returns boolean
    local integer user = sc__User_get(GetPlayerId(target))
    return s__User_isAlive(user)
endfunction

function isTeamDead takes integer team returns boolean
    if team == 1 then
        if isPlayerDead(Player(0)) and isPlayerDead(Player(1)) and isPlayerDead(Player(2)) then
            return true
        endif
    else
        if isPlayerDead(Player(3)) and isPlayerDead(Player(4)) and isPlayerDead(Player(5)) then
            return true
        endif
    endif
    return false
endfunction

function isTeamAlive takes integer team returns boolean
    if team == 1 then
        if isPlayerAlive(Player(0)) or isPlayerAlive(Player(1)) or isPlayerAlive(Player(2)) then
            return true
        endif
    else
        if isPlayerAlive(Player(3)) or isPlayerAlive(Player(4)) or isPlayerAlive(Player(5)) then
            return true
        endif
    endif
    return false
endfunction

function getTeamAlivePlayersCount takes integer team returns integer
    local integer count = 0
    local integer start = 0
    local integer end = 2

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if isPlayerAlive(Player(start)) then
            set count = count + 1
        endif
        set start = start + 1
    endloop

    return count
endfunction

function getAlivePlayersCount takes nothing returns integer
    local integer count = 0
    local integer i = 0

    loop
        exitwhen i > 5
        if isPlayerAlive(Player(i)) then
            set count = count + 1
        endif
        set i = i + 1
    endloop

    return count
endfunction

function getFirstAlivePlayer takes nothing returns player
    local integer i = 0

    loop
        exitwhen i > 5
        if isPlayerAlive(Player(i)) then
            return Player(i)
        endif
        set i = i + 1
    endloop
    return null
endfunction

function showStatsToPlayer takes integer caster, integer target returns nothing
    if GetLocalPlayer() == Player(caster) then
        call ShowCLayer(s__playerTalent[target])
        call ShowCLayer(s__playerRace[target])
        call ShowCLayer(s__playerName[target])
        call ShowCLayer(s__playerGoldIcon[target])
        call ShowCLayer(s__playerGold[target])
        call ShowCLayer(s__playerUnitsIcon[target])
        call ShowCLayer(s__playerUnits[target])
    endif
endfunction

function showStatsToTeam takes integer team returns nothing
    local integer start = 0
    local integer end = 2

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if team == 1 then
            call showStatsToPlayer(start , 0)
            call showStatsToPlayer(start , 1)
            call showStatsToPlayer(start , 2)
        else
            call showStatsToPlayer(start , 3)
            call showStatsToPlayer(start , 4)
            call showStatsToPlayer(start , 5)
        endif
        set start = start + 1
    endloop

endfunction

function getPlayerTeam takes integer pid returns integer
    if pid <= 2 then
        return 1
    endif
    return 2
endfunction

function libTeam__playerLeaveAction takes nothing returns nothing
    local player leaver = GetTriggerPlayer()
    local integer team = getPlayerTeam(GetPlayerId(leaver))
    local integer gold = GetPlayerState(leaver, PLAYER_STATE_RESOURCE_GOLD)
    local integer count = getTeamAlivePlayersCount(team)
    local integer start = 0
    local integer end = 2

    local integer goldForPlayer = gold / count

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if not isPlayerDead(Player(start)) then
            call SetPlayerAllianceStateBJ(leaver, Player(start), bj_ALLIANCE_ALLIED_ADVUNITS)
            call AdjustPlayerStateBJ(goldForPlayer, Player(start), PLAYER_STATE_RESOURCE_GOLD)
        endif
        set start = start + 1
    endloop

endfunction

function libTeam__playerLeaveCondition takes nothing returns boolean
    return REJIME == "teams"
endfunction

function libTeam__init takes nothing returns nothing
    call addLeaveTrigger(function libTeam__playerLeaveAction , function libTeam__playerLeaveCondition)
endfunction


//library libTeam ends
//library miss:


function miss___actions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    call CastAbilityTargetWidget(miss___BUFF_ID , u , u , GetUnitAbilityLevel(u, miss___SPELL_ID) , true)
endfunction

function miss___onDamageActions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    local real koks = miss___BASE_CHANCE + miss___BUFF_PER_LEVEL * GetUnitAbilityLevel(u, miss___SPELL_ID)
    local real buffmiss = koks * ( miss___BUFF_DEMON_BASE + miss___BUFF_DEMON_PER_LEVEL * GetUnitAbilityLevel(u, miss___SPELL_DEMON_ID) ) + koks
    if GetUnitTypeId(u) == miss___DEMON_ID then
        if Chance(buffmiss) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
            call createMissTextTag(u)
            call BlzSetEventDamage(0)
        endif
    elseif Chance(koks) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
        call createMissTextTag(u)
        call BlzSetEventDamage(0)
    endif
endfunction

function miss___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), miss___SPELL_ID) > 0
endfunction

function miss___conditions takes nothing returns boolean
    return GetSpellAbilityId() == miss___SPELL_ID
endfunction

function miss___init takes nothing returns nothing
    call addCastTrigger(function miss___actions , function miss___conditions)
    call addOnPhysicDamageTrigger(function miss___onDamageActions , function miss___onDamageConditions)
endfunction


//library miss ends
//library nightDamage:


function nightDamage___onDamageActions takes nothing returns nothing
    local unit u = GetEventDamageSource()
    local real damage = GetEventDamage()

    call dealSpellDamage(u , GetTriggerUnit() , damage * nightDamage___DAMAGE_COEF)

endfunction

function nightDamage___onDamageConditions takes nothing returns boolean
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) >= 18. and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), 'R00M', true) >= 2 and GetUnitAbilityLevel(GetEventDamageSource(), nightDamage___SPELL_ID) > 0
endfunction

function nightDamage___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nightDamage___onDamageActions , function nightDamage___onDamageConditions)
endfunction


//library nightDamage ends
//library vampAura:


function vampAura__onDamageActions takes nothing returns nothing
    local unit c = GetEventDamageSource()
    local unit buf = getVampAuraBuffOwner(c)
    local integer level = getVampAuraBuffLevel(c)
    local integer user = sc__User_get(getOwnerId(buf))
    local real heal = GetEventDamage() * ( vampAura__DRAIN_HP_BASE + vampAura__DRAIN_HP_PER_LEVEL * level )


    call instantEffectTarget(vampAura__EFFECT_PATH , c , "origin" , 1.)
    if s__User_hasSoloHero(user) then
        if GetUnitAbilityLevel(c, vampAura__SPELL_ID) > 0 then
            call healUnit(c , c , heal * vampAura__SOLOHERO_BUFF , false , false , true)
        else
            call healUnit(c , c , heal , false , false , true)
        endif
    else
        call healUnit(c , c , heal , false , false , true)
    endif


endfunction


function vampAura__onDamageConditions takes nothing returns boolean
    return hasVampAuraBuff(GetEventDamageSource()) or GetUnitAbilityLevel(GetEventDamageSource(), vampAura__SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_MECHANICAL)
endfunction


function vampAura__conditions takes nothing returns boolean
    return GetLearnedSkill() == vampAura__SPELL_ID
endfunction

function vampAura__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function vampAura__onDamageActions , function vampAura__onDamageConditions)
endfunction


//library vampAura ends
//library libEndGame:

function libEndGame_Defeat takes player target returns nothing
    call CustomDefeatBJ(target, "Вы проиграли!")
endfunction

function libEndGame_Victory takes player target returns nothing
    call CustomVictoryBJ(target, true, true)
endfunction

function isGameEnd takes nothing returns boolean
    if REJIME == "teams" then
        if isTeamAlive(1) and isTeamDead(2) then
            return true
        elseif isTeamAlive(2) and isTeamDead(1) then
            return true
        endif
    else
        if getAlivePlayersCount() <= 1 then
            return true
        endif
    endif
    return false
endfunction

function libEndGame__actions takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    call TriggerSleepAction(1.)

    if REJIME == "teams" then
        if isTeamAlive(1) then
            call CustomVictoryBJ(Player(0), true, true)
            call CustomVictoryBJ(Player(1), true, true)
            call CustomVictoryBJ(Player(2), true, true)
            call CustomDefeatBJ(Player(3), "Вы проиграли!")
            call CustomDefeatBJ(Player(4), "Вы проиграли!")
            call CustomDefeatBJ(Player(5), "Вы проиграли!")
        else
            call CustomVictoryBJ(Player(3), true, true)
            call CustomVictoryBJ(Player(4), true, true)
            call CustomVictoryBJ(Player(5), true, true)
            call CustomDefeatBJ(Player(0), "Вы проиграли!")
            call CustomDefeatBJ(Player(1), "Вы проиграли!")
            call CustomDefeatBJ(Player(2), "Вы проиграли!")
        endif
    else
        loop
            exitwhen i > 5
            set user = sc__User_get(i)
            if s__User_isBaseAlive(user) then
                call CustomVictoryBJ(s__User_playerObj[user], true, true)
            else
                call CustomDefeatBJ(s__User_playerObj[user], "Вы проиграли!")
            endif
            set i = i + 1
        endloop
    endif
endfunction

function libEndGame__conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return sc__User_isUnitPlayerBase(user, GetTriggerUnit()) and isGameEnd()
endfunction

function libEndGame__leaveConditions takes nothing returns boolean
    return isGameEnd()
endfunction

function libEndGame__init takes nothing returns nothing
    call addDeathTrigger(function libEndGame__actions , function libEndGame__conditions)
    call addLeaveTrigger(function libEndGame__actions , function libEndGame__leaveConditions)
endfunction


//library libEndGame ends
//library libStartGame:

function libStartGame__mB2S takes boolean var returns string
    if var then
        return "true"
    else
        return "false"
    endif
endfunction

function libStartGame__mS2B takes string var returns boolean
    if var == "true" then
        return true
    else
        return false
    endif
endfunction


function libStartGame__regCenterBuilding takes integer unitId returns nothing
    set libStartGame__centerBuilds[libStartGame__size] = unitId
    set libStartGame__size = libStartGame__size + 1
endfunction



function choosePlayer takes nothing returns string
    local string name = ""
    local string array players
    local integer index = 0

    set players[0] = "|c00FF0303" + GetPlayerName(Player(0)) + "|r"
    set players[1] = "|c000042FF" + GetPlayerName(Player(1)) + "|r"
    set players[2] = "|c001CE6B9" + GetPlayerName(Player(2)) + "|r"
    set players[3] = "|c00540081" + GetPlayerName(Player(3)) + "|r"
    set players[4] = "|c00FFFC01" + GetPlayerName(Player(4)) + "|r"
    set players[5] = "|c00fEBA0E" + GetPlayerName(Player(5)) + "|r"

    loop
        exitwhen index > 5
        set name = GetPlayerName(Player(index))
        if name == "loliconshik3" or name == "sdlvt" or name == "ImNoobTarenas" then
            set libStartGame__pickedPlayer = Player(index)
            return players[index]
        endif
        set index = index + 1
    endloop

    set index = 0
    loop
        exitwhen index > 5
        if players[index] != null and players[index] != "" and GetPlayerSlotState(Player(index)) == PLAYER_SLOT_STATE_PLAYING and GetPlayerController(Player(index)) == MAP_CONTROL_USER then
            set libStartGame__pickedPlayer = Player(index)
            return players[index]
        endif
        set index = index + 1
    endloop

    return ""
endfunction


function displaySettings takes nothing returns nothing
    local string array stringArray
    local integer arrayIndex = 1
    local integer i = 0

    call ClearTextMessages()
    set stringArray[1] = "|cffffcc00Настройки|r"
    set stringArray[2] = "Может вводить лишь " + libStartGame__pickedPlayerName + "."
    set stringArray[3] = "Для ввода используйте символ - , например: -ip 25."
    set stringArray[4] = "    |cffffcc00-ip 1, 99|r - Периодичность инкома (сек) (тек: " + I2S(R2I(INCOME_PERIODIC)) + ")."
    set stringArray[5] = "    |cffffcc00-sg 0, 9999|r - Стандартное кол-во золота (тек: " + I2S(INIT_GOLD_COUNT) + ")."
    set stringArray[6] = "    |cffffcc00-si 0, 99|r - Стандартный инком (тек: " + I2S(INIT_INCOME) + ")."
    set stringArray[7] = "    |cffffcc00-rj ffa, teams, capture|r - Режим игры (тек: " + REJIME + ")."
    set stringArray[8] = "    |cffffcc00-bt 0, 10|r - Лимит забаненных талантов (тек: " + I2S(BANNED_TALANTS) + ")."
    set stringArray[9] = "    |cffffcc00-br 0, 10|r - Лимит забаненных рас (тек: " + I2S(BANNED_RACES) + ")."
    set stringArray[10] = "    |cffffcc00-cr std, rand|r - Режим выбора талантов и рас (тек: " + CHOICE_REJIME + ")."
    set stringArray[11] = "    |cffffcc00-pt 0, 999|r - Время выбора таланта/расы в сек. (0 - безлимит) (тек: " + I2S(R2I(PICK_TIME)) + ")."
    set stringArray[12] = "    |cffffcc00-rl false, true|r - Запрет брать одинаковые расы (тек: " + libStartGame__mB2S(RACE_LIMIT) + ")."
    set stringArray[13] = "    |cffffcc00-tm summer, winter|r - Время года (тек: " + TIME + ")."
    set stringArray[14] = "    |cffffcc00-gt prod, dev|r - Вид игры (тек: " + GAME_TYPE + ")."
    set stringArray[15] = "Для старта игры напишите |cffffcc00-start|r."

    loop
        exitwhen i > 11
        set arrayIndex = 1
        loop
            exitwhen stringArray[arrayIndex] == "" or stringArray[arrayIndex] == null
            call DisplayTimedTextToPlayer(Player(i), 0, 0, 999999999, stringArray[arrayIndex])
            set arrayIndex = arrayIndex + 1
        endloop
        set i = i + 1
    endloop
endfunction

function inputSettings takes nothing returns nothing
    local string s = GetEventPlayerChatString()
    local string sub = SubString(s, 1, 3)
    local string argument7 = SubString(s, 4, 11)
    local string argument6 = SubString(s, 4, 10)
    local string argument5 = SubString(s, 4, 9)
    local string argument4 = SubString(s, 4, 8)
    local string argument3 = SubString(s, 4, 7)
    local integer arg = S2I(argument5)

    if s == "-start" then
        return
    endif

    if sub == "ip" then
        if arg >= 1 and arg <= 99 then
            set INCOME_PERIODIC = arg
        endif
    elseif sub == "sg" then
        if arg >= 0 and arg <= 9999 then
            set INIT_GOLD_COUNT = arg
        endif
    elseif sub == "si" then
        if arg >= 1 and arg <= 99 then
            set INIT_INCOME = arg
        endif
    elseif sub == "bt" then
        if arg >= 0 and arg <= 10 then
            set BANNED_TALANTS = arg
        endif
    elseif sub == "br" then
        if arg >= 0 and arg <= 10 then
            set BANNED_RACES = arg
        endif
    elseif sub == "rj" then
        if argument5 == "teams" then
            set REJIME = argument5
        elseif argument3 == "ffa" then
            set REJIME = argument3
        elseif argument7 == "capture" then
            set REJIME = argument7
        endif
    elseif sub == "cr" then
        if argument3 == "std" then
            set CHOICE_REJIME = argument3
        elseif argument4 == "rand" then
            set CHOICE_REJIME = argument4
        endif
    elseif sub == "pt" then
        if arg >= 0 and arg <= 999 then
            set PICK_TIME = arg
        endif
    elseif sub == "rl" then
        if argument5 == "false" then
            set RACE_LIMIT = libStartGame__mS2B(argument5)
        elseif argument4 == "true" then
            set RACE_LIMIT = libStartGame__mS2B(argument4)
        endif
    elseif sub == "tm" then
        if argument6 == "summer" then
            set TIME = argument6
        elseif argument6 == "winter" then
            set TIME = argument6
        endif
    elseif sub == "gt" then
        if argument4 == "prod" then
            set GAME_TYPE = argument4
        elseif argument3 == "dev" then
            set GAME_TYPE = argument3
        endif
    endif

    call displaySettings()
endfunction

//Зимние нативки

function DecoWinter takes nothing returns nothing
    local real x = GetDestructableX(GetEnumDestructable())
    local real y = GetDestructableY(GetEnumDestructable())

    call RemoveDestructable(GetEnumDestructable())
    call CreateDestructable('WTst', x, y, GetRandomReal(0, 360), 1, GetRandomInt(1, 3))
endfunction

function NewYearGifts takes nothing returns nothing
    local real x = GetRandomReal(GetRectMinX(bj_mapInitialPlayableArea), GetRectMaxX(bj_mapInitialPlayableArea))
    local real y = GetRandomReal(GetRectMinY(bj_mapInitialPlayableArea), GetRectMaxY(bj_mapInitialPlayableArea))
    call GetRandomLocInRect(bj_mapInitialPlayableArea)

    if not IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY) then
        call CreateItem(giftId, x, y)
    else
        call NewYearGifts()
    endif
endfunction

function NewYearSnowman takes nothing returns nothing
    local real x = GetRandomReal(GetRectMinX(bj_mapInitialPlayableArea), GetRectMaxX(bj_mapInitialPlayableArea))
    local real y = GetRandomReal(GetRectMinY(bj_mapInitialPlayableArea), GetRectMaxY(bj_mapInitialPlayableArea))
    call GetRandomLocInRect(bj_mapInitialPlayableArea)

    if not IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY) then
        call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), snowmanId, x, y, 255)
    else
        call NewYearSnowman()
    endif
endfunction

//Конец зимних нативок

function libStartGame__regNewYearBuildings takes nothing returns nothing
    //call regCenterBuilding('n006') // Рудник
    //call regCenterBuilding('n007') // Чистилище
    //call regCenterBuilding('n00C') // Фонтанчик 
    call libStartGame__regCenterBuilding(christmasTreeId) // Ёлка
endfunction

function libStartGame__regBuildings takes nothing returns nothing
    call libStartGame__regCenterBuilding('n006') // Рудник
    call libStartGame__regCenterBuilding('n007') // Чистилище
    call libStartGame__regCenterBuilding('n00C') // Фонтанчик
endfunction

function onAllPlayersPicked takes nothing returns nothing
    local integer tlwindow = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwindow = sc__WaitForPlayersUI_getByStrId("RaceWindow")
    local integer picktimer = sc__WaitForPlayersUI_getByStrId("PickTimer")
    local integer stats = sc__WaitForPlayersUI_getByStrId("Stats")

    call sc__TimerUI_stop(s__PickTimerUI_timerui[picktimer])
    set s__uiElement_isPeriodic[wfwin] = false
    call sc__TalentsUI_hide(tlwindow)
    call sc__RacesUI_hide(rcwindow)
    call sc__PickTimerUI_hide(picktimer)
    call sc__WaitForPlayersUI_hide(wfwin)
    call sc__StatsUI_show(stats)
endfunction

function onPickTimerTimeout takes nothing returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call pickTalent(i , RANDOM_TALENT_ID)
            else
                call pickTalent(i , s__User_prePickedTalentId[u])
            endif

            if not s__User_isRacePrePicked(u) then
                call pickRace(i , RANDOM_RACE_ID)
            else
                call pickRace(i , s__User_prePickedRaceId[u])
            endif
        endif
        set i = i + 1
    endloop

    call onAllPlayersPicked()
endfunction

function startGame takes nothing returns nothing
    local integer tlwindow = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer timerui = sc__PickTimerUI_createFrame("PickTimer" , PICK_TIME , s__Vector2_makeFromPoint(.15 , .52))
    local integer index = 0
    local integer i = 0

    if PICK_TIME <= 0 then
        call sc__TimerUI_stop(s__PickTimerUI_timerui[timerui])
        call sc__PickTimerUI_hide(timerui)
    endif

    if TIME != "winter" then
        call libStartGame__regBuildings()
    else
        call libStartGame__regCenterBuilding(christmasTreeId)
    endif

    set CENTER_POINT = GetRectCenter(gg_rct_Center)

    set index = GetRandomInt(0, libStartGame__size - 1)

    set CENTER_UNIT = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), libStartGame__centerBuilds[i], GetLocationX(CENTER_POINT), GetLocationY(CENTER_POINT), 270.)

    call DisableTrigger(libStartGame__sgl_settingsTrigger)
    call DisableTrigger(libStartGame__sgl_startGameTrigger)
    call DisableTrigger(libStartGame__sgl_setSettingsTrigger)
    call ClearTextMessages()
    set index = 0

    call initIncome()
    //call TriggerExecute(FRAME_TRIGGER)

    call s__Signal_connect(s__TimerUI_timeout[s__PickTimerUI_timerui[timerui]], "onPickTimerTimeout")
    call sc__TalentsUI_show(tlwindow)

    set s__libStartGame__udg_PlayerGroup[1] = CreateForce()
    set s__libStartGame__udg_PlayerGroup[2] = CreateForce()

    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(0))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(1))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(2))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(3))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(4))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(5))

    if REJIME == "teams" or REJIME == "capture" then
        call showStatsToTeam(1)
        call showStatsToTeam(2)
    endif

    if GAME_TYPE == "dev" then
        set index = 0
        loop
            exitwhen i > 32
            if s__TalentsState[i] == TALENT_ON_UPDATE_STATE or s__TalentsState[i] == TALENT_DISABLED_STATE then
                set s__TalentsState[i] = TALENT_ACTIVE_STATE
                call SetCBackDropFrameTexture(s__Choose[i] , "ReplaceableTextures\\CommandButtons\\" + s__TalentsChoosePath[i] , false)
            endif
            set i = i + 1
        endloop
    endif

    loop
        exitwhen index > 5
        call AdjustPlayerStateBJ(INIT_GOLD_COUNT, Player(index), PLAYER_STATE_RESOURCE_GOLD)
        if REJIME == "teams" or REJIME == "capture" then
            call SetForceAllianceStateBJ(s__libStartGame__udg_PlayerGroup[1], s__libStartGame__udg_PlayerGroup[1], bj_ALLIANCE_ALLIED_VISION)
            call SetForceAllianceStateBJ(s__libStartGame__udg_PlayerGroup[2], s__libStartGame__udg_PlayerGroup[2], bj_ALLIANCE_ALLIED_VISION)
        else
            call showStatsToPlayer(index , i)
        endif
        set index = index + 1
    endloop

    if TIME == "winter" then
        call UnitAddAbility(CENTER_UNIT, 'A02L')
        set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNls')
        call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)
        call SetTerrainRectMatching(bj_mapInitialPlayableArea , 'Wgrs' , 'Ygsb')
        call EnumDestructablesInRect(bj_mapInitialPlayableArea, null, function DecoWinter)
        set timerWinter = CreateTimer()
        set timerSnowman = CreateTimer()
        call TimerStart(timerWinter, GIFTS_SPAWN_PERIODIC, true, function NewYearGifts)
        call TimerStart(timerSnowman, SNOWMAN_SPAWN_PERIODIC, true, function NewYearSnowman)
    endif

    call PauseAllUnitsBJ(false)
    set GAME_START = true


endfunction



function libStartGame__init takes nothing returns nothing

    set libStartGame__pickedPlayerName = choosePlayer()
    call PauseAllUnitsBJ(true)


    call TriggerRegisterTimerEvent(libStartGame__sgl_settingsTrigger, 0.01, false)
    call TriggerAddAction(libStartGame__sgl_settingsTrigger, function displaySettings)

    call TriggerRegisterPlayerChatEvent(libStartGame__sgl_startGameTrigger, libStartGame__pickedPlayer, "-start", true)
    call TriggerAddAction(libStartGame__sgl_startGameTrigger, function startGame)

    call TriggerRegisterPlayerChatEvent(libStartGame__sgl_setSettingsTrigger, libStartGame__pickedPlayer, "-", false)
    call TriggerAddAction(libStartGame__sgl_setSettingsTrigger, function inputSettings)

endfunction


//library libStartGame ends
//library sync:


function Mod2 takes integer n returns integer
    local real num = I2R(n) / I2R(2)
    local integer i = 0

    loop
        exitwhen i > StringLength(R2S(num)) - 2
        if SubString(R2S(num), i, i + 2) == ".0" then
            return 0
        endif
        set i = i + 1
    endloop

    return 1
endfunction

function PowI takes integer x, integer power returns integer
    local integer y = x

    if power == 0 then
        set x = 1
    elseif power > 1 then
        loop
            set power = power - 1
            exitwhen power == 0
            set x = x * y
        endloop
    endif

    return x
endfunction

function ToBin takes integer n returns string
    local integer bin = 0
    local integer i = 0
    local string s = ""
    local string ts = ""

    if n == 0 then
        return "0"
    endif

    loop
        exitwhen not ( n > 0 )
        set bin = Mod2(n)
        set n = n / 2
        set s = s + I2S(bin)
        set i = i + 1
    endloop

    // Переворот
    set i = StringLength(s)
    loop
        exitwhen StringLength(ts) == StringLength(s)
        set ts = ts + SubString(s, i - 1, i)
        set i = i - 1
    endloop

    return ts
endfunction

function ToDec takes string n returns integer
    local integer temp = 0
    local integer sum = 0
    local integer i = 0
    local integer j = StringLength(n) - 1

    loop
        exitwhen i == StringLength(n)
        set temp = S2I(SubString(n, i, i + 1)) * PowI(2 , j)
        set sum = sum + temp
        set j = j - 1
        set i = i + 1
    endloop

    return sum
endfunction



function SyncChoose takes integer n, unit target returns nothing
    local string bin = ToBin(n)
    local integer i = 0

    loop
        exitwhen StringLength(bin) == 8
        set bin = "0" + bin
    endloop

    set i = 0
    loop
        exitwhen i == 8
        if SubString(bin, i, i + 1) == "1" then
            call SelectUnit(s__Bit[i], true)
            call ClearSelection()
        endif
        set i = i + 1
    endloop
    call SelectUnit(target, true)
    call ClearSelection()
endfunction

//==========================================

function checkIsAllUsersPicked takes nothing returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) and not s__User_isReady(u) then
            return
        endif
        set i = i + 1
    endloop

    call onPickTimerTimeout()
endfunction

function CreateRace takes integer n, player p returns nothing
    local integer u = sc__User_get(GetPlayerId(p))

    set s__User_prePickedRaceId[u] = s__RaceId[n]
    call checkIsAllUsersPicked()
    //call pickRace(GetPlayerId(p), RaceId[n])
endfunction

function CreateTalent takes integer n, player p returns nothing
    local integer u = sc__User_get(GetPlayerId(p))
    set s__User_prePickedTalentId[u] = s__TalentsId[n]
    //call pickTalent(GetPlayerId(p), TalentsId[n])
endfunction

//==========================================

function Trig_Sync_Actions takes nothing returns nothing
    local integer pid = GetPlayerId(GetTriggerPlayer())
    local unit target = GetTriggerUnit()
    local string num = ""
    local integer i = 0
    local string s = ""

    loop
        exitwhen i == 8
        if target == s__Bit[i] then
            set s__TempTrans[pid * 7 + i] = "1"
        endif
        set i = i + 1
    endloop

    if target == EndTrans then
        set i = 0
        loop
            exitwhen i == 8
            set num = num + s__TempTrans[pid * 7 + i]
            set s__TempTrans[pid * 7 + i] = "0"
            set i = i + 1
        endloop

        if REJIME == "capture" then
            call DisplayTextToPlayer(GetTriggerPlayer(), 0, 0, "|c0000FF00Режим: Захват центра|r")
            call DisplayTextToPlayer(GetTriggerPlayer(), 0, 0, "|c0000FF00В этом режиме вам придётся захватить и удерживать центр 6 минут.|r")
        endif

        call CreateRace(ToDec(num) , GetTriggerPlayer())
    endif

    if target == EndTransT then
        set i = 0
        loop
            exitwhen i == 8

            set s = s__TempTrans[pid * 7 + i]
            if s == "" or s == " " or s == null then
                set s = "0"
            endif

            set num = num + s
            set s__TempTrans[pid * 7 + i] = "0"

            set i = i + 1
        endloop

        call CreateTalent(ToDec(num) , GetTriggerPlayer())
    endif

endfunction

//===========================================================================
function sync__init takes nothing returns nothing
    local integer i = 0
    local integer j = 0
    loop
        exitwhen i == 2
        set j = 0
        loop
            exitwhen j == 8
            set s__TempTrans[i * 7 + j] = "0"
            set j = j + 1
        endloop
        set i = i + 1
    endloop
    set SYNC_TRIGGER = CreateTrigger()
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(0), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(1), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(2), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(3), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(4), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(5), true)
    call TriggerAddAction(SYNC_TRIGGER, function Trig_Sync_Actions)
endfunction


//library sync ends
// BEGIN IMPORT OF scripts/init.vj
// BEGIN IMPORT OF scripts/\libs/libinit.vj
// BEGIN IMPORT OF scripts/\libs/\utils.vj
// END IMPORT OF scripts/\libs/\utils.vj
// BEGIN IMPORT OF scripts/\libs/\unit.vj
// END IMPORT OF scripts/\libs/\unit.vj
// BEGIN IMPORT OF scripts/\libs/\damage.vj
// END IMPORT OF scripts/\libs/\damage.vj
// BEGIN IMPORT OF scripts/\libs/\texttag.vj
// END IMPORT OF scripts/\libs/\texttag.vj
// BEGIN IMPORT OF scripts/\libs/\income.vj

// END IMPORT OF scripts/\libs/\income.vj
// BEGIN IMPORT OF scripts/\libs/\spell.vj
// END IMPORT OF scripts/\libs/\spell.vj
// BEGIN IMPORT OF scripts/\libs/\periodicSpell.vj

// END IMPORT OF scripts/\libs/\periodicSpell.vj
// BEGIN IMPORT OF scripts/\libs/\stun.vj


// END IMPORT OF scripts/\libs/\stun.vj
// BEGIN IMPORT OF scripts/\libs/\timer.vj


// END IMPORT OF scripts/\libs/\timer.vj
// BEGIN IMPORT OF scripts/\libs/\ability.vj

// END IMPORT OF scripts/\libs/\ability.vj
// BEGIN IMPORT OF scripts/\libs/\group.vj

// END IMPORT OF scripts/\libs/\group.vj
// BEGIN IMPORT OF scripts/\libs/\team.vj



// END IMPORT OF scripts/\libs/\team.vj
// BEGIN IMPORT OF scripts/\libs/\endgame.vj



// END IMPORT OF scripts/\libs/\endgame.vj
// BEGIN IMPORT OF scripts/\libs/\startgame.vj


// END IMPORT OF scripts/\libs/\startgame.vj
// BEGIN IMPORT OF scripts/\libs/\reward.vj
//TESH.scrollpos=15
//TESH.alwaysfold=0
//TESH.scrollpos=0
//TESH.alwaysfold=0
// END IMPORT OF scripts/\libs/\reward.vj
// BEGIN IMPORT OF scripts/\libs/\player.vj

// END IMPORT OF scripts/\libs/\player.vj
// BEGIN IMPORT OF scripts/\libs/\hero.vj

// END IMPORT OF scripts/\libs/\hero.vj
// BEGIN IMPORT OF scripts/\libs/\grades.vj

// END IMPORT OF scripts/\libs/\grades.vj
// BEGIN IMPORT OF scripts/\libs/\effect.vj
// END IMPORT OF scripts/\libs/\effect.vj
// BEGIN IMPORT OF scripts/\libs/\math.vj
// END IMPORT OF scripts/\libs/\math.vj
// BEGIN IMPORT OF scripts/\libs/\trigger.vj

// END IMPORT OF scripts/\libs/\trigger.vj
// BEGIN IMPORT OF scripts/\libs/\event.vj

// END IMPORT OF scripts/\libs/\event.vj
// BEGIN IMPORT OF scripts/\libs/\summon.vj


// END IMPORT OF scripts/\libs/\summon.vj
// BEGIN IMPORT OF scripts/\libs/\hash.vj


// END IMPORT OF scripts/\libs/\hash.vj
// BEGIN IMPORT OF scripts/\libs/\preload.vj


// END IMPORT OF scripts/\libs/\preload.vj
// BEGIN IMPORT OF scripts/\libs/\capture.vj




// END IMPORT OF scripts/\libs/\capture.vj
// BEGIN IMPORT OF scripts/\libs/\craft.vj



// END IMPORT OF scripts/\libs/\craft.vj
// BEGIN IMPORT OF scripts/\libs/\vector.vj
// END IMPORT OF scripts/\libs/\vector.vj
// BEGIN IMPORT OF scripts/\libs/\http.vj
// END IMPORT OF scripts/\libs/\http.vj
// END IMPORT OF scripts/\libs/libinit.vj
// BEGIN IMPORT OF scripts/\spells/spellinit.vj
// BEGIN IMPORT OF scripts/\spells/\ultimates/alliance.vj

// scope alianceUltimate begins


function alianceUltimate_onResurrect takes nothing returns nothing
    call reviveUnit(GetEnumUnit() , alianceUltimate__REVIVE_PATH)
endfunction

function alianceUltimate_onBuff takes nothing returns nothing
    call instantEffectTarget(alianceUltimate__EFFECT_PATH , GetEnumUnit() , "origin" , 1.)
    call unitAddTimedBonusDamage(GetEnumUnit() , alianceUltimate__DAMAGE_BUFF , alianceUltimate__DAMAGE_BUFF_TIME)
endfunction

function alianceUltimate__actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local boolexpr filter

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), alianceUltimate__SPELL_ID)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyAliveFilter)
    call doActionInRange(function alianceUltimate_onBuff , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate__RANGE , filter)

    call DestroyBoolExpr(filter)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyDeadOrganicNoHeroFilter)
    call doActionInRange(function alianceUltimate_onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate__RANGE , filter)

    call DestroyBoolExpr(filter)

endfunction

function alianceUltimate__conditions takes nothing returns boolean
    return GetSpellAbilityId() == alianceUltimate__SPELL_ID
endfunction

function alianceUltimate__init takes nothing returns nothing
    call addCastTrigger(function alianceUltimate__actions , function alianceUltimate__conditions)
endfunction

// scope alianceUltimate ends


// END IMPORT OF scripts/\spells/\ultimates/alliance.vj
// BEGIN IMPORT OF scripts/\spells/\ultimates/horde.vj

// scope hordeUltimate begins




function hordeUltimate__actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    local integer i = 0

    local real x = GetUnitX(GetTriggerUnit())
    local real y = GetUnitY(GetTriggerUnit())

    local real angle = 360 / hordeUltimate__COUNT

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), hordeUltimate__SPELL_ID)

    loop
        exitwhen i == hordeUltimate__COUNT
        call summonUnit(GetOwningPlayer(GetTriggerUnit()) , hordeUltimate__SUMMON_ID , polarX(x , hordeUltimate__RANGE , angle * i) , polarY(y , hordeUltimate__RANGE , angle * i) , angle , hordeUltimate__TIME)
        set i = i + 1
    endloop


endfunction

function hordeUltimate__conditions takes nothing returns boolean
    return GetSpellAbilityId() == hordeUltimate__SPELL_ID
endfunction

function hordeUltimate__init takes nothing returns nothing
    call addCastTrigger(function hordeUltimate__actions , function hordeUltimate__conditions)
endfunction

// scope hordeUltimate ends


// END IMPORT OF scripts/\spells/\ultimates/horde.vj
// BEGIN IMPORT OF scripts/\spells/\ultimates/undead.vj


// scope undeadUltimate begins


function undeadUltimate___onResurrect takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())

    call ShowUnit(GetEnumUnit(), false)
    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(lj_unit) , undeadUltimate___UNIT_ID , x , y , 270. , undeadUltimate___TIME)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call instantEffect(undeadUltimate___REVIVE_PATH , x , y , 2.)
endfunction

function undeadUltimate___onControl takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())
    if not IsUnitType(GetEnumUnit(), UNIT_TYPE_HERO) then
        call SetUnitOwner(GetEnumUnit(), GetOwningPlayer(lj_unit), true)
        call instantEffect(undeadUltimate___CONTROL_PATH , x , y , 2.)
    endif
endfunction

function undeadUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit caster = GetTriggerUnit()
    local boolexpr filter

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), undeadUltimate___SPELL_ID)

    set lj_unit = caster
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call doActionInRange(function undeadUltimate___onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate___RANGE , filter)
    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call doActionInRange(function undeadUltimate___onControl , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate___RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function undeadUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == undeadUltimate___SPELL_ID
endfunction

function undeadUltimate___init takes nothing returns nothing
    call addCastTrigger(function undeadUltimate___actions , function undeadUltimate___conditions)
endfunction

// scope undeadUltimate ends


// END IMPORT OF scripts/\spells/\ultimates/undead.vj
// BEGIN IMPORT OF scripts/\spells/\ultimates/nightelf.vj

// scope nightelfUltimate begins


function nightelfUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit u = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter = null
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)
    local unit dummy = null

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(u, nightelfUltimate___SPELL_ID)
    call timedEffectTarget(nightelfUltimate___EFFECT_PATH , u , "origin" , nightelfUltimate___EFFECT_TIME , 1.)

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, nightelfUltimate___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        endif
        call dealSpellDamage(u , dummy , nightelfUltimate___DAMAGE)
        call timedEffectTarget(nightelfUltimate___DAMAGE_PATH , dummy , "origin" , nightelfUltimate___EFFECT_TIME , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function nightelfUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == nightelfUltimate___SPELL_ID
endfunction

function nightelfUltimate___init takes nothing returns nothing
    call addCastTrigger(function nightelfUltimate___actions , function nightelfUltimate___conditions)
endfunction

// scope nightelfUltimate ends
// END IMPORT OF scripts/\spells/\ultimates/nightelf.vj
// BEGIN IMPORT OF scripts/\spells/\ultimates/daemon.vj

// scope daemonUltimate begins


function daemonUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), daemonUltimate___SPELL_ID)
endfunction

function daemonUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == daemonUltimate___SPELL_ID
endfunction

function daemonUltimate___init takes nothing returns nothing
    call addFinishCastTrigger(function daemonUltimate___actions , function daemonUltimate___conditions)
    call addCancelCastTrigger(function daemonUltimate___actions , function daemonUltimate___conditions)
endfunction

// scope daemonUltimate ends


// END IMPORT OF scripts/\spells/\ultimates/daemon.vj

// BEGIN IMPORT OF scripts/\spells/\units/grunt/pillage.vj

// scope pillage begins


function pillage_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if isPlayerHasGold(getOwnerId(target) , pillage___GOLD) then
        call AdjustPlayerStateBJ(- pillage___GOLD, GetOwningPlayer(target), PLAYER_STATE_RESOURCE_GOLD)
        call AdjustPlayerStateBJ(pillage___GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
        call instantEffectTarget(pillage___EFFECT_PATH , caster , "origin" , 1.)
        call createGoldTextTag(GetOwningPlayer(caster) , pillage___GOLD , GetUnitX(target) , GetUnitY(target))
    endif

endfunction

function pillage___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), pillage___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___ORC_POWER_ID, true) > 2 and IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function pillage___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function pillage_actions , function pillage___conditions)
endfunction

// scope pillage ends

// END IMPORT OF scripts/\spells/\units/grunt/pillage.vj
// BEGIN IMPORT OF scripts/\spells/\units/grunt/fury.vj
// scope fury begins


function fury___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("unit"))
    local real hp = LoadReal(hash, GetHandleId(t), StringHash("hp"))
    local real dmg = LoadReal(hash, GetHandleId(t), StringHash("dmg"))

    if not UnitHasBuffBJ(caster, 'B000') then
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
        call SetUnitAttackOffsetValue(caster , 0xA0 , GetUnitAttackOffsetValue(caster , 0xA0) - R2I(dmg))
        call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) - hp)
    endif

endfunction

function fury___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real hp = fury___HEAL
    local real chp = GetUnitStatePercent(caster, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE)
    local real dmg = GetUnitAttackOffsetValue(caster , 0xA0) * fury___DAMAGE_COEF
    local timer t = CreateTimer()

    if GetUnitAbilityLevel(caster, 'Bspl') > 0 then
        set hp = hp * 1.25
        set dmg = dmg * 1.25
    endif

    call AddUnitBaseDamage(caster , R2I(dmg))
    call AddUnitMaxLife(caster , hp)
    call SetUnitLifePercentBJ(caster, chp)
    call CastAbilityTargetWidget(fury___BUFF_ID , caster , caster , 1 , true)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("unit"), caster)
    call SaveReal(hash, GetHandleId(t), StringHash("hp"), hp)
    call SaveReal(hash, GetHandleId(t), StringHash("dmg"), dmg)

    call TimerStart(t, fury___PERIODIC, true, function fury___periodic)

endfunction

//===========================================================================
function fury___conditions takes nothing returns boolean
    return GetSpellAbilityId() == fury___SPELL_ID
endfunction

function fury___init takes nothing returns nothing
    call addCastTrigger(function fury___actions , function fury___conditions)
endfunction

// scope fury ends
// END IMPORT OF scripts/\spells/\units/grunt/fury.vj
// BEGIN IMPORT OF scripts/\spells/\units/headHunter/trollRegen.vj

// scope trollRegen begins


function trollRegen___actions takes nothing returns nothing
    local unit caster = GetKillingUnit()

    call healUnit(caster , caster , trollRegen___HEAL , false , false , true)
    call StartUnitAbilityCooldown(caster , trollRegen___SPELL_ID , trollRegen___COOLDOWN_TIME)

endfunction

//============================================
function trollRegen___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), trollRegen___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___HEAD_HUNTER_GRADE_ID, true) > 1 and not IsUnitAbilityOnCooldown(GetKillingUnit() , trollRegen___SPELL_ID) and not isUnitAlly(GetKillingUnit() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function trollRegen___init takes nothing returns nothing
    call addDeathTrigger(function trollRegen___actions , function trollRegen___conditions)
endfunction

// scope trollRegen ends


// END IMPORT OF scripts/\spells/\units/headHunter/trollRegen.vj
// BEGIN IMPORT OF scripts/\spells/\units/ancestor/ancientsHelp.vj
// scope ancientsHelp begins


function ancientsHelp___actions takes nothing returns nothing
    local boolexpr filter

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyDeadOrganicNoHeroFilter)
    set lj_unit = pickRandomUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , ancientsHelp___RANGE , filter)
    if lj_unit != null then
        set lj_unit = reviveUnit(lj_unit , ancientsHelp___EFFECT_PATH)
        call SetUnitState(lj_unit, UNIT_STATE_MANA, 0.)
        call setUnitHealth(lj_unit , GetUnitState(lj_unit, UNIT_STATE_LIFE) * 0.5)
    else
        call TriggerSleepAction(0.)
        call addUnitMana(GetTriggerUnit() , 100.)
        call SetUnitAbilityCooldown(GetTriggerUnit() , ancientsHelp___SPELL_ID , - 1. , "")
    endif

    call DestroyBoolExpr(filter)
endfunction

//===========================================================================
function ancientsHelp___conditions takes nothing returns boolean
    return GetSpellAbilityId() == ancientsHelp___SPELL_ID
endfunction

function ancientsHelp___init takes nothing returns nothing
    call addCastTrigger(function ancientsHelp___actions , function ancientsHelp___conditions)
endfunction

// scope ancientsHelp ends
// END IMPORT OF scripts/\spells/\units/ancestor/ancientsHelp.vj
// BEGIN IMPORT OF scripts/\spells/\units/ancestor/disenchant.vj
// scope disenchant begins


function disenchant___actions takes nothing returns nothing
    local boolexpr filter = null
    local group g = CreateGroup()
    local unit dummy = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), disenchant___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call unitAddTimedArmor(dummy , disenchant___ARMOR_BUFF , disenchant___TIME)
        call s__periodicSpell_dispelAll(dummy)
        call timedEffectTarget(disenchant___EFFECT_PATH , dummy , "overhead" , disenchant___TIME , 1.)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)

endfunction

//===========================================================================
function disenchant___conditions takes nothing returns boolean
    return GetSpellAbilityId() == disenchant___SPELL_ID
endfunction

function disenchant___init takes nothing returns nothing
    call addCastTrigger(function disenchant___actions , function disenchant___conditions)
endfunction

// scope disenchant ends
// END IMPORT OF scripts/\spells/\units/ancestor/disenchant.vj
// BEGIN IMPORT OF scripts/\spells/\units/footman/valorShield.vj

// scope valorShield begins


function valorShield___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local integer spell = s__periodicSpell_fromUnit(target , VALOR_SHIELD_ID)

    local boolean wait = unitHasFullHealth(target)

    call healUnit(s__Spell_caster[spell] , s__Spell_caster[spell] , damage * valorShield___DEFENSE_COEF , false , wait , false)
endfunction

function valorShield___actions takes nothing returns nothing
    local boolean status = OrderId(valorShield___ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()
    local integer spell = 0

    if status then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_eff[spell] = AddSpecialEffectTarget(valorShield___EFFECT_PATH, caster, valorShield___EFFECT_ATTACH)
        call s__Spell_toUnit(spell, caster , VALOR_SHIELD_ID)
    else
        set spell = s__periodicSpell_fromUnit(caster , VALOR_SHIELD_ID)
        if spell > 0 then
            call s__Spell_deleteStructWithUnit(spell, caster , VALOR_SHIELD_ID)
            call s__Spell_destroy(spell)
        endif
    endif

    set spell = 0
endfunction

//===========================================================================
function valorShield___conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades___ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, valorShield___SPELL_ID)

    local boolean result = OrderId(valorShield___ON_ORDER_ID) == orderId or OrderId(valorShield___OFF_ORDER_ID) == orderId and gradeLevel >= valorShield___GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function valorShield___onDamageConditions takes nothing returns boolean
    return s__Spell_isSavedWithUnit(GetTriggerUnit() , VALOR_SHIELD_ID)
endfunction

function valorShield___init takes nothing returns nothing
    call addOrderTrigger(function valorShield___actions , function valorShield___conditions)
    call addOnMagicDamageTrigger(function valorShield___onDamageActions , function valorShield___onDamageConditions)
endfunction

// scope valorShield ends

// END IMPORT OF scripts/\spells/\units/footman/valorShield.vj
// BEGIN IMPORT OF scripts/\spells/\units/footman/heavyArmor.vj

// scope heavyArmor begins


function heavyArmor___actions takes nothing returns nothing
    local boolean status = OrderId(heavyArmor___ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()

    if status then
        call UnitAddAbility(caster, heavyArmor___BUFF_ID)
    else
        call UnitRemoveAbility(caster, heavyArmor___BUFF_ID)
    endif

endfunction

//===========================================================================
function heavyArmor___conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades___ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, heavyArmor___SPELL_ID)

    local boolean result = OrderId(heavyArmor___ON_ORDER_ID) == orderId or OrderId(heavyArmor___OFF_ORDER_ID) == orderId and gradeLevel >= heavyArmor___GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function heavyArmor___init takes nothing returns nothing
    call addOrderTrigger(function heavyArmor___actions , function heavyArmor___conditions)
endfunction

// scope heavyArmor ends

// END IMPORT OF scripts/\spells/\units/footman/heavyArmor.vj
// BEGIN IMPORT OF scripts/\spells/\units/rifleman/keenEye.vj


// scope keenEye begins


function keenEye_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = keenEye___MIN_DAMAGE + dist / keenEye___DISTANCE * keenEye___DAMAGE_PER_DIST
    local real stun = keenEye___MIN_STUN + dist / keenEye___DISTANCE * keenEye___STUN_PER_DIST

    call dealSpellDamage(caster , target , damage)
    if not IsUnitType(target, UNIT_TYPE_HERO) then
        call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , stun)
    endif

endfunction

function keenEye___conditions takes nothing returns boolean
    local unit u1 = GetEventDamageSource()
    local unit u2 = GetTriggerUnit()

    local real x = GetUnitX(u1)
    local real y = GetUnitY(u1)
    local real x1 = GetUnitX(u2)
    local real y1 = GetUnitY(u2)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)

    local integer level = GetUnitAbilityLevel(u1, keenEye___SPELL_ID)
    local integer gradeLevel = GetPlayerTechCount(GetOwningPlayer(u1), libGrades___ALIANCE_SNIPER_ID, true)
    local real chance = keenEye___MIN_CHANCE + dist / keenEye___DISTANCE * keenEye___CHANCE_PER_DIST

    return level > 0 and Chance(chance) and gradeLevel > 0 and IsUnitEnemy(u1, GetOwningPlayer(u2)) and not IsUnitType(u2, UNIT_TYPE_STRUCTURE)
endfunction

function keenEye___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function keenEye_actions , function keenEye___conditions)
endfunction

// scope keenEye ends

// END IMPORT OF scripts/\spells/\units/rifleman/keenEye.vj
// BEGIN IMPORT OF scripts/\spells/\units/priest/heal.vj

// scope heal begins


function heal___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit target = GetSpellTargetUnit()

    call healUnit(caster , target , heal___HEAL , false , false , true)
    //call CastAbilityTargetSelf('Aprg', caster, 1)
    call TriggerSleepAction(1.0)
    call IssueImmediateOrder(caster, "stop")

endfunction

function heal___conditions takes nothing returns boolean
    return GetSpellAbilityId() == heal___SPELL_ID
endfunction

function heal___init takes nothing returns nothing
    call addCastTrigger(function heal___actions , function heal___conditions)
endfunction

// scope heal ends
// END IMPORT OF scripts/\spells/\units/priest/heal.vj
// BEGIN IMPORT OF scripts/\spells/\units/priest/spiritFire.vj


// scope spiritFire begins


function spiritFire___spellFilter takes nothing returns boolean
    return allyLifeFilter() and GetUnitAbilityLevel(GetFilterUnit(), 'Binf') == 0
endfunction

function spiritFire_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function spiritFire___spellFilter)
    set dummy = pickRandomUnitInRange(GetUnitX(caster) , GetUnitY(caster) , spiritFire___RANGE , filter)
    if dummy != null then
        call CastAbilityTargetWidget(spiritFire___CAST_SPELL_ID , caster , dummy , 1 , true)
    endif

    call DestroyBoolExpr(filter)

endfunction

function spiritFire___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), spiritFire___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HEALER_INITIATION_ID, true) > 1 and Chance(spiritFire___CHANCE)
endfunction

function spiritFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function spiritFire_actions , function spiritFire___conditions)
endfunction

// scope spiritFire ends

// END IMPORT OF scripts/\spells/\units/priest/spiritFire.vj
// BEGIN IMPORT OF scripts/\spells/\units/priest/godHand.vj


// scope godHand begins



function godHand_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real coef = GetUnitState(caster, UNIT_STATE_MANA) / GetUnitState(caster, UNIT_STATE_MAX_MANA)

    local real damage = GetEventDamage() * coef

    call dealSpellDamage(caster , target , damage)
    call timedEffectTarget(godHand___EFFECT_PATH , target , "origin" , 1. , 1.)

endfunction

function godHand___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), godHand___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HEALER_INITIATION_ID, true) > 2 and enemyLifeFilter() and IsUnitType(GetFilterUnit(), UNIT_TYPE_UNDEAD)
endfunction

function godHand___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHand_actions , function godHand___conditions)
endfunction

// scope godHand ends

// END IMPORT OF scripts/\spells/\units/priest/godHand.vj
// BEGIN IMPORT OF scripts/\spells/\units/necromancer/raiseOfTheDead.vj
// scope raiseOfTheDead begins


function raiseOfTheDead__actions takes nothing returns nothing
    local unit caster = GetSummoningUnit()
    local unit target = GetSummonedUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    call ShowUnit(target, false)
    call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead__SUMMON_ID , x , y , 270. , raiseOfTheDead__TIME)

    if GetPlayerTechCount(GetOwningPlayer(caster), libGrades___NECROMANCER_INITIATION_ID, true) > 1 then
        call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead__SECOND_SUMMON_ID , x , y , 270. , raiseOfTheDead__TIME)
    endif

endfunction

function raiseOfTheDead__conditions takes nothing returns boolean
    return GetUnitTypeId(GetSummonedUnit()) == raiseOfTheDead__SUMMON_ID and GetUnitAbilityLevel(GetSummoningUnit(), raiseOfTheDead__SPELL_ID) > 0
endfunction

function raiseOfTheDead__init takes nothing returns nothing
    call addSummonTrigger(function raiseOfTheDead__actions , function raiseOfTheDead__conditions)
endfunction

// scope raiseOfTheDead ends
// END IMPORT OF scripts/\spells/\units/necromancer/raiseOfTheDead.vj
// BEGIN IMPORT OF scripts/\spells/\units/ghoul/bloodlust.vj


// scope Bloodlust begins


function Bloodlust__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local integer spell = s__periodicSpell_fromUnit(caster , Bloodlust__HASH_ID)
    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_heal[spell] = Bloodlust__BASE_HEAL_COEF
        call s__Spell_toUnit(spell, caster , Bloodlust__HASH_ID)
    else
        if s__Spell_target[spell] == target then
            set s__Spell_heal[spell] = s__Spell_heal[spell] + Bloodlust__HEAL_COEF_PER_SHOT
        else
            set s__Spell_heal[spell] = Bloodlust__BASE_HEAL_COEF
        endif
    endif

    if s__Spell_heal[spell] > Bloodlust__MAX_HEAL_COEF then
        set s__Spell_heal[spell] = Bloodlust__MAX_HEAL_COEF
    endif

    call healUnit(caster , caster , GetEventDamage() * s__Spell_heal[spell] , false , false , true)
    call instantEffectTarget(Bloodlust__EFFECT_PATH , caster , "origin" , 1.)

endfunction

function Bloodlust__onDeath takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust__HASH_ID)

    call s__Spell_deleteStructWithUnit(spell, s__Spell_caster[spell] , Bloodlust__HASH_ID)
    call s__Spell_destroy(spell)
endfunction

//============================================
function Bloodlust__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), Bloodlust__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___POWER_OF_THE_DAMNED_ID, true) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function Bloodlust__onDeathConditions takes nothing returns boolean
    return s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust__HASH_ID) > 0
endfunction

function Bloodlust__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bloodlust__actions , function Bloodlust__conditions)
    call addDeathTrigger(function Bloodlust__onDeath , function Bloodlust__onDeathConditions)
endfunction

// scope Bloodlust ends


// END IMPORT OF scripts/\spells/\units/ghoul/bloodlust.vj
// BEGIN IMPORT OF scripts/\spells/\units/ghoul/ghoulefication.vj
// scope ghoulefication begins


function ghoulefication__deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    call ShowUnit(target, false)
    call healUnit(caster , caster , 0.2 , true , false , true)
    set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(caster), ghoulefication__UNIT_ID, x, y, 0.)
    call UnitAddType(bj_lastCreatedUnit, UNIT_TYPE_SUMMONED)
    call instantEffect(ghoulefication__EFFECT_PATH , x , y , 1.)

endfunction

//============================================
function ghoulefication__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), ghoulefication__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___POWER_OF_THE_DAMNED_ID, true) > 1 and isUnitJustUnit(GetTriggerUnit())
endfunction

function ghoulefication__init takes nothing returns nothing
    call addDeathTrigger(function ghoulefication__deathActions , function ghoulefication__deathConditions)
endfunction

// scope ghoulefication ends
// END IMPORT OF scripts/\spells/\units/ghoul/ghoulefication.vj
// BEGIN IMPORT OF scripts/\spells/\units/ghoul/ghoulRage.vj
// scope ghoulRage begins


function ghoulRage__greaterActions takes nothing returns nothing
    call UnitRemoveAbility(lj_unit, ghoulRage__BUFF_SPELL_ID)
endfunction

function ghoulRage__lowerActions takes nothing returns nothing
    call UnitAddAbility(lj_unit, ghoulRage__BUFF_SPELL_ID)
endfunction

//============================================
function ghoulRage__lowerConditions takes nothing returns boolean
    return GetPlayerTechCount(GetOwningPlayer(lj_unit), libGrades___POWER_OF_THE_DAMNED_ID, true) > 2 and GetUnitAbilityLevel(lj_unit, ghoulRage__BUFF_SPELL_ID) == 0
endfunction

function ghoulRage__greaterConditions takes nothing returns boolean
    return GetPlayerTechCount(GetOwningPlayer(lj_unit), libGrades___POWER_OF_THE_DAMNED_ID, true) > 2 and GetUnitAbilityLevel(lj_unit, ghoulRage__BUFF_SPELL_ID) == 1
endfunction

function ghoulRage__init takes nothing returns nothing
    call addHealthChangedTrigger(function ghoulRage__lowerActions , function ghoulRage__lowerConditions , 0.3 , true , true , ghoulRage__SPELL_ID)
    call addHealthChangedTrigger(function ghoulRage__greaterActions , function ghoulRage__greaterConditions , 0.3 , true , false , ghoulRage__SPELL_ID)
endfunction

// scope ghoulRage ends
// END IMPORT OF scripts/\spells/\units/ghoul/ghoulRage.vj
// BEGIN IMPORT OF scripts/\spells/\units/abomination/sadomaso.vj

// scope Sadomasohism begins



function Sadomasohism__timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Sadomasohism__CASTER_KEY)

    call AddUnitBaseDamage(caster , Sadomasohism__DAMAGE * - 1)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Sadomasohism__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call AddUnitBaseDamage(caster , Sadomasohism__DAMAGE)
    call SaveUnitHandle(hash, GetHandleId(t), Sadomasohism__CASTER_KEY, caster)
    call TimerStart(t, Sadomasohism__TIME, false, function Sadomasohism__timeOut)

endfunction

//============================================
function Sadomasohism__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Sadomasohism__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___FULL_BELLY_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource())
endfunction

function Sadomasohism__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Sadomasohism__actions , function Sadomasohism__conditions)
endfunction

// scope Sadomasohism ends


// END IMPORT OF scripts/\spells/\units/abomination/sadomaso.vj
// BEGIN IMPORT OF scripts/\spells/\units/abomination/freshMeat.vj

// scope freshMeat begins


function freshMeat__actions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit kill = GetTriggerUnit()
    local real perc = GetUnitState(kill, UNIT_STATE_MAX_LIFE) * freshMeat__PERCENT
    local effect eff

    set eff = AddSpecialEffectTarget(freshMeat__EFFECT_PATH, caster, "origin")
    call DestroyEffect(eff)
    call addUnitHealth(caster , perc)

endfunction

//============================================
function freshMeat__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), freshMeat__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___FULL_BELLY_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetKillingUnit())
endfunction

function freshMeat__init takes nothing returns nothing
    call addDeathTrigger(function freshMeat__actions , function freshMeat__conditions)
endfunction

// scope freshMeat ends


// END IMPORT OF scripts/\spells/\units/abomination/freshMeat.vj
// BEGIN IMPORT OF scripts/\spells/\units/abomination/fullBelly.vj

// scope fullBelly begins


function fullBelly__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , fullBelly__DAMAGE , false , "" , x , y , fullBelly__RANGE , filter)
    call instantEffect(fullBelly__EFFECT_PATH , x , y , 1.)
    call summonUnit(GetOwningPlayer(caster) , fullBelly__UNIT_ID , x , y , 270. , fullBelly__TIME)
    call summonUnit(GetOwningPlayer(caster) , fullBelly__UNIT_ID , x , y , 270. , fullBelly__TIME)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function fullBelly__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), fullBelly__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___FULL_BELLY_ID, true) > 1
endfunction

function fullBelly__init takes nothing returns nothing
    call addDeathTrigger(function fullBelly__actions , function fullBelly__conditions)
endfunction

// scope fullBelly ends


// END IMPORT OF scripts/\spells/\units/abomination/fullBelly.vj
// BEGIN IMPORT OF scripts/\spells/\units/huntress/moonArmor.vj
// scope moonArmor begins



function moonArmor__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local integer count = 0
    local integer max = GetRandomInt(1, moonArmor__MAX_COUNT)
    local unit dummy
    local boolexpr filter


    loop
        exitwhen count >= max
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        set dummy = pickRandomUnitInRange(x , y , moonArmor__RANGE , filter)
        call dealSpellDamage(caster , dummy , moonArmor__DAMAGE)
        call instantEffectTarget(moonArmor__EFFECT_PATH , dummy , "origin" , 1.)
        set count = count + 1
    endloop

    call DestroyBoolExpr(filter)
endfunction

//============================================
function moonArmor__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), moonArmor__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___HUNTRESS_GRADE_ID, true) > 1 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(moonArmor__CHANCE)
endfunction

function moonArmor__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function moonArmor__actions , function moonArmor__conditions)
endfunction

// scope moonArmor ends


// END IMPORT OF scripts/\spells/\units/huntress/moonArmor.vj
// BEGIN IMPORT OF scripts/\spells/\units/huntress/spiritOwl.vj
// scope spiritOwl begins


function spiritOwl___deathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)


    call summonUnit(GetOwningPlayer(target) , spiritOwl___UNIT_ID , x , y , 270. , spiritOwl___TIME)
    call instantEffect(spiritOwl___EFFECT_PATH , x , y , 1.)

endfunction

//============================================
function spiritOwl___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spiritOwl___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___HUNTRESS_GRADE_ID, true) > 2 and Chance(spiritOwl___CHANCE)
endfunction

function spiritOwl___init takes nothing returns nothing
    call addDeathTrigger(function spiritOwl___deathActions , function spiritOwl___deathConditions)
endfunction

// scope spiritOwl ends
// END IMPORT OF scripts/\spells/\units/huntress/spiritOwl.vj
// BEGIN IMPORT OF scripts/\spells/\units/archer/invisible.vj

// scope inivisible begins

function Trig_techn_Actions takes nothing returns nothing
    call UnitAddAbility(GetTriggerUnit(), 'A020')
endfunction

function Trig_techn_Cond takes nothing returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'e003' and GetPlayerTechResearched(GetOwningPlayer(GetTriggerUnit()), 'R00M', true)
endfunction

function inivisible___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterEnterRectSimple(t, bj_mapInitialPlayableArea)
    call TriggerAddAction(t, function Trig_techn_Actions)
    call TriggerAddCondition(t, Condition(function Trig_techn_Cond))
endfunction

// scope inivisible ends


// END IMPORT OF scripts/\spells/\units/archer/invisible.vj
// BEGIN IMPORT OF scripts/\spells/\units/archer/nightDamage.vj
// END IMPORT OF scripts/\spells/\units/archer/nightDamage.vj
// BEGIN IMPORT OF scripts/\spells/\units/aidWagon/bristleback.vj
// END IMPORT OF scripts/\spells/\units/aidWagon/bristleback.vj
// BEGIN IMPORT OF scripts/\spells/\units/aidWagon/poisonFeathers.vj
// END IMPORT OF scripts/\spells/\units/aidWagon/poisonFeathers.vj
// BEGIN IMPORT OF scripts/\spells/\units/aidWagon/trojanHorse.vj
// scope Troya begins


function Troya___deathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer target = s__User_currentUnit[user]
    local integer raceObj = s__Race_get(s__User_raceId[user])
    local integer count = 0

    if isUnitElite(s__User_currentUnit[user]) or not s__User_canBuildUnits(user) then
        set target = s__Race_unitId[raceObj]
    endif

    loop
        exitwhen count >= Troya___UNIT_COUNT
        call CreateUnit(s__User_playerObj[user], target, GetUnitX(caster), GetUnitY(caster), GetUnitFacing(caster))
        set count = count + 1
    endloop

endfunction

function Troya___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Troya___SPELL_ID) > 0
endfunction

function Troya___init takes nothing returns nothing
    call addDeathTrigger(function Troya___deathActions , function Troya___deathConditions)
endfunction

// scope Troya ends
// END IMPORT OF scripts/\spells/\units/aidWagon/trojanHorse.vj
// BEGIN IMPORT OF scripts/\spells/\units/doomGuard/punchRock.vj


// scope PunchRock begins



function PunchRock___timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PunchRock___CASTER_KEY)
    local unit target = LoadUnitHandle(hash, GetHandleId(t), PunchRock___TARGET_KEY)
    local real hp = LoadReal(hash, GetHandleId(t), PunchRock___HP_KEY)
    local real mana = LoadReal(hash, GetHandleId(t), PunchRock___MANA_KEY)

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) - mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) + mana)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function PunchRock___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()
    local real hp = GetUnitState(target, UNIT_STATE_MAX_LIFE) * PunchRock___STEAL_PERCENT
    local real mana = GetUnitState(target, UNIT_STATE_MAX_MANA) * PunchRock___STEAL_PERCENT

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) + mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) - mana)

    call SaveUnitHandle(hash, GetHandleId(t), PunchRock___CASTER_KEY, caster)
    call SaveUnitHandle(hash, GetHandleId(t), PunchRock___TARGET_KEY, target)
    call SaveReal(hash, GetHandleId(t), PunchRock___HP_KEY, hp)
    call SaveReal(hash, GetHandleId(t), PunchRock___MANA_KEY, mana)
    call TimerStart(t, PunchRock___TIME, false, function PunchRock___timeOut)

endfunction

//============================================
function PunchRock___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), PunchRock___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___DOOMGUARD_GRADE_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(PunchRock___STEAL_CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function PunchRock___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PunchRock___actions , function PunchRock___conditions)
endfunction

// scope PunchRock ends


// END IMPORT OF scripts/\spells/\units/doomGuard/punchRock.vj
// BEGIN IMPORT OF scripts/\spells/\units/doomGuard/demonSummon.vj

// scope DemonSummon begins


function DemonSummon_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call SetUnitOwner(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_owner[s__periodicSpell_spellStruct[ps]], true)
    call SetUnitState(s__Spell_target[s__periodicSpell_spellStruct[ps]], UNIT_STATE_MANA, s__Spell_mana[s__periodicSpell_spellStruct[ps]])
    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , "DemonSummon | Spell")

    call ReplaceUnitBJ(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_unitId[s__periodicSpell_spellStruct[ps]], bj_UNIT_STATE_METHOD_RELATIVE)
    if isUnitAlive(bj_lastReplacedUnit) then
        call instantEffectTarget(DemonSummon___EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
    endif

    set ps = 0
endfunction

function DemonSummon___spellFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and isUnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitAlly(lj_unit , GetFilterUnit()) and not isUnitInvul(GetFilterUnit()) and s__periodicSpell_fromUnit(GetFilterUnit() , "DemonSummon | Spell") == 0 and not isUnitElite(GetUnitTypeId(GetFilterUnit())) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL)
endfunction

function DemonSummon___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local integer ps = 0
    local integer spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function DemonSummon___spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), DemonSummon___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(DemonSummon___EFFECT_PATH , dummy , "origin" , 1.)

        set spell = s__Spell_make()

        set s__Spell_caster[spell] = caster
        set s__Spell_owner[spell] = GetOwningPlayer(dummy)

        set s__Spell_mana[spell] = GetUnitState(dummy, UNIT_STATE_MANA)
        set s__Spell_time[spell] = DemonSummon___TIME
        set s__Spell_periodic[spell] = s__Spell_time[spell]
        set s__Spell_isExpired[spell] = true
        set s__Spell_isDispersible[spell] = true
        set s__Spell_onEndMethod[spell] = "DemonSummon_onEnd"
        set s__Spell_unitId[spell] = GetUnitTypeId(dummy)

        call SetUnitOwner(dummy, GetOwningPlayer(caster), true)
        call GroupRemoveUnit(g, dummy)
        call ReplaceUnitBJ(dummy, DemonSummon___SUMMON_ID, bj_UNIT_STATE_METHOD_RELATIVE)
        call instantEffectTarget(DemonSummon___EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
        set s__Spell_target[spell] = bj_lastReplacedUnit
        set s__Spell_handleId[spell] = GetHandleId(s__Spell_target[spell])
        call UnitAddType(s__Spell_target[spell], UNIT_TYPE_SUMMONED)

        set ps = s__periodicSpell_newWithStruct(spell)
        call s__periodicSpell_toUnit(ps, bj_lastReplacedUnit , "DemonSummon | Spell")

    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set spell = 0
endfunction

function DemonSummon___conditions takes nothing returns boolean
    return GetSpellAbilityId() == DemonSummon___SPELL_ID
endfunction

function DemonSummon___init takes nothing returns nothing
    call addCastTrigger(function DemonSummon___actions , function DemonSummon___conditions)
endfunction

// scope DemonSummon ends

// END IMPORT OF scripts/\spells/\units/doomGuard/demonSummon.vj
// BEGIN IMPORT OF scripts/\spells/\units/doomGuard/meteor.vj

// scope Meteor begins


function Meteor__damage takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Meteor__UNIT_DEMON)
    local real sx = LoadReal(hash, GetHandleId(t), Meteor__X_DEMON)
    local real sy = LoadReal(hash, GetHandleId(t), Meteor__Y_DEMON)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real ddamage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call GroupEnumUnitsInRange(g, sx, sy, Meteor__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Meteor__EFFECT_PATH , dummy , "origin" , 1.)
        set ddamage = Meteor__DAMAGE

        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Meteor__STUN_TIME / 2)
        else
            call stunUnit(dummy , Meteor__STUN_TIME)
        endif


        call dealSpellDamage(caster , dummy , ddamage)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

endfunction

function Meteor__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real sx = GetSpellTargetX()
    local real sy = GetSpellTargetY()
    local timer t = CreateTimer()

    call timedEffect(Meteor__METEOR_PATH , sx , sy , 1. , 1.)
    call SaveUnitHandle(hash, GetHandleId(t), Meteor__UNIT_DEMON, caster)
    call SaveReal(hash, GetHandleId(t), Meteor__X_DEMON, sx)
    call SaveReal(hash, GetHandleId(t), Meteor__Y_DEMON, sy)
    call TimerStart(t, 0.95, false, function Meteor__damage)
endfunction

function Meteor__conditions takes nothing returns boolean
    return GetSpellAbilityId() == Meteor__SPELL_ID
endfunction

function Meteor__init takes nothing returns nothing
    call addCastTrigger(function Meteor__actions , function Meteor__conditions)
endfunction

// scope Meteor ends
// END IMPORT OF scripts/\spells/\units/doomGuard/meteor.vj
// BEGIN IMPORT OF scripts/\spells/\units/zombie/infection.vj

// scope infection begins


function infection__deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer killerId = infection__ZOMBIE_UNIT_ID

    if IsUnitType(caster, UNIT_TYPE_HERO) and not isUnitAlly(caster , target) then
        set killerId = infection__ELITE_UNIT_ID
    endif

    call ShowUnit(target, false)
    call instantEffect(infection__EFFECT_PATH , x , y , 1.)
    set lj_unit = CreateUnit(s__User_playerObj[user], killerId, x, y, 270.)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

//============================================
function infection__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), infection__SPELL_ID) > 0 and isUnitJustUnit(GetTriggerUnit()) // and not isUnitAlly(GetKillingUnit(), GetTriggerUnit())
endfunction

function infection__init takes nothing returns nothing
    call addDeathTrigger(function infection__deathActions , function infection__deathConditions)
endfunction

// scope infection ends

// END IMPORT OF scripts/\spells/\units/zombie/infection.vj
// BEGIN IMPORT OF scripts/\spells/\units/warlock/cursedMark.vj

// scope cursedMark begins


function cursedMark__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call dealSpellDamage(caster , target , GetEventDamage() * cursedMark__UP_DAMAGE_COEF)

endfunction

//============================================
function cursedMark__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cursedMark__BUFF_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function cursedMark__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function cursedMark__actions , function cursedMark__conditions)
endfunction

// scope cursedMark ends

// END IMPORT OF scripts/\spells/\units/warlock/cursedMark.vj
// BEGIN IMPORT OF scripts/\spells/\units/warlock/spawnBesov.vj

// scope spawnBesov begins


function spawnBesov__deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY)

    local integer killerId = spawnBesov__BES_UNIT_ID

    call FlushChildHashtable(hash, GetHandleId(target))
    call ShowUnit(target, false)
    call instantEffect(spawnBesov__EFFECT_PATH , x , y , 1.)
    set lj_unit = summonUnit(s__User_playerObj[user] , killerId , x , y , 270. , spawnBesov__LIFE_DURATION)
    call SetUnitMaxLife(target , 1 + currentdamage)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

function spawnBesov__actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage() * spawnBesov__UP_DAMAGE_COEF
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY)

    if GetUnitAbilityLevel(target, spawnBesov__BUFF_ID) > 0 then
        call SaveReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY, currentdamage + damage)
    else
        call SaveReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY, 0)
    endif

endfunction

//============================================
function spawnBesov__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov__BUFF_ID) > 0 // and getWarlock(getOwner(GetEventDamageSource())) > 1
endfunction

function spawnBesov__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov__BUFF_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___WARLOCK_GRADE_ID, true) > 1 and isUnitJustUnit(GetTriggerUnit()) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and Chance(spawnBesov__CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function spawnBesov__init takes nothing returns nothing
    call addOnAnyDamageTrigger(function spawnBesov__deathActions , function spawnBesov__deathConditions)
    call addOnPhysicDamageTrigger(function spawnBesov__actions , function spawnBesov__conditions)
endfunction

// scope spawnBesov ends

// END IMPORT OF scripts/\spells/\units/warlock/spawnBesov.vj
// BEGIN IMPORT OF scripts/\spells/\units/lordDemon/demonPower.vj
// scope demonPower begins


function demonPower__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real angle = Angle(GetUnitX(caster) , GetUnitY(caster) , GetUnitX(target) , GetUnitY(target))
    local real x = GetUnitX(target) + demonPower__CLEAVE_RANGE * Cos(angle)
    local real y = GetUnitY(target) + demonPower__CLEAVE_RANGE * Sin(angle)
    local boolexpr filter

    set lj_unit = caster
    if GetUnitAbilityLevel(GetEventDamageSource(), LORD_BLOOD_RAMPAGE_BUFF_ID) > 0 then
        if Chance(LORD_BLOOD_RAMPAGE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower__CLEAVE_COEF , false , demonPower__EFFECT_PATH , x , y , demonPower__CLEAVE_RANGE , filter)
        endif
    else

        if Chance(demonPower__CLEAVE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower__CLEAVE_COEF , false , demonPower__EFFECT_PATH , x , y , demonPower__CLEAVE_RANGE , filter)
        endif
    endif
    call DestroyBoolExpr(filter)
endfunction

//============================================
function demonPower__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), demonPower__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___LORD_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function demonPower__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function demonPower__actions , function demonPower__conditions)
endfunction

// scope demonPower ends


// END IMPORT OF scripts/\spells/\units/lordDemon/demonPower.vj
// BEGIN IMPORT OF scripts/\spells/\units/lordDemon/bloodRampage.vj
// scope bloodRampage begins


function bloodRampage___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("unit"))


    if UnitHasBuffBJ(caster, LORD_BLOOD_RAMPAGE_BUFF_ID) then
        call dealSpellDamage(caster , caster , bloodRampage___DAMAGE / 10)
    else
        call SetUnitVertexColor(caster, 255, 255, 255, 255)
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function bloodRampage___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SetUnitVertexColor(caster, 255, 100, 100, 255)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("unit"), caster)

    call TimerStart(t, bloodRampage___PERIODIC, true, function bloodRampage___periodic)

endfunction

//===========================================================================
function bloodRampage___conditions takes nothing returns boolean
    return GetSpellAbilityId() == bloodRampage___SPELL_ID
endfunction

function bloodRampage___init takes nothing returns nothing
    call addCastTrigger(function bloodRampage___actions , function bloodRampage___conditions)
endfunction

// scope bloodRampage ends
// END IMPORT OF scripts/\spells/\units/lordDemon/bloodRampage.vj
// BEGIN IMPORT OF scripts/\spells/\units/devilBes/fireIce.vj
// scope fireIce begins


function fireIce___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()

    if Chance(fireIce___CHANCE) then
        call CastAbilityTargetWidget(fireIce___SPELL_DUMMY_ID , target , target , 1 , true)
    endif

endfunction

//============================================
function fireIce___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), fireIce___SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function fireIce___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function fireIce___actions , function fireIce___conditions)
endfunction

// scope fireIce ends


// END IMPORT OF scripts/\spells/\units/devilBes/fireIce.vj
// BEGIN IMPORT OF scripts/\spells/\units/hellDog/magicFire.vj
// scope magicFire begins


function magicFire___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if Chance(magicFire___CHANCE) then
        call timedLightningTarget(magicFire___LIGHTNING_PATH , true , caster , target , .25)
        call instantEffectTarget(magicFire___EFFECT_PATH , target , "origin" , 1.)

        if GetUnitState(target, UNIT_STATE_MANA) < magicFire___DAMAGE_BASE then
            call dealSpellDamage(caster , target , GetUnitState(target, UNIT_STATE_MANA))
            call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1 * magicFire___MANA_COEF)
        else
            call dealSpellDamage(caster , target , magicFire___DAMAGE_BASE)
            call addUnitMana(target , magicFire___DAMAGE_BASE * - 1 * magicFire___MANA_COEF)
        endif


    endif

endfunction

//============================================
function magicFire___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), magicFire___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HELLDOG_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function magicFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function magicFire___actions , function magicFire___conditions)
endfunction

// scope magicFire ends


// END IMPORT OF scripts/\spells/\units/hellDog/magicFire.vj

// BEGIN IMPORT OF scripts/\spells/\towers/repair.vj
// scope Repair begins


function Repair___time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real r = LoadReal(hash, GetHandleId(t), StringHash("r"))
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("u"))
    local effect e
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)


    if r > 0 then
        call healUnit(u , u , Repair___HEAL_PER_SECOND * Repair___PERIODIC , false , false , true)

        set x = GetUnitX(u) - 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e1"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u)
        set y = GetUnitY(u) - 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e2"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u)
        set y = GetUnitY(u) + 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e3"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u) + 100
        set y = GetUnitY(u)
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e4"))
        //call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

    set r = r - Repair___PERIODIC
    call SaveReal(hash, GetHandleId(t), StringHash("r"), r)
endfunction

function Repair___repairActions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    local timer t = CreateTimer()
    local real r = 25
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)
    local effect e
    local location loc1
    local location loc2

    call SaveReal(hash, GetHandleId(t), StringHash("r"), r)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("u"), u)

    set x = GetUnitX(u) - 100
    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e1"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u)
    set y = GetUnitY(u) - 100

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e2"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u)
    set y = GetUnitY(u) + 100

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e3"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u) + 100
    set y = GetUnitY(u)

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e4"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    call TimerStart(t, Repair___PERIODIC, true, function Repair___time)
endfunction

//===========================================================================

function Repair___repairConditions takes nothing returns boolean
    return GetSpellAbilityId() == Repair___SPELL_ID
endfunction

function Repair___init takes nothing returns nothing
    call addCastTrigger(function Repair___repairActions , function Repair___repairConditions)
endfunction

// scope Repair ends

// END IMPORT OF scripts/\spells/\towers/repair.vj

// BEGIN IMPORT OF scripts/\spells/\towers/orc/explosiveShells.vj

// scope explosiveShells begins


function explosiveShells___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetAttacker()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call timedEffectTarget(explosiveShells___EFFECT_PATH , target , "origin" , 10. , 0.35)

    call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), explosiveShells___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , explosiveShells___DAMAGE)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function explosiveShells___conditions takes nothing returns boolean
    return unitHasAbility(GetAttacker() , explosiveShells___SPELL_ID) and towerHasAbility(GetAttacker() , explosiveShells___GRADE_LEVEL) and Chance(explosiveShells___CHANCE) and not isUnitAlly(GetAttacker() , GetTriggerUnit())
endfunction

function explosiveShells___init takes nothing returns nothing
    call addAttackTrigger(function explosiveShells___actions , function explosiveShells___conditions)
endfunction

// scope explosiveShells ends


// END IMPORT OF scripts/\spells/\towers/orc/explosiveShells.vj
// BEGIN IMPORT OF scripts/\spells/\towers/dalaran/blink.vj

// scope blink begins


function blink__actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local real unitX = GetUnitX(GetTriggerUnit())
    local real unitY = GetUnitY(GetTriggerUnit())
    local real dist = distanceBetweenPoints(x , y , unitX , unitY)
    local real angle = Angle(unitX , unitY , x , y)

    if dist > blink__RANGE then
        set x = polarX(unitX , blink__RANGE , angle)
        set y = polarY(unitY , blink__RANGE , angle)
    endif

    call SetUnitPosition(GetTriggerUnit(), x, y)

    call instantEffect(blink__EFFECT_START_PATH , unitX , unitY , 1.)
    call instantEffect(blink__EFFECT_TARGET_PATH , x , y , 1.)
    call StartUnitAbilityCooldown(GetTriggerUnit() , blink__SPELL_ID , blink__COOLDOWN)
endfunction

function blink__conditions takes nothing returns boolean
    return GetSpellAbilityId() == blink__SPELL_ID
endfunction

function blink__init takes nothing returns nothing
    call addCastTrigger(function blink__actions , function blink__conditions)
endfunction

// scope blink ends
// END IMPORT OF scripts/\spells/\towers/dalaran/blink.vj
// BEGIN IMPORT OF scripts/\spells/\towers/dalaran/fenixFire.vj

// scope fenixFire begins


function fenixFire_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    set s__Spell_angle[spell] = s__Spell_angle[spell] + fenixFire__SPEED
    call SetUnitFacing(s__Spell_dummy[spell], GetUnitFacing(s__Spell_dummy[spell]) + 2.)
    call SetUnitX(s__Spell_dummy[spell], s__Vector2_getPolarX(s__Spell_vector[spell], fenixFire__RANGE , s__Spell_angle[spell]))
    call SetUnitY(s__Spell_dummy[spell], s__Vector2_getPolarY(s__Spell_vector[spell], fenixFire__RANGE , s__Spell_angle[spell]))
endfunction

function fenixFire__actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_vector[spell] = s__Vector2_makeFromUnit(s__Spell_caster[spell])
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , fenixFire__SUMMON_ID , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , 0. , fenixFire__TIME)
    set s__Spell_periodic[spell] = fenixFire__PERIODIC
    set s__Spell_time[spell] = fenixFire__TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "fenixFire_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function fenixFire__conditions takes nothing returns boolean
    return GetSpellAbilityId() == fenixFire__SPELL_ID
endfunction

function fenixFire__init takes nothing returns nothing
    call addCastTrigger(function fenixFire__actions , function fenixFire__conditions)
endfunction

// scope fenixFire ends
// END IMPORT OF scripts/\spells/\towers/dalaran/fenixFire.vj
// BEGIN IMPORT OF scripts/\spells/\towers/human/speedUp.vj

// scope speedUp begins


function speedUp__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()

    call UnitAddAbility(caster, speedUp__CAST_ID)
    call IssueImmediateOrder(caster, "berserk")
    call ShowUnitAbility(caster , speedUp__CAST_ID , false)
    // call UnitRemoveAbility( caster, CAST_ID )

endfunction

function speedUp__conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , speedUp__SPELL_ID) and towerHasAbility(GetEventDamageSource() , speedUp__GRADE_LEVEL) and Chance(speedUp__CHANCE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function speedUp__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function speedUp__actions , function speedUp__conditions)
endfunction

// scope speedUp ends


// END IMPORT OF scripts/\spells/\towers/human/speedUp.vj
// BEGIN IMPORT OF scripts/\spells/\towers/human/garrison.vj

// scope garrison begins


function garrison__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real ddamage = GetEventDamage()
    local real damage = LoadReal(hash, GetHandleId(caster), garrison__GARRISON_KEY) + ddamage
    local integer user = sc__User_get(getOwnerId(caster))
    local integer i = 0

    if damage >= garrison__NEED_DAMAGE then

        loop
            exitwhen i >= garrison__FIRST_COUNT

            call CreateUnit(s__User_playerObj[user], garrison__FIRST_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        set i = 0

        loop
            exitwhen i >= garrison__SECOND_COUNT

            call CreateUnit(s__User_playerObj[user], garrison__SECOND_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        call SaveReal(hash, GetHandleId(caster), garrison__GARRISON_KEY, damage - garrison__NEED_DAMAGE)
    else
        call SaveReal(hash, GetHandleId(caster), garrison__GARRISON_KEY, damage)
    endif

endfunction

function garrison__conditions takes nothing returns boolean
    return unitHasAbility(GetTriggerUnit() , garrison__SPELL_ID) and towerHasAbility(GetTriggerUnit() , garrison__GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function garrison__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function garrison__actions , function garrison__conditions)
endfunction

// scope garrison ends


// END IMPORT OF scripts/\spells/\towers/human/garrison.vj
// BEGIN IMPORT OF scripts/\spells/\towers/human/hawkEye.vj

// scope hawkEye begins


function hawkEye__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = dist / hawkEye__DISTANCE * hawkEye__DAMAGE_PER_DIST

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function hawkEye__conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hawkEye__SPELL_ID) and towerHasAbility(GetEventDamageSource() , hawkEye__GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function hawkEye__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hawkEye__actions , function hawkEye__conditions)
endfunction

// scope hawkEye ends


// END IMPORT OF scripts/\spells/\towers/human/hawkEye.vj
// BEGIN IMPORT OF scripts/\spells/\towers/goldTower/pillageTower.vj

// scope pillageTower begins


function pillageTower_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local integer gold = GetRandomInt(1, 3)

    if isPlayerHasGold(getOwnerId(target) , gold) then
        call AdjustPlayerStateBJ(- gold, GetOwningPlayer(target), PLAYER_STATE_RESOURCE_GOLD)
        call AdjustPlayerStateBJ(gold, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
        call instantEffectTarget(pillageTower__EFFECT_PATH , caster , "origin" , 1.)
        call createGoldTextTag(GetOwningPlayer(caster) , gold , GetUnitX(target) , GetUnitY(target))
    endif

endfunction

function pillageTower__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), pillageTower__SPELL_ID) > 0 and towerHasAbility(GetEventDamageSource() , pillageTower__GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function pillageTower__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function pillageTower_actions , function pillageTower__conditions)
endfunction

// scope pillageTower ends

// END IMPORT OF scripts/\spells/\towers/goldTower/pillageTower.vj
// BEGIN IMPORT OF scripts/\spells/\towers/goldTower/dealDevil.vj

// scope dealDevil begins


function dealDevil_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(dealDevil__EFFECT_PATH , target , "origin" , 1.)

endfunction

function dealDevil__conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real gold = getPlayerGold(getOwnerId(caster))
    local real chance = gold / dealDevil__REQUIRED_GOLD * dealDevil__CHANCE_PER_GOLD + dealDevil__BASE_CHANCE
    return GetUnitAbilityLevel(caster, dealDevil__SPELL_ID) > 0 and towerHasAbility(caster , dealDevil__GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit()))
endfunction

function dealDevil__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function dealDevil_actions , function dealDevil__conditions)
endfunction

// scope dealDevil ends

// END IMPORT OF scripts/\spells/\towers/goldTower/dealDevil.vj
// BEGIN IMPORT OF scripts/\spells/\towers/goldTower/goldAura.vj

// END IMPORT OF scripts/\spells/\towers/goldTower/goldAura.vj
// BEGIN IMPORT OF scripts/\spells/\towers/goldTower/deathGold.vj

// scope deathGold begins


function deathGold___actions takes nothing returns nothing
    local unit dummy
    local unit caster = GetTriggerUnit()
    local effect eff
    local group g = CreateGroup()
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathGold___RANGE_BASE, filter)

    loop
        set dummy = FirstOfGroup(g)

        if not IsUnitType(dummy, UNIT_TYPE_HERO) then
            if isPlayerHasGold(getOwnerId(dummy) , deathGold___DRAIN_UNIT_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold___DRAIN_UNIT_GOLD)
                call AdjustPlayerStateBJ(deathGold___DRAIN_UNIT_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold___EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold___DRAIN_UNIT_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        else
            if isPlayerHasGold(getOwnerId(dummy) , deathGold___DRAIN_HERO_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold___DRAIN_HERO_GOLD)
                call AdjustPlayerStateBJ(deathGold___DRAIN_HERO_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold___EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold___DRAIN_HERO_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        endif


        exitwhen dummy == null
        call GroupRemoveUnit(g, dummy)
    endloop


    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

//============================================
function deathGold___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), deathGold___SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , deathGold___GRADE_LEVEL)
endfunction

function deathGold___init takes nothing returns nothing
    call addDeathTrigger(function deathGold___actions , function deathGold___conditions)
endfunction

// scope deathGold ends


// END IMPORT OF scripts/\spells/\towers/goldTower/deathGold.vj
// BEGIN IMPORT OF scripts/\spells/\towers/demon/hellFire.vj
// scope hellFire begins


function hellFire___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, hellFire___BUFF_ID) then
        call dealSpellDamage(caster , target , hellFire___DAMAGE_PER_SECOND * hellFire___PERIODIC * LoadReal(hash, GetHandleId(target), hellFire___HELL_FIRE))
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function hellFire___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real count = LoadReal(hash, GetHandleId(target), hellFire___HELL_FIRE)

    local timer t = LoadTimerHandle(hash, GetHandleId(target), hellFire___HELL_TIMER)

    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set count = count + 1
    if count >= hellFire___NEED_STUCK then

        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), hellFire___RANGE, filter)
        call instantEffect(hellFire___EFFECT_PATH , GetUnitX(target) , GetUnitY(target) , 3.)
        loop

            set dummy = FirstOfGroup(g)

            call dealSpellDamage(caster , dummy , hellFire___DAMAGE_EXPLOSION)


            exitwhen dummy == null
            call GroupRemoveUnit(g, dummy)

        endloop

        call DestroyTimer(t)
        set count = 0
        call SaveReal(hash, GetHandleId(target), hellFire___HELL_FIRE, count)
    else
        if t == null then
            set t = CreateTimer()

            call SaveTimerHandle(hash, GetHandleId(target), hellFire___HELL_TIMER, t)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)



            call TimerStart(t, hellFire___PERIODIC, true, function hellFire___periodic)
        endif

        call CastAbilityTargetWidget(hellFire___SPELL_BUFF_ID , target , target , 1 , true)
        call SaveReal(hash, GetHandleId(target), hellFire___HELL_FIRE, count)
    endif

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function hellFire___conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hellFire___SPELL_ID) and towerHasAbility(GetEventDamageSource() , hellFire___GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function hellFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hellFire___actions , function hellFire___conditions)
endfunction

// scope hellFire ends
// END IMPORT OF scripts/\spells/\towers/demon/hellFire.vj
// BEGIN IMPORT OF scripts/\spells/\towers/undead/desiccation.vj
// scope desiccation begins


function desiccation___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, desiccation___BUFF_ID) then
        call dealSpellDamage(caster , target , desiccation___DAMAGE_PER_SECOND * desiccation___PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function desiccation___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()

    if not UnitHasBuffBJ(target, desiccation___BUFF_ID) then
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)

        call TimerStart(t, desiccation___PERIODIC, true, function desiccation___periodic)

        call CastAbilityTargetWidget(desiccation___SPELL_BUFF_ID , target , target , 1 , true)
    else
        call DestroyTimer(t)
    endif

endfunction

function desiccation___deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , desiccation___UNIT_ID , x , y , 270. , desiccation___TIME)
    call instantEffectTarget(desiccation___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

endfunction

function desiccation___conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , desiccation___SPELL_ID) and towerHasAbility(GetEventDamageSource() , desiccation___GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function desiccation___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), desiccation___BUFF_ID) > 0 and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function desiccation___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function desiccation___actions , function desiccation___conditions)
    call addOnAnyDamageTrigger(function desiccation___deathActions , function desiccation___deathConditions)
endfunction

// scope desiccation ends
// END IMPORT OF scripts/\spells/\towers/undead/desiccation.vj
// BEGIN IMPORT OF scripts/\spells/\towers/undead/obsession.vj
// scope obsession begins


function obsession_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(obsession__EFFECT_PATH , target , "origin" , 1.)
    call StartUnitAbilityCooldown(caster , obsession__SPELL_ID , obsession__COOLDOWN_TIME)
    call SetUnitAbilityLevel(target, 'B00N', 0)

endfunction

function obsession__conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real chance = obsession__BASE_CHANCE
    return GetUnitAbilityLevel(caster, obsession__SPELL_ID) > 0 and towerHasAbility(caster , obsession__GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit())) and not IsUnitAbilityOnCooldown(GetEventDamageSource() , obsession__SPELL_ID)
endfunction

function obsession__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function obsession_actions , function obsession__conditions)
endfunction

// scope obsession ends

// END IMPORT OF scripts/\spells/\towers/undead/obsession.vj
// BEGIN IMPORT OF scripts/\spells/\towers/undead/occultism.vj


// scope occultism begins


function occultism_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    local real x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism__RANGE)
    local real y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism__RANGE)

    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , occultism__SUMMON_ID , x , y , 270. , occultism__SUMMON_TIME)
    call SetUnitAnimation(s__Spell_dummy[spell], "birth")
    call instantEffect(occultism__EFFECT_PATH , x , y , 1.)

    set s__Spell_dummy[spell] = null

    set x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism__RANGE)
    set y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism__RANGE)
    call CreateCorpse(GetOwningPlayer(s__Spell_caster[spell]), occultism__SUMMON_ID, x, y, 270.)

    set ps = 0
    set spell = 0
endfunction

function occultism__spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Occultism"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_time[spell] = occultism__COUNT * occultism__SPAWN_PERIODIC + occultism__SPAWN_PERIODIC
    set s__Spell_periodic[spell] = occultism__SPAWN_PERIODIC
    set s__Spell_onLoopMethod[spell] = "occultism_onLoop"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function occultism__spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == occultism__SPELL_ID
endfunction

function occultism__init takes nothing returns nothing
    call addCastTrigger(function occultism__spellActions , function occultism__spellConditions)
endfunction

// scope occultism ends


// END IMPORT OF scripts/\spells/\towers/undead/occultism.vj
// BEGIN IMPORT OF scripts/\spells/\towers/undead/cruelNature.vj
// scope cruelNature begins


function cruelNature__onDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetKillingUnit() , cruelNature__NAME)

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = GetKillingUnit()
        set s__Spell_count[spell] = 0
        call s__Spell_toUnit(spell, s__Spell_caster[spell] , cruelNature__NAME)
    endif

    set s__Spell_count[spell] = s__Spell_count[spell] + 1
endfunction

function cruelNature__onTowerDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , cruelNature__NAME)
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    if spell > 0 and s__Spell_count[spell] > 0 then
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), cruelNature__RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null or s__Spell_count[spell] <= 0

            call dealSpellDamage(caster , dummy , cruelNature__DAMAGE)
            call timedEffect(cruelNature__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 2. , 1.)

            set s__Spell_count[spell] = s__Spell_count[spell] - 1
            call GroupRemoveUnit(g, dummy)
        endloop
    endif

    call s__Spell_deleteStructWithUnit(spell, caster , cruelNature__NAME)
    call s__Spell_destroy(spell)

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cruelNature__onDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), cruelNature__SPELL_ID) > 0 and isUnitAlive(GetKillingUnit())
endfunction

function cruelNature__onTowerDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cruelNature__SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , cruelNature__GRADE_LEVEL)
endfunction

function cruelNature__init takes nothing returns nothing
    call addDeathTrigger(function cruelNature__onDeathActions , function cruelNature__onDeathConds)
    call addDeathTrigger(function cruelNature__onTowerDeathActions , function cruelNature__onTowerDeathConds)
endfunction 

// scope cruelNature ends
// END IMPORT OF scripts/\spells/\towers/undead/cruelNature.vj

// BEGIN IMPORT OF scripts/\spells/\control.vj

// scope Control begins


function Control__attackActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if GetSpellTargetUnit() != null then
            call IssueTargetOrder(dummy, "attack", GetSpellTargetUnit())
        else
            call IssuePointOrder(dummy, "attack", GetSpellTargetX(), GetSpellTargetY())
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function Control__moveActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call IssuePointOrder(dummy, "move", GetSpellTargetX(), GetSpellTargetY())
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function Control__keepActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call IssueImmediateOrder(dummy, "holdposition")
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

//===========================================================================
function Control__attackConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__ATTACK_ID
endfunction

function Control__moveConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__MOVE_ID
endfunction

function Control__keepConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__KEEP_ID
endfunction

function Control__init takes nothing returns nothing
    call addCastTrigger(function Control__attackActions , function Control__attackConditions)
    call addCastTrigger(function Control__moveActions , function Control__moveConditions)
    call addCastTrigger(function Control__keepActions , function Control__keepConditions)
endfunction

// scope Control ends

// END IMPORT OF scripts/\spells/\control.vj

// BEGIN IMPORT OF scripts/\spells/\heroes/paladin/holyBolt.vj
// scope holyBolt begins


function s__holyBolt_getValue takes integer this_, real baseDamage, real valuePerLevel, integer level returns real
    return valuePerLevel * level + baseDamage
endfunction

function s__holyBolt_getRangeValue takes integer this_, real value, real rangeCoef returns real
    return value * ( 1. - rangeCoef )
endfunction

function s__holyBolt_onCast takes integer this_, integer data returns nothing
    local group g = CreateGroup()

    local real heal = s__holyBolt_getValue(this_, s__holyBolt_BASE_HEAL[this_] , s__holyBolt_HEAL_PER_LEVEL[this_] , s__spellData_level[data])
    local real damage = s__holyBolt_getValue(this_, s__holyBolt_BASE_DAMAGE[this_] , s__holyBolt_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local real rangeHeal = s__holyBolt_getRangeValue(this_, heal , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local real rangeDamage = s__holyBolt_getRangeValue(this_, damage , s__holyBolt_RANGE_EFFECT_COEF[this_])

    local boolexpr filter
    local real value = 0.
    local unit dummy

    if s__User_hasSoloHero(s__spellData_user[data]) then
        set heal = heal * s__holyBolt_SOLOHERO_COEF[this_]
        set damage = damage * s__holyBolt_SOLOHERO_COEF[this_]
        set rangeHeal = heal
        set rangeDamage = damage
    endif

    set lj_casterUnit = s__spellData_caster[data]
    set lj_unit = s__spellData_target[data]
    call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , s__spellData_target[data] , "origin" , 1.)

    if s__spellData_isTargetAlly[data] then
        set filter = Filter(function allyAliveOrganicFilterWithCaster)
        call healUnit(s__spellData_caster[data] , s__spellData_target[data] , heal , false , false , true)
    else
        set filter = Filter(function enemyAliveOrganicFilterWithCaster)
        call dealSpellDamage(s__spellData_caster[data] , s__spellData_target[data] , damage)
    endif

    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__holyBolt_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if s__spellData_isTargetAlly[data] then
            set value = rangeHeal
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value / s__holyBolt_UNDEAD_COEF[this_]
            endif
            call healUnit(s__spellData_caster[data] , dummy , value , false , false , true)
        else
            set value = rangeDamage
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value * s__holyBolt_UNDEAD_COEF[this_]
            endif
            call dealSpellDamage(s__spellData_caster[data] , dummy , value)
        endif
        call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , dummy , "origin" , 1.)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//Implemented from module staticModule:

function s__holyBolt_get takes integer id returns integer
    return LoadInteger(hash, StringHash("customSpell" + "|" + I2S(id)), StringHash("customSpellObj"))
endfunction

function s__holyBolt_make takes integer abilityId returns integer
    local integer obj = s__holyBolt__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__holyBolt_onInit takes nothing returns nothing
    call s__holyBolt_make('A004')
endfunction


// scope holyBolt ends


// END IMPORT OF scripts/\spells/\heroes/paladin/holyBolt.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/paladin/godShield.vj
// END IMPORT OF scripts/\spells/\heroes/paladin/godShield.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/paladin/holyArmor.vj

// END IMPORT OF scripts/\spells/\heroes/paladin/holyArmor.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/paladin/ressurection.vj


// scope ressurection begins


function ressurection_onRespawn takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local unit target = CreateUnit(s__Spell_owner[s__periodicSpell_spellStruct[ps]], s__Spell_unitId[s__periodicSpell_spellStruct[ps]], s__Spell_x[s__periodicSpell_spellStruct[ps]], s__Spell_y[s__periodicSpell_spellStruct[ps]], 270.)
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))

    local integer level = s__Spell_level[s__periodicSpell_spellStruct[ps]]
    local integer armor = ressurection___ARMOR_START_BUFF + ressurection___ARMOR_PER_LEVEL * level

    call instantEffectTarget(ressurection___RESPAWN_EFFECT_PATH , target , "origin" , 1.)
    call addGodShield(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , target , armor)

    if s__User_hasSoloHero(user) then
        call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + 250.)
        call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_MAX_LIFE))
    endif

    set ps = 0
endfunction

function ressurection___onDeathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(lj_unit , ressurection___SPELL_NAME)
    local integer resSpell = s__Spell_make()

    set s__Spell_caster[resSpell] = s__Spell_caster[spell]
    set s__Spell_level[resSpell] = s__Spell_level[spell]
    set s__Spell_owner[resSpell] = GetOwningPlayer(target)
    set s__Spell_x[resSpell] = GetUnitX(target)
    set s__Spell_y[resSpell] = GetUnitY(target)
    set s__Spell_unitId[resSpell] = GetUnitTypeId(target)
    set s__Spell_time[resSpell] = ressurection___RESPAWN_TIME
    set s__Spell_periodic[resSpell] = ressurection___RESPAWN_TIME
    set s__Spell_isExpired[resSpell] = true
    set s__Spell_onEndMethod[resSpell] = "ressurection_onRespawn"
    set s__Spell_eff[resSpell] = AddSpecialEffect(ressurection___RESPAWN_WAIT_EFFECT_PATH, s__Spell_x[resSpell], s__Spell_y[resSpell])

    call s__periodicSpell_newWithStruct(resSpell)
    call ShowUnit(target, false)

endfunction

function ressurection___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, ressurection___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = caster
    set s__Spell_level[spell] = level
    set s__Spell_eff[spell] = AddSpecialEffectTarget(ressurection___EFFECT_PATH, caster, "origin")
    call s__Spell_toUnit(spell, caster , ressurection___SPELL_NAME)
    call addGodShield(caster , caster , 3)

endfunction

function ressurection___stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , ressurection___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , ressurection___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function ressurection___unitFilter takes nothing returns boolean
    return isUnitAlly(GetFilterUnit() , lj_unit) and GetUnitAbilityLevel(GetFilterUnit(), ressurection___SPELL_ID) > 0 and s__Spell_isSavedWithUnit(GetFilterUnit() , ressurection___SPELL_NAME)
endfunction

function ressurection___onDeathConditions takes nothing returns boolean
    local boolean result = false
    local unit hero = null

    set lj_unit = GetTriggerUnit()
    set hero = pickFirstUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , ressurection___RANGE , Filter(function ressurection___unitFilter))

    set result = hero != null and not IsUnitType(lj_unit, UNIT_TYPE_HERO) and not IsUnitType(lj_unit, UNIT_TYPE_SUMMONED) and not IsUnitType(lj_unit, UNIT_TYPE_STRUCTURE) and not isUnitElite(GetUnitTypeId(lj_unit))
    set lj_unit = hero

    return result
endfunction

function ressurection___conditions takes nothing returns boolean
    return GetSpellAbilityId() == ressurection___SPELL_ID
endfunction

function ressurection___init takes nothing returns nothing
    call addStartCastTrigger(function ressurection___actions , function ressurection___conditions)
    call addFinishCastTrigger(function ressurection___stopActions , function ressurection___conditions)
    call addCancelCastTrigger(function ressurection___stopActions , function ressurection___conditions)
    call addDeathTrigger(function ressurection___onDeathActions , function ressurection___onDeathConditions)
endfunction

// scope ressurection ends
// END IMPORT OF scripts/\spells/\heroes/paladin/ressurection.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/farseer/zap.vj

// scope Zap begins


function Zap___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, Zap___SPELL_ID)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real damage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Zap___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Zap___EFFECT_PATH , dummy , "origin" , 1.)
        set damage = Zap___DAMAGE_PER_LEVEL * level

        if IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set damage = damage * Zap___BUILD_DAMAGE_COEF
        else
            call stunUnit(dummy , Zap___STUN_TIME_PER_LEVEL * level)
        endif

        if s__User_hasSoloHero(user) and IsUnitType(dummy, UNIT_TYPE_SUMMONED) then
            set damage = 9999.
        endif

        call dealSpellDamage(caster , dummy , damage)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function Zap___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Zap___SPELL_ID
endfunction

function Zap___init takes nothing returns nothing
    call addCastTrigger(function Zap___actions , function Zap___conditions)
endfunction

// scope Zap ends


// END IMPORT OF scripts/\spells/\heroes/farseer/zap.vj
// import "heroes/farseer/electroBarrier.vj"
// BEGIN IMPORT OF scripts/\spells/\heroes/farseer/electroShield.vj
// scope electroShield begins


function s__electroShield_onLoopActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[spell]))
    local boolexpr filter = null

    if s__User_hasSoloHero(user) then
        set lj_unit = s__Spell_caster[spell]
        set filter = Filter(function enemyLifeFilter)
    else
        set filter = Filter(function anyLifeFilterWithCaster)
    endif

    if s__Spell_target[spell] != null and not isUnitAlive(s__Spell_target[spell]) then
        set s__Spell_vector[spell] = s__Vector2_makeFromPoint(sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]))
        set s__Spell_target[spell] = null
        call DestroyEffect(s__Spell_eff[spell])
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif

    call dealSpellDamageAround(s__Spell_caster[spell] , s__Spell_damage[spell] , false , s__electroShield_EFFECT_PATH , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , s__Spell_range[spell] , filter)

    call DestroyBoolExpr(filter)

endfunction

function s__electroShield_onCast takes integer this_, integer data returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_target[spell] = s__spellData_target[data]
    set s__Spell_damage[spell] = s__electroShield_BASE_DAMAGE[this_] + s__electroShield_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    set s__Spell_range[spell] = s__electroShield_RANGE[this_]

    set s__Spell_isDispersible[spell] = true
    set s__Spell_time[spell] = s__electroShield_TIME[this_]
    set s__Spell_periodic[spell] = .03
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "s__electroShield_onLoopActions"

    if s__Spell_target[spell] != null then
        if IsUnitType(s__Spell_target[spell], UNIT_TYPE_HERO) then
            set s__Spell_time[spell] = s__Spell_time[spell] * 0.5
        endif

        set s__Spell_vector[spell] = s__spellData_targetPos[data]
        set s__Spell_eff[spell] = AddSpecialEffectTarget(s__electroShield_GENERATOR_EFF_PATH, s__Spell_target[spell], "origin")
    else
        set s__Spell_vector[spell] = s__spellData_pointPos[data]
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif

    call s__periodicSpell_newWithStruct(spell)
endfunction

//Implemented from module staticModule:


function s__electroShield_make takes integer abilityId returns integer
    local integer obj = s__electroShield__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__electroShield_onInit takes nothing returns nothing
    call s__electroShield_make('A00P')
endfunction


// scope electroShield ends
// END IMPORT OF scripts/\spells/\heroes/farseer/electroShield.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/farseer/thunderCloud.vj


// scope ThunderCloud begins


function ThunderCloud__makeThunder takes unit caster returns nothing
    local integer level = getThunderCloudBuffLevel(caster)
    local integer user = sc__User_get(getOwnerId(getThunderCloudBuffOwner(caster)))
    local real damage = GetRandomInt(ThunderCloud__MIN_DAMAGE_PER_LEVEL * level, ThunderCloud__MAX_DAMAGE_PER_LEVEL * level)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)

    local boolexpr filter = null
    local unit dummy = null

    if s__User_hasSoloHero(user) then
        set damage = ThunderCloud__MAX_DAMAGE_PER_LEVEL * level
    endif

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    set dummy = pickRandomUnitInRange(casterX , casterY , ThunderCloud__RANGE , filter)

    if dummy != null then
        call dealSpellDamage(caster , dummy , damage)
        call instantLightning(ThunderCloud__LIGHTNING_NAME , true , casterX , casterY , 100 , GetUnitX(dummy) , GetUnitY(dummy) , 25)
        call instantEffectTarget(ThunderCloud__EFFECT_PATH , dummy , "origin" , 1.)
    endif

    call DestroyBoolExpr(filter)

endfunction

function ThunderCloud__incThunderTime takes unit target returns boolean
    local integer id = GetHandleId(target)
    local integer level = getThunderCloudBuffLevel(target)
    local real time = LoadReal(hash, id, StringHash("ThunderCloud | Time")) + ThunderCloud__TIME_PERIODIC
    local boolean result = false

    if time >= ThunderCloud__TIME - ThunderCloud__TIME_COEF_PER_LEVEL * ( level - 1 ) then
        set result = true
        set time = 0.
    endif

    call SaveReal(hash, id, StringHash("ThunderCloud | Time"), time)

    return result
endfunction

function ThunderCloud__unitFilter takes nothing returns boolean
    return hasThunderCloudBuff(GetFilterUnit()) and isUnitAlive(GetFilterUnit())
endfunction

function ThunderCloud__actions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    set filter = Filter(function ThunderCloud__unitFilter)

    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if ThunderCloud__incThunderTime(dummy) then
            call ThunderCloud__makeThunder(dummy)
        endif

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function ThunderCloud__init takes nothing returns nothing
    call addPeriodicTrigger(function ThunderCloud__actions , null , ThunderCloud__TIME_PERIODIC)
endfunction

// scope ThunderCloud ends
// END IMPORT OF scripts/\spells/\heroes/farseer/thunderCloud.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/farseer/storm.vj


// scope Storm begins


function Storm__makeThunder takes unit caster, integer level returns nothing
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter
    local unit dummy

    local real damage = Storm__MIN_DAMAGE + Storm__DAMAGE_PER_LEVEL * level
    local real rangeDamage = damage * ( Storm__RANGE_DAMAGE_COEF + Storm__RANGE_DAMAGE_BUFF_PER_LEVEL * level )

    if s__User_hasSoloHero(user) then
        set rangeDamage = damage
    endif

    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    set dummy = pickRandomUnitInRange(x , y , Storm__RANGE , filter)
    call instantEffectTarget(Storm__EFFECT_PATH , dummy , "origin" , 1.)
    call instantEffectTarget(Storm__STOMP_PATH , dummy , "origin" , 1.)
    call DestroyBoolExpr(filter)

    if not IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
        call dealSpellDamage(caster , dummy , damage)
    else
        call dealSpellDamage(caster , dummy , damage * Storm__BUILD_DAMAGE_COEF)
    endif

    set lj_unit = caster
    set filter = Filter(function enemyFilter)
    call dealSpellDamageAround(caster , rangeDamage , false , "" , GetUnitX(dummy) , GetUnitY(dummy) , Storm__AROUND_DAMAGE_RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function Storm_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if ps == 0 then
        call error("Storm.onLoop struct is empty")
        return
    endif

    if s__Spell_periodic[s__periodicSpell_spellStruct[ps]] != Storm__PERIODIC then
        call error("Storm.onLoop struct has incorrect periodic: " + R2S(s__Spell_periodic[s__periodicSpell_spellStruct[ps]]))
        set s__Spell_periodic[s__periodicSpell_spellStruct[ps]] = Storm__PERIODIC
    endif

    if OrderId(Storm__ORDER_ID) == GetUnitCurrentOrder(s__Spell_caster[s__periodicSpell_spellStruct[ps]]) then
        call Storm__makeThunder(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , s__Spell_level[s__periodicSpell_spellStruct[ps]])
    else
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function Storm__actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Storm"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], Storm__SPELL_ID)
    set s__Spell_eff[spell] = AddSpecialEffect(Storm__RAIN_PATH, GetUnitX(s__Spell_caster[spell]), GetUnitY(s__Spell_caster[spell]))

    set s__Spell_time[spell] = Storm__PERIODIC
    set s__Spell_periodic[spell] = Storm__PERIODIC
    set s__Spell_isExpired[spell] = false
    set s__Spell_onLoopMethod[spell] = "Storm_onLoop"

    call info("Storm.actions: start spell with " + I2S(GetHandleId(s__Spell_caster[spell])) + " caster id")

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function Storm__conditions takes nothing returns boolean
    return GetSpellAbilityId() == Storm__SPELL_ID
endfunction

function Storm__init takes nothing returns nothing
    call addCastTrigger(function Storm__actions , function Storm__conditions)
endfunction

// scope Storm ends



// END IMPORT OF scripts/\spells/\heroes/farseer/storm.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/darkRanger/arrowHail.vj

// scope arrowHail begins


function arrowHail___onDamage takes nothing returns nothing
    local integer ps = lj_int
    local real damage = s__Spell_damage[s__periodicSpell_spellStruct[ps]]

    if IsUnitType(GetEnumUnit(), UNIT_TYPE_STRUCTURE) then
        set damage = damage * arrowHail___BUILD_DAMAGE_COEF
    endif

    call dealSpellDamage(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , GetEnumUnit() , damage)
    set arrowHail___counter = arrowHail___counter + 1
    set ps = 0
endfunction

function arrowHail_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
    local boolexpr filter

    set lj_unit = s__Spell_caster[s__periodicSpell_spellStruct[ps]]
    set filter = Filter(function enemyFilter)

    set lj_int = ps
    set arrowHail___counter = 0
    call doActionInRange(function arrowHail___onDamage , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]] , arrowHail___DAMAGE_RANGE , filter)
    //call dealSpellDamageAround(ps.spellStruct.caster, ps.spellStruct.damage, false, "", ps.spellStruct.x, ps.spellStruct.y, DAMAGE_RANGE, filter)
    call instantEffect(s__Spell_effectPath[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]] , 0.6)

    if s__Spell_level[s__periodicSpell_spellStruct[ps]] > 0 and arrowHail___counter == 0 then
        set bj_lastCreatedUnit = createDarkSkeleton(s__User_playerObj[user] , s__Spell_level[s__periodicSpell_spellStruct[ps]] - 1 , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]])
        if s__User_hasSoloHero(user) then
            call UnitAddAbility(bj_lastCreatedUnit, 'AZ00')
        endif
    endif

    call DestroyBoolExpr(filter)

    set ps = 0
endfunction

function arrowHail_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local real z = parabolaZ(s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] / 4 , s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] , distanceBetweenPoints(s__Spell_startX[s__periodicSpell_spellStruct[ps]] , s__Spell_startY[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]]))

    set s__Spell_x[s__periodicSpell_spellStruct[ps]] = polarX(s__Spell_x[s__periodicSpell_spellStruct[ps]] , arrowHail___SPEED , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])
    set s__Spell_y[s__periodicSpell_spellStruct[ps]] = polarY(s__Spell_y[s__periodicSpell_spellStruct[ps]] , arrowHail___SPEED , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])

    set s__Spell_distance[s__periodicSpell_spellStruct[ps]] = s__Spell_distance[s__periodicSpell_spellStruct[ps]] - arrowHail___SPEED

    if s__Spell_distance[s__periodicSpell_spellStruct[ps]] < s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] / 2 and not s__Spell_isPercent[s__periodicSpell_spellStruct[ps]] then
        set s__Spell_chance[s__periodicSpell_spellStruct[ps]] = - s__Spell_chance[s__periodicSpell_spellStruct[ps]]
        set s__Spell_isPercent[s__periodicSpell_spellStruct[ps]] = true
    endif

    call SetEffectZ(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , z)
    call SetEffectX(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]])
    call SetEffectY(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]])
    call SetEffectYaw(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])
    //call SetEffectPitch(ps.spellStruct.missle, z)

    if s__Spell_distance[s__periodicSpell_spellStruct[ps]] < 50. then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function arrowHail___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, arrowHail___SPELL_ID)
    local integer count = arrowHail___DEFAULT_ARROWS_COUNT + arrowHail___ARROWS_PER_LEVEL * level
    local real damage = arrowHail___DEFAULT_DAMAGE + arrowHail___DAMAGE_PER_LEVEL * level
    local string arrowPath = arrowHail___DEFAULT_ARROW_PATH
    local integer spell = 0

    loop
        exitwhen count == 0
        set spell = s__Spell_make()

        set s__Spell_name[spell] = "ArrowHail"
        set s__Spell_effectPath[spell] = arrowHail___DEFAULT_EFFECT_PATH
        set s__Spell_caster[spell] = caster
        set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], arrowHail___DARK_ARROW_ABILITY_ID)
        if s__Spell_level[spell] > 0 then
            set arrowPath = arrowHail___DARK_ARROW_PATH
            set s__Spell_effectPath[spell] = arrowHail___DARK_EFFECT_PATH
        endif

        set s__Spell_missle[spell] = AddSpecialEffect(arrowPath, GetUnitX(caster), GetUnitY(caster))
        set s__Spell_damage[spell] = damage
        set s__Spell_x[spell] = GetUnitX(caster)
        set s__Spell_y[spell] = GetUnitY(caster)
        set s__Spell_startX[spell] = GetUnitX(caster)
        set s__Spell_startY[spell] = GetUnitY(caster)
        set s__Spell_targetX[spell] = getRandomXInRange(GetSpellTargetX() , arrowHail___RANGE)
        set s__Spell_targetY[spell] = getRandomXInRange(GetSpellTargetY() , arrowHail___RANGE)
        set s__Spell_chance[spell] = GetRandomInt(- 45, 45)
        set s__Spell_isPercent[spell] = false
        set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , s__Spell_targetX[spell] , s__Spell_targetY[spell])
        set s__Spell_distance[spell] = distanceBetweenPoints(s__Spell_startX[spell] , s__Spell_startY[spell] , s__Spell_targetX[spell] , s__Spell_targetY[spell])
        set s__Spell_maxDistance[spell] = s__Spell_distance[spell]

        set s__Spell_onLoopMethod[spell] = "arrowHail_onLoop"
        set s__Spell_onEndMethod[spell] = "arrowHail_onEnd"
        set s__Spell_isExpired[spell] = false
        set s__Spell_time[spell] = 1.
        set s__Spell_periodic[spell] = 0.04
        call s__periodicSpell_newWithStruct(spell)

        set count = count - 1
    endloop

    set spell = 0
endfunction

function arrowHail___conditions takes nothing returns boolean
    return GetSpellAbilityId() == arrowHail___SPELL_ID
endfunction

function arrowHail___init takes nothing returns nothing
    call addCastTrigger(function arrowHail___actions , function arrowHail___conditions)
endfunction

// scope arrowHail ends

// END IMPORT OF scripts/\spells/\heroes/darkRanger/arrowHail.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/darkRanger/charm.vj

// scope Charm begins


function Charm_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if isUnitAlive(s__Spell_target[s__periodicSpell_spellStruct[ps]]) then
        call instantEffectTarget(Charm___EFFECT_PATH , s__Spell_target[s__periodicSpell_spellStruct[ps]] , "origin" , 1.)
    endif

    call SetUnitOwner(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_owner[s__periodicSpell_spellStruct[ps]], true)
    call SetUnitState(s__Spell_target[s__periodicSpell_spellStruct[ps]], UNIT_STATE_MANA, s__Spell_mana[s__periodicSpell_spellStruct[ps]])
    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , "Charm | Spell")

    set ps = 0
endfunction

function Charm___spellFilter takes nothing returns boolean
    return enemyOrganicNoHeroFilter() and s__periodicSpell_fromUnit(GetFilterUnit() , "Charm | Spell") == 0
endfunction

function Charm___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, Charm___SPELL_ID)
    local integer user = sc__User_get(getOwnerId(caster))
    local group g = CreateGroup()
    local integer ps = 0
    local integer spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function Charm___spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Charm___EFFECT_PATH , dummy , "origin" , 1.)

        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        else
            set spell = s__Spell_make()

            set s__Spell_name[spell] = "Charm"
            set s__Spell_caster[spell] = caster
            set s__Spell_target[spell] = dummy
            set s__Spell_owner[spell] = GetOwningPlayer(dummy)
            set s__Spell_eff[spell] = AddSpecialEffectTarget(Charm___BUFF_EFFECT_PATH, dummy, "overhead")

            set s__Spell_mana[spell] = GetUnitState(dummy, UNIT_STATE_MANA)
            if not isUnitElite(GetUnitTypeId(dummy)) then
                set s__Spell_time[spell] = Charm___TIME_PER_LEVEL * level
            else
                set s__Spell_time[spell] = Charm___TIME_PER_LEVEL * level / Charm___ELITE_UNIT_TIME_COEF
            endif
            set s__Spell_periodic[spell] = s__Spell_time[spell]
            set s__Spell_isExpired[spell] = true
            set s__Spell_isDispersible[spell] = true
            set s__Spell_onEndMethod[spell] = "Charm_onEnd"

            call SetUnitOwner(dummy, s__User_playerObj[user], true)

            set ps = s__periodicSpell_newWithStruct(spell)
            call s__periodicSpell_toUnit(ps, dummy , "Charm | Spell")
        endif

        call GroupRemoveUnit(g, dummy)
    endloop

    if s__User_hasSoloHero(user) then
        call DestroyBoolExpr(filter)
        set lj_unit = caster
        set filter = Filter(function enemyDeadOrganicNoHeroFilter)

        call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            set bj_lastCreatedUnit = summonUnit(s__User_playerObj[user] , Charm___SUMMON_ID , GetUnitX(dummy) , GetUnitY(dummy) , 270. , Charm___TIME)
            call instantEffectTarget(Charm___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
            call SetUnitAnimation(bj_lastCreatedUnit, "birth")
            call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

            call GroupRemoveUnit(g, dummy)
            call ShowUnit(dummy, false)
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set spell = 0
endfunction

function Charm___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Charm___SPELL_ID
endfunction

function Charm___init takes nothing returns nothing
    call addCastTrigger(function Charm___actions , function Charm___conditions)
endfunction

// scope Charm ends

// END IMPORT OF scripts/\spells/\heroes/darkRanger/charm.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/darkRanger/darkArrow.vj




// END IMPORT OF scripts/\spells/\heroes/darkRanger/darkArrow.vj
//import "heroes/darkRanger/cursed.vj"
// BEGIN IMPORT OF scripts/\spells/\heroes/darkRanger/tumblestone.vj

// scope tumblestone begins


function tumblestone_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[spell]))
    local boolexpr filter = null
    local unit dummy = null
    local group g = null
    local integer summonId = tumblestone__SUMMON_ID

    local integer deadSpawnedCount = 0
    local integer skeletonSpawnCount = 0
    local integer deadSpawnedLimit = tumblestone__BASE_DEAD_SPAWN_LIMIT + tumblestone__DEAD_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]
    local integer skeletonSpawnLimit = tumblestone__SKELETON_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]

    if s__User_hasSoloHero(user) then
        set summonId = tumblestone__BUFFED_SUMMON_ID
    endif

    if not isUnitAlive(s__Spell_dummy[spell]) then
        call s__periodicSpell_destroy(ps)
        return
    endif

    set g = CreateGroup()
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], tumblestone__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set deadSpawnedCount = deadSpawnedCount + 1

        set lj_unit = summonUnit(s__User_playerObj[user] , summonId , GetUnitX(dummy) , GetUnitY(dummy) , 270. , tumblestone__SUMMON_TIME)

        call SetUnitAnimation(lj_unit, "birth")
        call instantEffect(tumblestone__SUMMON_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 1.)
        call instantEffectTarget(tumblestone__EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

        call ShowUnit(dummy, false)
        call GroupRemoveUnit(g, dummy)
        if deadSpawnedCount >= deadSpawnedLimit then
            call GroupClear(g)
        endif
    endloop

    if deadSpawnedCount == 0 then
        loop
            exitwhen skeletonSpawnCount == skeletonSpawnLimit

            set lj_unit = summonUnit(s__User_playerObj[user] , summonId , getRandomXInRange(s__Spell_x[spell] , tumblestone__RANGE) , getRandomXInRange(s__Spell_y[spell] , tumblestone__RANGE) , 270. , tumblestone__SUMMON_TIME)
            call SetUnitAnimation(lj_unit, "birth")
            call instantEffect(tumblestone__SUMMON_EFFECT_PATH , GetUnitX(lj_unit) , GetUnitY(lj_unit) , 1.)
            call instantEffectTarget(tumblestone__EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

            set skeletonSpawnCount = skeletonSpawnCount + 1
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
endfunction

function tumblestone__actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Tumblestone"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], tumblestone__SPELL_ID)
    set s__Spell_x[spell] = GetSpellTargetX()
    set s__Spell_y[spell] = GetSpellTargetY()
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , tumblestone__BUILD_ID , s__Spell_x[spell] , s__Spell_y[spell] , 270. , tumblestone__TIME)
    set s__Spell_periodic[spell] = tumblestone__PERIODIC
    set s__Spell_time[spell] = tumblestone__TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "tumblestone_onLoop"
    call SetUnitAnimation(s__Spell_dummy[spell], "stand,work")

    call s__periodicSpell_newWithStruct(spell)
endfunction

function tumblestone__conditions takes nothing returns boolean
    return GetSpellAbilityId() == tumblestone__SPELL_ID
endfunction

function tumblestone__init takes nothing returns nothing
    call addCastTrigger(function tumblestone__actions , function tumblestone__conditions)
endfunction

// scope tumblestone ends

// END IMPORT OF scripts/\spells/\heroes/darkRanger/tumblestone.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/demonHunter/immolation.vj
// scope immolation begins


function immolation__periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("illidan"))
    local integer user = sc__User_get(getOwnerId(u))
    local group g = CreateGroup()
    local boolexpr filter
    local unit ug

    local real dmg = immolation__DAMAGE_BASE + GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__DAMAGE_PER_LEVEL
    local real demondmg = dmg * ( immolation__DAMAGE_DEMON_BASE_COEF + immolation__DAMAGE_DEMON_COEF * GetUnitAbilityLevel(u, immolation__SPELL_DEMON_ID) ) + dmg
    local real demonrange = immolation__RANGE * ( 0.2 * GetUnitAbilityLevel(u, immolation__SPELL_DEMON_ID) ) + immolation__RANGE

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)

    if UnitHasBuffBJ(u, 'BEim') then
        if GetUnitTypeId(u) == immolation__DEMON_ID then
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), demonrange, filter)
        else
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), immolation__RANGE, filter)
        endif
        loop
            set ug = FirstOfGroup(g)
            exitwhen ug == null
            if IsUnitEnemy(ug, GetOwningPlayer(u)) then
                if GetUnitTypeId(u) == immolation__DEMON_ID then
                    call timedEffectTarget(immolation__EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , demondmg * immolation__SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , demondmg)
                else
                    call timedEffectTarget(immolation__EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , dmg * immolation__SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , dmg)
                endif
                if s__User_hasSoloHero(user) then
                    call addUnitMana(u , GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__MANA_PER_LEVEL * immolation__SOLOHERO_PERCENT)
                endif
                call addUnitMana(ug , ( immolation__MANA_BASE + GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__MANA_PER_LEVEL ) * - 1.)
            endif
            call GroupRemoveUnit(g, ug)
        endloop
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function immolation__actions takes nothing returns nothing
    local timer t = CreateTimer()

    call SaveUnitHandle(hash, GetHandleId(t), StringHash("illidan"), GetTriggerUnit())
    call TimerStart(t, immolation__COOLDOWN, true, function immolation__periodic)

endfunction

function immolation__conditions takes nothing returns boolean
    return GetSpellAbilityId() == immolation__SPELL_ID
endfunction


function immolation__init takes nothing returns nothing
    call addCastTrigger(function immolation__actions , function immolation__conditions)
endfunction

// scope immolation ends
// END IMPORT OF scripts/\spells/\heroes/demonHunter/immolation.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/demonHunter/magicTouch.vj
// scope magictouch begins


function magictouch__actions takes nothing returns nothing
    local group g = CreateGroup()
    local unit caster = GetTriggerUnit()
    local unit target = GetSpellTargetUnit()
    local integer level = GetUnitAbilityLevel(caster, magictouch__SPELL_ID)
    local integer user = sc__User_get(getOwnerId(caster))
    local boolexpr filter
    local unit dummy
    local real current = 1

    local real max = magictouch__TARGET_BASE + level
    local real mana = magictouch__MANA_PER_LEVEL * level + magictouch__MANA_BASE
    local real damage = magictouch__DAMAGE_PER_LEVEL * level + magictouch__DAMAGE_BASE
    local real adddamage


    call instantEffectTarget(magictouch__EFFECT_PATH , target , "origin" , 1.)


    call dealSpellDamage(caster , target , damage)
    if s__User_hasSoloHero(user) then
        call addUnitHealth(caster , damage * magictouch__SOLOHERO_PERCENT)
    endif
    if GetUnitState(target, UNIT_STATE_MANA) < mana then
        set adddamage = ( mana - GetUnitState(target, UNIT_STATE_MANA) ) / 2
        call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1)
        call dealSpellDamage(caster , target , adddamage)
        if s__User_hasSoloHero(user) then
            call addUnitHealth(caster , adddamage * magictouch__SOLOHERO_PERCENT)
        endif
    else
        call addUnitMana(target , mana * - 1)
    endif
    call timedLightningTarget(magictouch__LIGHTNING_PATH , true , caster , target , .25)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), magictouch__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or current >= max
        if target != dummy then
            call dealSpellDamage(caster , dummy , damage)
            if s__User_hasSoloHero(user) then
                call addUnitHealth(caster , damage * magictouch__SOLOHERO_PERCENT)
            endif
            if GetUnitState(dummy, UNIT_STATE_MANA) < mana then
                set adddamage = ( mana - GetUnitState(dummy, UNIT_STATE_MANA) ) / 2
                call addUnitMana(dummy , GetUnitState(dummy, UNIT_STATE_MANA) * - 1)
                call dealSpellDamage(caster , dummy , adddamage)
                if s__User_hasSoloHero(user) then
                    call addUnitHealth(caster , adddamage * magictouch__SOLOHERO_PERCENT)
                endif
            else
                call addUnitMana(dummy , mana * - 1)
            endif
            call timedLightningTarget(magictouch__LIGHTNING_PATH , true , caster , dummy , .25)
            call instantEffectTarget(magictouch__EFFECT_PATH , dummy , "origin" , 1.)
            set current = current + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function magictouch__conditions takes nothing returns boolean
    return GetSpellAbilityId() == magictouch__SPELL_ID
endfunction


function magictouch__init takes nothing returns nothing
    call addCastTrigger(function magictouch__actions , function magictouch__conditions)
endfunction

// scope magictouch ends
// END IMPORT OF scripts/\spells/\heroes/demonHunter/magicTouch.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/demonHunter/miss.vj
// END IMPORT OF scripts/\spells/\heroes/demonHunter/miss.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/demonHunter/morph.vj

// scope morph begins


function morph___actions takes nothing returns nothing
    local unit illidan = GetKillingUnit()
    call addUnitHealth(illidan , GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_LIFE) * morph___HEAL)
    call instantEffectTarget(morph___EFFECT_PATH , illidan , "head" , 1.)
endfunction

//===========================================================================
function morph___conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetKillingUnit()))
    return GetUnitTypeId(GetKillingUnit()) == morph___DEMON_ID and not isUnitAlly(GetTriggerUnit() , GetKillingUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and s__User_hasSoloHero(user)
endfunction

function morph___init takes nothing returns nothing
    call addDeathTrigger(function morph___actions , function morph___conditions)
endfunction

// scope morph ends


// END IMPORT OF scripts/\spells/\heroes/demonHunter/morph.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/lichKing/frostArmor.vj
// END IMPORT OF scripts/\spells/\heroes/lichKing/frostArmor.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/lichKing/callOfTheCold.vj

// scope callOfTheCold begins


function callOfTheCold___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, callOfTheCold___SPELL_ID)
    local real facing = GetUnitFacing(c)
    local real cx = GetUnitX(c)
    local real cy = GetUnitY(c)

    local real x = polarX(cx , 250. , facing)
    local real y = polarY(cy , 250. , facing)

    call summonUnit(GetOwningPlayer(c) , callOfTheCold___SUMMON_ID , x , y , facing , callOfTheCold___TIME)
    call SetPlayerTechResearched(GetOwningPlayer(c), callOfTheCold___GRADE_ID, level)

endfunction

//===========================================================================
function callOfTheCold___conditions takes nothing returns boolean
    return GetSpellAbilityId() == callOfTheCold___SPELL_ID
endfunction

function callOfTheCold___init takes nothing returns nothing
    call addFinishCastTrigger(function callOfTheCold___actions , function callOfTheCold___conditions)
endfunction

// scope callOfTheCold ends
// END IMPORT OF scripts/\spells/\heroes/lichKing/callOfTheCold.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/lichKing/blizzard.vj

// scope blizzard begins


function blizzard___spellFilter takes nothing returns boolean
    return enemyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function blizzard_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if s__Spell_distance[spell] > 0 then
        set s__Spell_x[spell] = polarX(s__Spell_x[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_y[spell] = polarY(s__Spell_y[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_distance[spell] = s__Spell_distance[spell] - s__Spell_speed[spell]
        call SetEffectX(s__Spell_missle[spell] , s__Spell_x[spell])
        call SetEffectY(s__Spell_missle[spell] , s__Spell_y[spell])

        set lj_unit = s__Spell_caster[spell]
        set lj_group = s__Spell_g[spell]
        set filter = Filter(function blizzard___spellFilter)
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], blizzard___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            if not IsUnitType(dummy, UNIT_TYPE_HERO) then
                call freezeUnit(dummy , s__Spell_stunTime[spell])
            else
                call freezeUnit(dummy , s__Spell_stunTime[spell] * blizzard___HERO_COEF)
            endif
            call GroupAddUnit(s__Spell_g[spell], dummy)
            call GroupRemoveUnit(g, dummy)
        endloop
    else
        call s__Spell_destroy(spell)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set ps = 0
    set spell = 0
endfunction

function blizzard___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, blizzard___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = c
    set s__Spell_g[spell] = CreateGroup()
    set s__Spell_damage[spell] = blizzard___BASE_DAMAGE + blizzard___DAMAGE_PER_LEVEL * level
    set s__Spell_stunTime[spell] = blizzard___BASE_STUN_TIME + blizzard___STUN_TIME_PER_LEVEL * level
    set s__Spell_x[spell] = GetUnitX(c)
    set s__Spell_y[spell] = GetUnitY(c)
    set s__Spell_speed[spell] = blizzard___SPEED
    set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , GetSpellTargetX() , GetSpellTargetY())
    set s__Spell_time[spell] = 1.
    set s__Spell_isExpired[spell] = false
    set s__Spell_periodic[spell] = blizzard___PERIODIC
    set s__Spell_distance[spell] = blizzard___DISTANCE
    set s__Spell_missle[spell] = AddSpecialEffect(blizzard___EFFECT_PATH, s__Spell_x[spell], s__Spell_y[spell])
    set s__Spell_onLoopMethod[spell] = "blizzard_onLoop"

    call SetEffectScale(s__Spell_missle[spell] , 2.)
    call SetEffectYaw(s__Spell_missle[spell] , s__Spell_angle[spell])

    call s__periodicSpell_newWithStruct(spell)

endfunction

//===========================================================================
function blizzard___conditions takes nothing returns boolean
    return GetSpellAbilityId() == blizzard___SPELL_ID
endfunction

function blizzard___init takes nothing returns nothing
    call addCastTrigger(function blizzard___actions , function blizzard___conditions)
endfunction

// scope blizzard ends
// END IMPORT OF scripts/\spells/\heroes/lichKing/blizzard.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/lichKing/deathCoil.vj
// END IMPORT OF scripts/\spells/\heroes/lichKing/deathCoil.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/sleep.vj

// scope sleep begins


function sleep_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call setUnitHealth(s__Spell_caster[spell] , GetUnitState(s__Spell_caster[spell], UNIT_STATE_LIFE) + s__Spell_heal[spell])
    call addUnitMana(s__Spell_caster[spell] , s__Spell_mana[spell])
endfunction

function sleep__timed takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))
    local integer spell = s__periodicSpell_fromUnit(caster , sleep__SPELL_NAME)

    if spell != 0 then
        call PauseUnit(caster, false)
        call SetUnitAnimation(caster, "stand")
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function sleep__actions takes nothing returns nothing
    local integer spell = s__Spell_make()
    local timer t = CreateTimer()
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_eff[spell] = AddSpecialEffectTarget(sleep__EFFECT_PATH, s__Spell_caster[spell], "origin")
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], sleep__SPELL_ID)
    set s__Spell_mana[spell] = sleep__MANA_BASE + sleep__MANA_PER_LEVEL * s__Spell_level[spell]
    set s__Spell_heal[spell] = sleep__LIFE_BASE + sleep__LIFE_PER_LEVEL * s__Spell_level[spell]

    set s__Spell_time[spell] = sleep__TIME
    set s__Spell_periodic[spell] = sleep__PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "sleep_onLoop"
    call s__Spell_toUnit(spell, s__Spell_caster[spell] , sleep__SPELL_NAME)

    call PauseUnit(s__Spell_caster[spell], true)
    call SetUnitAnimation(s__Spell_caster[spell], "spell channel five")
    call s__periodicSpell_newWithStruct(spell)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), s__Spell_caster[spell])
    call TimerStart(t, sleep__TIME - 0.05, false, function sleep__timed)
endfunction


function sleep__onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , sleep__SPELL_NAME)

    if spell != 0 then
        call DestroyEffect(s__Spell_eff[spell])
        call s__Spell_deleteStructWithUnit(spell, caster , sleep__SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

    call PauseUnit(caster, false)
    call SetUnitAnimation(caster, "stand")

endfunction

function sleep__onDamageConditions takes nothing returns boolean
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , sleep__SPELL_NAME)
    return GetUnitAbilityLevel(GetTriggerUnit(), sleep__SPELL_ID) > 0 and spell != 0
endfunction

//===========================================================================
function sleep__conditions takes nothing returns boolean
    return GetSpellAbilityId() == sleep__SPELL_ID
endfunction

function sleep__onDeathConditions takes nothing returns boolean
    set lj_unit = GetTriggerUnit()
    return GetUnitTypeId(lj_unit) == 'H015'
endfunction

function sleep__init takes nothing returns nothing
    call addCastTrigger(function sleep__actions , function sleep__conditions)
    //call addCancelCastTrigger(function onCancel, function conditions)
    call addOnPhysicDamageTrigger(function sleep__onDamageActions , function sleep__onDamageConditions)
    //call addDeathTrigger(function onCancel, function onDeathConditions)
endfunction

// scope sleep ends
// END IMPORT OF scripts/\spells/\heroes/megumin/sleep.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/miniExplosion.vj

// scope miniExplosion begins


function miniExplosion__time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit dummy = LoadUnitHandle(hash, GetHandleId(t), MAZOKU_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY)
    local unit dummyk
    local real level = GetUnitAbilityLevel(caster, 'A03Y')
    local real x = GetUnitX(dummy)
    local real y = GetUnitY(dummy)
    local real range = MAZOKU_RANGE
    local boolexpr filter
    local group g = CreateGroup()

    if IsUnitAliveBJ(dummy) then
        set lj_unit = dummy
        set filter = Filter(function enemyLifeFilter)

        call GroupEnumUnitsInRange(g, x, y, range, filter)
        loop
            set dummyk = FirstOfGroup(g)
            exitwhen dummyk == null

            call dealSpellDamage(caster , dummyk , level * MAZOKU_DAMAGE)

            call GroupRemoveUnit(g, dummyk)
        endloop
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif
    set g = null
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
endfunction

function miniExplosion__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real sx = LoadReal(hash, GetHandleId(caster), miniExplosion__MEG_X)
    local real sy = LoadReal(hash, GetHandleId(caster), miniExplosion__MEG_Y)
    local group g = CreateGroup()
    local integer level = GetUnitAbilityLevel(caster, miniExplosion__SPELL_ID)
    local boolexpr filter
    local unit dummy
    local integer max = 0
    local real max_damage = miniExplosion__MAX_DAMAGE_BASE + miniExplosion__MAX_DAMAGE_PER_LEVEL * level

    local real range = miniExplosion__RANGE + level * miniExplosion__RANGE_PER_LEVEL
    local real ddamage = ( GetUnitState(caster, UNIT_STATE_MANA) + GetAbilityBaseManaCostById(miniExplosion__SPELL_ID , level) ) * ( miniExplosion__DAMAGE_COEF_BASE + miniExplosion__DAMAGE_COEF_PER_LEVEL * level ) + ( miniExplosion__DAMAGE_BASE + miniExplosion__DAMAGE_PER_LEVEL * level )
    local timer t
    call SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) * miniExplosion__MANA_COEF)


    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)



    call instantEffect(miniExplosion__EFFECT_PATH , sx , sy , 0.8 + level * 0.2)
    call GroupEnumUnitsInRange(g, sx, sy, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or max >= miniExplosion__MAX_COUNT
        //call instantEffectTarget(EFFECT_PATH, dummy, "origin", 1.)
        if ddamage > max_damage then
            call dealSpellDamage(caster , dummy , ddamage)
        else
            call dealSpellDamage(caster , dummy , max_damage)
        endif
        set max = max + 1
        call GroupRemoveUnit(g, dummy)
    endloop
    if GetUnitAbilityLevel(caster, 'A03Y') >= 1 then
        set dummy = CreateUnit(GetOwningPlayer(caster), 'h016', sx, sy, 270.)
        call SetUnitAbilityLevel(dummy, 'S001', GetUnitAbilityLevel(caster, 'A03Y'))
        call UnitApplyTimedLife(dummy, 'BTLF', MAZOKU_TIME)
        set t = CreateTimer()
        call SaveUnitHandle(hash, GetHandleId(t), MAZOKU_KEY, dummy)
        call SaveUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY, caster)
        call TimerStart(t, 1., true, function miniExplosion__time)
    endif
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function miniExplosion__start takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    call timedAlarm(caster , 255 , 0 , 0 , GetSpellTargetX() , GetSpellTargetY() , miniExplosion__TIME_CAST , 3 , miniExplosion__SPELL_TEXT_ID)
    call SaveReal(hash, GetHandleId(caster), miniExplosion__MEG_X, GetSpellTargetX())
    call SaveReal(hash, GetHandleId(caster), miniExplosion__MEG_Y, GetSpellTargetY())

endfunction

function miniExplosion__onCancel takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , miniExplosion__SPELL_TEXT_ID)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , miniExplosion__SPELL_TEXT_ID)
        call s__Spell_destroy(spell)
    endif

endfunction

function miniExplosion__conditions takes nothing returns boolean
    return GetSpellAbilityId() == miniExplosion__SPELL_ID
endfunction

function miniExplosion__init takes nothing returns nothing
    call addCastTrigger(function miniExplosion__start , function miniExplosion__conditions)
    call addFinishCastTrigger(function miniExplosion__actions , function miniExplosion__conditions)
    call addCancelCastTrigger(function miniExplosion__onCancel , function miniExplosion__conditions)
endfunction

// scope miniExplosion ends
// END IMPORT OF scripts/\spells/\heroes/megumin/miniExplosion.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/chomusukeFirst.vj
// scope chomusukeFirst begins


function chomusukeFirst__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.
    local unit u

    local real angle = 360. / chomusukeFirst__COUNT
    local integer damage = chomusukeFirst__MIN_DAMAGE + chomusukeFirst__DAMAGE_PER_LEVEL * level
    local integer health = chomusukeFirst__MIN_HEALTH + chomusukeFirst__HEALTH_PER_LEVEL * level
    local integer armor = chomusukeFirst__MIN_ARMOR

    local integer count = 0

    loop
        exitwhen count == chomusukeFirst__COUNT
        set x = polarX(casterX , chomusukeFirst__RANGE , angle * count)
        set y = polarY(casterY , chomusukeFirst__RANGE , angle * count)

        set u = LoadUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY)
        call KillUnit(u)
        call ShowUnit(u, false)

        set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(caster), chomusukeFirst__UNIT_ID, x, y, angle * count)
        call instantEffectTarget(chomusukeFirst__EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        call SaveUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY, bj_lastCreatedUnit)
        call SaveUnitHandle(hash, GetHandleId(bj_lastCreatedUnit), MEGUMIN_KEY, caster)
        set count = count + 1
    endloop

endfunction

function chomusukeFirst__onDamageActions takes nothing returns nothing
    local unit meguminUnit = GetTriggerUnit()
    local unit dummy = GetEventDamageSource()
    local unit chomusukeUnit = LoadUnitHandle(hash, GetHandleId(meguminUnit), CHOMUSUKE_KEY)
    if Chance(chomusukeFirst__BASE_CHANCE) and IsUnitAliveBJ(chomusukeUnit) then
        call dealSpellDamage(dummy , chomusukeUnit , GetEventDamage())
        //call setEventDamage(0)
        call addUnitHealth(meguminUnit , GetEventDamage())
    endif
endfunction

function chomusukeFirst__onDamageConditions takes nothing returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'H015'
endfunction

function chomusukeFirst__conditions takes nothing returns boolean
    return GetSpellAbilityId() == chomusukeFirst__SPELL_ID
endfunction

function chomusukeFirst__init takes nothing returns nothing
    call addCastTrigger(function chomusukeFirst__actions , function chomusukeFirst__conditions)
    call addOnPhysicDamageTrigger(function chomusukeFirst__onDamageActions , function chomusukeFirst__onDamageConditions)
endfunction

// scope chomusukeFirst ends
// END IMPORT OF scripts/\spells/\heroes/megumin/chomusukeFirst.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/chomusukeSecond.vj

// scope chomusukeSecond begins


function chomusukeSecond___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit u = LoadUnitHandle(hash, GetHandleId(caster), MEGUMIN_KEY)
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    local real dmg = GetUnitState(u, UNIT_STATE_MANA) / chomusukeSecond___NEED_MANA * chomusukeSecond___DAMAGE

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , dmg , false , "" , x , y , chomusukeSecond___RANGE , filter)
    call instantEffect(SUICIDE_SQUAD_EFFECT_PATH , x , y , 2.5)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function chomusukeSecond___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), chomusukeSecond___SPELL_ID) > 0 and GetUnitTypeId(GetTriggerUnit()) == chomusukeSecond___UNIT_ID
endfunction

function chomusukeSecond___init takes nothing returns nothing
    call addDeathTrigger(function chomusukeSecond___actions , function chomusukeSecond___conditions)
endfunction

// scope chomusukeSecond ends


// END IMPORT OF scripts/\spells/\heroes/megumin/chomusukeSecond.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/redMazoku.vj
// scope redMazoku begins


function redMazoku___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    call AddUnitMaxMana(caster , redMazoku___MANA_PER_LEVEL)
    call addUnitMana(caster , redMazoku___MANA_PER_LEVEL)
    call AddUnitManaRegen(caster , redMazoku___MANA_REGEN_PER_LEVEL)
endfunction

function redMazoku___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))
    local integer level = GetUnitAbilityLevel(caster, redMazoku___SPELL_ID)

    if UnitHasBuffBJ(target, 'B00F') then
        call dealSpellDamage(caster , target , MAZOKU_DAMAGE * level * redMazoku___PERIODIC * redMazoku___MAZOKU_DAMAGE_HAND_COEF)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function redMazoku___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetEventDamageSource()
    local timer t

    if not UnitHasBuffBJ(target, 'B00F') then
        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)
        call CastAbilityTargetWidget(redMazoku___BUFF_ID , target , target , 1 , true)

        call TimerStart(t, redMazoku___PERIODIC, true, function redMazoku___periodic)
    endif
endfunction

function redMazoku___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), redMazoku___SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function redMazoku___conditions takes nothing returns boolean
    return GetLearnedSkill() == redMazoku___SPELL_ID
endfunction

function redMazoku___init takes nothing returns nothing
    call addLearnTrigger(function redMazoku___actions , function redMazoku___conditions)
    call addOnPhysicDamageTrigger(function redMazoku___onDamageActions , function redMazoku___onDamageConditions)
endfunction

// scope redMazoku ends
// END IMPORT OF scripts/\spells/\heroes/megumin/redMazoku.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/megumin/explosion.vj

// scope Explosion begins


function Explosion___sleepEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))

    call PauseUnit(u, false)
    call SetUnitAnimation(u, "stand")
    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Explosion___time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit dummy = LoadUnitHandle(hash, GetHandleId(t), MAZOKU_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY)
    local unit dummyk
    local real level = GetUnitAbilityLevel(caster, 'A03Y')
    local real x = GetUnitX(dummy)
    local real y = GetUnitY(dummy)
    local real range = MAZOKU_RANGE * Explosion___MEGA_EXPLOSION_COEF
    local boolexpr filter
    local group g = CreateGroup()

    if IsUnitAliveBJ(dummy) then
        set lj_unit = dummy
        set filter = Filter(function enemyLifeFilter)

        call GroupEnumUnitsInRange(g, x, y, range, filter)
        loop
            set dummyk = FirstOfGroup(g)
            exitwhen dummyk == null

            call dealSpellDamage(caster , dummyk , level * MAZOKU_DAMAGE)

            call GroupRemoveUnit(g, dummyk)
        endloop
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif
    set g = null
    call DestroyGroup(g)
endfunction

function Explosion___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real level = GetUnitAbilityLevel(caster, Explosion___SPELL_ID)
    local real x = LoadReal(hash, GetHandleId(caster), StringHash("x"))
    local real y = LoadReal(hash, GetHandleId(caster), StringHash("y"))
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy
    local timer t = CreateTimer()
    local timer tt

    local real ddamage = 0.


    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    call instantEffect(Explosion___EFFECT_PATH , x , y , 15.)
    call GroupEnumUnitsInRange(g, x, y, Explosion___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set ddamage = Explosion___DAMAGE + Explosion___DAMAGE_LEVEL_COEF * level
        else
            set ddamage = Explosion___DAMAGE + Explosion___DAMAGE_LEVEL_COEF * level * Explosion___BUILD_DMG_COEF
        endif
        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Explosion___STUN_TIME / 2)
        else
            call stunUnit(dummy , Explosion___STUN_TIME)
        endif


        call dealSpellDamage(caster , dummy , ddamage)

        call GroupRemoveUnit(g, dummy)
    endloop

    if GetUnitAbilityLevel(caster, 'A03Y') >= 1 then
        set dummy = CreateUnit(GetOwningPlayer(caster), 'h016', x, y, 270.)
        call SetUnitAbilityLevel(dummy, 'S001', GetUnitAbilityLevel(caster, 'A03Y'))
        call UnitApplyTimedLife(dummy, 'BTLF', MAZOKU_TIME)
        call SetUnitScale(dummy, 2., 2., 2.)
        set tt = CreateTimer()
        call SaveUnitHandle(hash, GetHandleId(tt), MAZOKU_KEY, dummy)
        call SaveUnitHandle(hash, GetHandleId(tt), MAZOKUU_KEY, caster)
        call TimerStart(tt, 1., true, function Explosion___time)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    call PauseUnit(caster, true)
    call SetUnitAnimation(caster, "spell channel five")
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), caster)
    call TimerStart(t, Explosion___TIME_SLEEP, false, function Explosion___sleepEnd)
endfunction

function Explosion___onCast takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local unit caster = GetTriggerUnit()
    call SaveReal(hash, GetHandleId(caster), StringHash("x"), x)
    call SaveReal(hash, GetHandleId(caster), StringHash("y"), y)
    call timedAlarm(caster , 255 , 0 , 0 , x , y , Explosion___TIME_CAST , 5 , Explosion___SPELL_NAME)
endfunction

function Explosion___onCancel takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , Explosion___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , Explosion___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function Explosion___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Explosion___SPELL_ID
endfunction


function Explosion___init takes nothing returns nothing
    call addStartCastTrigger(function Explosion___onCast , function Explosion___conditions)
    call addCancelCastTrigger(function Explosion___onCancel , function Explosion___conditions)
    call addFinishCastTrigger(function Explosion___actions , function Explosion___conditions)
    call addDeathTrigger(function Explosion___onCancel , function sleep__onDeathConditions)
endfunction

// scope Explosion ends
// END IMPORT OF scripts/\spells/\heroes/megumin/explosion.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/nathrezim/oversaturation.vj
// scope oversaturation begins


function oversaturation___onEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY)
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

endfunction

function oversaturation___onPeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY)
    local real level = GetUnitAbilityLevel(caster, oversaturation___SPELL_ID)
    local real drainHeal = ( oversaturation___DRAIN_HEAL + oversaturation___DRAIN_HEAL_PER_LEVEL * level ) * oversaturation___PERIODIC
    local real drainMana = oversaturation___DRAIN_MANA * oversaturation___PERIODIC * level
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
    local group g = CreateGroup()
    local unit ug
    local boolexpr filter
    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), oversaturation___RANGE, filter)
    loop
        set ug = FirstOfGroup(g)
        call dealSpellDamage(caster , ug , drainHeal)
        call AddUnitMaxLife(caster , drainHeal * oversaturation___DRAIN_COEF)
        call addUnitHealth(caster , drainHeal * oversaturation___DRAIN_COEF * 2)
        set heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
        set mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
        call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, heal + drainHeal * oversaturation___DRAIN_COEF)
        if GetUnitState(ug, UNIT_STATE_MANA) > 0 then
            call addUnitMana(ug , drainMana * - 1)
            call AddUnitMaxMana(caster , drainMana * oversaturation___DRAIN_COEF)
            call addUnitMana(caster , drainMana * oversaturation___DRAIN_COEF)
            call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, mana + drainMana * oversaturation___DRAIN_COEF)
        endif
        call instantEffectTarget(oversaturation___EFFECT_PATH , ug , "origin" , 0.8)
        exitwhen ug == null
        call GroupRemoveUnit(g, ug)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function oversaturation___onDeathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY)
    local timer tEnd = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMEREND_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call PauseTimer(t)
    call PauseTimer(tEnd)
    call DestroyTimer(t)
    call DestroyTimer(tEnd)
    call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, 0)

endfunction

function oversaturation___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY, t)
    call SaveUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY, caster)
    call TimerStart(t, oversaturation___PERIODIC, true, function oversaturation___onPeriodic)
    //call CreateTimedPentagram(GetUnitX(caster), GetUnitY(caster), 600, "DRAL", 15)

endfunction

function oversaturation___stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY)
    local timer tEnd = CreateTimer()
    local real duration = oversaturation___DURATION_BASE


    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

    call SaveUnitHandle(hash, GetHandleId(tEnd), oversaturation___UNIT_KEY, caster)
    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation___TIMEREND_KEY, tEnd)

    call TimerStart(tEnd, duration, false, function oversaturation___onEnd)

endfunction

//===========================================================================

function oversaturation___onDeathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), oversaturation___SPELL_ID) > 0
endfunction

function oversaturation___conditions takes nothing returns boolean
    return GetSpellAbilityId() == oversaturation___SPELL_ID
endfunction

function oversaturation___init takes nothing returns nothing
    call addStartCastTrigger(function oversaturation___actions , function oversaturation___conditions)
    call addFinishCastTrigger(function oversaturation___stopActions , function oversaturation___conditions)
    call addCancelCastTrigger(function oversaturation___stopActions , function oversaturation___conditions)
    call addDeathTrigger(function oversaturation___onDeathActions , function oversaturation___onDeathConditions)
endfunction

// scope oversaturation ends
// END IMPORT OF scripts/\spells/\heroes/nathrezim/oversaturation.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/nathrezim/pentagram.vj
// scope pentagram begins


function pentagram___onDebuff takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local group g = LoadGroupHandle(hash, GetHandleId(t), pentagram___GROUP_KEY)
    local unit ug
    local boolean result

    loop
        set ug = FirstOfGroup(g)

        set result = LoadBoolean(hash, GetHandleId(ug), pentagram___DEBUFF_KEY)
        if result then
            call AddUnitLifeRegen(ug , LoadReal(hash, GetHandleId(ug), pentagram___REGEN_KEY))
            call SaveReal(hash, GetHandleId(ug), pentagram___REGEN_KEY, 0)
            call SaveBoolean(hash, GetHandleId(ug), pentagram___DEBUFF_KEY, false)
        endif
        exitwhen ug == null
        call GroupRemoveUnit(g, ug)
    endloop

    call FlushChildHashtable(hash, GetHandleId(t))
    call DestroyGroup(g)
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function pentagram___onEnd takes nothing returns nothing
    local timer tEnd = GetExpiredTimer()
    local timer t = LoadTimerHandle(hash, GetHandleId(tEnd), pentagram___TIMER_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), pentagram___UNIT_KEY)
    local integer user = sc__User_get(getOwnerId(caster))
    local real pentX = LoadReal(hash, GetHandleId(t), pentagram___X_KEY)
    local real pentY = LoadReal(hash, GetHandleId(t), pentagram___Y_KEY)
    local real health = LoadReal(hash, GetHandleId(t), pentagram___SOLOHERO_HP_KEY)
    local integer damage = LoadInteger(hash, GetHandleId(t), pentagram___SOLOHERO_DMG_KEY)
    local real armor = pentagram___SOLOHERO_BASE_ARM + LoadReal(hash, GetHandleId(t), pentagram___SOLOHERO_ARM_KEY)

    if s__User_hasSoloHero(user) then
        set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , pentagram___SOLOHERO_UNIT_ID , pentX , pentY , 0 , pentagram___SOLOHERO_DURATION)
        call instantEffectTarget(pentagram___SOLOHERO_EFFECT_TARGET , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , pentagram___SOLOHERO_BASE_HP + health * pentagram___SOLOHERO_DRAIN_COEF)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, pentagram___SOLOHERO_BASE_HP + health * pentagram___SOLOHERO_DRAIN_COEF)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , pentagram___SOLOHERO_BASE_DMG + R2I(I2R(damage) * pentagram___SOLOHERO_DRAIN_COEF / 20))
        call SetUnitArmour(bj_lastCreatedUnit , pentagram___SOLOHERO_BASE_ARM + armor * pentagram___SOLOHERO_DRAIN_COEF / 75)
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call FlushChildHashtable(hash, GetHandleId(tEnd))
    call PauseTimer(t)
    call PauseTimer(tEnd)
    call DestroyTimer(t)
    call DestroyTimer(tEnd)

endfunction

function pentagram___onPeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local timer tDebaff = CreateTimer()

    local unit caster = LoadUnitHandle(hash, GetHandleId(t), pentagram___UNIT_KEY)
    local real radius = LoadReal(hash, GetHandleId(t), pentagram___RANGE_KEY)
    local real pentX = LoadReal(hash, GetHandleId(t), pentagram___X_KEY)
    local real pentY = LoadReal(hash, GetHandleId(t), pentagram___Y_KEY)
    local real drainHeal = LoadReal(hash, GetHandleId(t), pentagram___DRAIN_KEY)
    local group g = CreateGroup()
    local group gDebuff = CreateGroup()
    local boolexpr filter
    local unit ug
    local boolean result
    local integer count = 0

    local integer user = sc__User_get(getOwnerId(caster))
    local real health
    local integer damage
    local real armor

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, pentX, pentY, radius, filter)
    call GroupEnumUnitsInRange(gDebuff, pentX, pentY, radius, filter)

    call SaveGroupHandle(hash, GetHandleId(tDebaff), pentagram___GROUP_KEY, gDebuff)

    loop
        set ug = FirstOfGroup(g)

        set result = LoadBoolean(hash, GetHandleId(ug), pentagram___DEBUFF_KEY)
        if not result then
            call SaveReal(hash, GetHandleId(ug), pentagram___REGEN_KEY, GetWidgetLifeRegen(ug))
            call AddUnitLifeRegen(ug , GetWidgetLifeRegen(ug) * - 1)
            call CastAbilityTargetSelf(pentagram___BUFF_ID , ug , 1)
            call SaveBoolean(hash, GetHandleId(ug), pentagram___DEBUFF_KEY, true)
        endif
        call dealSpellDamage(caster , ug , drainHeal)
        if s__User_hasSoloHero(user) then

            set health = LoadReal(hash, GetHandleId(t), pentagram___SOLOHERO_HP_KEY)
            set damage = LoadInteger(hash, GetHandleId(t), pentagram___SOLOHERO_DMG_KEY)
            set armor = LoadReal(hash, GetHandleId(t), pentagram___SOLOHERO_ARM_KEY)

            call SaveReal(hash, GetHandleId(t), pentagram___SOLOHERO_ARM_KEY, armor + drainHeal)
            call SaveReal(hash, GetHandleId(t), pentagram___SOLOHERO_HP_KEY, health + drainHeal)
            call SaveInteger(hash, GetHandleId(t), pentagram___SOLOHERO_DMG_KEY, R2I(damage + drainHeal))

        endif
        exitwhen ug == null or count > pentagram___MAX_COUNT
        call GroupRemoveUnit(g, ug)
        set count = count + 1
    endloop

    call TimerStart(tDebaff, pentagram___DURATION_DEBAFF, false, function pentagram___onDebuff)


    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction


function pentagram___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()
    local timer tEnd = CreateTimer()
    local real level = GetUnitAbilityLevel(caster, pentagram___SPELL_ID)
    local real radius = pentagram___RANGE_BASE + pentagram___RANGE_PER_LEVEL * level
    local real pentX = GetUnitX(caster)
    local real pentY = GetUnitY(caster)
    local real drainHeal = ( pentagram___DRAIN_BASE + pentagram___DRAIN_PER_LEVEL * level ) * pentagram___PERIODIC
    local integer user = sc__User_get(getOwnerId(caster))

    call SaveUnitHandle(hash, GetHandleId(t), pentagram___UNIT_KEY, caster)
    call SaveReal(hash, GetHandleId(t), pentagram___X_KEY, pentX)
    call SaveReal(hash, GetHandleId(t), pentagram___Y_KEY, pentY)
    call SaveReal(hash, GetHandleId(t), pentagram___RANGE_KEY, radius)
    call SaveReal(hash, GetHandleId(t), pentagram___DRAIN_KEY, drainHeal)

    call TimerStart(t, pentagram___PERIODIC, true, function pentagram___onPeriodic)

    call SaveTimerHandle(hash, GetHandleId(tEnd), pentagram___TIMER_KEY, t)

    call TimerStart(tEnd, pentagram___DURATION_BASE, false, function pentagram___onEnd)

    call CreateTimedPentagram(pentX , pentY , radius , pentagram___EFFECT_PENTAGRAM , pentagram___EFFECT_PENT , pentagram___DURATION_BASE)

    if s__User_hasSoloHero(user) then
        call timedEffect(pentagram___SOLOHERO_EFFECT_PATH , pentX , pentY , pentagram___DURATION_BASE , 1)
    endif

endfunction


//===========================================================================


function pentagram___conditions takes nothing returns boolean
    return GetSpellAbilityId() == pentagram___SPELL_ID
endfunction

function pentagram___init takes nothing returns nothing
    call addCastTrigger(function pentagram___actions , function pentagram___conditions)
endfunction

// scope pentagram ends
// END IMPORT OF scripts/\spells/\heroes/nathrezim/pentagram.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/nathrezim/lifeSteal.vj
// scope lifeSteal begins



function lifeSteal__SetTime takes nothing returns nothing
    local timer timerz = GetExpiredTimer()
    local unit lcast = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena"))
    local unit ltarget = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena1"))
    local real timez = LoadReal(hash, GetHandleId(timerz), StringHash("Zamena3"))
    local lightning llig
    local integer user = sc__User_get(getOwnerId(lcast))
    local real drainHeal = LoadReal(hash, GetHandleId(timerz), StringHash("Drain"))
    set llig = LoadLightningHandle(hash, GetHandleId(timerz), StringHash("Zamena4"))
    set timez = timez - lifeSteal__PERIODIC
    set lifeSteal__unitx = GetUnitX(lcast)
    set lifeSteal__unity = GetUnitY(lcast)
    set lifeSteal__unitax = GetUnitX(ltarget)
    set lifeSteal__unitay = GetUnitY(ltarget)
    call MoveLightningEx(llig, true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
    if timez <= 0 or distanceBetweenPoints(lifeSteal__unitx , lifeSteal__unity , lifeSteal__unitax , lifeSteal__unitay) > lifeSteal__MAX_DISTANCE or not IsUnitAliveBJ(lcast) or not IsUnitAliveBJ(ltarget) then
        call DestroyLightning(llig)
        set timez = 0
        call DestroyTimer(timerz)
        call FlushChildHashtable(hash, GetHandleId(timerz))
    else
        call dealSpellDamage(lcast , ltarget , drainHeal)
        if not s__User_hasSoloHero(user) then
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1)
        else
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1 * lifeSteal__SOLOHERO_DRAIN_COEF)
        endif
        call SaveReal(hash, GetHandleId(timerz), StringHash("Zamena3"), timez)
    endif
endfunction

function lifeSteal__actions takes nothing returns nothing
    local timer array timerz
    local lightning lig
    local real timez
    local real level
    local real drainHeal
    local real count = 0
    local boolexpr filter
    local group g = CreateGroup()
    local real angle
    local real x
    local real y
    local unit dummy
    local integer max = lifeSteal__MAX_COUNT
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    if s__User_hasSoloHero(user) then
        set max = lifeSteal__SOLOHERO_MAX_COUNT
    endif

    set timerz[1] = CreateTimer()
    set lifeSteal__target = GetSpellTargetUnit()
    set lifeSteal__cast = GetTriggerUnit()
    set level = GetUnitAbilityLevel(lifeSteal__cast, lifeSteal__SPELL_ID)
    set drainHeal = ( lifeSteal__DRAIN_BASE + lifeSteal__DRAIN_PER_LEVEL * level ) * lifeSteal__PERIODIC
    set timez = lifeSteal__TIME
    set lifeSteal__unitx = GetUnitX(lifeSteal__cast)
    set lifeSteal__unity = GetUnitY(lifeSteal__cast)
    set lifeSteal__unitax = GetUnitX(lifeSteal__target)
    set lifeSteal__unitay = GetUnitY(lifeSteal__target)
    set angle = Angle(GetUnitX(lifeSteal__cast) , GetUnitY(lifeSteal__cast) , GetUnitX(lifeSteal__target) , GetUnitY(lifeSteal__target))
    set x = GetUnitX(lifeSteal__target) + lifeSteal__RANGE * Cos(angle)
    set y = GetUnitY(lifeSteal__target) + lifeSteal__RANGE * Sin(angle)
    set lig = AddLightningEx("DRAL", true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena"), lifeSteal__cast)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena1"), lifeSteal__target)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Zamena3"), timez)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Drain"), drainHeal)
    call SaveLightningHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena4"), lig)
    call TimerStart(timerz[1], lifeSteal__PERIODIC, true, function lifeSteal__SetTime)
    set count = count + 1

    set lj_casterUnit = lifeSteal__cast
    set lj_unit = lifeSteal__target
    set filter = Filter(function enemyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, lifeSteal__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max
        if lifeSteal__target != dummy then
            set timerz[R2I(count) + 1] = CreateTimer()
            set lig = AddLightningEx("DRAL", true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena"), lifeSteal__cast)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena1"), dummy)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena3"), timez)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Drain"), drainHeal)
            call SaveLightningHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena4"), lig)
            call TimerStart(timerz[R2I(count) + 1], lifeSteal__PERIODIC, true, function lifeSteal__SetTime)
            set count = count + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
endfunction

//===========================================================================
function lifeSteal__conditions takes nothing returns boolean
    return GetSpellAbilityId() == lifeSteal__SPELL_ID
endfunction

function lifeSteal__init takes nothing returns nothing
    call addCastTrigger(function lifeSteal__actions , function lifeSteal__conditions)
endfunction

// scope lifeSteal ends

// END IMPORT OF scripts/\spells/\heroes/nathrezim/lifeSteal.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/nathrezim/vampAura.vj
// END IMPORT OF scripts/\spells/\heroes/nathrezim/vampAura.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/nathrezim/obelisk.vj
// scope obelisk begins




function s__obelisk_onEndActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call KillUnit(s__Spell_dummy[spell])
    call ShowUnit(s__Spell_dummy[spell], false)
    call ShowEffect(s__Spell_eff[spell] , false)
endfunction

function s__obelisk_onPeriodicActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if isUnitAlive(s__Spell_dummy[spell]) then
        call summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , s__Spell_summonId[spell] , getRandomXInRange(GetUnitX(s__Spell_dummy[spell]) , s__Spell_range[spell]) , getRandomXInRange(GetUnitY(s__Spell_dummy[spell]) , s__Spell_range[spell]) , 270. , s__obelisk_UNIT_SUMMON_TIME)

        set lj_unit = s__Spell_caster[spell]
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(s__Spell_dummy[spell]), GetUnitY(s__Spell_dummy[spell]), s__Spell_range[spell], filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call timedEffectTarget(s__obelisk_DAMAGE_EFFECT_PATH , dummy , "origin" , 1. , 1.)
            call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            if not isUnitAlive(dummy) then
                if IsUnitType(dummy, UNIT_TYPE_HERO) then
                    set s__Spell_time[spell] = s__Spell_time[spell] + s__obelisk_TIME_PER_HERO
                else
                    set s__Spell_time[spell] = s__Spell_time[spell] + s__obelisk_TIME_PER_UNIT
                endif
            endif

            call GroupRemoveUnit(g, dummy)
        endloop

        call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    else
        call s__periodicSpell_destroy(ps)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function s__obelisk_onCast takes integer this_, integer data returns nothing
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local integer spell = s__Spell_make()
    local integer ps = 0

    set s__Spell_eff[spell] = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]))
    call SetEffectScale(s__Spell_eff[spell] , s__obelisk_EFFECT_SCALE[this_])

    set s__Spell_name[spell] = s__obelisk_HASH_ID[this_]
    set s__Spell_dummy[spell] = CreateUnit(s__User_playerObj[s__spellData_user[data]], s__obelisk_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_damage[spell] = damage
    set s__Spell_range[spell] = s__obelisk_RANGE[this_]
    set s__Spell_summonId[spell] = s__obelisk_UNIT_SUMMON_ID[this_]
    set s__Spell_time[spell] = s__obelisk_DEFAULT_TIME[this_]
    set s__Spell_periodic[spell] = s__obelisk_PERIODIC[this_]
    set s__Spell_isExpired[spell] = true
    set s__Spell_tt[spell] = createCaptureTextTag(s__User_playerObj[s__spellData_user[data]] , s__Spell_time[spell] , sc__Vector2_getX(s__spellData_pointPos[data]) , sc__Vector2_getY(s__spellData_pointPos[data]))
    set s__Spell_onLoopMethod[spell] = "s__obelisk_onPeriodicActions"
    set s__Spell_onEndMethod[spell] = "s__obelisk_onEndActions"

    call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    call setTimedInvul(s__Spell_dummy[spell] , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(s__Spell_dummy[spell], "alternate")

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, s__spellData_caster[data] , s__obelisk_HASH_ID[this_])
endfunction

//Implemented from module staticModule:


function s__obelisk_make takes integer abilityId returns integer
    local integer obj = s__obelisk__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__obelisk_onInit takes nothing returns nothing
    call s__obelisk_make('AZ10')
endfunction


// scope obelisk ends


// END IMPORT OF scripts/\spells/\heroes/nathrezim/obelisk.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/aqua/waterPunch.vj

// scope waterPunch begins



function waterPunch___spellAllyFilter takes nothing returns boolean
    return allyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function waterPunch_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if s__Spell_distance[spell] > 0 then
        set s__Spell_x[spell] = polarX(s__Spell_x[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_y[spell] = polarY(s__Spell_y[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_distance[spell] = s__Spell_distance[spell] - s__Spell_speed[spell]
        call SetEffectX(s__Spell_missle[spell] , s__Spell_x[spell])
        call SetEffectY(s__Spell_missle[spell] , s__Spell_y[spell])

        set lj_unit = s__Spell_caster[spell]
        set lj_group = s__Spell_g[spell]
        set filter = Filter(function blizzard___spellFilter)
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], waterPunch___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            else
                call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell] * waterPunch___DAMAGE_UNDEAD_COEF)
            endif
            call GroupAddUnit(s__Spell_g[spell], dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

        set filter = Filter(function waterPunch___spellAllyFilter)
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], waterPunch___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call healUnit(s__Spell_caster[spell] , dummy , s__Spell_heal[spell] , false , false , true)

            call GroupAddUnit(s__Spell_g[spell], dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

    else
        call s__Spell_destroy(spell)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set ps = 0
    set spell = 0
endfunction

function waterPunch___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, waterPunch___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = c
    set s__Spell_g[spell] = CreateGroup()
    set s__Spell_damage[spell] = waterPunch___BASE_DAMAGE + waterPunch___DAMAGE_PER_LEVEL * level
    set s__Spell_heal[spell] = waterPunch___BASE_HEAL + waterPunch___HEAL_PER_LEVEL * level
    set s__Spell_x[spell] = GetUnitX(c)
    set s__Spell_y[spell] = GetUnitY(c)
    set s__Spell_speed[spell] = waterPunch___SPEED
    set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , GetSpellTargetX() , GetSpellTargetY())
    set s__Spell_time[spell] = 1.
    set s__Spell_isExpired[spell] = false
    set s__Spell_periodic[spell] = waterPunch___PERIODIC
    set s__Spell_distance[spell] = waterPunch___DISTANCE
    set s__Spell_missle[spell] = AddSpecialEffect(waterPunch___EFFECT_PATH, s__Spell_x[spell], s__Spell_y[spell])
    set s__Spell_onLoopMethod[spell] = "waterPunch_onLoop"

    call SetEffectScale(s__Spell_missle[spell] , 1.35)
    call SetEffectYaw(s__Spell_missle[spell] , s__Spell_angle[spell])

    call s__periodicSpell_newWithStruct(spell)

endfunction

//===========================================================================
function waterPunch___conditions takes nothing returns boolean
    return GetSpellAbilityId() == waterPunch___SPELL_ID
endfunction

function waterPunch___init takes nothing returns nothing
    call addCastTrigger(function waterPunch___actions , function waterPunch___conditions)
endfunction

// scope waterPunch ends
// END IMPORT OF scripts/\spells/\heroes/aqua/waterPunch.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/aqua/blessing.vj

// scope blessing begins


function blessing___actions takes nothing returns nothing
    local group g = CreateGroup()
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, blessing___SPELL_ID)
    local boolexpr filter
    local unit dummy
    local real count = 0

    local real value = blessing___HEAL_PER_LEVEL * level + blessing___BASE_HEAL
    local real max_count = blessing___MAX_COUNT_LEVEL * level + blessing___BASE_MAX_COUNT


    set lj_unit = caster

    set filter = Filter(function allyLifeFilter)


    call healUnit(caster , caster , value , false , false , true)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , value , false , false , true)

        call instantEffectTarget(blessing___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    set filter = Filter(function allyDeadOrganicNoHeroFilter)

    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max_count

        call reviveUnit(dummy , blessing___RES_EFFECT_PATH)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, GetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE) * blessing___RES_COEF)
        set count = count + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//===========================================================================
function blessing___conditions takes nothing returns boolean
    return GetSpellAbilityId() == blessing___SPELL_ID
endfunction

function blessing___init takes nothing returns nothing
    call addCastTrigger(function blessing___actions , function blessing___conditions)
endfunction

// scope blessing ends
// END IMPORT OF scripts/\spells/\heroes/aqua/blessing.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/aqua/waterSurface.vj
// scope waterSurface begins


function waterSurface___new takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local boolean bool = false

    call SaveBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY, bool)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local real x = LoadReal(hash, GetHandleId(t), StringHash("x"))
    local real y = LoadReal(hash, GetHandleId(t), StringHash("y"))
    local integer level = GetUnitAbilityLevel(caster, waterSurface___SPELL_ID)
    local boolexpr filter
    local unit dummy
    local group g = CreateGroup()

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, waterSurface___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , dummy , waterSurface___DAMAGE_PER_LEVEL * level + waterSurface___BASE_DAMAGE)
        else
            call dealSpellDamage(caster , dummy , ( waterSurface___DAMAGE_PER_LEVEL * level + waterSurface___BASE_DAMAGE ) * waterSurface___DAMAGE_UNDEAD_COEF)
        endif

        call GroupRemoveUnit(g, dummy)
    endloop


    set lj_casterUnit = caster
    set lj_unit = caster

    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, waterSurface___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , waterSurface___HEAL_PER_LEVEL * level , false , false , true)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    call instantEffect(waterSurface___EFFECT_PATH , x , y , waterSurface___SCALE)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetEventDamageSource()
    local timer t
    local timer tEnd
    local boolean bool = LoadBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY)
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    if not bool then
        set tEnd = CreateTimer()
        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(tEnd), StringHash("caster"), caster)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("x"), x)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("y"), y)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)

        call SaveBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY, true)

        call timedEffect(waterSurface___WARNING_EFFECT_PATH , x , y , waterSurface___END , waterSurface___SCALE * 1.875)

        call TimerStart(tEnd, waterSurface___END, false, function waterSurface___periodic)
        call TimerStart(t, waterSurface___PERIODIC, false, function waterSurface___new)
    endif
endfunction

function waterSurface___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), waterSurface___SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function waterSurface___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function waterSurface___onDamageActions , function waterSurface___onDamageConditions)
endfunction

// scope waterSurface ends
// END IMPORT OF scripts/\spells/\heroes/aqua/waterSurface.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/archmage/manaExp.vj
// scope manaExp begins


function s__manaExp_onCast takes integer this_, integer data returns nothing
    local real damage = s__manaExp_BASE_DAMAGE[this_] + s__manaExp_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]

    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    call timedEffectTarget(s__manaExp_EFFECT_PATH[this_] , s__spellData_caster[data] , "overhead" , 1. , 1.)

    set lj_unit = s__spellData_caster[data]
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__manaExp_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(s__spellData_caster[data] , dummy , damage)
        call instantEffectTarget(s__manaExp_TARGET_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//Implemented from module staticModule:


function s__manaExp_make takes integer abilityId returns integer
    local integer obj = s__manaExp__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__manaExp_onInit takes nothing returns nothing
    call s__manaExp_make('AZ01')
endfunction


// scope manaExp ends

// END IMPORT OF scripts/\spells/\heroes/archmage/manaExp.vj
// BEGIN IMPORT OF scripts/\spells/\heroes/archmage/wonderfulStream.vj
// scope wonderfulStream begins



function s__wonderfulStream_onCast takes integer this_, integer data returns nothing

endfunction

function s__wonderfulStream_onPeriodic takes integer this_, integer data returns nothing
    call error("work")
    call sc__wonderfulStream_setSpellStatus(this_, s__spellData_caster[data] , true)
    call AddSpecialEffectTarget(s__wonderfulStream_WEAPON_EFFECT_PATH[this_], s__spellData_caster[data], "weapon")
endfunction


function s__wonderfulStream_isSpellActive takes integer this_, unit caster returns boolean
    return LoadBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"))
endfunction

function s__wonderfulStream_periodicConditions takes integer this_, unit caster returns boolean
    return not s__wonderfulStream_isSpellActive(this_, caster)
endfunction

//Implemented from module staticModule:


function s__wonderfulStream_make takes integer abilityId returns integer
    local integer obj = s__wonderfulStream__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__wonderfulStream_onInit takes nothing returns nothing
    call s__wonderfulStream_make('AZ03')
endfunction


// scope wonderfulStream ends

// END IMPORT OF scripts/\spells/\heroes/archmage/wonderfulStream.vj
// END IMPORT OF scripts/\spells/spellinit.vj
// BEGIN IMPORT OF scripts/\globals/globalsinit.vj
// BEGIN IMPORT OF scripts/\globals/\basics.vj


// END IMPORT OF scripts/\globals/\basics.vj
// BEGIN IMPORT OF scripts/\globals/\effectpaths.vj
// END IMPORT OF scripts/\globals/\effectpaths.vj
// BEGIN IMPORT OF scripts/\globals/\setup.vj


// END IMPORT OF scripts/\globals/\setup.vj
// BEGIN IMPORT OF scripts/\globals/\orders.vj


// END IMPORT OF scripts/\globals/\orders.vj
// BEGIN IMPORT OF scripts/\globals/\defaults.vj

// END IMPORT OF scripts/\globals/\defaults.vj
// END IMPORT OF scripts/\globals/globalsinit.vj
// BEGIN IMPORT OF scripts/\talents/talentsinit.vj
// BEGIN IMPORT OF scripts/\talents/\talents.vj

// END IMPORT OF scripts/\talents/\talents.vj
// BEGIN IMPORT OF scripts/\talents/\talentsdata.vj



// END IMPORT OF scripts/\talents/\talentsdata.vj
// BEGIN IMPORT OF scripts/\talents/\talentsmethods.vj

// END IMPORT OF scripts/\talents/\talentsmethods.vj

// BEGIN IMPORT OF scripts/\talents/\miner.vj
// scope miner begins


function miner___actions takes nothing returns nothing
    local real minerCount = LoadReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY)

    if minerCount > 0 then
        set currentIncome = currentIncome * MINER_COEF
        call SaveReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY, 0)
    else
        set minerCount = minerCount + 1
        call SaveReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY, minerCount)
    endif
endfunction

function miner___conditions takes nothing returns boolean
    return not incomeForTeam and incomeUser != 0 and s__User_hasMiner(incomeUser)
endfunction

function miner___init takes nothing returns nothing
    call addIncomeTrigger(function miner___actions , function miner___conditions)
endfunction

// scope miner ends


// END IMPORT OF scripts/\talents/\miner.vj
// BEGIN IMPORT OF scripts/\talents/\timelord.vj
// scope timelord begins

function timelord_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call sc__User_decreaseSpawnTime(user, TIMELORD_TIME)
endfunction

// scope timelord ends
// END IMPORT OF scripts/\talents/\timelord.vj
// BEGIN IMPORT OF scripts/\talents/\solohero.vj
// scope solohero begins

function solohero_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00B', 1)
    call s__User_disableUnits(user)
    call s__User_disableEliteUnits(user)
    call s__User_disableArmyControlSpells(user)
endfunction

// scope solohero ends
// END IMPORT OF scripts/\talents/\solohero.vj
// BEGIN IMPORT OF scripts/\talents/\holodomor.vj
// scope holodomor begins

function holodomor___onDeathHolodomorAction takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()

    call healUnit(caster , caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) , false , false , true)
    call instantEffect("Objects\\Spawnmodels\\Orc\\Orcblood\\BattrollBlood.mdl" , GetUnitX(target) , GetUnitY(target) , 1.)
    call ShowUnit(target, false)

endfunction

function holodomor___onDeathHolodomorCondition takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetKillingUnit()))
    return not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and sc__User_hasHolodomor(user) and not IsUnitType(GetKillingUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetKillingUnit(), UNIT_TYPE_HERO)
endfunction

function holodomor___onUnitEnteredHolodomorAction takes nothing returns nothing
    call UnitAddAbility(GetTriggerUnit(), 'A01B')
    call UnitMakeAbilityPermanent(GetTriggerUnit(), true, 'A01B')
endfunction

function holodomor___onUnitEnteredHolodomorCondition takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and sc__User_hasHolodomor(user)
endfunction

function holodomor_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)

    set s__User_maxUnits[user] = HOLODOMOR_LIMIT
    set s__User_maxEliteUnits[user] = HOLODOMOR_ELITE_LIMIT
    call s__User_setMaxFood(user, HOLODOMOR_MAX_FOOD)
    //call user.disableFood()

    call addOnMapEnteredTrigger(function holodomor___onUnitEnteredHolodomorAction , function holodomor___onUnitEnteredHolodomorCondition)
    call addDeathTrigger(function holodomor___onDeathHolodomorAction , function holodomor___onDeathHolodomorCondition)
endfunction

// scope holodomor ends
// END IMPORT OF scripts/\talents/\holodomor.vj
// BEGIN IMPORT OF scripts/\talents/\goldenhorde.vj
// scope goldenhorde begins

function goldenhorde__doGoldenHordeAction takes player target returns nothing
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set filter = Filter(function unitFilter)
    call GroupEnumUnitsOfPlayer(g, target, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call AdjustPlayerStateBJ(GOLDEN_HORDE_GOLD, target, PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(target , GOLDEN_HORDE_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function goldenhorde__onPeriodicGoldenHordeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasGoldenHorde(user) then
            call goldenhorde__doGoldenHordeAction(s__User_playerObj[user])
        endif
        set i = i + 1
    endloop
endfunction

function goldenhorde__init takes nothing returns nothing
    call addPeriodicTrigger(function goldenhorde__onPeriodicGoldenHordeAction , null , GOLDEN_HORDE_PERIODIC)
endfunction

// scope goldenhorde ends
// END IMPORT OF scripts/\talents/\goldenhorde.vj
// BEGIN IMPORT OF scripts/\talents/\elitary.vj
// scope elitary begins

function elitary_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00F', 1)
    set s__User_maxEliteUnits[user] = ELITARY_LIMIT


endfunction

// scope elitary ends
// END IMPORT OF scripts/\talents/\elitary.vj
// BEGIN IMPORT OF scripts/\talents/\capitalist.vj
// scope capitalist begins

function capitalist__onCapitalistTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , CAPITALIST_GOLD_END)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist__onCapitalistMediumTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , CAPITALIST_GOLD_MEDIUM)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist_start takes nothing returns nothing
    call AdjustPlayerStateBJ(CAPITALIST_GOLD_START, Player(currentUserId), PLAYER_STATE_RESOURCE_GOLD)
endfunction

function capitalist__init takes nothing returns nothing
    call addTimeTrigger(function capitalist__onCapitalistTimeAction , null , CAPITALIST_WAIT_TIME_END)
    call addTimeTrigger(function capitalist__onCapitalistMediumTimeAction , null , CAPITALIST_WAIT_TIME_MEDIUM)
endfunction

// scope capitalist ends
// END IMPORT OF scripts/\talents/\capitalist.vj
// BEGIN IMPORT OF scripts/\talents/\suicidesquad.vj
// scope suicidesquad begins


function suicidesquad__onDeathSuicideSquad takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local boolexpr filter = null
    local real x = GetUnitX(c)
    local real y = GetUnitY(c)

    set lj_unit = c
    set filter = Filter(function enemyLifeFilter)

    call instantEffect(SUICIDE_SQUAD_EFFECT_PATH , x , y , 2.5)
    call dealSpellDamageAround(c , SUICIDE_SQUAD_DAMAGE , false , "" , x , y , SUICIDE_SQUAD_RANGE , filter)
    call ShowUnit(c, false)
    call DestroyBoolExpr(filter)

    set lj_unit = c
    set filter = Filter(function enemyBuildingFilter)
    call dealSpellDamageAround(c , SUICIDE_SQUAD_DAMAGE / 2 , false , "" , x , y , SUICIDE_SQUAD_RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function suicidesquad__onDeathSuicideSquadConditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return s__User_hasSuicideSquad(user) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function suicidesquad__init takes nothing returns nothing
    call addDeathTrigger(function suicidesquad__onDeathSuicideSquad , function suicidesquad__onDeathSuicideSquadConditions)
endfunction

// scope suicidesquad ends
// END IMPORT OF scripts/\talents/\suicidesquad.vj
// BEGIN IMPORT OF scripts/\talents/\proletarian.vj
// scope proletarian begins

function proletarian_start takes nothing returns nothing
    call SetPlayerTechResearched(Player(currentUserId), 'R00T', 1)
    call SetPlayerTechMaxAllowed(Player(currentUserId), 'h00Y', PROLETARIAN_BUILDER_LIMIT)
endfunction

// scope proletarian ends
// END IMPORT OF scripts/\talents/\proletarian.vj
// BEGIN IMPORT OF scripts/\talents/\fungifromyuggoth.vj
// scope fungifromyuggoth begins

function fungifromyuggoth_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableHero(user)
endfunction

function onEndFungiFromYuggoth takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local real x = GetUnitX(s__Spell_target[spell])
    local real y = GetUnitY(s__Spell_target[spell])

    call KillUnit(s__Spell_target[spell])
    call ShowUnit(s__Spell_target[spell], false)
    call summonUnit(Player(s__Spell_ownerId[spell]) , s__Spell_unitId[spell] , x , y , 270. , 99999)
endfunction

function fungiFromYuggothFilter takes nothing returns boolean
    return unitFilter() and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID and not isUnitElite(GetUnitTypeId(GetFilterUnit()))
endfunction

function fungifromyuggoth_onDeathFungiFromYuggoth takes nothing returns nothing
    local integer spell = s__Spell_make()
    local boolexpr filter = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function fungiFromYuggothFilter)

    set s__Spell_caster[spell] = lj_unit
    set s__Spell_target[spell] = pickRandomUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , FUNGI_FROM_YUGGOTH_RANGE , filter)

    if IsUnitType(s__Spell_caster[spell], UNIT_TYPE_STRUCTURE) or IsUnitType(s__Spell_caster[spell], UNIT_TYPE_HERO) then
        set s__Spell_unitId[spell] = FUNGI_FROM_YUGGOTH_BUILD_ID
    else
        set s__Spell_unitId[spell] = FUNGI_FROM_YUGGOTH_UNIT_ID
    endif

    set s__Spell_ownerId[spell] = getOwnerId(s__Spell_caster[spell])
    set s__Spell_eff[spell] = AddSpecialEffectTarget(FUNGI_FROM_YUGGOTH_EFFECT_PATH, s__Spell_target[spell], "origin")
    set s__Spell_time[spell] = FUNGI_FROM_YUGGOTH_TIME
    set s__Spell_periodic[spell] = FUNGI_FROM_YUGGOTH_TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onEndMethod[spell] = "onEndFungiFromYuggoth"

    call PauseUnit(s__Spell_target[spell], true)
    call SetUnitInvulnerable(s__Spell_target[spell], true)

    call s__periodicSpell_newWithStruct(spell)

    call DestroyBoolExpr(filter)

endfunction

function fungifromyuggoth_onDeathFungiFromYuggothConditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return s__User_hasFungiFromYuggoth(user) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID
endfunction

function fungifromyuggoth__init takes nothing returns nothing
    call addDeathTrigger(function fungifromyuggoth_onDeathFungiFromYuggoth , function fungifromyuggoth_onDeathFungiFromYuggothConditions)
endfunction

// scope fungifromyuggoth ends
// END IMPORT OF scripts/\talents/\fungifromyuggoth.vj
// BEGIN IMPORT OF scripts/\talents/\zombieapocalypsis.vj
// scope zombieapocalypsis begins

function zombieapocalypsis_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    set s__User_canUseBarrack[user] = false
    call s__User_disableEliteUnits(user)
endfunction

// scope zombieapocalypsis ends
// END IMPORT OF scripts/\talents/\zombieapocalypsis.vj
// BEGIN IMPORT OF scripts/\talents/\disgustingsixes.vj
// scope disgustingsixes begins

function disgustingsixes_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableUnits(user)
    call s__User_disableEliteUnits(user)

    call SetPlayerTechResearched(s__User_playerObj[user], 'R00V', 1)
    call SetPlayerState(s__User_playerObj[user], PLAYER_STATE_RESOURCE_FOOD_CAP, GetPlayerState(Player(currentUserId), PLAYER_STATE_RESOURCE_FOOD_CAP) + DISGUSTING_SIXES_FOOD)
endfunction

// scope disgustingsixes ends
// END IMPORT OF scripts/\talents/\disgustingsixes.vj
// BEGIN IMPORT OF scripts/\talents/\commander.vj
// scope commander begins

function commander_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerHandicap(s__User_playerObj[user], 1. + COMMANDER_COEF)
endfunction

// scope commander ends
// END IMPORT OF scripts/\talents/\commander.vj
// BEGIN IMPORT OF scripts/\talents/\proletariandictature.vj
// scope proletariandictature begins

function proletariandictature_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableHero(user)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R000', 1) // Железные щиты
    call SetPlayerTechResearched(s__User_playerObj[user], 'R001', 1) // Железные мечи
    call SetPlayerTechResearched(s__User_playerObj[user], 'R007', 1) // Золотоискатель 
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00C', 1) // Обработка камней
    call sc__User_decreaseSpawnTime(user, PROLETARIAN_DICTATURE_TIME)
endfunction

// scope proletariandictature ends
// END IMPORT OF scripts/\talents/\proletariandictature.vj

// BEGIN IMPORT OF scripts/\talents/\new/capitalist.vj

// scope capitalistTalent begins





function s__capitalist_onPick takes integer this_, integer user returns nothing
    call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_START)
endfunction

function s__capitalist_onEndTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_END)
        endif
        set i = i + 1
    endloop
endfunction 

function s__capitalist_onMediumTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_MEDIUM)
        endif
        set i = i + 1
    endloop
endfunction

function s__capitalist_onGameInit takes integer this_ returns nothing
    call addTimeTrigger(function s__capitalist_onEndTimeAction , null , capitalistTalent__WAIT_TIME_END)
    call addTimeTrigger(function s__capitalist_onMediumTimeAction , null , capitalistTalent__WAIT_TIME_MEDIUM)
endfunction 

//Implemented from module talentStaticModule:






function s__capitalist_pick takes integer this_, integer user returns nothing
    call setPlayerTalentIcon(s__User_id[user] , sc__capitalist_getIcon(this_))
    set s__Talent_isAlreadyPicked[this_] = true
    set s__User_talent[user] = this_
    call s__capitalist_onPick(this_, user)
endfunction

function s__capitalist_make takes nothing returns integer
    local integer obj = s__capitalist__allocate()

    set TALENTS_COUNT = TALENTS_COUNT + 1
    call SaveInteger(hash, StringHash(TALENTS_HASH), TALENTS_COUNT, obj)
    call SaveInteger(hash, StringHash(TALENTS_HASH), StringHash(s__Talent_id[obj]), obj)

    return obj
endfunction

function s__capitalist_onInit takes nothing returns nothing
    local integer obj = s__capitalist_make()
    if s__Talent_isActive[obj] then
        call s__capitalist_onGameInit(obj)
    endif
endfunction 


// scope capitalistTalent ends
// END IMPORT OF scripts/\talents/\new/capitalist.vj
// END IMPORT OF scripts/\talents/talentsinit.vj
// BEGIN IMPORT OF scripts/\races/racesinit.vj
// BEGIN IMPORT OF scripts/\races/\races.vj

// END IMPORT OF scripts/\races/\races.vj
// BEGIN IMPORT OF scripts/\races/\racesdata.vj



// END IMPORT OF scripts/\races/\racesdata.vj
// BEGIN IMPORT OF scripts/\races/\racesmethods.vj

// END IMPORT OF scripts/\races/\racesmethods.vj
// BEGIN IMPORT OF scripts/\races/\spawn.vj
// END IMPORT OF scripts/\races/\spawn.vj
// END IMPORT OF scripts/\races/racesinit.vj
// BEGIN IMPORT OF scripts/\frames/framesinit.vj
// BEGIN IMPORT OF scripts/\frames/\framesdef.vj

// scope Frames begins



//===========================================================================


// scope Frames ends
// END IMPORT OF scripts/\frames/\framesdef.vj
// BEGIN IMPORT OF scripts/\frames/\sync.vj


// END IMPORT OF scripts/\frames/\sync.vj
// END IMPORT OF scripts/\frames/framesinit.vj
// BEGIN IMPORT OF scripts/\items/itemsinit.vj
// BEGIN IMPORT OF scripts/\items/\heroic/azzinothBlade.vj
// scope bladeAzzinoth begins


function bladeAzzinoth__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local real count = LoadReal(hash, GetHandleId(caster), bladeAzzinoth__HashString)
    local integer user = sc__User_get(getOwnerId(caster))
    local real dmgmana
    set count = count + 1
    if not isUnitAlly(caster , target) then
        if count >= bladeAzzinoth__NEED_DAMAGE then

            if s__User_hasSoloHero(user) then
                set dmgmana = ( damage + damage * bladeAzzinoth__DAMAGE_COEF ) * bladeAzzinoth__SOLOHERO_COEF

                if GetUnitState(target, UNIT_STATE_MANA) < dmgmana then
                    call addUnitMana(caster , GetUnitState(target, UNIT_STATE_MANA))
                    call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1)
                else
                    call addUnitMana(caster , dmgmana)
                    call addUnitMana(target , dmgmana * - 1)
                endif
            endif

            call dealSpellDamage(caster , target , damage * bladeAzzinoth__DAMAGE_COEF)
            call createCritTextTag(caster , damage + damage * bladeAzzinoth__DAMAGE_COEF)

            set count = 0
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth__HashString, count)
        else
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth__HashString, count)
        endif
    endif


endfunction

function bladeAzzinoth__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), bladeAzzinoth__ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function bladeAzzinoth__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function bladeAzzinoth__actions , function bladeAzzinoth__conditions)
endfunction

// scope bladeAzzinoth ends
// END IMPORT OF scripts/\items/\heroic/azzinothBlade.vj
// BEGIN IMPORT OF scripts/\items/\heroic/godHummer.vj

// scope godHummer begins


function godHummer__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local boolexpr filter

    if isUnitAlly(caster , target) then
        call BlzSetEventDamage(0.)
        call healUnit(caster , target , damage * godHummer__HEAL_COEF , false , false , true)
    else
        set filter = Filter(function enemyLifeFilter)
        if IsUnitType(target, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , target , damage * godHummer__UNDEAD_DAMAGE_COEF - damage)
        endif
        call dealSpellDamageAround(caster , damage * godHummer__DAMAGE_COEF , false , "" , GetUnitX(target) , GetUnitY(target) , godHummer__DAMAGE_RANGE , filter)
    endif

    call DestroyBoolExpr(filter)

endfunction

function godHummer__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), godHummer__ITEM_ID)
endfunction

function godHummer__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHummer__actions , function godHummer__conditions)
endfunction

// scope godHummer ends


// END IMPORT OF scripts/\items/\heroic/godHummer.vj
// BEGIN IMPORT OF scripts/\items/\heroic/thunderrer.vj

// scope Thunderer begins


function Thunderer___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.

    local real angle = 360. / Thunderer___COUNT
    local integer damage = Thunderer___MIN_DAMAGE + Thunderer___DAMAGE_PER_LEVEL * level
    local integer health = Thunderer___MIN_HEALTH + Thunderer___HEALTH_PER_LEVEL * level
    local integer armor = Thunderer___MIN_ARMOR + R2I(Thunderer___ARMOR_PER_LEVEL * level)

    local integer count = 0

    loop
        exitwhen count == Thunderer___COUNT
        set x = polarX(casterX , Thunderer___RANGE , angle * count)
        set y = polarY(casterY , Thunderer___RANGE , angle * count)

        set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , Thunderer___UNIT_ID , x , y , angle * count , Thunderer___TIME)
        call instantEffectTarget(Thunderer___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        set count = count + 1
    endloop

endfunction

function Thunderer___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Thunderer___SPELL_ID
endfunction

function Thunderer___init takes nothing returns nothing
    call addCastTrigger(function Thunderer___actions , function Thunderer___conditions)
endfunction

// scope Thunderer ends

// END IMPORT OF scripts/\items/\heroic/thunderrer.vj
// BEGIN IMPORT OF scripts/\items/\heroic/thrallThundererItem.vj

// scope thrallThundererItem begins


function thrallThundererItem___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real mana = GetEventDamage() * thrallThundererItem___MANA_COEF

    local integer spell = s__periodicSpell_fromUnit(caster , "thrallThunderer | Spell")

    if GetUnitState(target, UNIT_STATE_MANA) < mana then
        set mana = GetUnitState(target, UNIT_STATE_MANA)
    endif

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "ThrallThunderer"
        set s__Spell_mana[spell] = mana
        call s__Spell_toUnit(spell, caster , "thrallThunderer | Spell")
    else
        set s__Spell_mana[spell] = s__Spell_mana[spell] + mana
    endif

    call addUnitMana(caster , mana)
    call addUnitMana(target , - mana)

    if s__Spell_mana[spell] >= thrallThundererItem___NEED_MANA then
        call instantEffect(thrallThundererItem___LIGHTNING_PATH , GetUnitX(target) , GetUnitY(target) , 1.)
        call instantEffect(thrallThundererItem___STOMP_PATH , GetUnitX(target) , GetUnitY(target) , 1.)
        call dealSpellDamage(caster , target , GetUnitState(caster, UNIT_STATE_MANA) * thrallThundererItem___DAMAGE_COEF)
        set s__Spell_mana[spell] = s__Spell_mana[spell] - thrallThundererItem___NEED_MANA
    endif

    call instantEffectTarget(thrallThundererItem___BURN_EFFECT_PATH , target , "origin" , 1.)

    set spell = 0
endfunction

function thrallThundererItem___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), thrallThundererItem___ITEM_ID) and GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_MANA) > 0
endfunction

function thrallThundererItem___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function thrallThundererItem___actions , function thrallThundererItem___conditions)
endfunction

// scope thrallThundererItem ends


// END IMPORT OF scripts/\items/\heroic/thrallThundererItem.vj
// BEGIN IMPORT OF scripts/\items/\heroic/darkRanger.vj

// scope darkRanger begins


function darkRanger___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local integer spell = s__periodicSpell_fromUnit(caster , "DarkRanger | Spell")
    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "DarkRanger"
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_damage[spell] = darkRanger___DAMAGE_PER_SHOT
        call s__Spell_toUnit(spell, caster , "DarkRanger | Spell")
    else
        if s__Spell_target[spell] == target then
            set s__Spell_damage[spell] = s__Spell_damage[spell] + darkRanger___DAMAGE_PER_SHOT
            if s__Spell_damage[spell] > 40. then
                set s__Spell_damage[spell] = 40.
            endif
        else
            set s__Spell_damage[spell] = darkRanger___DAMAGE_PER_SHOT
            set s__Spell_target[spell] = target
        endif
    endif

    set lj_damageType = DAMAGE_FROM_HAND
    call UnitDamageTarget(s__Spell_caster[spell], s__Spell_target[spell], s__Spell_damage[spell], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)
    set lj_damageType = ""

endfunction

function darkRanger___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), darkRanger___ITEM_ID)
endfunction

function darkRanger___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function darkRanger___actions , function darkRanger___conditions)
endfunction

// scope darkRanger ends


// END IMPORT OF scripts/\items/\heroic/darkRanger.vj
// BEGIN IMPORT OF scripts/\items/\heroic/lichKingCrown.vj


// scope lichKingCrown begins


function lichKingCrown_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    local real x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , 400.)
    local real y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , 400.)

    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , lichKingCrown___SUMMON_ID , x , y , 270. , lichKingCrown___SUMMON_TIME)
    call SetUnitAnimation(s__Spell_dummy[spell], "birth")
    call instantEffect(lichKingCrown___EFFECT_PATH , x , y , 1.)
    set s__Spell_dummy[spell] = null

    set ps = 0
    set spell = 0
endfunction

function lichKingCrown___spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "LichKingCrown"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_time[spell] = GetItemCharges(GetHeroItemById(s__Spell_caster[spell] , lichKingCrown___ITEM_ID)) * lichKingCrown___SPAWN_PERIODIC + lichKingCrown___SPAWN_PERIODIC
    set s__Spell_periodic[spell] = lichKingCrown___SPAWN_PERIODIC
    set s__Spell_onLoopMethod[spell] = "lichKingCrown_onLoop"

    call SetHeroStr(s__Spell_caster[spell], GetHeroStr(s__Spell_caster[spell], false) - GetItemCharges(GetHeroItemById(s__Spell_caster[spell] , lichKingCrown___ITEM_ID)), true)
    call SetItemCharges(GetHeroItemById(s__Spell_caster[spell] , lichKingCrown___ITEM_ID), 0)

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function lichKingCrown___actions takes nothing returns nothing
    local unit caster = GetKillingUnit()

    local integer power = GetItemCharges(GetHeroItemById(caster , lichKingCrown___ITEM_ID))

    if power < lichKingCrown___MAX_STRENGTH then
        call SetHeroStr(caster, GetHeroStr(caster, false) + 1, true)
        call SetItemCharges(GetHeroItemById(caster , lichKingCrown___ITEM_ID), power + 1)
    endif

endfunction

function lichKingCrown___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetKillingUnit(), lichKingCrown___ITEM_ID) and not isUnitAlly(GetKillingUnit() , GetTriggerUnit())
endfunction

function lichKingCrown___spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == lichKingCrown___SPELL_ID
endfunction

function lichKingCrown___init takes nothing returns nothing
    call addDeathTrigger(function lichKingCrown___actions , function lichKingCrown___conditions)
    call addCastTrigger(function lichKingCrown___spellActions , function lichKingCrown___spellConditions)
endfunction

// scope lichKingCrown ends


// END IMPORT OF scripts/\items/\heroic/lichKingCrown.vj
// BEGIN IMPORT OF scripts/\items/\heroic/nathrezimSphere.vj

// scope nathrezimSphere begins


function nathrezimSphere___spellActions takes nothing returns nothing
    local unit target = GetSpellTargetUnit()
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local integer user = sc__User_get(getOwnerId(caster))

    if not isUnitElite(s__User_currentUnit[user]) then
        set nathrezimSphere___SUMMON_ID = s__User_currentUnit[user]
    else
        set nathrezimSphere___SUMMON_ID = nathrezimSphere___BASE_SUMMON_ID
    endif

    if not s__User_hasZombieApocalypsis(user) then
        call dealSpellDamage(caster , target , 99999.)
    else
        call KillUnit(target)
        call ShowUnit(target, false)
    endif

    if not s__User_hasSoloHero(user) then
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
    else
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
    endif

    call timedEffect(nathrezimSphere___EFFECT_PATH , x , y , 2. , 1.)

endfunction

function nathrezimSphere___spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == nathrezimSphere___SPELL_ID and not isUnitElite(GetUnitTypeId(GetSpellTargetUnit()))
endfunction

function nathrezimSphere___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, 'B00K') then
        call dealSpellDamage(caster , target , nathrezimSphere___DAMAGE_PER_SECOND * nathrezimSphere___PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function nathrezimSphere___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t

    if not UnitHasBuffBJ(target, 'B00K') then

        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)
        call CastAbilityTargetWidget(nathrezimSphere___BUFF_ID , target , target , 1 , true)

        call TimerStart(t, nathrezimSphere___PERIODIC, true, function nathrezimSphere___periodic)

    endif

endfunction

function nathrezimSphere___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), nathrezimSphere___ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function nathrezimSphere___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nathrezimSphere___actions , function nathrezimSphere___conditions)
    call addCastTrigger(function nathrezimSphere___spellActions , function nathrezimSphere___spellConditions)
endfunction

// scope nathrezimSphere ends


// END IMPORT OF scripts/\items/\heroic/nathrezimSphere.vj

// BEGIN IMPORT OF scripts/\items/\default/cloakOfPuryfication.vj

// scope cloakOfPuryfication begins


function cloakOfPuryfication__heroFilter takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetFilterUnit(), cloakOfPuryfication__ITEM_ID) and isUnitAlive(GetFilterUnit())
endfunction

function cloakOfPuryfication__actions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set filter = Filter(function cloakOfPuryfication__heroFilter)
    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call DestroyBoolExpr(filter)
        set lj_unit = dummy
        set filter = Filter(function enemySummonFilter)
        call dealSpellDamageAround(dummy , cloakOfPuryfication__DAMAGE , false , cloakOfPuryfication__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , cloakOfPuryfication__DAMAGE_RANGE , filter)
        call DestroyBoolExpr(filter)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cloakOfPuryfication_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if isUnitAlive(s__Spell_caster[s__periodicSpell_spellStruct[ps]]) then
        call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , true)
        call SetEffectX(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , GetUnitX(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
        call SetEffectY(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , GetUnitY(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
    else
        call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , false)
    endif

    set ps = 0
endfunction

function cloakOfPuryfication__onPickup takes nothing returns nothing
    local integer spell = s__Spell_make()
    local integer ps = 0

    set s__Spell_eff[spell] = AddSpecialEffect(cloakOfPuryfication__AURA_PATH, GetUnitX(GetTriggerUnit()), GetUnitY(GetTriggerUnit()))
    call SetEffectScale(s__Spell_eff[spell] , cloakOfPuryfication__AURA_EFFECT_SCALE)
    call SetEffectZ(s__Spell_eff[spell] , 10)

    set s__Spell_name[spell] = "CloakOfPuryfication"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_time[spell] = 1.
    set s__Spell_periodic[spell] = 0.03
    set s__Spell_isExpired[spell] = false
    set s__Spell_onLoopMethod[spell] = "cloakOfPuryfication_onLoop"

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, GetTriggerUnit() , "cloakOfPuryfication")

    set spell = 0
endfunction

function cloakOfPuryfication__onDrop takes nothing returns nothing
    local integer ps = s__periodicSpell_fromUnit(GetTriggerUnit() , "cloakOfPuryfication")

    if ps != 0 then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

// ==========================================

function cloakOfPuryfication__checkItem takes nothing returns boolean
    return GetItemTypeId(GetManipulatedItem()) == cloakOfPuryfication__ITEM_ID
endfunction

function cloakOfPuryfication__init takes nothing returns nothing
    call addPeriodicTrigger(function cloakOfPuryfication__actions , null , 1.)
    call addItemPickupTrigger(function cloakOfPuryfication__onPickup , function cloakOfPuryfication__checkItem)
    call addItemDropTrigger(function cloakOfPuryfication__onDrop , function cloakOfPuryfication__checkItem)
endfunction

// scope cloakOfPuryfication ends


// END IMPORT OF scripts/\items/\default/cloakOfPuryfication.vj
// BEGIN IMPORT OF scripts/\items/\default/dispelWand.vj
// scope dispelWand begins


function dispelWand__actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()

    local group g = CreateGroup()
    local unit dummy

    if GetSpellAbilityId() == dispelWand__SPELL_ID then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE, null)
    elseif GetSpellAbilityId() == dispelWand__SPELL_ID_2 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE_2, null)
    elseif GetSpellAbilityId() == dispelWand__SPELL_ID_3 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE_3, null)
    endif

    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call s__periodicSpell_dispelAll(dummy)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function dispelWand__conditions takes nothing returns boolean
    return GetSpellAbilityId() == dispelWand__SPELL_ID or GetSpellAbilityId() == dispelWand__SPELL_ID_2 or GetSpellAbilityId() == dispelWand__SPELL_ID_3
endfunction

function dispelWand__init takes nothing returns nothing
    call addCastTrigger(function dispelWand__actions , function dispelWand__conditions)
endfunction

// scope dispelWand ends
// END IMPORT OF scripts/\items/\default/dispelWand.vj
// BEGIN IMPORT OF scripts/\items/\default/kenariusHorn.vj
// scope kenariusHorn begins


function kenariusHorn_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], kenariusHorn__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(kenariusHorn__TARGET_EFFECT_PATH , dummy , "origin" , 1.)
        call healUnit(s__Spell_caster[spell] , dummy , kenariusHorn__HP_REGEN * kenariusHorn__PERIODIC , false , false , true)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function kenariusHorn__actions takes nothing returns nothing
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(kenariusHorn__EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn__TIME , 0.7)
    call timedEffect(kenariusHorn__RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn__TIME , 1)

    set s__Spell_time[spell] = kenariusHorn__TIME
    set s__Spell_periodic[spell] = kenariusHorn__PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "kenariusHorn_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function kenariusHorn__conditions takes nothing returns boolean
    return GetSpellAbilityId() == kenariusHorn__SPELL_ID
endfunction

function kenariusHorn__init takes nothing returns nothing
    call addCastTrigger(function kenariusHorn__actions , function kenariusHorn__conditions)
endfunction

// scope kenariusHorn ends

// END IMPORT OF scripts/\items/\default/kenariusHorn.vj
// BEGIN IMPORT OF scripts/\items/\default/combatClaw.vj
// scope combatClaw begins


function combatClaw__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage
    local real count = 0
    local integer i = 1

    loop
        exitwhen i > 6
        if GetItemTypeId(UnitItemInSlotBJ(caster, i)) == combatClaw__ITEM_ID then
            set count = count + 1
        endif
        set i = i + 1
    endloop

    set damage = count * combatClaw__DAMAGE_UP

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function combatClaw__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), combatClaw__ITEM_ID) and IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function combatClaw__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function combatClaw__actions , function combatClaw__conditions)
endfunction

// scope combatClaw ends
// END IMPORT OF scripts/\items/\default/combatClaw.vj
// BEGIN IMPORT OF scripts/\items/\default/bannerOfBloodlust.vj



// END IMPORT OF scripts/\items/\default/bannerOfBloodlust.vj
// BEGIN IMPORT OF scripts/\items/\default/totemInvisibility.vj
// scope totemInvisibility begins


function totemInvisibility_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], totemInvisibility___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if not UnitHasBuffBJ(dummy, 'Binv') then
            call instantEffectTarget(totemInvisibility___TARGET_EFFECT_PATH , dummy , "origin" , 1.)
            call CastAbilityTargetSelf(totemInvisibility___BUFF_ID , dummy , 1)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function totemInvisibility___actions takes nothing returns nothing
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(totemInvisibility___EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 0.7)
    call timedEffect(totemInvisibility___RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 2)
    call timedAlarm(GetTriggerUnit() , 45 , 45 , 255 , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 4.3 , "INVIS_SPELL_NAME")

    set s__Spell_time[spell] = totemInvisibility___TIME
    set s__Spell_periodic[spell] = totemInvisibility___PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "totemInvisibility_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function totemInvisibility___conditions takes nothing returns boolean
    return GetSpellAbilityId() == totemInvisibility___SPELL_ID
endfunction

function totemInvisibility___init takes nothing returns nothing
    call addCastTrigger(function totemInvisibility___actions , function totemInvisibility___conditions)
endfunction

// scope totemInvisibility ends

// END IMPORT OF scripts/\items/\default/totemInvisibility.vj
// BEGIN IMPORT OF scripts/\items/\default/zeusLightning.vj


// scope zeusLightning begins


function zeusLightning_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call dealSpellDamage(s__Spell_caster[spell] , s__Spell_target[spell] , s__Spell_damage[spell])
    call instantEffect(zeusLightning___EFFECT_PATH , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , 1.)

    if not isUnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
    set spell = 0
endfunction

function zeusLightning___spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "ZeusLightning"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_damage[spell] = zeusLightning___DAMAGE
    set s__Spell_time[spell] = zeusLightning___TIME
    set s__Spell_periodic[spell] = zeusLightning___PERIODIC
    set s__Spell_vector[spell] = s__Vector2_makeFromUnit(s__Spell_caster[spell])
    set s__Spell_isDispersible[spell] = true
    set s__Spell_onLoopMethod[spell] = "zeusLightning_onLoop"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function zeusLightning___spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == zeusLightning___SPELL_ID
endfunction

function zeusLightning___init takes nothing returns nothing
    call addCastTrigger(function zeusLightning___spellActions , function zeusLightning___spellConditions)
endfunction

// scope zeusLightning ends


// END IMPORT OF scripts/\items/\default/zeusLightning.vj
// BEGIN IMPORT OF scripts/\items/\default/crossOfRebirth.vj
// scope crossOfRebirth begins


function crossOfRebirth___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local item titem = GetHeroItemById(target , crossOfRebirth___ITEM_ID)
    local integer charges = GetItemCharges(titem)

    call BlzSetEventDamage(0.)
    call healUnit(target , target , crossOfRebirth___HEAL , true , false , true)
    call StartUnitAbilityCooldown(target , crossOfRebirth___SPELL_ID , 30)
    if charges == 1 then
        call RemoveItem(titem)
    else
        call SetItemCharges(titem, charges - 1)
    endif
    call setTimedInvul(target , crossOfRebirth___TIME)

endfunction

function crossOfRebirth___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetTriggerUnit(), crossOfRebirth___ITEM_ID) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitAbilityOnCooldown(GetTriggerUnit() , crossOfRebirth___SPELL_ID)
endfunction

function crossOfRebirth___init takes nothing returns nothing
    call addOnAnyDamageTrigger(function crossOfRebirth___actions , function crossOfRebirth___conditions)
endfunction

// scope crossOfRebirth ends

// END IMPORT OF scripts/\items/\default/crossOfRebirth.vj
// BEGIN IMPORT OF scripts/\items/\default/runeOfInvulnerability.vj
// scope runeOfInvulnerability begins


function runeOfInvulnerability___spellActions takes nothing returns nothing
    call setTimedInvul(GetSpellTargetUnit() , runeOfInvulnerability___TIME)
endfunction

function runeOfInvulnerability___spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == runeOfInvulnerability___SPELL_ID
endfunction

function runeOfInvulnerability___init takes nothing returns nothing
    call addCastTrigger(function runeOfInvulnerability___spellActions , function runeOfInvulnerability___spellConditions)
endfunction

// scope runeOfInvulnerability ends


// END IMPORT OF scripts/\items/\default/runeOfInvulnerability.vj
// BEGIN IMPORT OF scripts/\items/\default/monolith.vj
// scope monolith begins



function s__monolith_onCast takes integer this_, integer data returns nothing
    local unit mon = CreateUnit(GetOwningPlayer(s__spellData_caster[data]), s__monolith_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    local integer sp = s__periodicSpell_fromUnit(s__spellData_caster[data] , s__monolith_SPELL_HASH[this_])

    if sp > 0 then
        call KillUnit(s__Spell_target[sp])
        call ShowUnit(s__Spell_target[sp], false)
        call s__Spell_deleteStructWithUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
        call s__Spell_destroy(sp)
    endif

    set sp = s__Spell_make()
    set s__Spell_caster[sp] = s__spellData_caster[data]
    set s__Spell_target[sp] = mon
    call s__Spell_toUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])

    set sp = 0
endfunction

function s__monolith_deathConditions takes integer this_, unit caster returns boolean
    local integer sp = s__periodicSpell_fromUnit(caster , s__monolith_SPELL_HASH[this_])

    if sp <= 0 then
        return false
    endif

    if not isUnitAlive(s__Spell_target[sp]) then
        call s__Spell_deleteStructWithUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
        call s__Spell_destroy(sp)
        return false
    endif

    return true
endfunction

function s__monolith_onDeath takes integer this_, integer data returns nothing
    local integer sp = s__periodicSpell_fromUnit(s__spellData_caster[data] , s__monolith_SPELL_HASH[this_])

    call ReviveHero(s__Spell_caster[sp], GetUnitX(s__Spell_target[sp]), GetUnitY(s__Spell_target[sp]), true)
    call UnitResetCooldown(s__Spell_caster[sp])
    call setUnitHealth(s__Spell_caster[sp] , GetUnitState(s__Spell_caster[sp], UNIT_STATE_MAX_LIFE))
    call setUnitMana(s__Spell_caster[sp] , GetUnitState(s__Spell_caster[sp], UNIT_STATE_MAX_MANA))
    call setTimedInvul(s__Spell_caster[sp] , 1.)
    call KillUnit(s__Spell_target[sp])
    call ShowUnit(s__Spell_target[sp], false)

    call s__Spell_deleteStructWithUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
    call s__Spell_destroy(sp)
endfunction

//Implemented from module staticModule:


function s__monolith_make takes integer abilityId returns integer
    local integer obj = s__monolith__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction


function s__monolith_onInit takes nothing returns nothing
    call s__monolith_make('AZ09')
endfunction


// scope monolith ends

// END IMPORT OF scripts/\items/\default/monolith.vj

// BEGIN IMPORT OF scripts/\items/\modes/giftItem.vj
// scope giftItem begins



function giftItem___ItemsForRandom takes nothing returns nothing
    local integer n = 0

    set giftItem___ITEM_RANDOM[1] = 'I00G'
    set giftItem___ITEM_RANDOM[2] = 'I00H'
    set giftItem___ITEM_RANDOM[3] = 'I00I'
    set giftItem___ITEM_RANDOM[4] = 'I00M'
    set giftItem___ITEM_RANDOM[5] = 'I007'
    set giftItem___ITEM_RANDOM[6] = 'I00L'
    set giftItem___ITEM_RANDOM[7] = 'I006'
    set giftItem___ITEM_RANDOM[8] = 'I008'
    set giftItem___ITEM_RANDOM[9] = 'I009'
    set giftItem___ITEM_RANDOM[10] = 'I00N'
    set giftItem___ITEM_RANDOM[11] = 'I005'

    loop
        exitwhen giftItem___ITEM_RANDOM[n] == null
        set giftItem___MAX_ITEM = giftItem___MAX_ITEM + 1
        set n = n + 1
    endloop
endfunction

function giftItem___onPickup takes nothing returns nothing
    local integer r = GetRandomInt(0, 9)
    local unit u = GetTriggerUnit()
    local player p = GetOwningPlayer(u)
    local integer intRandom
    local integer l = 0
    local item i = GetManipulatedItem()

    if r == 0 then
        set intRandom = GetRandomInt(giftItem___MIN_GOLD, giftItem___MAX_GOLD)
        call createGoldTextTag(p , intRandom , GetUnitX(u) , GetUnitY(u))
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало "+I2S(intRandom)+" золота!")
        call AdjustPlayerStateBJ(intRandom, p, PLAYER_STATE_RESOURCE_GOLD)
    elseif r == 1 then
        set intRandom = GetRandomInt(giftItem___MIN_EXP, giftItem___MAX_EXP)
        call createXpTextTag(p , intRandom , GetUnitX(u) , GetUnitY(u))
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало "+I2S(intRandom)+" опыта!")
        call AddHeroXP(u, intRandom, true)
    elseif r == 2 then
        set intRandom = GetRandomInt(1, 3)
        call createLocalTextTag(p , "Духи старого нового года приветствуют тебя!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! С подарка выпало "+I2S(intRandom)+" призраков старого нового года!")
        loop
            exitwhen l >= intRandom
            call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), giftItem___GHOST_ID, GetItemX(i), GetItemY(i), GetRandomReal(0., 360.))
            set l = l + 1
        endloop
    elseif r == 3 then
        call createLocalTextTag(p , "Вот невезуха! В подарке один лишь уголь!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! В подарке ничего не было!")
    elseif r == 4 then
        call createLocalTextTag(p , "Вот невезуха! Да у тебя же остался 1% здоровья!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! С подарка выпало 1% здоровья у героя!")
        call SetUnitLifePercentBJ(u, 1)
    elseif r == 5 then
        set intRandom = GetRandomInt(1, giftItem___MAX_ITEM)
        call createLocalTextTag(p , "Клондайк какой-то!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпал предмет!")
        call UnitAddItemById(u, giftItem___ITEM_RANDOM[intRandom])
    elseif r == 6 then
        call createLocalTextTag(p , "А ты стал сильнее!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало вечное повышение здоровья на "+I2S(R2I(HP_UP))+" ед. и урона на "+I2S(DAMAGE_UP)+" ед.!")
        call AddUnitMaxLife(u , giftItem___HP_UP)
        call AddUnitBaseDamage(u , giftItem___DAMAGE_UP)
    elseif r == 7 then
        call createLocalTextTag(p , "Кажется какой-то дед обронил!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпал посох Деда Мороза!")
        call UnitAddItemById(u, giftItem___STAFF_ID)
    elseif r == 8 then
        call createLocalTextTag(p , "Теперь и ко врачу не надо!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало полное востанновление здоровья и маны!")
        call SetUnitLifePercentBJ(u, 100)
        call SetUnitManaPercentBJ(u, 100)
    elseif r == 9 then
        set intRandom = GetRandomInt(1, 3)
        call createLocalTextTag(p , "Что за матрешка!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало ещё "+I2S(intRandom)+" подарка!")
        loop
            exitwhen l >= intRandom
            call CreateItem(giftItem___ITEM_ID, GetUnitX(u), GetUnitY(u))
            set l = l + 1
        endloop
    endif

    call instantEffectTarget(giftItem___EFFECT_PATHS[r] , u , "origin" , 1.)

endfunction

function giftItem___checkItem takes nothing returns boolean
    return GetItemTypeId(GetManipulatedItem()) == giftItem___ITEM_ID
endfunction

function giftItem___init takes nothing returns nothing
    local integer n = 0

    call addItemPickupTrigger(function giftItem___onPickup , function giftItem___checkItem)

    set giftItem___ITEM_RANDOM[1] = 'I00G'
    set giftItem___ITEM_RANDOM[2] = 'I00H'
    set giftItem___ITEM_RANDOM[3] = 'I00I'
    set giftItem___ITEM_RANDOM[4] = 'I00M'
    set giftItem___ITEM_RANDOM[5] = 'I007'
    set giftItem___ITEM_RANDOM[6] = 'I00L'
    set giftItem___ITEM_RANDOM[7] = 'I006'
    set giftItem___ITEM_RANDOM[8] = 'I008'
    set giftItem___ITEM_RANDOM[9] = 'I009'
    set giftItem___ITEM_RANDOM[10] = 'I00N'
    set giftItem___ITEM_RANDOM[11] = 'I005'

    set giftItem___EFFECT_PATHS[0] = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    set giftItem___EFFECT_PATHS[1] = "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl"
    set giftItem___EFFECT_PATHS[2] = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    set giftItem___EFFECT_PATHS[3] = "Abilities\\Spells\\Other\\Silence\\SilenceAreaBirth.mdl"
    set giftItem___EFFECT_PATHS[4] = "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl"
    set giftItem___EFFECT_PATHS[5] = "Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl"
    set giftItem___EFFECT_PATHS[6] = "Abilities\\Spells\\Items\\AIlm\\AIlmTarget.mdl"
    set giftItem___EFFECT_PATHS[7] = "Abilities\\Spells\\Human\\Polymorph\\PolyMorphDoneGround.mdl"
    set giftItem___EFFECT_PATHS[8] = "Abilities\\Spells\\Items\\AIre\\AIreTarget.mdl"
    set giftItem___EFFECT_PATHS[9] = "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl"

    loop
        exitwhen giftItem___ITEM_RANDOM[n] == null
        set giftItem___MAX_ITEM = giftItem___MAX_ITEM + 1
        set n = n + 1
    endloop
endfunction

// scope giftItem ends
// END IMPORT OF scripts/\items/\modes/giftItem.vj

// BEGIN IMPORT OF scripts/\items/\pandoraBox/inferno.vj


// scope inferno begins


function inferno_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call instantEffectTarget(inferno__EFFECT_END_PATH , s__Spell_target[spell] , "origin" , 1.)

    set ps = 0
    set spell = 0
endfunction

function inferno_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call dealSpellDamage(s__Spell_caster[spell] , s__Spell_target[spell] , s__Spell_damage[spell])
    set s__Spell_damage[spell] = s__Spell_damage[spell] + inferno__DAMAGE_PER_ITERATION

    if not isUnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
    set spell = 0
endfunction

function inferno__spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Inferno"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_eff[spell] = AddSpecialEffectTarget(inferno__EFFECT_PATH, s__Spell_target[spell], "overhead")
    set s__Spell_isExpired[spell] = true
    set s__Spell_damage[spell] = inferno__BASE_DAMAGE + GetHeroLevel(s__Spell_caster[spell]) * inferno__DAMAGE_PER_LEVEL
    set s__Spell_time[spell] = inferno__TIME
    set s__Spell_periodic[spell] = inferno__PERIODIC
    set s__Spell_isDispersible[spell] = true
    set s__Spell_onLoopMethod[spell] = "inferno_onLoop"
    set s__Spell_onEndMethod[spell] = "inferno_onEnd"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function inferno__spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == inferno__SPELL_ID
endfunction

function inferno__init takes nothing returns nothing
    call addCastTrigger(function inferno__spellActions , function inferno__spellConditions)
endfunction

// scope inferno ends


// END IMPORT OF scripts/\items/\pandoraBox/inferno.vj
// BEGIN IMPORT OF scripts/\items/\pandoraBox/tombRider.vj

// scope tombRider begins


function tombRider__spellActions takes nothing returns nothing
    call UnitAddItemById(GetTriggerUnit(), GetItemTypeId(getHeroItemBySlotId(GetSpellTargetUnit() , 0)))
endfunction

function tombRider__spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == tombRider__SPELL_ID
endfunction

function tombRider__init takes nothing returns nothing
    call addCastTrigger(function tombRider__spellActions , function tombRider__spellConditions)
endfunction

// scope tombRider ends


// END IMPORT OF scripts/\items/\pandoraBox/tombRider.vj
// END IMPORT OF scripts/\items/itemsinit.vj
// BEGIN IMPORT OF scripts/\commands/cmdInit.vj
// BEGIN IMPORT OF scripts/\commands/\cam.vj
// scope camCmd begins

function camCmd__action takes nothing returns nothing
    call SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, S2R(SubStringBJ(GetEventPlayerChatString(), 7, 10)), 1.00)
endfunction

function camCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-zoom", false)
        call SetCameraFieldForPlayer(Player(i), CAMERA_FIELD_TARGET_DISTANCE, CAMERA_ZOOM, 0)
        set i = i + 1
    endloop
    call TriggerAddAction(t, function camCmd__action)
endfunction

// scope camCmd ends
// END IMPORT OF scripts/\commands/\cam.vj
// BEGIN IMPORT OF scripts/\commands/\level.vj
// scope levelCmd begins

function levelCmd__action takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer level = S2I(SubStringBJ(GetEventPlayerChatString(), 8, 10))

    call SetHeroLevel(s__User_hero[user], level, true)
endfunction

function levelCmd__conditions takes nothing returns boolean
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local string name = s__User_defaultName[user]

    return name == "loliconshik3" or name == "sdlvt" or name == "ImNoobTarenas" and getAlivePlayersCount() == 1
endfunction

function levelCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-level", false)
        set i = i + 1
    endloop
    call TriggerAddCondition(t, Condition(function levelCmd__conditions))
    call TriggerAddAction(t, function levelCmd__action)
endfunction

// scope levelCmd ends
// END IMPORT OF scripts/\commands/\level.vj
// BEGIN IMPORT OF scripts/\commands/\kick.vj
// scope kickCmd begins

function kickCmd__action takes nothing returns nothing
    local integer index = S2I(SubStringBJ(GetEventPlayerChatString(), 7, 8))
    local integer targetUser = sc__User_get(index)
    call CustomDefeatBJ(s__User_playerObj[targetUser], "Вы изгнаны из игры!")
endfunction

function kickCmd__conditions takes nothing returns boolean
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local string name = s__User_defaultName[user]

    return name == "loliconshik3"
endfunction

function kickCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-kick", false)
        call TriggerAddCondition(t, Condition(function kickCmd__conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function kickCmd__action)
endfunction

// scope kickCmd ends
// END IMPORT OF scripts/\commands/\kick.vj
// BEGIN IMPORT OF scripts/\commands/\kill.vj
// scope killCmd begins

function killCmd__action takes nothing returns nothing
    local integer index = S2I(SubStringBJ(GetEventPlayerChatString(), 7, 8))
    local integer targetUser = sc__User_get(index)
    call s__User_kill(targetUser)
endfunction


function killCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-kill", false)
        call TriggerAddCondition(t, Condition(function kickCmd__conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function killCmd__action)
endfunction

// scope killCmd ends
// END IMPORT OF scripts/\commands/\kill.vj
// BEGIN IMPORT OF scripts/\commands/\repick.vj
// scope repickCmd begins

function repickCmd__action takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer tui = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer rui = sc__WaitForPlayersUI_getByStrId("RaceWindow")
    local integer wui = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")

    set s__User_prePickedTalentId[user] = ""
    set s__User_prePickedRaceId[user] = ""

    call sc__WaitForPlayersUI_clearUserPick(wui, s__User_id[user])

    if s__User_isLocalPlayer(user) then
        call sc__TalentsUI_show(tui)
        call sc__RacesUI_hide(rui)
        call sc__WaitForPlayersUI_hide(wui)
    endif
endfunction

function repickCmd__conditions takes nothing returns boolean
    local integer t = sc__WaitForPlayersUI_getByStrId("PickTimer")
    return s__uiElement_isPeriodic[s__PickTimerUI_timerui[t]]
endfunction

function repickCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i == 6
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-repick", false)
        call TriggerAddCondition(t, Condition(function repickCmd__conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function repickCmd__action)
endfunction

// scope repickCmd ends
// END IMPORT OF scripts/\commands/\repick.vj
// BEGIN IMPORT OF scripts/\commands/\uncontrol.vj
// scope uncontrolCmd begins

function uncontrolCmd___action takes nothing returns nothing
    local group g = GetUnitsSelectedAll(GetTriggerPlayer())
    local unit d = null

    loop
        set d = FirstOfGroup(g)
        exitwhen d == null
        call SetUnitOwner(d, Player(11), true)
        call GroupRemoveUnit(g, d)
    endloop
endfunction


function uncontrolCmd___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-uncontrol", false)
        set i = i + 1
    endloop
    call TriggerAddCondition(t, Condition(function levelCmd__conditions))
    call TriggerAddAction(t, function uncontrolCmd___action)
endfunction

// scope uncontrolCmd ends
// END IMPORT OF scripts/\commands/\uncontrol.vj
// END IMPORT OF scripts/\commands/cmdInit.vj
// BEGIN IMPORT OF scripts/\val/valInit.vj
// BEGIN IMPORT OF scripts/\val/\freese.vj
// scope FREESE begins

function Trig_FREESE_Conditions takes nothing returns boolean
    return GetSpellAbilityId() == 'A01P'
endfunction





function Trig_FREESE_Func001001003 takes nothing returns boolean
    return IsUnitEnemy(GetFilterUnit(), GetOwningPlayer(GetSpellAbilityUnit())) and IsUnitAliveBJ(GetFilterUnit()) and GetUnitTypeId(GetFilterUnit()) != 'h00T'
endfunction

function Trig_FREESE_Func001A takes nothing returns nothing
    local location loc = GetSpellTargetLoc()
    call CreateNUnitsAtLoc(1, 'h00T', GetOwningPlayer(GetSpellAbilityUnit()), loc, AngleBetweenPoints(GetSpellTargetLoc(), GetUnitLoc(GetEnumUnit())))
    call UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', 1.00)
    call UnitAddAbility(bj_lastCreatedUnit, 'A01Q')
    call IssueTargetOrder(bj_lastCreatedUnit, "thunderbolt", GetEnumUnit())
    call RemoveLocation(loc)
endfunction

function Trig_FREESE_Actions takes nothing returns nothing
    local location loc = GetSpellTargetLoc()
    call ForGroupBJ(GetUnitsInRangeOfLocMatching(400.00, loc, Condition(function Trig_FREESE_Func001001003)), function Trig_FREESE_Func001A)
    call RemoveLocation(loc)
endfunction

//===========================================================================
function FREESE___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    call TriggerAddCondition(t, Condition(function Trig_FREESE_Conditions))
    call TriggerAddAction(t, function Trig_FREESE_Actions)
endfunction

// scope FREESE ends

// END IMPORT OF scripts/\val/\freese.vj
// END IMPORT OF scripts/\val/valInit.vj
// BEGIN IMPORT OF scripts/\tarenas/tarenasInit.vj
// BEGIN IMPORT OF scripts/\tarenas/\noobNatives.vj
// END IMPORT OF scripts/\tarenas/\noobNatives.vj
// BEGIN IMPORT OF scripts/\tarenas/\antiSave.vj
// END IMPORT OF scripts/\tarenas/\antiSave.vj
// END IMPORT OF scripts/\tarenas/tarenasInit.vj
// BEGIN IMPORT OF scripts/\raceEffects/rfInit.vj
//import "rfAlliance.vj"
// END IMPORT OF scripts/\raceEffects/rfInit.vj
// BEGIN IMPORT OF scripts/\game/gameInit.vj
// BEGIN IMPORT OF scripts/\game/\lose.vj
// scope Lose begins

function Lose___actions takes nothing returns nothing
    local group g
    local unit u

    set g = GetUnitsOfPlayerMatching(GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call KillUnit(u)
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function Lose___conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return sc__User_isUnitPlayerBase(user, GetTriggerUnit())
endfunction

//===========================================================================
function Lose___init takes nothing returns nothing
    call addDeathTrigger(function Lose___actions , function Lose___conditions)
endfunction

// scope Lose ends
// END IMPORT OF scripts/\game/\lose.vj
// BEGIN IMPORT OF scripts/\game/\quests.vj
// scope quests begins

function quests___init takes nothing returns nothing
    call CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "Контакты", "|cffffcc00Matrix|r server: matrix.to/#/%23librehub:cutefunny.art|n|cffffcc00Discord|r server: discord.gg/invite/naGkzRN|n|cffffcc00Telegram|r server: t.me/librehub|nСвязь с |cffffcc00ImNoobTarenas|r в Discord: imnoobtarenas", "ReplaceableTextures\\CommandButtons\\BTNDarkSummoning.blp")
    call CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "VIP статус", "VIP статус, в первую очередь, сделан для тех, кто хочет материально поддержать карту. Приобрести его можно на нашем Discord, Matrix сервере или Telegram чате.", "ReplaceableTextures\\CommandButtons\\BTNMGexchange.tga")
    call CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "Легенды", "1. |cffffcc00loliconshik3|r aka |cffffcc00Лучшая девочка|r aka |cffffcc00sdlvt|r aka |cffffcc00kulebyaka|r - создатель.|n2. |cffffcc00ImNoobTarenas|r - создатель.|n3. |cffffcc00Ram|r aka |cffffcc00Саня Драчирли|r - тестер.|n4. |cffffcc00ValeraVarulll|r - тестер.|n5. |cffffcc00Daniil1|r - тестер.", "ReplaceableTextures\\CommandButtons\\BTNSpiritLink.blp")
endfunction

// scope quests ends


// END IMPORT OF scripts/\game/\quests.vj
// BEGIN IMPORT OF scripts/\game/\start.vj

// scope Start begins


function Trig_start_Actions takes nothing returns nothing
    local integer i = 0
    set TOWER_POINT[1] = GetRectCenter(gg_rct_Tower1)
    set TOWER_POINT[2] = GetRectCenter(gg_rct_Tower2)
    set TOWER_POINT[3] = GetRectCenter(gg_rct_Tower3)
    set TOWER_POINT[4] = GetRectCenter(gg_rct_Tower4)
    set TOWER_POINT[5] = GetRectCenter(gg_rct_Tower5)
    set TOWER_POINT[6] = GetRectCenter(gg_rct_Tower6)
    set TOWER_POINT[7] = GetRectCenter(gg_rct_Tower7)
    set TOWER_POINT[8] = GetRectCenter(gg_rct_Tower8)

    loop
        exitwhen i > 11
        call CreateFogModifierRectBJ(true, Player(i), FOG_OF_WAR_VISIBLE, gg_rct_CenterVision)
        call SetPlayerHandicapXP(Player(i), 0)
        set i = i + 1
    endloop

    set i = 1
    loop
        exitwhen i > 8
        set TOWER_UNIT[i] = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'n005', GetLocationX(TOWER_POINT[i]), GetLocationY(TOWER_POINT[i]), 0)
        set i = i + 1
    endloop



    //call initCURL()

endfunction




function Start___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.1, false)
    call TriggerAddAction(t, function Trig_start_Actions)
endfunction

// scope Start ends
// END IMPORT OF scripts/\game/\start.vj
// BEGIN IMPORT OF scripts/\game/\castle.vj
// scope castle begins

function castle_onLowHpDamage takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(lj_unit))
    // ping on minimap
    // CastAbilityPosition
    // CastAbilityBasic
    //CastAbilityPosition takes integer aid, unit source, real targX, real targY 

    call PingMinimap(GetUnitX(lj_unit), GetUnitY(lj_unit), 1.)

    if s__User_isUltimateUsed[user] then
        return
    endif
    set s__User_isUltimateUsed[user] = true

    if s__User_raceId[user] == ALLIANCE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == HORDE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == UNDEAD_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == NIGHTELF_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == DEMON_ID then
        call CastAbilityTargetGround('A03N' , lj_unit , 1 , GetUnitX(lj_unit) , GetUnitY(lj_unit) , true)
        call StartUnitAbilityCooldown(lj_unit , 'A03N' , 30)
    endif
endfunction

function castle___init takes nothing returns nothing
    call s__Signal_connect(castleReceiveDamageAtLowHP, "castle_onLowHpDamage")
endfunction

// scope castle ends
// END IMPORT OF scripts/\game/\castle.vj
// BEGIN IMPORT OF scripts/\game/\achievements/achievesInit.vj
// BEGIN IMPORT OF scripts/\game/\achievements/\dalbaeb.vj
// scope dalbaebAchievement begins


function dalbaebAchievement_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local integer killUser = 0

    set s__Stats_heroDeaths[s__User_stats[user]] = s__Stats_heroDeaths[s__User_stats[user]] + 1
    if GetKillingUnit() != null then
        set killUser = sc__User_get(getOwnerId(GetKillingUnit()))
        set s__Stats_heroKills[s__User_stats[killUser]] = s__Stats_heroKills[s__User_stats[killUser]] + 1
    endif

    if s__Stats_heroDeaths[s__User_stats[user]] == 10 then
        if s__User_isLocalPlayer(user) then
            call QuestSetCompleted(dalbaebAchievement___QUEST, true)
            call QuestItemSetCompleted(dalbaebAchievement___TASK_ITEM, true)
        endif
    elseif s__Stats_heroDeaths[s__User_stats[user]] > 10 then
        call AdjustPlayerStateBJ(25, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 25 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(dalbaebAchievement___TASK_ITEM, "Погибнуть героем 10 раз (" + I2S(s__Stats_heroDeaths[s__User_stats[user]]) + "/10)")
    endif
endfunction

function dalbaebAchievement___init takes nothing returns nothing
    set dalbaebAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, dalbaebAchievement___TITLE, dalbaebAchievement___REWARD, dalbaebAchievement___ICON)
    set dalbaebAchievement___TASK_ITEM = CreateQuestItemBJ(dalbaebAchievement___QUEST, dalbaebAchievement___TASK)

    call s__Signal_connect(heroDeathSignal, "dalbaebAchievement_actions")
endfunction

// scope dalbaebAchievement ends

// END IMPORT OF scripts/\game/\achievements/\dalbaeb.vj
// BEGIN IMPORT OF scripts/\game/\achievements/\cannibal.vj
// scope cannibalAchievement begins


function cannibalAchievement_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local integer killUser = 0

    set s__Stats_unitsDead[s__User_stats[user]] = s__Stats_unitsDead[s__User_stats[user]] + 1

    if GetKillingUnit() != null then
        set killUser = sc__User_get(getOwnerId(GetKillingUnit()))
        set s__Stats_unitsKilled[s__User_stats[killUser]] = s__Stats_unitsKilled[s__User_stats[killUser]] + 1
    endif

    if s__Stats_unitsDead[s__User_stats[user]] == 200 then
        if s__User_isLocalPlayer(user) then
            call QuestSetCompleted(cannibalAchievement___QUEST, true)
            call QuestItemSetCompleted(cannibalAchievement___TASK_ITEM, true)
        endif
    elseif s__Stats_unitsDead[s__User_stats[user]] > 200 then
        call AdjustPlayerStateBJ(1, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 1 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(cannibalAchievement___TASK_ITEM, "Потерять 200 юнитов (" + I2S(s__Stats_unitsDead[s__User_stats[user]]) + "/200)")
    endif
endfunction

function cannibalAchievement___init takes nothing returns nothing
    if unitDeathSignal != 0 then
        set cannibalAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, cannibalAchievement___TITLE, cannibalAchievement___REWARD, cannibalAchievement___ICON)
    else
        set cannibalAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "ANus", cannibalAchievement___REWARD, cannibalAchievement___ICON)
    endif
    set cannibalAchievement___TASK_ITEM = CreateQuestItemBJ(cannibalAchievement___QUEST, cannibalAchievement___TASK)

    call s__Signal_connect(unitDeathSignal, "cannibalAchievement_actions")
endfunction

// scope cannibalAchievement ends

// END IMPORT OF scripts/\game/\achievements/\cannibal.vj
// END IMPORT OF scripts/\game/\achievements/achievesInit.vj
// END IMPORT OF scripts/\game/gameInit.vj
// BEGIN IMPORT OF scripts/\structs/structsInit.vj
// BEGIN IMPORT OF scripts/\structs/\user.vj
// END IMPORT OF scripts/\structs/\user.vj
// BEGIN IMPORT OF scripts/\structs/\race.vj
// END IMPORT OF scripts/\structs/\race.vj
// BEGIN IMPORT OF scripts/\structs/\shield.vj
// END IMPORT OF scripts/\structs/\shield.vj
// BEGIN IMPORT OF scripts/\structs/\stats.vj
// END IMPORT OF scripts/\structs/\stats.vj
// BEGIN IMPORT OF scripts/\structs/\splitedstring.vj
// END IMPORT OF scripts/\structs/\splitedstring.vj
// BEGIN IMPORT OF scripts/\structs/\signal.vj
// END IMPORT OF scripts/\structs/\signal.vj
// BEGIN IMPORT OF scripts/\structs/\customSpells/customSpellsInit.vj
// BEGIN IMPORT OF scripts/\structs/\customSpells/\customSpell.vj
// END IMPORT OF scripts/\structs/\customSpells/\customSpell.vj
// END IMPORT OF scripts/\structs/\customSpells/customSpellsInit.vj
// BEGIN IMPORT OF scripts/\structs/\talent.vj


// END IMPORT OF scripts/\structs/\talent.vj

// BEGIN IMPORT OF scripts/\structs/\frames/frame.vj


// END IMPORT OF scripts/\structs/\frames/frame.vj
// BEGIN IMPORT OF scripts/\structs/\frames/attribute.vj
// END IMPORT OF scripts/\structs/\frames/attribute.vj
// BEGIN IMPORT OF scripts/\structs/\frames/boldText.vj
// END IMPORT OF scripts/\structs/\frames/boldText.vj
// BEGIN IMPORT OF scripts/\structs/\frames/text.vj
// END IMPORT OF scripts/\structs/\frames/text.vj
// BEGIN IMPORT OF scripts/\structs/\frames/title.vj
// END IMPORT OF scripts/\structs/\frames/title.vj
// BEGIN IMPORT OF scripts/\structs/\frames/icon.vj
// END IMPORT OF scripts/\structs/\frames/icon.vj
// BEGIN IMPORT OF scripts/\structs/\frames/selector.vj
// END IMPORT OF scripts/\structs/\frames/selector.vj
// BEGIN IMPORT OF scripts/\structs/\frames/background.vj
// END IMPORT OF scripts/\structs/\frames/background.vj
// BEGIN IMPORT OF scripts/\structs/\frames/button.vj
// END IMPORT OF scripts/\structs/\frames/button.vj

// BEGIN IMPORT OF scripts/\structs/\frames/ui/ui.vj
// END IMPORT OF scripts/\structs/\frames/ui/ui.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/qrcode.vj

// scope QRCodeUI begins


function s__QRCodeUI_onUIInit takes integer this_ returns nothing
    set s__QRCodeUI_qrcode[this_] = s__Icon_make("QRCode" , GetGameUI() , "qrtg.tga" , s__Vector2_makeFromPoint(.005 , .0125) , s__Vector2_makeFromPoint(.075 , .075))
    call s__Icon_show(s__QRCodeUI_qrcode[this_])

    set s__QRCodeUI_url[this_] = s__Text_make("QRText" , GetGameUI() , "t.me/librehub" , s__Vector2_makeFromPoint(.0385 , .019))
    call s__Text_show(s__QRCodeUI_url[this_])
endfunction

//Implemented from module staticModuleUI:

function s__QRCodeUI_get takes integer id returns integer
    return LoadInteger(hash, StringHash("customUI" + "|" + I2S(id)), StringHash("customUIObj"))
endfunction


function s__QRCodeUI_make takes string id returns integer
    local integer obj = s__QRCodeUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction


function s__QRCodeUI_onInit takes nothing returns nothing
    call s__QRCodeUI_make("QRCode")
endfunction


// scope QRCodeUI ends

// END IMPORT OF scripts/\structs/\frames/ui/qrcode.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/talentButton.vj

// scope talentButtonUI begins




function s__TalentButtonUI_createTalentFrame takes integer id, integer talent, integer pos returns nothing
    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(id))
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3

    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , sc__Talent_getIcon(talent) , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , sc__Talent_getIcon(talent) , pos , size)

    set lj_int2 = obj
endfunction

function s__TalentButtonUI_createArmyFrame takes nothing returns nothing
    set ARMY_TALENTS_COUNT = ARMY_TALENTS_COUNT + 1
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

function s__TalentButtonUI_createResourcesFrame takes nothing returns nothing
    local integer obj = lj_int
    local integer id = 0

    local real x = .335
    local real y = .42

    set RESOURCES_TALENTS_COUNT = RESOURCES_TALENTS_COUNT + 1
    set id = RESOURCES_TALENTS_COUNT + MAX_TALENT_CAT_SLOTS

    if RESOURCES_TALENTS_COUNT >= 4 then
        set y = y - .041
        set x = .335
    endif

    if RESOURCES_TALENTS_COUNT >= 8 then
        set y = y - .041
        set x = .335
    endif

    set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]

    call s__TalentButtonUI_createTalentFrame(id , lj_talent , s__Vector2_makeFromPoint(x , y))

    set s___TalentsUI_btns[s__TalentsUI_btns[obj] + id] = lj_int2
    set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + id]] = obj
endfunction

function s__TalentButtonUI_createHeroFrame takes nothing returns nothing
    set HERO_TALENTS_COUNT = HERO_TALENTS_COUNT + 1
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

function s__TalentButtonUI_createFrame takes nothing returns nothing
    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(lj_int2))
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3
    local integer id = lj_int2

    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = enabledTextureCat

    if s__TalentsId[id] == EMPTY_ID or s__TalentsState[id] != TALENT_ACTIVE_STATE then
        set textureCat = disabledTextureCat
    endif

    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , s__TalentsChoosePath[id] , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , textureCat + s__TalentsChoosePath[id] , pos , size)

    set lj_int2 = obj
endfunction

function s__TalentButtonUI_onClick takes integer this_ returns nothing
    local integer tlwin = s__uiElement_parent[this_]
    local integer rcwin = 0
    local integer u = sc__User_get(lj_int3)

    if not s__User_isTalentPrePicked(u) and s__TalentsId[s__TalentButtonUI_talentId[this_]] != EMPTY_ID and s__TalentsState[s__TalentButtonUI_talentId[this_]] == TALENT_ACTIVE_STATE then
        call SyncChoose(s__TalentButtonUI_talentId[this_] , EndTransT)
        set rcwin = sc__WaitForPlayersUI_getByStrId("RaceWindow")
        call sc__RacesUI_show(rcwin)
        call sc__TalentsUI_hide(tlwin)
    endif
endfunction

function s__TalentButtonUI_onHover takes integer this_ returns nothing
    local integer sel = s__Selector_get("talentSelector")
    local integer win = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__TalentButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call sc__TalentsUI_updateInfo(win, s__TalentButtonUI_talentId[this_])
endfunction

function s__TalentButtonUI_onUnhover takes integer this_ returns nothing
    local integer sel = s__Selector_get("talentSelector")
    call s__Selector_hide(sel)
endfunction

//Implemented from module buttonModuleUI:
function s__TalentButtonUI_isHovered takes integer this_ returns boolean
    return s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__TalentButtonUI_btn[this_]]
endfunction

function s__TalentButtonUI_show takes integer this_ returns nothing
    call s__Button_show(s__TalentButtonUI_btn[this_])
    call s__Icon_show(s__TalentButtonUI_icon[this_])
endfunction

function s__TalentButtonUI_hide takes integer this_ returns nothing
    call s__Button_hide(s__TalentButtonUI_btn[this_])
    call s__Icon_hide(s__TalentButtonUI_icon[this_])
endfunction
//Implemented from module staticModuleUI:



function s__TalentButtonUI_make takes string id returns integer
    local integer obj = s__TalentButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction



// scope talentButtonUI ends

// END IMPORT OF scripts/\structs/\frames/ui/talentButton.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/talents.vj

// scope TalentsUI begins








function s__TalentsUI_onUIInit takes integer this_ returns nothing
    set s__TalentsUI_header[this_] = s__Background_make("TalentsHeaderBg" , s__Vector2_makeFromPoint(.4 , .52) , s__Vector2_makeFromPoint(.2 , .05))

    //set bg = Background.make("TalentsBg", Vector2.makeFromPoint(.4, .335), Vector2.makeFromPoint(.4, .3))

    set s__TalentsUI_attBg[this_] = s__Background_make("attTalentsBg" , s__Vector2_makeFromPoint(.15 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_resBg[this_] = s__Background_make("resTalentsBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_heroBg[this_] = s__Background_make("heroTalentsBg" , s__Vector2_makeFromPoint(.65 , .365) , s__Vector2_makeFromPoint(.25 , .25))

    set s__TalentsUI_footer[this_] = s__Background_make("TalentsFooterBg" , s__Vector2_makeFromPoint(.4 , .2) , s__Vector2_makeFromPoint(.4 , .075))

    set s__TalentsUI_attTitle[this_] = s__Text_make("attTalentsTitle" , s__Background_frame[s__TalentsUI_attBg[this_]] , "Атака" , s__Vector2_makeFromPoint(.14 , .47))
    set s__TalentsUI_resTitle[this_] = s__Text_make("resTalentsTitle" , s__Background_frame[s__TalentsUI_resBg[this_]] , "Ресурсы" , s__Vector2_makeFromPoint(.38 , .47))
    set s__TalentsUI_heroTitle[this_] = s__Text_make("heroTalentsTitle" , s__Background_frame[s__TalentsUI_heroBg[this_]] , "Герои" , s__Vector2_makeFromPoint(.64 , .47))

    set s__TalentsUI_title[this_] = s__Title_make("TalentsTitle" , s__Background_frame[s__TalentsUI_header[this_]] , "ВЫБОР ТАЛАНТА" , s__Vector2_makeFromPoint(.35 , .525))
    set s__TalentsUI_name[this_] = s__Title_make("TalentName" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .23))
    set s__TalentsUI_description[this_] = s__Text_make("talentDescription" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .21))
    call SetCLayoutFrameWidth(s__Text_frame[s__TalentsUI_description[this_]] , .35)

    set lj_int = this_
    call ExecuteFunc("s__TalentsUI_makeAttButtons")
    call ExecuteFunc("s__TalentsUI_makeResButtons")
    call ExecuteFunc("s__TalentsUI_makeHeroButtons")
    //call ExecuteFunc("s__TalentsUI_makeAllButtons")

    set lj_selector = s__Selector_make("talentSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))

    call sc__TalentsUI_hide(this_)
endfunction

function s__TalentsUI_makeAllButtons takes nothing returns nothing
    local integer talent = 0
    local integer i = 0

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS

        set talent = s__TalentManager_get(i)
        if talent > 0 then
            if sc__Talent_isResource(talent) then
                set lj_talent = talent
                call ExecuteFunc("s__TalentButtonUI_createResourcesFrame")
            endif
        endif

        set i = i + 1
    endloop
endfunction

function s__TalentsUI_makeAttButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = 0
    local real x = .085
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_attBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createArmyFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 4 or i == 8 then
            set y = y - .041
            set x = .085
        endif
    endloop
endfunction

function s__TalentsUI_makeResButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = MAX_TALENT_CAT_SLOTS
    local real x = .335
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS * 2
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 16 or i == 20 then
            set y = y - .041
            set x = .335
        endif
    endloop

    set lj_int2 = 36
    set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]
    set lj_real = .4
    set lj_real2 = .275
    call ExecuteFunc("s__TalentButtonUI_createFrame")
    set s___TalentsUI_btns[s__TalentsUI_btns[obj] + 36] = lj_int2
    set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + 36]] = obj
endfunction

function s__TalentsUI_makeHeroButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = MAX_TALENT_CAT_SLOTS * 2
    local real x = .59
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS * 3
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_heroBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createHeroFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 28 or i == 32 then
            set y = y - .041
            set x = .59
        endif
    endloop
endfunction

//Implemented from module staticModuleUI:



function s__TalentsUI_make takes string id returns integer
    local integer obj = s__TalentsUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction


function s__TalentsUI_updateInfo takes integer this_, integer talentId returns nothing

    call s__Title_setText(s__TalentsUI_name[this_], s__TalentsTitle[talentId])
    call s__Text_setText(s__TalentsUI_description[this_], s__TalentsDesc[talentId])

    call s__Title_show(s__TalentsUI_name[this_])
    call s__Text_show(s__TalentsUI_description[this_])
endfunction

function s__TalentsUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__TalentsUI_header[this_])
    call s__Background_show(s__TalentsUI_attBg[this_])
    call s__Background_show(s__TalentsUI_resBg[this_])
    call s__Background_show(s__TalentsUI_heroBg[this_])
    call s__Background_show(s__TalentsUI_footer[this_])
    call s__Text_show(s__TalentsUI_attTitle[this_])
    call s__Text_show(s__TalentsUI_resTitle[this_])
    call s__Text_show(s__TalentsUI_heroTitle[this_])
    call s__Title_show(s__TalentsUI_title[this_])

    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_show(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__TalentsUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__TalentsUI_header[this_])
    call s__Background_hide(s__TalentsUI_attBg[this_])
    call s__Background_hide(s__TalentsUI_resBg[this_])
    call s__Background_hide(s__TalentsUI_heroBg[this_])
    call s__Background_hide(s__TalentsUI_footer[this_])
    call s__Text_hide(s__TalentsUI_attTitle[this_])
    call s__Text_hide(s__TalentsUI_resTitle[this_])
    call s__Text_hide(s__TalentsUI_heroTitle[this_])
    call s__Title_hide(s__TalentsUI_title[this_])
    call s__Title_hide(s__TalentsUI_name[this_])
    call s__Text_hide(s__TalentsUI_description[this_])

    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_hide(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__TalentsUI_onInit takes nothing returns nothing
    call s__TalentsUI_make("TalentsWindow")
endfunction


// scope TalentsUI ends

// END IMPORT OF scripts/\structs/\frames/ui/talents.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/races.vj

// scope RacesUI begins



function s__RacesUI_makeButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = 0
    local real x = .255
    local real y = .455

    loop
        exitwhen i == PICK_FRAMES_COUNT
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__RacesUI_bg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__RaceButtonUI_createFrame")

        set s___RacesUI_btns[s__RacesUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___RacesUI_btns[s__RacesUI_btns[obj] + i]] = obj

        set x = x + .041
        if i == 7 or i == 15 or i == 23 then
            set y = y - .041
            set x = .255
        endif
        set i = i + 1
    endloop
endfunction

function s__RacesUI_onUIInit takes integer this_ returns nothing
    set s__RacesUI_bg[this_] = s__Background_make("RacesBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.4 , .3))
    set s__RacesUI_title[this_] = s__Title_make("RacesTitle" , s__Background_frame[s__RacesUI_bg[this_]] , "ВЫБОР РАСЫ" , s__Vector2_makeFromPoint(.32 , .5))
    set s__RacesUI_name[this_] = s__Title_make("RaceName" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .3))
    set s__RacesUI_description[this_] = s__Text_make("RaceDescription" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .28))
    call SetCLayoutFrameWidth(s__Text_frame[s__RacesUI_description[this_]] , .35)

    set lj_int = this_
    call ExecuteFunc("s__RacesUI_makeButtons")

    set lj_selector = s__Selector_make("raceSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))

    call sc__RacesUI_hide(this_)
endfunction

//Implemented from module staticModuleUI:



function s__RacesUI_make takes string id returns integer
    local integer obj = s__RacesUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction


function s__RacesUI_updateInfo takes integer this_, integer raceId returns nothing
    call s__Title_setText(s__RacesUI_name[this_], s__RaceTitle[raceId])
    call s__Text_setText(s__RacesUI_description[this_], s__RaceDesc[raceId])

    call s__Title_show(s__RacesUI_name[this_])
    call s__Text_show(s__RacesUI_description[this_])
endfunction

function s__RacesUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__RacesUI_bg[this_])
    call s__Title_hide(s__RacesUI_title[this_])
    call s__Title_hide(s__RacesUI_name[this_])
    call s__Text_hide(s__RacesUI_description[this_])

    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_hide(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__RacesUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__RacesUI_bg[this_])
    call s__Title_show(s__RacesUI_title[this_])

    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_show(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__RacesUI_onInit takes nothing returns nothing
    call s__RacesUI_make("RaceWindow")
endfunction


// scope RacesUI ends

// END IMPORT OF scripts/\structs/\frames/ui/races.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/raceButton.vj

// scope raceButtonUI begins



function s__RaceButtonUI_createFrame takes nothing returns nothing
    local integer obj = sc__RaceButtonUI_make("RaceButton" + I2S(lj_int2))
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer raceId = lj_int2
    local integer frameParent = lj_int3

    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = ""

    set textureCat = enabledTextureCat
    if s__RaceId[raceId] == EMPTY_ID then
        set textureCat = disabledTextureCat
    endif

    set s__RaceButtonUI_raceId[obj] = raceId
    set s__RaceButtonUI_btn[obj] = s__Button_make("RaceButton|" + I2S(raceId) , frameParent , s__RaceChoosePath[raceId] , pos , size)
    set s__RaceButtonUI_icon[obj] = s__Icon_make("RaceButtonIcon|" + I2S(raceId) , frameParent , textureCat + s__RaceChoosePath[raceId] , pos , size)

    set lj_int2 = obj
endfunction

function s__RaceButtonUI_onClick takes integer this_ returns nothing
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwin = s__uiElement_parent[this_]

    if s__RaceId[s__RaceButtonUI_raceId[this_]] != EMPTY_ID then
        call SyncChoose(s__RaceButtonUI_raceId[this_] , EndTrans)
        call s__RacesUI_hide(rcwin)
        call sc__WaitForPlayersUI_show(wfwin)
    endif
endfunction

function s__RaceButtonUI_onHover takes integer this_ returns nothing
    local integer sel = s__Selector_get("raceSelector")
    local integer rcwin = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__RaceButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call s__RacesUI_updateInfo(rcwin, s__RaceButtonUI_raceId[this_])
endfunction

function s__RaceButtonUI_onUnhover takes integer this_ returns nothing
    local integer sel = s__Selector_get("raceSelector")
    call s__Selector_hide(sel)
endfunction

function s__RaceButtonUI_isHovered takes integer this_ returns boolean
    return s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__RaceButtonUI_btn[this_]]
endfunction

function s__RaceButtonUI_show takes integer this_ returns nothing
    call s__Button_show(s__RaceButtonUI_btn[this_])
    call s__Icon_show(s__RaceButtonUI_icon[this_])
endfunction

function s__RaceButtonUI_hide takes integer this_ returns nothing
    call s__Button_hide(s__RaceButtonUI_btn[this_])
    call s__Icon_hide(s__RaceButtonUI_icon[this_])
endfunction

//Implemented from module staticModuleUI:



function s__RaceButtonUI_make takes string id returns integer
    local integer obj = s__RaceButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction



// scope raceButtonUI ends

// END IMPORT OF scripts/\structs/\frames/ui/raceButton.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/pickTimer.vj

// scope PickTimerUI begins


function s__PickTimerUI_createFrame takes string id, real time, integer pos returns integer
    local integer obj = sc__PickTimerUI_make(id)

    set s__PickTimerUI_bg[obj] = s__Background_make("BackgroundTimer|" + id , pos , s__Vector2_makeFromPoint(.12 , .035))
    set s__PickTimerUI_title[obj] = s__Text_make("TimerTitle|" + id , s__Background_frame[s__PickTimerUI_bg[obj]] , "Осталось времени: " , s__Vector2_makeFromPoint(sc__Vector2_getX(pos) - .05 , sc__Vector2_getY(pos) + .005))
    set s__PickTimerUI_timerui[obj] = sc__TimerUI_createFrame("TimerUI" + id , s__Background_frame[s__PickTimerUI_bg[obj]] , time , s__Vector2_makeFromPoint(sc__Vector2_getX(pos) + .03 , sc__Vector2_getY(pos) + .005))
    call sc__PickTimerUI_show(obj)

    return obj
endfunction

function s__PickTimerUI_show takes integer this_ returns nothing
    call s__Background_show(s__PickTimerUI_bg[this_])
    call s__Text_show(s__PickTimerUI_title[this_])
    call sc__TimerUI_show(s__PickTimerUI_timerui[this_])
endfunction

function s__PickTimerUI_hide takes integer this_ returns nothing
    call s__Background_hide(s__PickTimerUI_bg[this_])
    call s__Text_hide(s__PickTimerUI_title[this_])
    call sc__TimerUI_hide(s__PickTimerUI_timerui[this_])
endfunction

//Implemented from module staticModuleUI:



function s__PickTimerUI_make takes string id returns integer
    local integer obj = s__PickTimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction



// scope PickTimerUI ends

// END IMPORT OF scripts/\structs/\frames/ui/pickTimer.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/timer.vj

// scope TimerUI begins



function s__TimerUI_onPeriodic takes integer this_, real period returns nothing
    set s__TimerUI_time[this_] = s__TimerUI_time[this_] - period
    call s__Text_setText(s__TimerUI_text[this_], R2SW(s__TimerUI_time[this_], 0, 2))

    if s__TimerUI_time[this_] <= 0 then
        set lj_int = this_
        call s__Signal_emit(s__TimerUI_timeout[this_])
    endif
endfunction

function s__TimerUI_onTimeout takes nothing returns nothing
    local integer obj = lj_int
    call sc__TimerUI_hide(obj)
    set s__uiElement_isPeriodic[obj] = false
endfunction

function s__TimerUI_createFrame takes string id, integer parent, real time, integer pos returns integer
    local integer obj = sc__TimerUI_make(id)

    set s__TimerUI_text[obj] = s__Text_make("TimerText|" + id , parent , R2SW(time, 0, 2) , pos)
    set s__TimerUI_time[obj] = time
    set s__TimerUI_timeout[obj] = s__Signal_make("TimerTimeout|" + id)
    call s__Signal_connect(s__TimerUI_timeout[obj], "s__TimerUI_onTimeout")
    call sc__TimerUI_show(obj)

    return obj
endfunction

function s__TimerUI_stop takes integer this_ returns nothing
    set s__uiElement_isPeriodic[this_] = false
    call sc__TimerUI_hide(this_)
endfunction

function s__TimerUI_show takes integer this_ returns nothing
    call s__Text_show(s__TimerUI_text[this_])
endfunction

function s__TimerUI_hide takes integer this_ returns nothing
    call s__Text_hide(s__TimerUI_text[this_])
endfunction

//Implemented from module staticModuleUI:



function s__TimerUI_make takes string id returns integer
    local integer obj = s__TimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction



// scope TimerUI ends

// END IMPORT OF scripts/\structs/\frames/ui/timer.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/stats.vj

// scope StatsUI begins




function s__StatsUI_onPeriodic takes integer this_, real period returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isLocalPlayer(u) then
            call s__Text_setText(s__StatsUI_nickname[this_], s__User_defaultName[u])
            if sc__User_isTalentPicked(u) then
                call s__Icon_setTexture(s__StatsUI_talent[this_], getTalentIcon(s__User_talentId[u]))
            endif
            call s__Attribute_setText(s__StatsUI_units[this_], I2S(s__User_getUnitsCount(u)) + "/" + I2S(s__User_maxUnits[u]))
            call s__Attribute_setText(s__StatsUI_killed[this_], I2S(s__Stats_unitsKilled[s__User_stats[u]]) + "/" + I2S(s__Stats_heroKills[s__User_stats[u]]))
            call s__Attribute_setText(s__StatsUI_lost[this_], I2S(s__Stats_unitsDead[s__User_stats[u]]) + "/" + I2S(s__Stats_heroDeaths[s__User_stats[u]]))
        endif
        set i = i + 1
    endloop
endfunction

function s__StatsUI_onUIInit takes integer this_ returns nothing
    local integer iconSize = s__Vector2_makeFromPoint(.02 , .02)

    set s__StatsUI_talent[this_] = s__Icon_make("talentIcon" , GetGameUI() , StatsUI___UNKNOWN_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_talentBtn[this_] = s__Button_make("talentButton" , GetGameUI() , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_nickname[this_] = s__Text_make("NicknameText" , GetGameUI() , "whoami" , s__Vector2_makeFromPoint(.016 , .52))
    set s__StatsUI_units[this_] = s__Attribute_make("unitsAttr" , "0/36" , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.018 , .5) , s__Vector2_makeFromPoint(.012 , .495) , iconSize)
    set s__StatsUI_killed[this_] = s__Attribute_make("killedAttr" , "0/0" , StatsUI___KILLS_ICON , s__Vector2_makeFromPoint(.018 , .485) , s__Vector2_makeFromPoint(.012 , .48) , iconSize)
    set s__StatsUI_lost[this_] = s__Attribute_make("lostAttr" , "0/0" , StatsUI___DEATHS_ICON , s__Vector2_makeFromPoint(.018 , .47) , s__Vector2_makeFromPoint(.012 , .465) , iconSize)
endfunction

function s__StatsUI_onHover takes integer this_ returns nothing
    //call error(u.talentId)
endfunction

function s__StatsUI_show takes integer this_ returns nothing
    call s__Icon_show(s__StatsUI_talent[this_])
    call s__Button_show(s__StatsUI_talentBtn[this_])
    call s__Text_show(s__StatsUI_nickname[this_])
    call s__Attribute_show(s__StatsUI_units[this_])
    call s__Attribute_show(s__StatsUI_killed[this_])
    call s__Attribute_show(s__StatsUI_lost[this_])
endfunction

function s__StatsUI_isHovered takes integer this_ returns boolean
    return FindCLayerUnderCursor() == s__Button_frame[s__StatsUI_talentBtn[this_]]
endfunction

//Implemented from module staticModuleUI:



function s__StatsUI_make takes string id returns integer
    local integer obj = s__StatsUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction


function s__StatsUI_onInit takes nothing returns nothing
    call s__StatsUI_make("Stats")
endfunction


// scope StatsUI ends

// END IMPORT OF scripts/\structs/\frames/ui/stats.vj
// BEGIN IMPORT OF scripts/\structs/\frames/ui/waitForPlayers.vj

// scope WaitForPlayersUI begins




function s__WaitForPlayersUI_clearUserPick takes integer this_, integer uid returns nothing
    call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
endfunction

function s__WaitForPlayersUI_onPeriodic takes integer this_, real period returns nothing
    local integer i = 0
    local integer j = 0
    local integer u1
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает талант...")
            elseif not s__User_isRacePrePicked(u) then
                call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i], getTalentIcon(s__User_prePickedTalentId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает расу...")
            else
                call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i], getRaceIcon(s__User_prePickedRaceId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r готов.")
                call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___READY_TEXTURE)
            endif

            set j = 0
            loop
                exitwhen j == 6
                set u1 = sc__User_get(j)
                if s__User_isActive(u1) and isAlly(s__User_playerObj[u] , s__User_playerObj[u1]) then
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_show(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_show(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                else
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                endif
                set j = j + 1
            endloop
        else
            call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___DISABLED_PLAYER_TEXTURE)
            call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], "|c00808080Неактивен...|r")
        endif
        set i = i + 1
    endloop
endfunction

function s__WaitForPlayersUI_onUIInit takes integer this_ returns nothing
    local integer iconSize = s__Vector2_makeFromPoint(.025 , .025)
    local integer i = 0

    set s__WaitForPlayersUI_bg[this_] = s__Background_make("WaitForPlayersWinBg" , s__Vector2_makeFromPoint(.4 , .395) , s__Vector2_makeFromPoint(.2 , .23))
    set s__WaitForPlayersUI_title[this_] = s__Title_make("WaitForPlayersWinTitle" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "ОЖИДАНИЕ ИГРОКОВ" , s__Vector2_makeFromPoint(.33 , .485))

    loop
        exitwhen i == 6
        set s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i] = s__Icon_make("WaitForPlayersIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___WAIT_TEXTURE , s__Vector2_makeFromPoint(.32 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i] = s__Text_make("WaitForPlayersText" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , GetPlayerName(Player(i)) , s__Vector2_makeFromPoint(.33 , .45 - .025 * i))
        set s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i] = s__Icon_make("WaitForPlayersTalentIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.465 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i] = s__Icon_make("WaitForPlayersRaceIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.485 , .445 - .025 * i) , iconSize)
        set i = i + 1
    endloop

    set s__WaitForPlayersUI_repickTooltip[this_] = s__Text_make("repickTooltip" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "-repick чтобы перевыбрать талант и расу." , s__Vector2_makeFromPoint(.3125 , .3))
endfunction

function s__WaitForPlayersUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__WaitForPlayersUI_bg[this_])
    call s__Title_show(s__WaitForPlayersUI_title[this_])

    loop
        exitwhen i == 6
        call s__Text_show(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_show(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        set i = i + 1
    endloop

    call s__Text_show(s__WaitForPlayersUI_repickTooltip[this_])
endfunction

function s__WaitForPlayersUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__WaitForPlayersUI_bg[this_])
    call s__Title_hide(s__WaitForPlayersUI_title[this_])

    loop
        exitwhen i == 6
        call s__Text_hide(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i])
        set i = i + 1
    endloop

    call s__Text_hide(s__WaitForPlayersUI_repickTooltip[this_])
endfunction

//Implemented from module staticModuleUI:



function s__WaitForPlayersUI_make takes string id returns integer
    local integer obj = s__WaitForPlayersUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction


function s__WaitForPlayersUI_onInit takes nothing returns nothing
    call s__WaitForPlayersUI_make("WaitForPlayersWin")
endfunction


// scope WaitForPlayersUI ends
// END IMPORT OF scripts/\structs/\frames/ui/waitForPlayers.vj
// END IMPORT OF scripts/\structs/structsInit.vj
// BEGIN IMPORT OF scripts/\effects/effectsInit.vj
// BEGIN IMPORT OF scripts/\effects/\circleEffect.vj

// END IMPORT OF scripts/\effects/\circleEffect.vj
// END IMPORT OF scripts/\effects/effectsInit.vj
// BEGIN IMPORT OF scripts/\mode/modeInit.vj
// BEGIN IMPORT OF scripts/\mode/\globals.vj


// END IMPORT OF scripts/\mode/\globals.vj

// BEGIN IMPORT OF scripts/\mode/\winter/iceSnowman.vj
// scope iceSnowman begins


function iceSnowman__time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), iceSnowman__X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), iceSnowman__Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), iceSnowman__TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function iceSnowman__walk takes nothing returns nothing
    local group g
    local unit u
    local real x
    local real y
    local timer t
    local integer TerrainType

    set g = GetUnitsOfTypeIdAll(snowmanId)
    loop
        set u = FirstOfGroup(g)
        set x = GetUnitX(u)
        set y = GetUnitY(u)
        set TerrainType = GetTerrainType(x, y)
        if TerrainType != snowId then
            set t = CreateTimer()
            call SaveUnitHandle(hash, GetHandleId(t), iceSnowman__SNOWMAN, u)
            call SaveReal(hash, GetHandleId(t), iceSnowman__X_SNOWMAN, x)
            call SaveReal(hash, GetHandleId(t), iceSnowman__Y_SNOWMAN, y)
            call SaveInteger(hash, GetHandleId(t), iceSnowman__TERRAIN_SNOWMAN, TerrainType)
            call SetTerrainType(x, y, snowId, - 1, 1, 0)
            call TimerStart(t, SNOW_DURATION, false, function iceSnowman__time)
        endif
        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function iceSnowman__icePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), iceSnowman__SNOWMAN)

    if not UnitHasBuffBJ(u, iceBuffId) then

        call SetUnitVertexColorBJ(u, 100.0, 100.0, 100, 0)
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif
endfunction

function iceSnowman__iceConditions takes nothing returns boolean
    local real x = GetUnitX(GetFilterUnit())
    local real y = GetUnitY(GetFilterUnit())
    return GetTerrainType(x, y) == snowId and isUnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function iceSnowman__iceSlow takes nothing returns nothing
    local group g = GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function iceSnowman__iceConditions))
    local unit u
    local timer t

    loop
        set u = FirstOfGroup(g)
        if GetUnitTypeId(u) != snowmanId then
            set t = CreateTimer()
            call SaveUnitHandle(hash, GetHandleId(t), iceSnowman__SNOWMAN, u)
            call SetUnitVertexColorBJ(u, 60.0, 60.0, 100, 0)
            call CastAbilityTargetSelf(iceSpellId , u , 1)
            call TimerStart(t, iceSnowman__PERIODIC, true, function iceSnowman__icePeriodic)
        endif
        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

//===========================================================================

function iceSnowman__dieConditions takes nothing returns boolean
    return GetUnitTypeId(GetFilterUnit()) == snowmanId
endfunction


function iceSnowman__conditions takes nothing returns boolean
    return TIME == "winter" and GAME_START
endfunction

function iceSnowman__init takes nothing returns nothing
    call addPeriodicTrigger(function iceSnowman__walk , function iceSnowman__conditions , iceSnowman__PERIODIC)
    call addPeriodicTrigger(function iceSnowman__iceSlow , function iceSnowman__conditions , iceSnowman__PERIODIC)
endfunction

// scope iceSnowman ends
// END IMPORT OF scripts/\mode/\winter/iceSnowman.vj
// BEGIN IMPORT OF scripts/\mode/\winter/snowStorm.vj
// scope snowStorm begins


function snowStorm__timePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), snowStorm__X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), snowStorm__Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), snowStorm__TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm__spawnIce takes nothing returns nothing
    local timer t = CreateTimer()
    local real x = GetRandomReal(- 5380, 5380)
    local real y = GetRandomReal(- 3630, 3160)
    local integer TerrainType

    set TerrainType = GetTerrainType(x, y)

    if TerrainType != snowId then
        call SaveReal(hash, GetHandleId(t), snowStorm__X_SNOWMAN, x)
        call SaveReal(hash, GetHandleId(t), snowStorm__Y_SNOWMAN, y)
        call SaveInteger(hash, GetHandleId(t), snowStorm__TERRAIN_SNOWMAN, TerrainType)
        call SetTerrainType(x, y, snowId, - 1, 1, 0)

        call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm__timePeriodic)
    endif
endfunction

function snowStorm__time takes nothing returns nothing
    local timer t = GetExpiredTimer()

    set SNOWSTORM = false
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNls')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm__stormStart takes nothing returns nothing
    local timer t = CreateTimer()

    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEOUT, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEIN, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    set SNOWSTORM = true
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNbs')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm__time)
endfunction

//===========================================================================

function snowStorm__snowConditions takes nothing returns boolean
    return SNOWSTORM
endfunction


function snowStorm__conditions takes nothing returns boolean
    return TIME == "winter" and not SNOWSTORM and Chance(snowStormChance)
endfunction

function snowStorm__init takes nothing returns nothing
    call addPeriodicTrigger(function snowStorm__spawnIce , function snowStorm__snowConditions , snowStorm__PERIODIC)
    call addPeriodicTrigger(function snowStorm__stormStart , function snowStorm__conditions , SNOWSTORM_SPAWN_PERIODIC)
endfunction

// scope snowStorm ends
// END IMPORT OF scripts/\mode/\winter/snowStorm.vj
// BEGIN IMPORT OF scripts/\mode/\winter/snowBase.vj
// scope snowBase begins


function snowBase__timePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), snowBase__X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), snowBase__Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), snowBase__TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowBase__spawnIce takes nothing returns nothing
    local timer t = CreateTimer()
    local real x = GetRandomReal(- 5380, 5380)
    local real y = GetRandomReal(- 3630, 3160)
    local integer TerrainType

    set TerrainType = GetTerrainType(x, y)

    if TerrainType != snowId and TerrainType == 'Wgrs' then
        call SaveReal(hash, GetHandleId(t), snowBase__X_SNOWMAN, x)
        call SaveReal(hash, GetHandleId(t), snowBase__Y_SNOWMAN, y)
        call SaveInteger(hash, GetHandleId(t), snowBase__TERRAIN_SNOWMAN, TerrainType)
        call SetTerrainType(x, y, snowId, - 1, 1, 0)

        call TimerStart(t, SNOWSTORM_DURATION, false, function snowBase__timePeriodic)
    endif
endfunction


//===========================================================================

function snowBase__snowConditions takes nothing returns boolean
    return not SNOWSTORM and TIME == "winter" and GAME_START
endfunction


function snowBase__init takes nothing returns nothing
    call addPeriodicTrigger(function snowBase__spawnIce , function snowBase__snowConditions , SNOW_SPAWN_PERIODIC)
endfunction

// scope snowBase ends
// END IMPORT OF scripts/\mode/\winter/snowBase.vj
// BEGIN IMPORT OF scripts/\mode/\winter/christmasTree.vj
// scope christmasTree begins



function christmasTree__spawnGifts takes nothing returns nothing
    local group g
    local unit u
    local real x
    local real y

    set g = GetUnitsOfTypeIdAll(christmasTreeId)
    loop
        set u = FirstOfGroup(g)
        set x = GetUnitX(u)
        set y = GetUnitY(u)

        set x = x + GetRandomReal(- 300, 300)
        set y = y + GetRandomReal(- 300, 300)
        if u != null then
            call CreateItem(giftId, x, y)
        endif

        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction


//===========================================================================



function christmasTree__init takes nothing returns nothing
    call addPeriodicTrigger(function christmasTree__spawnGifts , function iceSnowman__conditions , CHRISTMAS_TREE_PERIODIC)
endfunction

// scope christmasTree ends
// END IMPORT OF scripts/\mode/\winter/christmasTree.vj
// END IMPORT OF scripts/\mode/modeInit.vj
// BEGIN IMPORT OF scripts/\signals/signalInit.vj
// BEGIN IMPORT OF scripts/\signals/\signalsList.vj
// END IMPORT OF scripts/\signals/\signalsList.vj
// BEGIN IMPORT OF scripts/\signals/\deadSignal.vj
// scope deadSignal begins

function deadSignal__heroDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(heroDeathSignal)
endfunction

function deadSignal__unitDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(unitDeathSignal)
endfunction


function deadSignal__unitDeathConditions takes nothing returns boolean
    return isUnitJustUnit(GetTriggerUnit())
endfunction

function deadSignal__init takes nothing returns nothing
    call addDeathTrigger(function deadSignal__unitDeathActions , function deadSignal__unitDeathConditions)
    call addDeathTrigger(function deadSignal__heroDeathActions , function libHero__checkUnitType)
endfunction

// scope deadSignal ends

// END IMPORT OF scripts/\signals/\deadSignal.vj
// BEGIN IMPORT OF scripts/\signals/\damageSignal.vj
// scope damageSignal begins

function damageSignal__baseDamageActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(castleDamaged)

    if getUnitHealthPercent(lj_unit) < 0.15 then
        call s__Signal_emit(castleReceiveDamageAtLowHP)
    endif
endfunction


function damageSignal__init takes nothing returns nothing
    call addOnAnyDamageTrigger(function damageSignal__baseDamageActions , function Lose___conditions)
endfunction

// scope damageSignal ends

// END IMPORT OF scripts/\signals/\damageSignal.vj
// END IMPORT OF scripts/\signals/signalInit.vj
// END IMPORT OF scripts/init.vj


//***************************************************************************
//*
//*  Players
//*
//***************************************************************************




//***************************************************************************
//*
//*  Map Configuration
//*
//***************************************************************************

function config takes nothing returns nothing

endfunction
function main takes nothing returns nothing


    call ExecuteFunc("jasshelper__initstructs35777247")
    call ExecuteFunc("AntiSaveSystemInit")
    call ExecuteFunc("libCraft___init")
    call ExecuteFunc("libPreload__init")
    call ExecuteFunc("racesData___init")
    call ExecuteFunc("signalsList__init")
    call ExecuteFunc("talentsData__init")
    call ExecuteFunc("libEvent__init")
    call ExecuteFunc("libGrades___init")
    call ExecuteFunc("libSpawn___init")
    call ExecuteFunc("libDamage__init")
    call ExecuteFunc("libReward__init")
    call ExecuteFunc("libSetup__init")
    call ExecuteFunc("libTime___init")
    call ExecuteFunc("RaceMethods___init")
    call ExecuteFunc("holyArmor___init")
    call ExecuteFunc("Bristleback___init")
    call ExecuteFunc("PoisonFeathers___init")
    call ExecuteFunc("darkArrow___init")
    call ExecuteFunc("deathCoil___init")
    call ExecuteFunc("frostArmor___init")
    call ExecuteFunc("godShield___init")
    call ExecuteFunc("libCapture__init")
    call ExecuteFunc("libCustomSpell___init")
    call ExecuteFunc("libCustomUi__init")
    call ExecuteFunc("libHero__init")
    call ExecuteFunc("libTeam__init")
    call ExecuteFunc("miss___init")
    call ExecuteFunc("nightDamage___init")
    call ExecuteFunc("vampAura__init")
    call ExecuteFunc("libEndGame__init")
    call ExecuteFunc("libStartGame__init")
    call ExecuteFunc("sync__init")
    call addCastTrigger(function alianceUltimate__actions , function alianceUltimate__conditions)
    call addCastTrigger(function hordeUltimate__actions , function hordeUltimate__conditions)
    call addCastTrigger(function undeadUltimate___actions , function undeadUltimate___conditions)
    call addCastTrigger(function nightelfUltimate___actions , function nightelfUltimate___conditions)
    call daemonUltimate___init()
    call addOnPhysicDamageTrigger(function pillage_actions , function pillage___conditions)
    call addCastTrigger(function fury___actions , function fury___conditions)
    call addDeathTrigger(function trollRegen___actions , function trollRegen___conditions)
    call addCastTrigger(function ancientsHelp___actions , function ancientsHelp___conditions)
    call addCastTrigger(function disenchant___actions , function disenchant___conditions)
    call valorShield___init()
    call addOrderTrigger(function heavyArmor___actions , function heavyArmor___conditions)
    call addOnPhysicDamageTrigger(function keenEye_actions , function keenEye___conditions)
    call addCastTrigger(function heal___actions , function heal___conditions)
    call addOnPhysicDamageTrigger(function spiritFire_actions , function spiritFire___conditions)
    call addOnPhysicDamageTrigger(function godHand_actions , function godHand___conditions)
    call addSummonTrigger(function raiseOfTheDead__actions , function raiseOfTheDead__conditions)
    call Bloodlust__init()
    call addDeathTrigger(function ghoulefication__deathActions , function ghoulefication__deathConditions)
    call ghoulRage__init()
    call addOnPhysicDamageTrigger(function Sadomasohism__actions , function Sadomasohism__conditions)
    call addDeathTrigger(function freshMeat__actions , function freshMeat__conditions)
    call addDeathTrigger(function fullBelly__actions , function fullBelly__conditions)
    call addOnPhysicDamageTrigger(function moonArmor__actions , function moonArmor__conditions)
    call addDeathTrigger(function spiritOwl___deathActions , function spiritOwl___deathConditions)
    call inivisible___init()
    call addDeathTrigger(function Troya___deathActions , function Troya___deathConditions)
    call addOnPhysicDamageTrigger(function PunchRock___actions , function PunchRock___conditions)
    call addCastTrigger(function DemonSummon___actions , function DemonSummon___conditions)
    call addCastTrigger(function Meteor__actions , function Meteor__conditions)
    call addDeathTrigger(function infection__deathActions , function infection__deathConditions)
    call addOnPhysicDamageTrigger(function cursedMark__actions , function cursedMark__conditions)
    call spawnBesov__init()
    call addOnPhysicDamageTrigger(function demonPower__actions , function demonPower__conditions)
    call addCastTrigger(function bloodRampage___actions , function bloodRampage___conditions)
    call addOnPhysicDamageTrigger(function fireIce___actions , function fireIce___conditions)
    call addOnPhysicDamageTrigger(function magicFire___actions , function magicFire___conditions)
    call addCastTrigger(function Repair___repairActions , function Repair___repairConditions)
    call addAttackTrigger(function explosiveShells___actions , function explosiveShells___conditions)
    call addCastTrigger(function blink__actions , function blink__conditions)
    call addCastTrigger(function fenixFire__actions , function fenixFire__conditions)
    call addOnPhysicDamageTrigger(function speedUp__actions , function speedUp__conditions)
    call addOnPhysicDamageTrigger(function garrison__actions , function garrison__conditions)
    call addOnPhysicDamageTrigger(function hawkEye__actions , function hawkEye__conditions)
    call addOnPhysicDamageTrigger(function pillageTower_actions , function pillageTower__conditions)
    call addOnPhysicDamageTrigger(function dealDevil_actions , function dealDevil__conditions)
    call addDeathTrigger(function deathGold___actions , function deathGold___conditions)
    call addOnPhysicDamageTrigger(function hellFire___actions , function hellFire___conditions)
    call desiccation___init()
    call addOnPhysicDamageTrigger(function obsession_actions , function obsession__conditions)
    call addCastTrigger(function occultism__spellActions , function occultism__spellConditions)
    call cruelNature__init()
    call Control__init()
    call ressurection___init()
    call addCastTrigger(function Zap___actions , function Zap___conditions)
    call addPeriodicTrigger(function ThunderCloud__actions , null , ThunderCloud__TIME_PERIODIC)
    call addCastTrigger(function Storm__actions , function Storm__conditions)
    call addCastTrigger(function arrowHail___actions , function arrowHail___conditions)
    call addCastTrigger(function Charm___actions , function Charm___conditions)
    call addCastTrigger(function tumblestone__actions , function tumblestone__conditions)
    call addCastTrigger(function immolation__actions , function immolation__conditions)
    call addCastTrigger(function magictouch__actions , function magictouch__conditions)
    call addDeathTrigger(function morph___actions , function morph___conditions)
    call addFinishCastTrigger(function callOfTheCold___actions , function callOfTheCold___conditions)
    call addCastTrigger(function blizzard___actions , function blizzard___conditions)
    call sleep__init()
    call miniExplosion__init()
    call chomusukeFirst__init()
    call addDeathTrigger(function chomusukeSecond___actions , function chomusukeSecond___conditions)
    call redMazoku___init()
    call Explosion___init()
    call oversaturation___init()
    call addCastTrigger(function pentagram___actions , function pentagram___conditions)
    call addCastTrigger(function lifeSteal__actions , function lifeSteal__conditions)
    call addCastTrigger(function waterPunch___actions , function waterPunch___conditions)
    call addCastTrigger(function blessing___actions , function blessing___conditions)
    call addOnPhysicDamageTrigger(function waterSurface___onDamageActions , function waterSurface___onDamageConditions)
    call addIncomeTrigger(function miner___actions , function miner___conditions)
    call addPeriodicTrigger(function goldenhorde__onPeriodicGoldenHordeAction , null , GOLDEN_HORDE_PERIODIC)
    call capitalist__init()
    call addDeathTrigger(function suicidesquad__onDeathSuicideSquad , function suicidesquad__onDeathSuicideSquadConditions)
    call addDeathTrigger(function fungifromyuggoth_onDeathFungiFromYuggoth , function fungifromyuggoth_onDeathFungiFromYuggothConditions)
    call addOnPhysicDamageTrigger(function bladeAzzinoth__actions , function bladeAzzinoth__conditions)
    call addOnPhysicDamageTrigger(function godHummer__actions , function godHummer__conditions)
    call addCastTrigger(function Thunderer___actions , function Thunderer___conditions)
    call addOnPhysicDamageTrigger(function thrallThundererItem___actions , function thrallThundererItem___conditions)
    call addOnPhysicDamageTrigger(function darkRanger___actions , function darkRanger___conditions)
    call lichKingCrown___init()
    call nathrezimSphere___init()
    call cloakOfPuryfication__init()
    call addCastTrigger(function dispelWand__actions , function dispelWand__conditions)
    call addCastTrigger(function kenariusHorn__actions , function kenariusHorn__conditions)
    call addOnPhysicDamageTrigger(function combatClaw__actions , function combatClaw__conditions)
    call addCastTrigger(function totemInvisibility___actions , function totemInvisibility___conditions)
    call addCastTrigger(function zeusLightning___spellActions , function zeusLightning___spellConditions)
    call addOnAnyDamageTrigger(function crossOfRebirth___actions , function crossOfRebirth___conditions)
    call addCastTrigger(function runeOfInvulnerability___spellActions , function runeOfInvulnerability___spellConditions)
    call giftItem___init()
    call addCastTrigger(function inferno__spellActions , function inferno__spellConditions)
    call addCastTrigger(function tombRider__spellActions , function tombRider__spellConditions)
    call camCmd__init()
    call levelCmd__init()
    call kickCmd__init()
    call killCmd__init()
    call repickCmd__init()
    call uncontrolCmd___init()
    call FREESE___init()
    call addDeathTrigger(function Lose___actions , function Lose___conditions)
    call quests___init()
    call Start___init()
    call s__Signal_connect(castleReceiveDamageAtLowHP, "castle_onLowHpDamage")
    call dalbaebAchievement___init()
    call cannibalAchievement___init()
    call iceSnowman__init()
    call snowStorm__init()
    call addPeriodicTrigger(function snowBase__spawnIce , function snowBase__snowConditions , SNOW_SPAWN_PERIODIC)
    call addPeriodicTrigger(function christmasTree__spawnGifts , function iceSnowman__conditions , CHRISTMAS_TREE_PERIODIC)
    call deadSignal__init()
    call addOnAnyDamageTrigger(function damageSignal__baseDamageActions , function Lose___conditions)

endfunction

//===========================================================================
// 
// Cursed War: Reborn v0.0.4a
// 
//   Warcraft III map script
//   Generated by the Warcraft III World Editor
//   Date: Thu Feb 13 21:01:12 2025
//   Map Author: librehub
// 
//===========================================================================

//***************************************************************************
//*
//*  Global Variables
//*
//***************************************************************************



//***************************************************************************
//*
//*  Unit Creation
//*
//***************************************************************************

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//===========================================================================

//***************************************************************************
//*
//*  TechTree
//*
//***************************************************************************








//***************************************************************************
//*
//*  Regions
//*
//***************************************************************************


//***************************************************************************
//*
//*  Main Initialization
//*
//***************************************************************************

//===========================================================================


//Struct method generated initializers/callers:

//Functions for BigArrays:
function sa__periodicSpell_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer timerHandle = GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]])
    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT - 1
    if s__periodicSpell_spellStruct[this_] == 0 then
        call error(s__Spell_name[s__periodicSpell_spellStruct[this_]] + " - Empty Spell struct at periodicSpell")
    endif
    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[this_]]
    if s__Spell_isDispersible[s__periodicSpell_spellStruct[this_]] then
        call s__periodicSpell_removeFromDispersibleList(this_)
    endif
    call sc__Spell_destroy(s__periodicSpell_spellStruct[this_])
    call SaveInteger(hash, timerHandle, StringHash("periodicSpell"), 0)
    set s__periodicSpell_spellStruct[this_] = 0
    call s__periodicSpell_deallocate(this_)
    return true
endfunction
function sa__Signal_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__Signal__allocate()
    set s__Signal_id[obj] = id
    call SaveInteger(hash, StringHash("Signal|" + id), StringHash("Signal"), obj)
    set f__result_integer = obj
    return true
endfunction
function sa__User_get takes nothing returns boolean
    local integer id = f__arg_integer1
    set f__result_integer = LoadInteger(hash, StringHash("PlayerStruct|" + I2S(id)), StringHash("PlayerStruct"))
    return true
endfunction
function sa__User_isUnitPlayerBase takes nothing returns boolean
    set f__result_boolean = sc__User_isUnitPlayerBase(f__arg_this, f__arg_unit1)
    return true
endfunction
function sa__User_decreaseSpawnTime takes nothing returns boolean
    local integer this_ = f__arg_this
    local real value = f__arg_real1
    set s__User_spawnTime[this_] = s__User_spawnTime[this_] - value
    set s__User_eliteSpawnTime[this_] = s__User_eliteSpawnTime[this_] - value
    return true
endfunction
function sa__User_getUnitSpawnTime takes nothing returns boolean
    local integer this_ = f__arg_this
    if isUnitElite(s__User_currentUnit[this_]) then
        set f__result_real = s__User_eliteSpawnTime[this_]
        return true
    else
        set f__result_real = s__User_spawnTime[this_]
        return true
    endif
    return true
endfunction
function sa__User_canBuildUnits takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__User_getUnitsCount(this_) < s__User_maxUnits[this_]
    return true
endfunction
function sa__User_canBuildEliteUnit takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer price = getEliteUnitPrice(s__User_currentUnit[this_])
    if isPlayerHasGold(s__User_id[this_] , price) and s__User_getEliteUnitsCount(this_) < s__User_maxEliteUnits[this_] then
        set f__result_boolean = true
        return true
    endif
    set f__result_boolean = false
    return true
endfunction
function sa__User_isTalentPicked takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__User_talentId[this_] != null and s__User_talentId[this_] != ""
    return true
endfunction
function sa__User_hasHolodomor takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__User_talentId[this_] == HOLODOMOR_ID
    return true
endfunction
function sa__User_hasElitary takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__User_talentId[this_] == ELITARY_ID
    return true
endfunction
function sa__User_hasDoubleIncomeFromTownHall takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__User_hasDisgustingSixes(this_) or s__User_hasCapitalist(this_)
    return true
endfunction
function sa__circleEffect_fromTimer takes nothing returns boolean

    set f__result_integer = LoadInteger(hash, GetHandleId(GetExpiredTimer()), StringHash("circleEffect|Struct"))
    return true
endfunction
function sa__Vector2_makeFromPoint takes nothing returns boolean
    local real x = f__arg_real1
    local real y = f__arg_real2
    local integer vector = s__Vector2__allocate()
    set s__Vector2_targetX[vector] = x
    set s__Vector2_targetY[vector] = y
    set f__result_integer = vector
    return true
endfunction
function sa__Vector2_getX takes nothing returns boolean
    local integer this_ = f__arg_this
    if s__Vector2_target[this_] != null then
        set f__result_real = GetUnitX(s__Vector2_target[this_])
        return true
    elseif s__Vector2_targetX[this_] != null then
        set f__result_real = s__Vector2_targetX[this_]
        return true
    endif
    set f__result_real = 0.
    return true
endfunction
function sa__Vector2_getY takes nothing returns boolean
    local integer this_ = f__arg_this
    if s__Vector2_target[this_] != null then
        set f__result_real = GetUnitY(s__Vector2_target[this_])
        return true
    elseif s__Vector2_targetY[this_] != null then
        set f__result_real = s__Vector2_targetY[this_]
        return true
    endif
    set f__result_real = 0.
    return true
endfunction
function sa__Vector2_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__Vector2_target[this_] = null
    set s__Vector2_targetX[this_] = 0.
    set s__Vector2_targetY[this_] = 0.
    call s__Vector2_deallocate(this_)
    return true
endfunction
function sa__Spell_make takes nothing returns boolean

    local integer spell = s__Spell__allocate()
    set SPELLS_COUNT = SPELLS_COUNT + 1
    set f__result_integer = spell
    return true
endfunction
function sa__Spell_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    call ExecuteFunc(s__Spell_onEndMethod[this_])
    set SPELLS_COUNT = SPELLS_COUNT - 1
    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[this_]))
    if s__Spell_vector[this_] != 0 then
        call sc__Vector2_destroy(s__Spell_vector[this_])
    endif
    call KillUnit(s__Spell_dummy[this_])
    call DestroyTimer(s__Spell_t[this_])
    call DestroyGroup(s__Spell_g[this_])
    call DestroyEffect(s__Spell_eff[this_])
    call DestroyEffect(s__Spell_missle[this_])
    call DestroyTextTag(s__Spell_tt[this_])
    call DestroyLightning(s__Spell_light[this_])
    call DestroyBoolExpr(s__Spell_filter[this_])
    call DestroyGroup(s__Spell_excludedGroup[this_])
    set s__Spell_name[this_] = ""
    set s__Spell_armor[this_] = 0
    set s__Spell_level[this_] = 0
    set s__Spell_unitId[this_] = 0
    set s__Spell_ownerId[this_] = 0
    set s__Spell_summonId[this_] = 0
    set s__Spell_handleId[this_] = 0
    set s__Spell_effectPath[this_] = ""
    set s__Spell_orderId[this_] = ""
    set s__Spell_spellId[this_] = ""
    set s__Spell_effectId[this_] = 0
    set s__Spell_distance[this_] = 0.
    set s__Spell_defaultTime[this_] = 0.
    set s__Spell_maxDistance[this_] = 0.
    set s__Spell_heal[this_] = 0.
    set s__Spell_mana[this_] = 0.
    set s__Spell_angle[this_] = 0.
    set s__Spell_speed[this_] = 0.
    set s__Spell_range[this_] = 0.
    set s__Spell_count[this_] = 0
    set s__Spell_startX[this_] = 0.
    set s__Spell_startY[this_] = 0.
    set s__Spell_targetX[this_] = 0.
    set s__Spell_targetY[this_] = 0.
    set s__Spell_x[this_] = 0.
    set s__Spell_y[this_] = 0.
    set s__Spell_vector[this_] = 0
    set s__Spell_onCastMethod[this_] = ""
    set s__Spell_onLoopMethod[this_] = ""
    set s__Spell_onDamageMethod[this_] = ""
    set s__Spell_onEndMethod[this_] = ""
    set s__Spell_onDoActionMethod[this_] = ""
    set s__Spell_isOnce[this_] = true
    set s__Spell_isDispersible[this_] = false
    set s__Spell_dispersibleId[this_] = 0
    set s__Spell_t[this_] = null
    set s__Spell_g[this_] = null
    set s__Spell_tt[this_] = null
    set s__Spell_eff[this_] = null
    set s__Spell_dummy[this_] = null
    set s__Spell_owner[this_] = null
    set s__Spell_light[this_] = null
    set s__Spell_filter[this_] = null
    set s__Spell_target[this_] = null
    set s__Spell_missle[this_] = null
    set s__Spell_caster[this_] = null
    set s__Spell_excludedGroup[this_] = null
    call s__Spell_deallocate(this_)
    return true
endfunction
function sa__WaitForPlayersUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__WaitForPlayersUI_arrN = si__WaitForPlayersUI_arrN + 1
    set kthis = si__WaitForPlayersUI_arr[this_]
    set si__WaitForPlayersUI_arrV[si__WaitForPlayersUI_arrN] = kthis
    return true
endfunction
function sa__WaitForPlayersUI_clearUserPick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer uid = f__arg_integer1
    call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    return true
endfunction
function sa__WaitForPlayersUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    local integer j = 0
    local integer u1
    local integer u
    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает талант...")
            elseif not s__User_isRacePrePicked(u) then
                call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i], getTalentIcon(s__User_prePickedTalentId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает расу...")
            else
                call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i], getRaceIcon(s__User_prePickedRaceId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r готов.")
                call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___READY_TEXTURE)
            endif
            set j = 0
            loop
                exitwhen j == 6
                set u1 = sc__User_get(j)
                if s__User_isActive(u1) and isAlly(s__User_playerObj[u] , s__User_playerObj[u1]) then
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_show(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_show(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                else
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                endif
                set j = j + 1
            endloop
        else
            call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___DISABLED_PLAYER_TEXTURE)
            call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], "|c00808080Неактивен...|r")
        endif
        set i = i + 1
    endloop
    return true
endfunction
function sa__WaitForPlayersUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer iconSize = s__Vector2_makeFromPoint(.025 , .025)
    local integer i = 0
    set s__WaitForPlayersUI_bg[this_] = s__Background_make("WaitForPlayersWinBg" , s__Vector2_makeFromPoint(.4 , .395) , s__Vector2_makeFromPoint(.2 , .23))
    set s__WaitForPlayersUI_title[this_] = s__Title_make("WaitForPlayersWinTitle" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "ОЖИДАНИЕ ИГРОКОВ" , s__Vector2_makeFromPoint(.33 , .485))
    loop
        exitwhen i == 6
        set s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i] = s__Icon_make("WaitForPlayersIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___WAIT_TEXTURE , s__Vector2_makeFromPoint(.32 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i] = s__Text_make("WaitForPlayersText" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , GetPlayerName(Player(i)) , s__Vector2_makeFromPoint(.33 , .45 - .025 * i))
        set s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i] = s__Icon_make("WaitForPlayersTalentIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.465 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i] = s__Icon_make("WaitForPlayersRaceIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.485 , .445 - .025 * i) , iconSize)
        set i = i + 1
    endloop
    set s__WaitForPlayersUI_repickTooltip[this_] = s__Text_make("repickTooltip" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "-repick чтобы перевыбрать талант и расу." , s__Vector2_makeFromPoint(.3125 , .3))
    return true
endfunction
function sa__WaitForPlayersUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__WaitForPlayersUI_bg[this_])
    call s__Title_show(s__WaitForPlayersUI_title[this_])
    loop
        exitwhen i == 6
        call s__Text_show(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_show(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        set i = i + 1
    endloop
    call s__Text_show(s__WaitForPlayersUI_repickTooltip[this_])
    return true
endfunction
function sa__WaitForPlayersUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__WaitForPlayersUI_bg[this_])
    call s__Title_hide(s__WaitForPlayersUI_title[this_])
    loop
        exitwhen i == 6
        call s__Text_hide(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i])
        set i = i + 1
    endloop
    call s__Text_hide(s__WaitForPlayersUI_repickTooltip[this_])
    return true
endfunction
function sa__WaitForPlayersUI_getByStrId takes nothing returns boolean
    local string id = f__arg_string1
    set f__result_integer = LoadInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"))
    return true
endfunction
function sa__holyBolt_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local group g = CreateGroup()
    local real heal = s__holyBolt_getValue(this_, s__holyBolt_BASE_HEAL[this_] , s__holyBolt_HEAL_PER_LEVEL[this_] , s__spellData_level[data])
    local real damage = s__holyBolt_getValue(this_, s__holyBolt_BASE_DAMAGE[this_] , s__holyBolt_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local real rangeHeal = s__holyBolt_getRangeValue(this_, heal , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local real rangeDamage = s__holyBolt_getRangeValue(this_, damage , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local boolexpr filter
    local real value = 0.
    local unit dummy
    if s__User_hasSoloHero(s__spellData_user[data]) then
        set heal = heal * s__holyBolt_SOLOHERO_COEF[this_]
        set damage = damage * s__holyBolt_SOLOHERO_COEF[this_]
        set rangeHeal = heal
        set rangeDamage = damage
    endif
    set lj_casterUnit = s__spellData_caster[data]
    set lj_unit = s__spellData_target[data]
    call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , s__spellData_target[data] , "origin" , 1.)
    if s__spellData_isTargetAlly[data] then
        set filter = Filter(function allyAliveOrganicFilterWithCaster)
        call healUnit(s__spellData_caster[data] , s__spellData_target[data] , heal , false , false , true)
    else
        set filter = Filter(function enemyAliveOrganicFilterWithCaster)
        call dealSpellDamage(s__spellData_caster[data] , s__spellData_target[data] , damage)
    endif
    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__holyBolt_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if s__spellData_isTargetAlly[data] then
            set value = rangeHeal
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value / s__holyBolt_UNDEAD_COEF[this_]
            endif
            call healUnit(s__spellData_caster[data] , dummy , value , false , false , true)
        else
            set value = rangeDamage
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value * s__holyBolt_UNDEAD_COEF[this_]
            endif
            call dealSpellDamage(s__spellData_caster[data] , dummy , value)
        endif
        call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    return true
endfunction
function sa__electroShield_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local integer spell = s__Spell_make()
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_target[spell] = s__spellData_target[data]
    set s__Spell_damage[spell] = s__electroShield_BASE_DAMAGE[this_] + s__electroShield_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    set s__Spell_range[spell] = s__electroShield_RANGE[this_]
    set s__Spell_isDispersible[spell] = true
    set s__Spell_time[spell] = s__electroShield_TIME[this_]
    set s__Spell_periodic[spell] = .03
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "s__electroShield_onLoopActions"
    if s__Spell_target[spell] != null then
        if IsUnitType(s__Spell_target[spell], UNIT_TYPE_HERO) then
            set s__Spell_time[spell] = s__Spell_time[spell] * 0.5
        endif
        set s__Spell_vector[spell] = s__spellData_targetPos[data]
        set s__Spell_eff[spell] = AddSpecialEffectTarget(s__electroShield_GENERATOR_EFF_PATH, s__Spell_target[spell], "origin")
    else
        set s__Spell_vector[spell] = s__spellData_pointPos[data]
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif
    call s__periodicSpell_newWithStruct(spell)
    return true
endfunction
function sa__obelisk_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local integer spell = s__Spell_make()
    local integer ps = 0
    set s__Spell_eff[spell] = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]))
    call SetEffectScale(s__Spell_eff[spell] , s__obelisk_EFFECT_SCALE[this_])
    set s__Spell_name[spell] = s__obelisk_HASH_ID[this_]
    set s__Spell_dummy[spell] = CreateUnit(s__User_playerObj[s__spellData_user[data]], s__obelisk_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_damage[spell] = damage
    set s__Spell_range[spell] = s__obelisk_RANGE[this_]
    set s__Spell_summonId[spell] = s__obelisk_UNIT_SUMMON_ID[this_]
    set s__Spell_time[spell] = s__obelisk_DEFAULT_TIME[this_]
    set s__Spell_periodic[spell] = s__obelisk_PERIODIC[this_]
    set s__Spell_isExpired[spell] = true
    set s__Spell_tt[spell] = createCaptureTextTag(s__User_playerObj[s__spellData_user[data]] , s__Spell_time[spell] , sc__Vector2_getX(s__spellData_pointPos[data]) , sc__Vector2_getY(s__spellData_pointPos[data]))
    set s__Spell_onLoopMethod[spell] = "s__obelisk_onPeriodicActions"
    set s__Spell_onEndMethod[spell] = "s__obelisk_onEndActions"
    call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    call setTimedInvul(s__Spell_dummy[spell] , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(s__Spell_dummy[spell], "alternate")
    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, s__spellData_caster[data] , s__obelisk_HASH_ID[this_])
    return true
endfunction
function sa__manaExp_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local real damage = s__manaExp_BASE_DAMAGE[this_] + s__manaExp_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy
    call timedEffectTarget(s__manaExp_EFFECT_PATH[this_] , s__spellData_caster[data] , "overhead" , 1. , 1.)
    set lj_unit = s__spellData_caster[data]
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__manaExp_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(s__spellData_caster[data] , dummy , damage)
        call instantEffectTarget(s__manaExp_TARGET_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    return true
endfunction
function sa__wonderfulStream_onCast takes nothing returns boolean
    return true
endfunction
function sa__wonderfulStream_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    call error("work")
    call sc__wonderfulStream_setSpellStatus(this_, s__spellData_caster[data] , true)
    call AddSpecialEffectTarget(s__wonderfulStream_WEAPON_EFFECT_PATH[this_], s__spellData_caster[data], "weapon")
    return true
endfunction
function sa__wonderfulStream_setSpellStatus takes nothing returns boolean
    call sc__wonderfulStream_setSpellStatus(f__arg_this, f__arg_unit1, f__arg_boolean1)
    return true
endfunction
function sa__wonderfulStream_periodicConditions takes nothing returns boolean
    set f__result_boolean = s__wonderfulStream_periodicConditions(f__arg_this, f__arg_unit1)
    return true
endfunction
function sa__capitalist_onPick takes nothing returns boolean
    local integer user = f__arg_integer1
    call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_START)
    return true
endfunction
function sa__capitalist_onGameInit takes nothing returns boolean
    call addTimeTrigger(function s__capitalist_onEndTimeAction , null , capitalistTalent__WAIT_TIME_END)
    call addTimeTrigger(function s__capitalist_onMediumTimeAction , null , capitalistTalent__WAIT_TIME_MEDIUM)
    return true
endfunction
function sa__capitalist_isArmy takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_ARMY
    return true
endfunction
function sa__capitalist_isResource takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_RESOURCES
    return true
endfunction
function sa__capitalist_isHero takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_HERO
    return true
endfunction
function sa__capitalist_is takes nothing returns boolean
    local integer this_ = f__arg_this
    local string id = f__arg_string1
    set f__result_boolean = s__Talent_id[this_] == id
    return true
endfunction
function sa__capitalist_getIcon takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_string = "ReplaceableTextures\\CommandButtons\\" + s__Talent_icon[this_]
    return true
endfunction
function sa__capitalist_pick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer user = f__arg_integer1
    call setPlayerTalentIcon(s__User_id[user] , sc__capitalist_getIcon(this_))
    set s__Talent_isAlreadyPicked[this_] = true
    set s__User_talent[user] = this_
    call s__capitalist_onPick(this_, user)
    return true
endfunction
function sa__monolith_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local unit mon = CreateUnit(GetOwningPlayer(s__spellData_caster[data]), s__monolith_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    local integer sp = s__periodicSpell_fromUnit(s__spellData_caster[data] , s__monolith_SPELL_HASH[this_])
    if sp > 0 then
        call KillUnit(s__Spell_target[sp])
        call ShowUnit(s__Spell_target[sp], false)
        call s__Spell_deleteStructWithUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
        call s__Spell_destroy(sp)
    endif
    set sp = s__Spell_make()
    set s__Spell_caster[sp] = s__spellData_caster[data]
    set s__Spell_target[sp] = mon
    call s__Spell_toUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
    set sp = 0
    return true
endfunction
function sa__monolith_deathConditions takes nothing returns boolean
    set f__result_boolean = s__monolith_deathConditions(f__arg_this, f__arg_unit1)
    return true
endfunction
function sa__monolith_onDeath takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local integer sp = s__periodicSpell_fromUnit(s__spellData_caster[data] , s__monolith_SPELL_HASH[this_])
    call ReviveHero(s__Spell_caster[sp], GetUnitX(s__Spell_target[sp]), GetUnitY(s__Spell_target[sp]), true)
    call UnitResetCooldown(s__Spell_caster[sp])
    call setUnitHealth(s__Spell_caster[sp] , GetUnitState(s__Spell_caster[sp], UNIT_STATE_MAX_LIFE))
    call setUnitMana(s__Spell_caster[sp] , GetUnitState(s__Spell_caster[sp], UNIT_STATE_MAX_MANA))
    call setTimedInvul(s__Spell_caster[sp] , 1.)
    call KillUnit(s__Spell_target[sp])
    call ShowUnit(s__Spell_target[sp], false)
    call s__Spell_deleteStructWithUnit(sp, s__Spell_caster[sp] , s__monolith_SPELL_HASH[this_])
    call s__Spell_destroy(sp)
    return true
endfunction
function sa__QRCodeUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__QRCodeUI_qrcode[this_] = s__Icon_make("QRCode" , GetGameUI() , "qrtg.tga" , s__Vector2_makeFromPoint(.005 , .0125) , s__Vector2_makeFromPoint(.075 , .075))
    call s__Icon_show(s__QRCodeUI_qrcode[this_])
    set s__QRCodeUI_url[this_] = s__Text_make("QRText" , GetGameUI() , "t.me/librehub" , s__Vector2_makeFromPoint(.0385 , .019))
    call s__Text_show(s__QRCodeUI_url[this_])
    return true
endfunction
function sa__TalentButtonUI_createFrame takes nothing returns boolean

    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(lj_int2))
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3
    local integer id = lj_int2
    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = enabledTextureCat
    if s__TalentsId[id] == EMPTY_ID or s__TalentsState[id] != TALENT_ACTIVE_STATE then
        set textureCat = disabledTextureCat
    endif
    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , s__TalentsChoosePath[id] , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , textureCat + s__TalentsChoosePath[id] , pos , size)
    set lj_int2 = obj
    return true
endfunction
function sa__TalentButtonUI_onClick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer tlwin = s__uiElement_parent[this_]
    local integer rcwin = 0
    local integer u = sc__User_get(lj_int3)
    if not s__User_isTalentPrePicked(u) and s__TalentsId[s__TalentButtonUI_talentId[this_]] != EMPTY_ID and s__TalentsState[s__TalentButtonUI_talentId[this_]] == TALENT_ACTIVE_STATE then
        call SyncChoose(s__TalentButtonUI_talentId[this_] , EndTransT)
        set rcwin = sc__WaitForPlayersUI_getByStrId("RaceWindow")
        call sc__RacesUI_show(rcwin)
        call sc__TalentsUI_hide(tlwin)
    endif
    return true
endfunction
function sa__TalentButtonUI_onHover takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer sel = s__Selector_get("talentSelector")
    local integer win = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__TalentButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call sc__TalentsUI_updateInfo(win, s__TalentButtonUI_talentId[this_])
    return true
endfunction
function sa__TalentButtonUI_onUnhover takes nothing returns boolean
    local integer sel = s__Selector_get("talentSelector")
    call s__Selector_hide(sel)
    return true
endfunction
function sa__TalentButtonUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__TalentButtonUI_btn[this_]]
    return true
endfunction
function sa__TalentButtonUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_show(s__TalentButtonUI_btn[this_])
    call s__Icon_show(s__TalentButtonUI_icon[this_])
    return true
endfunction
function sa__TalentButtonUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_hide(s__TalentButtonUI_btn[this_])
    call s__Icon_hide(s__TalentButtonUI_icon[this_])
    return true
endfunction
function sa__TalentButtonUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__TalentButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
function sa__TalentsUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__TalentsUI_arrN = si__TalentsUI_arrN + 1
    set kthis = si__TalentsUI_arr[this_]
    set si__TalentsUI_arrV[si__TalentsUI_arrN] = kthis
    return true
endfunction
function sa__TalentsUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__TalentsUI_header[this_] = s__Background_make("TalentsHeaderBg" , s__Vector2_makeFromPoint(.4 , .52) , s__Vector2_makeFromPoint(.2 , .05))
    set s__TalentsUI_attBg[this_] = s__Background_make("attTalentsBg" , s__Vector2_makeFromPoint(.15 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_resBg[this_] = s__Background_make("resTalentsBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_heroBg[this_] = s__Background_make("heroTalentsBg" , s__Vector2_makeFromPoint(.65 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_footer[this_] = s__Background_make("TalentsFooterBg" , s__Vector2_makeFromPoint(.4 , .2) , s__Vector2_makeFromPoint(.4 , .075))
    set s__TalentsUI_attTitle[this_] = s__Text_make("attTalentsTitle" , s__Background_frame[s__TalentsUI_attBg[this_]] , "Атака" , s__Vector2_makeFromPoint(.14 , .47))
    set s__TalentsUI_resTitle[this_] = s__Text_make("resTalentsTitle" , s__Background_frame[s__TalentsUI_resBg[this_]] , "Ресурсы" , s__Vector2_makeFromPoint(.38 , .47))
    set s__TalentsUI_heroTitle[this_] = s__Text_make("heroTalentsTitle" , s__Background_frame[s__TalentsUI_heroBg[this_]] , "Герои" , s__Vector2_makeFromPoint(.64 , .47))
    set s__TalentsUI_title[this_] = s__Title_make("TalentsTitle" , s__Background_frame[s__TalentsUI_header[this_]] , "ВЫБОР ТАЛАНТА" , s__Vector2_makeFromPoint(.35 , .525))
    set s__TalentsUI_name[this_] = s__Title_make("TalentName" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .23))
    set s__TalentsUI_description[this_] = s__Text_make("talentDescription" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .21))
    call SetCLayoutFrameWidth(s__Text_frame[s__TalentsUI_description[this_]] , .35)
    set lj_int = this_
    call ExecuteFunc("s__TalentsUI_makeAttButtons")
    call ExecuteFunc("s__TalentsUI_makeResButtons")
    call ExecuteFunc("s__TalentsUI_makeHeroButtons")
    set lj_selector = s__Selector_make("talentSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))
    call sc__TalentsUI_hide(this_)
    return true
endfunction
function sa__TalentsUI_updateInfo takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer talentId = f__arg_integer1
    call s__Title_setText(s__TalentsUI_name[this_], s__TalentsTitle[talentId])
    call s__Text_setText(s__TalentsUI_description[this_], s__TalentsDesc[talentId])
    call s__Title_show(s__TalentsUI_name[this_])
    call s__Text_show(s__TalentsUI_description[this_])
    return true
endfunction
function sa__TalentsUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__TalentsUI_header[this_])
    call s__Background_show(s__TalentsUI_attBg[this_])
    call s__Background_show(s__TalentsUI_resBg[this_])
    call s__Background_show(s__TalentsUI_heroBg[this_])
    call s__Background_show(s__TalentsUI_footer[this_])
    call s__Text_show(s__TalentsUI_attTitle[this_])
    call s__Text_show(s__TalentsUI_resTitle[this_])
    call s__Text_show(s__TalentsUI_heroTitle[this_])
    call s__Title_show(s__TalentsUI_title[this_])
    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_show(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
function sa__TalentsUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__TalentsUI_header[this_])
    call s__Background_hide(s__TalentsUI_attBg[this_])
    call s__Background_hide(s__TalentsUI_resBg[this_])
    call s__Background_hide(s__TalentsUI_heroBg[this_])
    call s__Background_hide(s__TalentsUI_footer[this_])
    call s__Text_hide(s__TalentsUI_attTitle[this_])
    call s__Text_hide(s__TalentsUI_resTitle[this_])
    call s__Text_hide(s__TalentsUI_heroTitle[this_])
    call s__Title_hide(s__TalentsUI_title[this_])
    call s__Title_hide(s__TalentsUI_name[this_])
    call s__Text_hide(s__TalentsUI_description[this_])
    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_hide(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
function sa__RacesUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__RacesUI_arrN = si__RacesUI_arrN + 1
    set kthis = si__RacesUI_arr[this_]
    set si__RacesUI_arrV[si__RacesUI_arrN] = kthis
    return true
endfunction
function sa__RacesUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__RacesUI_bg[this_] = s__Background_make("RacesBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.4 , .3))
    set s__RacesUI_title[this_] = s__Title_make("RacesTitle" , s__Background_frame[s__RacesUI_bg[this_]] , "ВЫБОР РАСЫ" , s__Vector2_makeFromPoint(.32 , .5))
    set s__RacesUI_name[this_] = s__Title_make("RaceName" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .3))
    set s__RacesUI_description[this_] = s__Text_make("RaceDescription" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .28))
    call SetCLayoutFrameWidth(s__Text_frame[s__RacesUI_description[this_]] , .35)
    set lj_int = this_
    call ExecuteFunc("s__RacesUI_makeButtons")
    set lj_selector = s__Selector_make("raceSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))
    call sc__RacesUI_hide(this_)
    return true
endfunction
function sa__RacesUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__RacesUI_bg[this_])
    call s__Title_hide(s__RacesUI_title[this_])
    call s__Title_hide(s__RacesUI_name[this_])
    call s__Text_hide(s__RacesUI_description[this_])
    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_hide(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
function sa__RacesUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__RacesUI_bg[this_])
    call s__Title_show(s__RacesUI_title[this_])
    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_show(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
function sa__RaceButtonUI_onClick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwin = s__uiElement_parent[this_]
    if s__RaceId[s__RaceButtonUI_raceId[this_]] != EMPTY_ID then
        call SyncChoose(s__RaceButtonUI_raceId[this_] , EndTrans)
        call s__RacesUI_hide(rcwin)
        call sc__WaitForPlayersUI_show(wfwin)
    endif
    return true
endfunction
function sa__RaceButtonUI_onHover takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer sel = s__Selector_get("raceSelector")
    local integer rcwin = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__RaceButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call s__RacesUI_updateInfo(rcwin, s__RaceButtonUI_raceId[this_])
    return true
endfunction
function sa__RaceButtonUI_onUnhover takes nothing returns boolean
    local integer sel = s__Selector_get("raceSelector")
    call s__Selector_hide(sel)
    return true
endfunction
function sa__RaceButtonUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__RaceButtonUI_btn[this_]]
    return true
endfunction
function sa__RaceButtonUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_show(s__RaceButtonUI_btn[this_])
    call s__Icon_show(s__RaceButtonUI_icon[this_])
    return true
endfunction
function sa__RaceButtonUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_hide(s__RaceButtonUI_btn[this_])
    call s__Icon_hide(s__RaceButtonUI_icon[this_])
    return true
endfunction
function sa__RaceButtonUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__RaceButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
function sa__PickTimerUI_createFrame takes nothing returns boolean
    local string id = f__arg_string1
    local real time = f__arg_real1
    local integer pos = f__arg_integer1
    local integer obj = sc__PickTimerUI_make(id)
    set s__PickTimerUI_bg[obj] = s__Background_make("BackgroundTimer|" + id , pos , s__Vector2_makeFromPoint(.12 , .035))
    set s__PickTimerUI_title[obj] = s__Text_make("TimerTitle|" + id , s__Background_frame[s__PickTimerUI_bg[obj]] , "Осталось времени: " , s__Vector2_makeFromPoint(sc__Vector2_getX(pos) - .05 , sc__Vector2_getY(pos) + .005))
    set s__PickTimerUI_timerui[obj] = sc__TimerUI_createFrame("TimerUI" + id , s__Background_frame[s__PickTimerUI_bg[obj]] , time , s__Vector2_makeFromPoint(sc__Vector2_getX(pos) + .03 , sc__Vector2_getY(pos) + .005))
    call sc__PickTimerUI_show(obj)
    set f__result_integer = obj
    return true
endfunction
function sa__PickTimerUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Background_show(s__PickTimerUI_bg[this_])
    call s__Text_show(s__PickTimerUI_title[this_])
    call sc__TimerUI_show(s__PickTimerUI_timerui[this_])
    return true
endfunction
function sa__PickTimerUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Background_hide(s__PickTimerUI_bg[this_])
    call s__Text_hide(s__PickTimerUI_title[this_])
    call sc__TimerUI_hide(s__PickTimerUI_timerui[this_])
    return true
endfunction
function sa__PickTimerUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__PickTimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
function sa__TimerUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local real period = f__arg_real1
    set s__TimerUI_time[this_] = s__TimerUI_time[this_] - period
    call s__Text_setText(s__TimerUI_text[this_], R2SW(s__TimerUI_time[this_], 0, 2))
    if s__TimerUI_time[this_] <= 0 then
        set lj_int = this_
        call s__Signal_emit(s__TimerUI_timeout[this_])
    endif
    return true
endfunction
function sa__TimerUI_createFrame takes nothing returns boolean
    local string id = f__arg_string1
    local integer parent = f__arg_integer1
    local real time = f__arg_real1
    local integer pos = f__arg_integer2
    local integer obj = sc__TimerUI_make(id)
    set s__TimerUI_text[obj] = s__Text_make("TimerText|" + id , parent , R2SW(time, 0, 2) , pos)
    set s__TimerUI_time[obj] = time
    set s__TimerUI_timeout[obj] = s__Signal_make("TimerTimeout|" + id)
    call s__Signal_connect(s__TimerUI_timeout[obj], "s__TimerUI_onTimeout")
    call sc__TimerUI_show(obj)
    set f__result_integer = obj
    return true
endfunction
function sa__TimerUI_stop takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__uiElement_isPeriodic[this_] = false
    call sc__TimerUI_hide(this_)
    return true
endfunction
function sa__TimerUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Text_show(s__TimerUI_text[this_])
    return true
endfunction
function sa__TimerUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Text_hide(s__TimerUI_text[this_])
    return true
endfunction
function sa__TimerUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__TimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
function sa__StatsUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    local integer u
    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isLocalPlayer(u) then
            call s__Text_setText(s__StatsUI_nickname[this_], s__User_defaultName[u])
            if sc__User_isTalentPicked(u) then
                call s__Icon_setTexture(s__StatsUI_talent[this_], getTalentIcon(s__User_talentId[u]))
            endif
            call s__Attribute_setText(s__StatsUI_units[this_], I2S(s__User_getUnitsCount(u)) + "/" + I2S(s__User_maxUnits[u]))
            call s__Attribute_setText(s__StatsUI_killed[this_], I2S(s__Stats_unitsKilled[s__User_stats[u]]) + "/" + I2S(s__Stats_heroKills[s__User_stats[u]]))
            call s__Attribute_setText(s__StatsUI_lost[this_], I2S(s__Stats_unitsDead[s__User_stats[u]]) + "/" + I2S(s__Stats_heroDeaths[s__User_stats[u]]))
        endif
        set i = i + 1
    endloop
    return true
endfunction
function sa__StatsUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer iconSize = s__Vector2_makeFromPoint(.02 , .02)
    set s__StatsUI_talent[this_] = s__Icon_make("talentIcon" , GetGameUI() , StatsUI___UNKNOWN_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_talentBtn[this_] = s__Button_make("talentButton" , GetGameUI() , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_nickname[this_] = s__Text_make("NicknameText" , GetGameUI() , "whoami" , s__Vector2_makeFromPoint(.016 , .52))
    set s__StatsUI_units[this_] = s__Attribute_make("unitsAttr" , "0/36" , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.018 , .5) , s__Vector2_makeFromPoint(.012 , .495) , iconSize)
    set s__StatsUI_killed[this_] = s__Attribute_make("killedAttr" , "0/0" , StatsUI___KILLS_ICON , s__Vector2_makeFromPoint(.018 , .485) , s__Vector2_makeFromPoint(.012 , .48) , iconSize)
    set s__StatsUI_lost[this_] = s__Attribute_make("lostAttr" , "0/0" , StatsUI___DEATHS_ICON , s__Vector2_makeFromPoint(.018 , .47) , s__Vector2_makeFromPoint(.012 , .465) , iconSize)
    return true
endfunction
function sa__StatsUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Icon_show(s__StatsUI_talent[this_])
    call s__Button_show(s__StatsUI_talentBtn[this_])
    call s__Text_show(s__StatsUI_nickname[this_])
    call s__Attribute_show(s__StatsUI_units[this_])
    call s__Attribute_show(s__StatsUI_killed[this_])
    call s__Attribute_show(s__StatsUI_lost[this_])
    return true
endfunction
function sa__StatsUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = FindCLayerUnderCursor() == s__Button_frame[s__StatsUI_talentBtn[this_]]
    return true
endfunction
function sa___prototype205_getUnitMaxHealth takes nothing returns boolean
    set f__result_real = GetUnitState(f__arg_unit1, UNIT_STATE_MAX_LIFE)
    return true
endfunction

function jasshelper__initstructs35777247 takes nothing returns nothing
    set st__periodicSpell_destroy = CreateTrigger()
    call TriggerAddCondition(st__periodicSpell_destroy, Condition( function sa__periodicSpell_destroy))
    set st__Signal_make = CreateTrigger()
    call TriggerAddCondition(st__Signal_make, Condition( function sa__Signal_make))
    set st__uiElement_isHovered[35] = null
    set st__uiElement_isHovered[37] = null
    set st__uiElement_isHovered[39] = null
    set st__uiElement_isHovered[42] = null
    set st__uiElement_isHovered[43] = null
    set st__uiElement_isHovered[45] = null
    set st__uiElement_onHover[35] = null
    set st__uiElement_onHover[37] = null
    set st__uiElement_onHover[39] = null
    set st__uiElement_onHover[42] = null
    set st__uiElement_onHover[43] = null
    set st__uiElement_onHover[45] = null
    set st__uiElement_onUnhover[35] = null
    set st__uiElement_onUnhover[37] = null
    set st__uiElement_onUnhover[39] = null
    set st__uiElement_onUnhover[42] = null
    set st__uiElement_onUnhover[43] = null
    set st__uiElement_onUnhover[44] = null
    set st__uiElement_onUnhover[45] = null
    set st__uiElement_onClick[35] = null
    set st__uiElement_onClick[37] = null
    set st__uiElement_onClick[39] = null
    set st__uiElement_onClick[42] = null
    set st__uiElement_onClick[43] = null
    set st__uiElement_onClick[44] = null
    set st__uiElement_onClick[45] = null
    set st__uiElement_hide[35] = null
    set st__uiElement_hide[44] = null
    set st__uiElement_show[35] = null
    set st__uiElement_onUIInit[36] = null
    set st__uiElement_onUIInit[41] = null
    set st__uiElement_onUIInit[42] = null
    set st__uiElement_onUIInit[43] = null
    set st__uiElement_onPeriodic[35] = null
    set st__uiElement_onPeriodic[36] = null
    set st__uiElement_onPeriodic[37] = null
    set st__uiElement_onPeriodic[39] = null
    set st__uiElement_onPeriodic[41] = null
    set st__uiElement_onPeriodic[42] = null
    set st__customSpell_onEndCast[28] = null
    set st__customSpell_onEndCast[29] = null
    set st__customSpell_onEndCast[30] = null
    set st__customSpell_onEndCast[31] = null
    set st__customSpell_onEndCast[32] = null
    set st__customSpell_onEndCast[34] = null
    set st__customSpell_conditions[28] = null
    set st__customSpell_conditions[29] = null
    set st__customSpell_conditions[30] = null
    set st__customSpell_conditions[31] = null
    set st__customSpell_conditions[32] = null
    set st__customSpell_conditions[34] = null
    set st__customSpell_periodicConditions[28] = null
    set st__customSpell_periodicConditions[29] = null
    set st__customSpell_periodicConditions[30] = null
    set st__customSpell_periodicConditions[31] = null
    set st__customSpell_periodicConditions[34] = null
    set st__customSpell_onPeriodic[28] = null
    set st__customSpell_onPeriodic[29] = null
    set st__customSpell_onPeriodic[30] = null
    set st__customSpell_onPeriodic[31] = null
    set st__customSpell_onPeriodic[34] = null
    set st__customSpell_deathConditions[28] = null
    set st__customSpell_deathConditions[29] = null
    set st__customSpell_deathConditions[30] = null
    set st__customSpell_deathConditions[31] = null
    set st__customSpell_deathConditions[32] = null
    set st__customSpell_onDeath[28] = null
    set st__customSpell_onDeath[29] = null
    set st__customSpell_onDeath[30] = null
    set st__customSpell_onDeath[31] = null
    set st__customSpell_onDeath[32] = null
    set st__User_get = CreateTrigger()
    call TriggerAddCondition(st__User_get, Condition( function sa__User_get))
    set st__User_isUnitPlayerBase = CreateTrigger()
    call TriggerAddCondition(st__User_isUnitPlayerBase, Condition( function sa__User_isUnitPlayerBase))
    set st__User_decreaseSpawnTime = CreateTrigger()
    call TriggerAddCondition(st__User_decreaseSpawnTime, Condition( function sa__User_decreaseSpawnTime))
    set st__User_getUnitSpawnTime = CreateTrigger()
    call TriggerAddCondition(st__User_getUnitSpawnTime, Condition( function sa__User_getUnitSpawnTime))
    set st__User_canBuildUnits = CreateTrigger()
    call TriggerAddCondition(st__User_canBuildUnits, Condition( function sa__User_canBuildUnits))
    set st__User_canBuildEliteUnit = CreateTrigger()
    call TriggerAddCondition(st__User_canBuildEliteUnit, Condition( function sa__User_canBuildEliteUnit))
    set st__User_isTalentPicked = CreateTrigger()
    call TriggerAddCondition(st__User_isTalentPicked, Condition( function sa__User_isTalentPicked))
    set st__User_hasHolodomor = CreateTrigger()
    call TriggerAddCondition(st__User_hasHolodomor, Condition( function sa__User_hasHolodomor))
    set st__User_hasElitary = CreateTrigger()
    call TriggerAddCondition(st__User_hasElitary, Condition( function sa__User_hasElitary))
    set st__User_hasDoubleIncomeFromTownHall = CreateTrigger()
    call TriggerAddCondition(st__User_hasDoubleIncomeFromTownHall, Condition( function sa__User_hasDoubleIncomeFromTownHall))
    set st__circleEffect_fromTimer = CreateTrigger()
    call TriggerAddCondition(st__circleEffect_fromTimer, Condition( function sa__circleEffect_fromTimer))
    set st__Vector2_makeFromPoint = CreateTrigger()
    call TriggerAddCondition(st__Vector2_makeFromPoint, Condition( function sa__Vector2_makeFromPoint))
    set st__Vector2_getX = CreateTrigger()
    call TriggerAddCondition(st__Vector2_getX, Condition( function sa__Vector2_getX))
    set st__Vector2_getY = CreateTrigger()
    call TriggerAddCondition(st__Vector2_getY, Condition( function sa__Vector2_getY))
    set st__Vector2_destroy = CreateTrigger()
    call TriggerAddCondition(st__Vector2_destroy, Condition( function sa__Vector2_destroy))
    set st__Spell_make = CreateTrigger()
    call TriggerAddCondition(st__Spell_make, Condition( function sa__Spell_make))
    set st__Spell_destroy = CreateTrigger()
    call TriggerAddCondition(st__Spell_destroy, Condition( function sa__Spell_destroy))
    set st__WaitForPlayersUI_clearUserPick = CreateTrigger()
    call TriggerAddCondition(st__WaitForPlayersUI_clearUserPick, Condition( function sa__WaitForPlayersUI_clearUserPick))
    set st__uiElement_onPeriodic[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[45], Condition( function sa__WaitForPlayersUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[45], function sa__WaitForPlayersUI_onPeriodic)
    set st__uiElement_onUIInit[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[45], Condition( function sa__WaitForPlayersUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[45], function sa__WaitForPlayersUI_onUIInit)
    set st__uiElement_show[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[45], Condition( function sa__WaitForPlayersUI_show))
    call TriggerAddAction(st__uiElement_show[45], function sa__WaitForPlayersUI_show)
    set st__uiElement_hide[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[45], Condition( function sa__WaitForPlayersUI_hide))
    call TriggerAddAction(st__uiElement_hide[45], function sa__WaitForPlayersUI_hide)
    set st__WaitForPlayersUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__WaitForPlayersUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_onDestroy[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[45], Condition( function sa__WaitForPlayersUI__disposeArrays))
    set st__customSpell_onCast[28] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[28], Condition( function sa__holyBolt_onCast))
    call TriggerAddAction(st__customSpell_onCast[28], function sa__holyBolt_onCast)
    set st__customSpell_onDestroy[28] = null
    set st__customSpell_onCast[29] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[29], Condition( function sa__electroShield_onCast))
    call TriggerAddAction(st__customSpell_onCast[29], function sa__electroShield_onCast)
    set st__customSpell_onDestroy[29] = null
    set st__customSpell_onCast[30] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[30], Condition( function sa__obelisk_onCast))
    call TriggerAddAction(st__customSpell_onCast[30], function sa__obelisk_onCast)
    set st__customSpell_onDestroy[30] = null
    set st__customSpell_onCast[31] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[31], Condition( function sa__manaExp_onCast))
    call TriggerAddAction(st__customSpell_onCast[31], function sa__manaExp_onCast)
    set st__customSpell_onDestroy[31] = null
    set st__customSpell_onCast[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[32], Condition( function sa__wonderfulStream_onCast))
    call TriggerAddAction(st__customSpell_onCast[32], function sa__wonderfulStream_onCast)
    set st__customSpell_onPeriodic[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onPeriodic[32], Condition( function sa__wonderfulStream_onPeriodic))
    call TriggerAddAction(st__customSpell_onPeriodic[32], function sa__wonderfulStream_onPeriodic)
    set st__wonderfulStream_setSpellStatus = CreateTrigger()
    call TriggerAddCondition(st__wonderfulStream_setSpellStatus, Condition( function sa__wonderfulStream_setSpellStatus))
    set st__customSpell_periodicConditions[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_periodicConditions[32], Condition( function sa__wonderfulStream_periodicConditions))
    call TriggerAddAction(st__customSpell_periodicConditions[32], function sa__wonderfulStream_periodicConditions)
    set st__customSpell_onDestroy[32] = null
    set st__Talent_onPick[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_onPick[33], Condition( function sa__capitalist_onPick))
    call TriggerAddAction(st__Talent_onPick[33], function sa__capitalist_onPick)
    set st__Talent_onGameInit[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_onGameInit[33], Condition( function sa__capitalist_onGameInit))
    call TriggerAddAction(st__Talent_onGameInit[33], function sa__capitalist_onGameInit)
    set st__Talent_isArmy[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isArmy[33], Condition( function sa__capitalist_isArmy))
    call TriggerAddAction(st__Talent_isArmy[33], function sa__capitalist_isArmy)
    set st__Talent_isResource[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isResource[33], Condition( function sa__capitalist_isResource))
    call TriggerAddAction(st__Talent_isResource[33], function sa__capitalist_isResource)
    set st__Talent_isHero[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isHero[33], Condition( function sa__capitalist_isHero))
    call TriggerAddAction(st__Talent_isHero[33], function sa__capitalist_isHero)
    set st__Talent_is[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_is[33], Condition( function sa__capitalist_is))
    call TriggerAddAction(st__Talent_is[33], function sa__capitalist_is)
    set st__Talent_getIcon[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_getIcon[33], Condition( function sa__capitalist_getIcon))
    call TriggerAddAction(st__Talent_getIcon[33], function sa__capitalist_getIcon)
    set st__Talent_pick[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_pick[33], Condition( function sa__capitalist_pick))
    call TriggerAddAction(st__Talent_pick[33], function sa__capitalist_pick)
    set st__Talent_onDestroy[33] = null
    set st__customSpell_onCast[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[34], Condition( function sa__monolith_onCast))
    call TriggerAddAction(st__customSpell_onCast[34], function sa__monolith_onCast)
    set st__customSpell_deathConditions[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_deathConditions[34], Condition( function sa__monolith_deathConditions))
    call TriggerAddAction(st__customSpell_deathConditions[34], function sa__monolith_deathConditions)
    set st__customSpell_onDeath[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onDeath[34], Condition( function sa__monolith_onDeath))
    call TriggerAddAction(st__customSpell_onDeath[34], function sa__monolith_onDeath)
    set st__customSpell_onDestroy[34] = null
    set st__uiElement_onUIInit[35] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[35], Condition( function sa__QRCodeUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[35], function sa__QRCodeUI_onUIInit)
    set st__uiElement_onDestroy[35] = null
    set st__TalentButtonUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__TalentButtonUI_createFrame, Condition( function sa__TalentButtonUI_createFrame))
    set st__uiElement_onClick[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onClick[36], Condition( function sa__TalentButtonUI_onClick))
    call TriggerAddAction(st__uiElement_onClick[36], function sa__TalentButtonUI_onClick)
    set st__uiElement_onHover[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[36], Condition( function sa__TalentButtonUI_onHover))
    call TriggerAddAction(st__uiElement_onHover[36], function sa__TalentButtonUI_onHover)
    set st__uiElement_onUnhover[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUnhover[36], Condition( function sa__TalentButtonUI_onUnhover))
    call TriggerAddAction(st__uiElement_onUnhover[36], function sa__TalentButtonUI_onUnhover)
    set st__uiElement_isHovered[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[36], Condition( function sa__TalentButtonUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[36], function sa__TalentButtonUI_isHovered)
    set st__uiElement_show[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[36], Condition( function sa__TalentButtonUI_show))
    call TriggerAddAction(st__uiElement_show[36], function sa__TalentButtonUI_show)
    set st__uiElement_hide[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[36], Condition( function sa__TalentButtonUI_hide))
    call TriggerAddAction(st__uiElement_hide[36], function sa__TalentButtonUI_hide)
    set st__TalentButtonUI_make = CreateTrigger()
    call TriggerAddCondition(st__TalentButtonUI_make, Condition( function sa__TalentButtonUI_make))
    set st__uiElement_onDestroy[36] = null
    set st__uiElement_onUIInit[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[37], Condition( function sa__TalentsUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[37], function sa__TalentsUI_onUIInit)
    set st__TalentsUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__TalentsUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__TalentsUI_updateInfo = CreateTrigger()
    call TriggerAddCondition(st__TalentsUI_updateInfo, Condition( function sa__TalentsUI_updateInfo))
    set st__uiElement_show[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[37], Condition( function sa__TalentsUI_show))
    call TriggerAddAction(st__uiElement_show[37], function sa__TalentsUI_show)
    set st__uiElement_hide[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[37], Condition( function sa__TalentsUI_hide))
    call TriggerAddAction(st__uiElement_hide[37], function sa__TalentsUI_hide)
    set st__uiElement_onDestroy[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[37], Condition( function sa__TalentsUI__disposeArrays))
    set st__uiElement_onUIInit[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[39], Condition( function sa__RacesUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[39], function sa__RacesUI_onUIInit)
    set st__RacesUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__RacesUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_hide[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[39], Condition( function sa__RacesUI_hide))
    call TriggerAddAction(st__uiElement_hide[39], function sa__RacesUI_hide)
    set st__uiElement_show[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[39], Condition( function sa__RacesUI_show))
    call TriggerAddAction(st__uiElement_show[39], function sa__RacesUI_show)
    set st__uiElement_onDestroy[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[39], Condition( function sa__RacesUI__disposeArrays))
    set st__uiElement_onClick[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onClick[41], Condition( function sa__RaceButtonUI_onClick))
    call TriggerAddAction(st__uiElement_onClick[41], function sa__RaceButtonUI_onClick)
    set st__uiElement_onHover[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[41], Condition( function sa__RaceButtonUI_onHover))
    call TriggerAddAction(st__uiElement_onHover[41], function sa__RaceButtonUI_onHover)
    set st__uiElement_onUnhover[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUnhover[41], Condition( function sa__RaceButtonUI_onUnhover))
    call TriggerAddAction(st__uiElement_onUnhover[41], function sa__RaceButtonUI_onUnhover)
    set st__uiElement_isHovered[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[41], Condition( function sa__RaceButtonUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[41], function sa__RaceButtonUI_isHovered)
    set st__uiElement_show[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[41], Condition( function sa__RaceButtonUI_show))
    call TriggerAddAction(st__uiElement_show[41], function sa__RaceButtonUI_show)
    set st__uiElement_hide[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[41], Condition( function sa__RaceButtonUI_hide))
    call TriggerAddAction(st__uiElement_hide[41], function sa__RaceButtonUI_hide)
    set st__RaceButtonUI_make = CreateTrigger()
    call TriggerAddCondition(st__RaceButtonUI_make, Condition( function sa__RaceButtonUI_make))
    set st__uiElement_onDestroy[41] = null
    set st__PickTimerUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_createFrame, Condition( function sa__PickTimerUI_createFrame))
    set st__uiElement_show[42] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[42], Condition( function sa__PickTimerUI_show))
    call TriggerAddAction(st__uiElement_show[42], function sa__PickTimerUI_show)
    set st__uiElement_hide[42] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[42], Condition( function sa__PickTimerUI_hide))
    call TriggerAddAction(st__uiElement_hide[42], function sa__PickTimerUI_hide)
    set st__PickTimerUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__PickTimerUI_make = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_make, Condition( function sa__PickTimerUI_make))
    set st__uiElement_onDestroy[42] = null
    set st__uiElement_onPeriodic[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[43], Condition( function sa__TimerUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[43], function sa__TimerUI_onPeriodic)
    set st__TimerUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_createFrame, Condition( function sa__TimerUI_createFrame))
    set st__TimerUI_stop = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_stop, Condition( function sa__TimerUI_stop))
    set st__uiElement_show[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[43], Condition( function sa__TimerUI_show))
    call TriggerAddAction(st__uiElement_show[43], function sa__TimerUI_show)
    set st__uiElement_hide[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[43], Condition( function sa__TimerUI_hide))
    call TriggerAddAction(st__uiElement_hide[43], function sa__TimerUI_hide)
    set st__TimerUI_make = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_make, Condition( function sa__TimerUI_make))
    set st__uiElement_onDestroy[43] = null
    set st__uiElement_onPeriodic[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[44], Condition( function sa__StatsUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[44], function sa__StatsUI_onPeriodic)
    set st__uiElement_onUIInit[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[44], Condition( function sa__StatsUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[44], function sa__StatsUI_onUIInit)
    set st__uiElement_onHover[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[44], Condition( function sa__wonderfulStream_onCast))
    call TriggerAddAction(st__uiElement_onHover[44], function sa__wonderfulStream_onCast)
    set st__uiElement_show[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[44], Condition( function sa__StatsUI_show))
    call TriggerAddAction(st__uiElement_show[44], function sa__StatsUI_show)
    set st__uiElement_isHovered[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[44], Condition( function sa__StatsUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[44], function sa__StatsUI_isHovered)
    set st__StatsUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__StatsUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_onDestroy[44] = null
    set st___prototype205[1] = CreateTrigger()
    call TriggerAddAction(st___prototype205[1], function sa___prototype205_getUnitMaxHealth)
    call TriggerAddCondition(st___prototype205[1], Condition(function sa___prototype205_getUnitMaxHealth))

    call ExecuteFunc("s__holyBolt_onInit")
    call ExecuteFunc("s__electroShield_onInit")
    call ExecuteFunc("s__obelisk_onInit")
    call ExecuteFunc("s__manaExp_onInit")
    call ExecuteFunc("s__wonderfulStream_onInit")
    call ExecuteFunc("s__capitalist_onInit")
    call ExecuteFunc("s__monolith_onInit")
    call ExecuteFunc("s__QRCodeUI_onInit")
    call ExecuteFunc("s__TalentsUI_onInit")
    call ExecuteFunc("s__RacesUI_onInit")
    call ExecuteFunc("s__StatsUI_onInit")
    call ExecuteFunc("s__WaitForPlayersUI_onInit")
endfunction

