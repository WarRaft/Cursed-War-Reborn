constant integer ZOMBIE_APOCALYPSIS_HERO_ID = 'U00D'
integer RaceMethods___currentUserId = - 1
constant integer RaceMethods___TOWER_SPELL_ID = 'A058'
constant integer DEFAULT_HERO_LEVEL = 1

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

function RaceMethods___init takes nothing returns nothing
    call RaceMethods___initRaces()
    call RaceMethods___initHeroes()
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
    call s__Race_make(raceId , unitId , baseId , towerId , barrackId)
endfunction
