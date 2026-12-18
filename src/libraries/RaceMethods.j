constant integer ZOMBIE_APOCALYPSIS_HERO_ID = 'U00D'
integer RaceMethods_currentUserId = - 1
constant integer RaceMethods_TOWER_SPELL_ID = 'A058'
constant integer DEFAULT_HERO_LEVEL = 1

function initRaceHero takes string raceId, integer heroId, integer itemId returns nothing
    local integer raceHash = StringHash(raceId)
    local integer heroCount = LoadInteger(hash, raceHash, StringHash(raceId + "|heroCount"))
    call SaveInteger(hash, raceHash, StringHash(raceId + "|hero|" + I2S(heroCount)), heroId)
    call SaveInteger(hash, raceHash, StringHash(I2S(heroId) + "|heroItem|"), itemId)
    call SaveInteger(hash, raceHash, StringHash(raceId + "|heroCount"), heroCount + 1)
endfunction

//============================= НОВЫЕ РАСЫ =========================
function RaceMethods_initRaces takes nothing returns nothing
    call Race.make(ALLIANCE_ID, 'h005', 'h003', 'h004', 'h007') // айди, база, башня, барак, базовый юнит
    call Race.make(HORDE_ID, 'h00C', 'h00A', 'h009', 'h008')
    call Race.make(UNDEAD_ID, 'u000', 'h00O', 'h00P', 'h00Q')
    call Race.make(NIGHTELF_ID, 'e002', 'h00U', 'e000', 'h00V')
    call Race.make(DEMON_ID, 'n00L', 'h00Z', 'h011', 'h010')
endfunction

//============================= НОВЫЕ ГЕРОИ ========================
function RaceMethods_initHeroes takes nothing returns nothing
    call initRaceHero(ALLIANCE_ID , 'H00F' , 'I003') // альянс, утер, молот света
    //call initRaceHero(ALLIANCE_ID,  'H01C', 'IZ00') // альянс, джайна, волшебный посох
    call initRaceHero(HORDE_ID , 'O000' , 'I004') // орда, тролл, громовержец
    call initRaceHero(UNDEAD_ID , 'N00D' , 'I00A') // нежить, сильвана, темный охотник
    call initRaceHero(NIGHTELF_ID , 'E001' , 'I00K') // ночные эльфы, иллидан, клинки аззинота
    call initRaceHero(DEMON_ID , 'U00C' , 'I00W') // демон, тикондрус, клинки аззинота
endfunction

function getRaceRandomHero takes string raceId returns integer
    local integer count = LoadInteger(hash, StringHash(raceId), StringHash(raceId + "|heroCount")) - 1
    return LoadInteger(hash, StringHash(raceId), StringHash(raceId + "|hero|" + I2S(GetRandomInt(0, count))))
endfunction

function getHeroItem takes string raceId, integer heroId returns integer
    return LoadInteger(hash, StringHash(raceId), StringHash(I2S(heroId) + "|heroItem|"))
endfunction

function RaceMethods_createBuildings takes integer userId, string raceId returns nothing
    local User user = User.get(userId)
    local Race raceObj = Race.get(raceId)
    local integer heroId = 0
    local integer itemId = 0
    local unit dummy
    local group g

    set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h002')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamageAround(dummy , 99999. , false , null , GetUnitX(dummy) , GetUnitY(dummy) , 600. , null)
        set user.base = ReplaceUnitBJ(dummy, raceObj.baseId, bj_UNIT_STATE_METHOD_RELATIVE)
        call UnitAddAbility(user.base, 'A05A')
        call UnitAddAbility(user.base, 'A059')
        call UnitRemoveAbility(user.base, 'ARal')
        //============ Создать геоя ==========
        set heroId = getRaceRandomHero(raceId)
        set itemId = getHeroItem(raceId , heroId)

        if user.hasLichKing() then
            set heroId = 'H00W' // Король Лич
            set itemId = 'I00Q' // Шлем Господства
        endif

        if user.hasMegumin() then
            set heroId = 'H015' // Мегумин
            call user.disableUnits()
            call user.disableEliteUnits()
            call user.disableArmyControlSpells()
        endif

        if user.hasAqua() then
            set heroId = 'H01D' // Аква
            //call user.disableUnits()
            //call user.disableEliteUnits()
            //call user.disableArmyControlSpells()
        endif

        if user.hasZombieApocalypsis() then
            set heroId = ZOMBIE_APOCALYPSIS_HERO_ID
        endif

        if user.hasHero then
            set user.hero = CreateUnit(user.playerObj, heroId, GetUnitX(user.base), GetUnitY(user.base), 270)
            call UnitAddItemById(user.hero, itemId)
        endif

        if user.hasPandoraBox() then
            set lj_int = GetRandomInt(1, 2)
            if lj_int == 1 then
                call UnitAddItemById(user.hero, 'I00T') // Inferno
            elseif lj_int == 2 then
                call UnitAddItemById(user.hero, 'I00U') // Tomb Rider
            endif
        endif

        if user.hasSoloHero() then
            call SetHeroLevel(user.hero, SOLOHERO_LVL, true)
        endif
        if DEFAULT_HERO_LEVEL > 1 then
            call SetHeroLevel(user.hero, DEFAULT_HERO_LEVEL, true)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)

    //======= Башни ========
    set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h001')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if user.hasDalaranTowers() then
            set lj_unit = ReplaceUnitBJ(dummy, 'n00F', bj_UNIT_STATE_METHOD_RELATIVE)
        else
            set lj_unit = ReplaceUnitBJ(dummy, raceObj.towerId, bj_UNIT_STATE_METHOD_RELATIVE)
        endif

        call UnitAddAbility(lj_unit, RaceMethods_TOWER_SPELL_ID) // Ремонтировать [Башни]

        if user.isOnAngle() then
            call UnitAddAbility(lj_unit, 'A014') // Книга заклинаний [Угловая база]
        endif

        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    //======================

    if user.canSpawnUnits then
        set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h000')
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set user.barrack = ReplaceUnitBJ(dummy, raceObj.barrackId, bj_UNIT_STATE_METHOD_RELATIVE)
            if not user.canUseBarrack then
                call PauseUnit(user.barrack, true)
            endif
            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyGroup(g)
    elseif user.hasDisgustingSixes() then
        set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h000')
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set user.barrack = ReplaceUnitBJ(dummy, 'n00T', bj_UNIT_STATE_METHOD_RELATIVE)
            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyGroup(g)
    endif

    // ============= Магазин Расходники ==============
    set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h00R')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call ReplaceUnitBJ(dummy, 'n00E', bj_UNIT_STATE_METHOD_RELATIVE)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    // ====================================

    // ============= Магазин Постоянное ==============
    set g = GetUnitsOfPlayerAndTypeId(user.playerObj, 'h019')
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call ReplaceUnitBJ(dummy, 'n011', bj_UNIT_STATE_METHOD_RELATIVE)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    // ====================================

    if user.hasHolodomor() then
        call user.setMaxFood(HOLODOMOR_MAX_FOOD)
        //call user.disableFood()
    endif

endfunction

function RaceMethods_init takes nothing returns nothing
    call RaceMethods_initRaces()
    call RaceMethods_initHeroes()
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

function initRace takes string raceId, integer baseId, integer towerId, integer barrackId, integer unitId returns nothing
    call Race.make(raceId, unitId, baseId, towerId, barrackId)
endfunction
