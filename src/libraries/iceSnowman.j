constant real SNOW_DURATION = 160.
constant integer iceSpellId = 'A05J'
constant integer iceBuffId = 'B00O'
constant real iceSnowman__PERIODIC = 0.5
constant integer iceSnowman__X_SNOWMAN = 59
constant integer iceSnowman__Y_SNOWMAN = 60
constant integer iceSnowman__TERRAIN_SNOWMAN = 61
constant integer iceSnowman__SNOWMAN = 62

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
    return GetTerrainType(x, y) == snowId and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE)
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
