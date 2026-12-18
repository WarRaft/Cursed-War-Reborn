constant real SNOWSTORM_SPAWN_PERIODIC = 120.
constant real snowStormChance = .5
constant real snowStorm_PERIODIC = 0.15
constant integer snowStorm_X_SNOWMAN = 63
constant integer snowStorm_Y_SNOWMAN = 64
constant integer snowStorm_TERRAIN_SNOWMAN = 65

function snowStorm_timePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), snowStorm_X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), snowStorm_Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), snowStorm_TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm_spawnIce takes nothing returns nothing
    local timer t = CreateTimer()
    local real x = GetRandomReal(- 5380, 5380)
    local real y = GetRandomReal(- 3630, 3160)
    local integer TerrainType

    set TerrainType = GetTerrainType(x, y)

    if TerrainType != snowId then
        call SaveReal(hash, GetHandleId(t), snowStorm_X_SNOWMAN, x)
        call SaveReal(hash, GetHandleId(t), snowStorm_Y_SNOWMAN, y)
        call SaveInteger(hash, GetHandleId(t), snowStorm_TERRAIN_SNOWMAN, TerrainType)
        call SetTerrainType(x, y, snowId, - 1, 1, 0)

        call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm_timePeriodic)
    endif
endfunction

function snowStorm_time takes nothing returns nothing
    local timer t = GetExpiredTimer()

    set SNOWSTORM = false
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNls')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm_stormStart takes nothing returns nothing
    local timer t = CreateTimer()

    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEOUT, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEIN, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    set SNOWSTORM = true
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNbs')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm_time)
endfunction

function snowStorm_snowConditions takes nothing returns boolean
    return SNOWSTORM
endfunction

function snowStorm_conditions takes nothing returns boolean
    return TIME == "winter" and not SNOWSTORM and Chance(snowStormChance)
endfunction

function snowStorm_init takes nothing returns nothing
    call addPeriodicTrigger(function snowStorm_spawnIce , function snowStorm_snowConditions , snowStorm_PERIODIC)
    call addPeriodicTrigger(function snowStorm_stormStart , function snowStorm_conditions , SNOWSTORM_SPAWN_PERIODIC)
endfunction
