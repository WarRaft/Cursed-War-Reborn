constant real SNOW_DURATION = 160.
constant integer iceSpellId = 'A05J'
constant integer iceBuffId = 'B00O'
constant real iceSnowman_PERIODIC = 0.5
constant integer iceSnowman_X_SNOWMAN = 59
constant integer iceSnowman_Y_SNOWMAN = 60
constant integer iceSnowman_TERRAIN_SNOWMAN = 61
constant integer iceSnowman_SNOWMAN = 62

function iceSnowman_time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), iceSnowman_X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), iceSnowman_Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), iceSnowman_TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function iceSnowman_walk takes nothing returns nothing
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
            call SaveUnitHandle(hash, GetHandleId(t), iceSnowman_SNOWMAN, u)
            call SaveReal(hash, GetHandleId(t), iceSnowman_X_SNOWMAN, x)
            call SaveReal(hash, GetHandleId(t), iceSnowman_Y_SNOWMAN, y)
            call SaveInteger(hash, GetHandleId(t), iceSnowman_TERRAIN_SNOWMAN, TerrainType)
            call SetTerrainType(x, y, snowId, - 1, 1, 0)
            call TimerStart(t, SNOW_DURATION, false, function iceSnowman_time)
        endif
        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function iceSnowman_icePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), iceSnowman_SNOWMAN)

    if not UnitHasBuffBJ(u, iceBuffId) then

        call SetUnitVertexColorBJ(u, 100.0, 100.0, 100, 0)
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif
endfunction

function iceSnowman_iceConditions takes nothing returns boolean
    local real x = GetUnitX(GetFilterUnit())
    local real y = GetUnitY(GetFilterUnit())
    return GetTerrainType(x, y) == snowId and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function iceSnowman_iceSlow takes nothing returns nothing
    local group g = GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function iceSnowman_iceConditions))
    local unit u
    local timer t

    loop
        set u = FirstOfGroup(g)
        if GetUnitTypeId(u) != snowmanId then
            set t = CreateTimer()
            call SaveUnitHandle(hash, GetHandleId(t), iceSnowman_SNOWMAN, u)
            call SetUnitVertexColorBJ(u, 60.0, 60.0, 100, 0)
            call CastAbilityTargetSelf(iceSpellId , u , 1)
            call TimerStart(t, iceSnowman_PERIODIC, true, function iceSnowman_icePeriodic)
        endif
        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function iceSnowman_dieConditions takes nothing returns boolean
    return GetUnitTypeId(GetFilterUnit()) == snowmanId
endfunction

function iceSnowman_conditions takes nothing returns boolean
    return TIME == "winter" and GAME_START
endfunction

function iceSnowman_init takes nothing returns nothing
    call addPeriodicTrigger(function iceSnowman_walk , function iceSnowman_conditions , iceSnowman_PERIODIC)
    call addPeriodicTrigger(function iceSnowman_iceSlow , function iceSnowman_conditions , iceSnowman_PERIODIC)
endfunction
