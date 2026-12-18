integer libSpawn_size = 0
constant integer CANCEL_ORDER = 851976
integer array s__libSpawn___barracks

function libSpawn_setupBarrack takes integer unitId returns nothing
    set s__libSpawn___barracks[libSpawn_size] = unitId
    set libSpawn_size = libSpawn_size + 1
endfunction

function libSpawn_setupEliteUnit takes integer unitId, integer price returns nothing
    call SaveInteger(hash, unitId, StringHash("ElitePrice"), price)
    set s__eliteUnits[eliteUnitsCount] = unitId
    set eliteUnitsCount = eliteUnitsCount + 1
endfunction

//============================= Настройка ========================
function libSpawn_setupBarracks takes nothing returns nothing
    call libSpawn_setupBarrack('h007') // Барак людей
    call libSpawn_setupBarrack('h008') // Барак орды
    call libSpawn_setupBarrack('h00Q') // Барак нежити
    call libSpawn_setupBarrack('h00V') // Барак ночных эльфов
    call libSpawn_setupBarrack('h010') // Барак пылающего легиона
    call libSpawn_setupBarrack('n00Q') // Барак пылающего легиона

    call libSpawn_setupEliteUnit('h00K' , 35) // Минотавр
    call libSpawn_setupEliteUnit('h00L' , 35) // Рыцарь
    call libSpawn_setupEliteUnit('u003' , 35) // Поганище
    call libSpawn_setupEliteUnit('n00H' , 35) // Совинный медведь
    call libSpawn_setupEliteUnit('u006' , 35) // Скелет
    call libSpawn_setupEliteUnit('u007' , 35) // Сафирон
    call libSpawn_setupEliteUnit('n00N' , 50) // Привратник Ада
    call libSpawn_setupEliteUnit('h00G' , 100) // Горный великан
    call libSpawn_setupEliteUnit('h012' , 100) // Самоходная мортира
    call libSpawn_setupEliteUnit('h00S' , 100) // Предвестник хаоса
    call libSpawn_setupEliteUnit('o004' , 100) // Вагонетка помощи
    call libSpawn_setupEliteUnit('h00Y' , 100) // Рабочий
    call libSpawn_setupEliteUnit('h01A' , 100) // Антимагичесий голем
endfunction

function libSpawn_spawn takes integer ownerId returns nothing
    local User user = User.get(ownerId)
    local location loc = GetUnitRallyPoint(user.barrack)
    local periodicSpell ps = lj_int
    local real spawnX = GetUnitX(ps.spellStruct.caster)
    local real spawnY = GetUnitY(ps.spellStruct.caster)
    local real barrackX = GetUnitX(user.barrack)
    local real barrackY = GetUnitY(user.barrack)
    local real targetX = GetLocationX(loc)
    local real targetY = GetLocationY(loc)
    local unit target
    local unit dummy

    set target = GetUnitRallyUnit(user.barrack)
    set dummy = CreateUnit(user.playerObj, user.currentUnit, spawnX, spawnY, 270)
    call SetUnitManaPercentBJ(dummy, 100.)

    if target != null and target != user.barrack and target != ps.spellStruct.target then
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

function libSpawn_switchUnit takes nothing returns nothing
    local unit barrack = GetTriggerUnit()
    local integer trained = GetTrainedUnitType()
    local integer ps = periodicSpell.fromUnit(barrack, "SpawnUnit | Spawner")
    local User user = User.get(getOwnerId(barrack))

    if user.currentUnit != trained then
        call createLocalTextTag(user.playerObj , "Смена юнита" , 0.023 , GetUnitX(barrack) , GetUnitY(barrack) , 0 , 150 , 255 , 150 , 255 , 3.0)
        set user.currentUnit = trained
        set periodicSpell(ps).spellStruct.time = user.getUnitSpawnTime()
    endif
    call IssueImmediateOrderById(barrack, CANCEL_ORDER)

    set ps = 0
endfunction

//========================================================
function libSpawn_checkUnitType takes nothing returns boolean
    local integer index = 0
    local integer id = GetUnitTypeId(GetTriggerUnit())

    loop
        exitwhen index > libSpawn_size
        if id == s__libSpawn___barracks[index] then
            return true
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libSpawn_init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call libSpawn_setupBarracks()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_TRAIN_START)
    call TriggerAddCondition(t, Condition(function libSpawn_checkUnitType))
    call TriggerAddAction(t, function libSpawn_switchUnit)

endfunction
