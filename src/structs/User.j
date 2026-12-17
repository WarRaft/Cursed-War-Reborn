constant real DEFAULT_SPAWN_PERIODIC = 12
constant real ELITE_SPAWN_PERIODIC = 16.
constant integer SPAWN_LIMIT = 36
constant integer ELITE_UNITS_LIMIT = 12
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
    return s__User_base[this_] != null and UnitAlive(s__User_base[this_])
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
