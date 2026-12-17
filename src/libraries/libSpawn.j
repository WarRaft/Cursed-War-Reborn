integer libSpawn___size = 0
constant integer CANCEL_ORDER = 851976
integer array s__libSpawn___barracks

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
