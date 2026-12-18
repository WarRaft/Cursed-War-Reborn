constant real SNOW_SPAWN_PERIODIC = 2.5
constant integer snowBase_X_SNOWMAN = 67
constant integer snowBase_Y_SNOWMAN = 68
constant integer snowBase_TERRAIN_SNOWMAN = 69

function snowBase_timePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), snowBase_X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), snowBase_Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), snowBase_TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowBase_spawnIce takes nothing returns nothing
    local timer t = CreateTimer()
    local real x = GetRandomReal(- 5380, 5380)
    local real y = GetRandomReal(- 3630, 3160)
    local integer TerrainType

    set TerrainType = GetTerrainType(x, y)

    if TerrainType != snowId and TerrainType == 'Wgrs' then
        call SaveReal(hash, GetHandleId(t), snowBase_X_SNOWMAN, x)
        call SaveReal(hash, GetHandleId(t), snowBase_Y_SNOWMAN, y)
        call SaveInteger(hash, GetHandleId(t), snowBase_TERRAIN_SNOWMAN, TerrainType)
        call SetTerrainType(x, y, snowId, - 1, 1, 0)

        call TimerStart(t, SNOWSTORM_DURATION, false, function snowBase_timePeriodic)
    endif
endfunction

function snowBase_snowConditions takes nothing returns boolean
    return not SNOWSTORM and TIME == "winter" and GAME_START
endfunction

function snowBase_init takes nothing returns nothing
    call addPeriodicTrigger(function snowBase_spawnIce , function snowBase_snowConditions , SNOW_SPAWN_PERIODIC)
endfunction
