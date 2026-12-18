constant real DEFAULT_SPAWN_PERIODIC = 12
constant real ELITE_SPAWN_PERIODIC = 16.
constant integer SPAWN_LIMIT = 36
constant integer ELITE_UNITS_LIMIT = 12

struct User
    integer id
    string defaultName
    player playerObj
    real startLocX
    real startLocY
    string raceId
    string talentId
    integer talent
    string prePickedTalentId
    string prePickedRaceId
    real spawnTime
    real eliteSpawnTime
    integer currentUnit
    boolean canSpawnUnits
    boolean canUseBarrack
    boolean hasHero
    boolean isUltimateUsed
    unit base
    unit hero
    unit barrack
    integer heroLifes
    integer heroLevelAtHeroizmStart
    integer maxUnits
    integer maxEliteUnits
    Stats stats

    static method get takes integer id returns User
        return LoadInteger(hash, StringHash("PlayerStruct|" + I2S(id)), StringHash("PlayerStruct"))
    endmethod

    method isUnitPlayerBase takes unit target returns boolean
        return target != null and target == this.base
    endmethod

    method decreaseSpawnTime takes real value returns nothing
        set this.spawnTime = this.spawnTime - value
        set this.eliteSpawnTime = this.eliteSpawnTime - value
    endmethod

    method isTalentPicked takes nothing returns boolean
        return this.talentId != null and this.talentId != ""
    endmethod

    method hasHolodomor takes nothing returns boolean
        return this.talentId == HOLODOMOR_ID
    endmethod

    method hasElitary takes nothing returns boolean
        return this.talentId == ELITARY_ID
    endmethod

    static method make takes integer id returns User
        local User user = User.allocate()
        local player p = Player(id)

        set user.id = id
        set user.defaultName = GetPlayerName(p)
        set user.playerObj = Player(id)
        set user.startLocX = GetPlayerStartLocationX(user.playerObj)
        set user.startLocY = GetPlayerStartLocationY(user.playerObj)

        set user.raceId = ""
        set user.talentId = ""
        set user.currentUnit = 0
        set user.spawnTime = DEFAULT_SPAWN_PERIODIC
        set user.eliteSpawnTime = ELITE_SPAWN_PERIODIC
        set user.canSpawnUnits = true
        set user.canUseBarrack = true
        set user.hasHero = true
        set user.isUltimateUsed = false

        set user.base = null
        set user.hero = null
        set user.barrack = null
        set user.heroLifes = HERO_LIFES
        set user.heroLevelAtHeroizmStart = 0
        set user.maxUnits = SPAWN_LIMIT
        set user.maxEliteUnits = ELITE_UNITS_LIMIT

        set user.stats = Stats.make(id)

        call SaveInteger(hash, StringHash("PlayerStruct|" + I2S(id)), StringHash("PlayerStruct"), user)
        return user
    endmethod

    method disableUnits takes nothing returns nothing
        set this.maxUnits = 0
        set this.currentUnit = 0
        set this.maxEliteUnits = 0
        set this.canSpawnUnits = false
        call KillUnit(this.barrack)
    endmethod

    method disableEliteUnits takes nothing returns nothing
        local integer i = 0

        set this.maxEliteUnits = 0

        call SetPlayerTechMaxAllowed(this.playerObj, 'R00F', 0)
        loop
            exitwhen i > eliteUnitsCount
            call SetPlayerTechMaxAllowed(this.playerObj, s__eliteUnits[i], 0)
            set i = i + 1
        endloop
    endmethod

    method disableHero takes nothing returns nothing
        set this.hasHero = false
    endmethod

    method disableFood takes nothing returns nothing
        call SetPlayerState(this.playerObj, PLAYER_STATE_RESOURCE_FOOD_CAP, 0)
    endmethod

    method setMaxFood takes integer value returns nothing
        call SetPlayerState(this.playerObj, PLAYER_STATE_RESOURCE_FOOD_CAP, value)
    endmethod

    method disableArmyControlSpells takes nothing returns nothing
        call SetPlayerAbilityAvailable(this.playerObj, 'A00T', false)
        call SetPlayerAbilityAvailable(this.playerObj, 'A00U', false)
        call SetPlayerAbilityAvailable(this.playerObj, 'A00V', false)
    endmethod

    method isOnAngle takes nothing returns boolean
        return this.id != 1 and this.id != 4
    endmethod

    method isBaseAlive takes nothing returns boolean
        return this.base != null and UnitAlive(this.base)
    endmethod

    method isHeroHasLifes takes nothing returns boolean
        return this.heroLifes > 0
    endmethod

    method getHeroReviveTime takes nothing returns real
        local integer level = GetHeroLevel(this.hero) - 1
        local real baseResTime = 10.
        local real resTimePerLevel = 4.

        if this.heroLevelAtHeroizmStart > 0 then
            set level = this.heroLevelAtHeroizmStart - 1
        endif

        return baseResTime + resTimePerLevel * level
    endmethod

    method isLocalPlayer takes nothing returns boolean
        return GetLocalPlayer() == this.playerObj
    endmethod

    method decreaseHeroLifes takes nothing returns nothing
        set this.heroLifes = this.heroLifes - 1
    endmethod

    method getUnitSpawnTime takes nothing returns real
        if isUnitElite(this.currentUnit) then
            return this.eliteSpawnTime
        else
            return this.spawnTime
        endif
    endmethod

    method getUnitsCount takes nothing returns integer
        local boolexpr filter = Filter(function unitFilter)
        local group g = CreateGroup()
        local integer count = 0
        local unit dummy

        call GroupEnumUnitsOfPlayer(g, this.playerObj, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set count = count + 1
            call GroupRemoveUnit(g, dummy)
        endloop

        call DestroyGroup(g)
        call DestroyBoolExpr(filter)

        return count
    endmethod

    method getEliteUnitsCount takes nothing returns integer
        local boolexpr filter = Filter(function unitFilter)
        local group g = CreateGroup()
        local integer count = 0
        local unit dummy

        call GroupEnumUnitsOfPlayer(g, this.playerObj, filter)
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
    endmethod

    method canBuildUnits takes nothing returns boolean
        return this.getUnitsCount() < this.maxUnits
    endmethod

    method canBuildEliteUnit takes nothing returns boolean
        local integer price = getEliteUnitPrice(this.currentUnit)

        if isPlayerHasGold(this.id , price) and this.getEliteUnitsCount() < this.maxEliteUnits then
            return true
        endif

        return false
    endmethod

    method isActive takes nothing returns boolean
        return GetPlayerSlotState(this.playerObj) == PLAYER_SLOT_STATE_PLAYING
    endmethod

    method isDead takes nothing returns boolean
        return not this.isBaseAlive() or not this.isActive()
    endmethod

    method isAlive takes nothing returns boolean
        return this.isBaseAlive() and this.isActive()
    endmethod

    method kill takes nothing returns nothing
        local group g = CreateGroup()
        local unit dummy = null

        call GroupEnumUnitsOfPlayer(g, this.playerObj, null)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            call KillUnit(dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

        call DestroyGroup(g)

    endmethod

    method isVip takes nothing returns boolean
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
            if this.defaultName == vipNames[i] then
                return true
            endif
            set i = i + 1
        endloop
        return false
    endmethod

    method getColorHex takes nothing returns string
        if this.id == 0 then
            return "|c00FF0303"
        elseif this.id == 1 then
            return "|c000042FF"
        elseif this.id == 2 then
            return "|c001CE6B9"
        elseif this.id == 3 then
            return "|c00540081"
        elseif this.id == 4 then
            return "|c00FFFC01"
        elseif this.id == 5 then
            return "|c00fEBA0E"
        endif
        return ""
    endmethod

    method isRacePicked takes nothing returns boolean
        return this.raceId != null and this.raceId != ""
    endmethod

    method isRacePrePicked takes nothing returns boolean
        return this.prePickedRaceId != null and this.prePickedRaceId != ""
    endmethod

    method isTalentPrePicked takes nothing returns boolean
        return this.prePickedTalentId != null and this.prePickedTalentId != ""
    endmethod

    method isReady takes nothing returns boolean
        return this.isTalentPrePicked() and this.isRacePrePicked()
    endmethod

    method hasSoloHero takes nothing returns boolean
        return this.talentId == SOLOHERO_ID
    endmethod

    method hasTeamPlay takes nothing returns boolean
        return this.talentId == TEAMPLAY_ID
    endmethod

    method hasBookWorm takes nothing returns boolean
        return this.talentId == BOOKWORM_ID
    endmethod

    method hasGoldenHorde takes nothing returns boolean
        return this.talentId == GOLDENHORDE_ID
    endmethod

    method hasDalaranTowers takes nothing returns boolean
        return this.talentId == DALARAN_TOWERS_ID
    endmethod

    method hasCapitalist takes nothing returns boolean
        return this.talentId == CAPITALIST_ID
    endmethod

    method hasLichKing takes nothing returns boolean
        return this.talentId == LICH_KING_ID
    endmethod

    method hasSuicideSquad takes nothing returns boolean
        return this.talentId == SUICIDE_SQUAD_ID
    endmethod

    method hasMiner takes nothing returns boolean
        return this.talentId == MINER_ID
    endmethod

    method hasPandoraBox takes nothing returns boolean
        return this.talentId == PANDORA_BOX_ID
    endmethod

    method hasDisgustingSixes takes nothing returns boolean
        return this.talentId == DISGUSTING_SIXES_ID
    endmethod

    method hasFungiFromYuggoth takes nothing returns boolean
        return this.talentId == FUNGI_FROM_YUGGOTH_ID
    endmethod

    method hasZombieApocalypsis takes nothing returns boolean
        return this.talentId == ZOMBIE_APOCALYPSIS_ID
    endmethod

    method hasMegumin takes nothing returns boolean
        return this.talentId == MEGUMIN_ID
    endmethod

    method hasProletarian takes nothing returns boolean
        return this.talentId == PROLETARIAN_ID
    endmethod

    method hasAqua takes nothing returns boolean
        return this.talentId == AQUA_ID
    endmethod

    method hasDoubleIncomeFromTownHall takes nothing returns boolean
        return this.hasDisgustingSixes() or this.hasCapitalist()
    endmethod
endstruct
