constant real SNOWSTORM_SPAWN_PERIODIC = 120.
constant real snowStormChance = .5
constant real snowStorm__PERIODIC = 0.15
constant integer snowStorm__X_SNOWMAN = 63
constant integer snowStorm__Y_SNOWMAN = 64
constant integer snowStorm__TERRAIN_SNOWMAN = 65

function snowStorm__timePeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real x = LoadReal(hash, GetHandleId(t), snowStorm__X_SNOWMAN)
    local real y = LoadReal(hash, GetHandleId(t), snowStorm__Y_SNOWMAN)
    local integer TerrainType = LoadInteger(hash, GetHandleId(t), snowStorm__TERRAIN_SNOWMAN)

    call SetTerrainType(x, y, TerrainType, GetRandomInt(- 1, 2), 1, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm__spawnIce takes nothing returns nothing
    local timer t = CreateTimer()
    local real x = GetRandomReal(- 5380, 5380)
    local real y = GetRandomReal(- 3630, 3160)
    local integer TerrainType

    set TerrainType = GetTerrainType(x, y)

    if TerrainType != snowId then
        call SaveReal(hash, GetHandleId(t), snowStorm__X_SNOWMAN, x)
        call SaveReal(hash, GetHandleId(t), snowStorm__Y_SNOWMAN, y)
        call SaveInteger(hash, GetHandleId(t), snowStorm__TERRAIN_SNOWMAN, TerrainType)
        call SetTerrainType(x, y, snowId, - 1, 1, 0)

        call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm__timePeriodic)
    endif
endfunction

function snowStorm__time takes nothing returns nothing
    local timer t = GetExpiredTimer()

    set SNOWSTORM = false
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNls')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function snowStorm__stormStart takes nothing returns nothing
    local timer t = CreateTimer()

    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEOUT, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    //call CinematicFadeBJ( bj_CINEFADETYPE_FADEIN, SNOWSTORM_DURATION, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0.00 )
    set SNOWSTORM = true
    call RemoveWeatherEffect(bj_lastCreatedWeatherEffect)
    set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNbs')
    call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)

    call TimerStart(t, SNOWSTORM_DURATION, false, function snowStorm__time)
endfunction

function snowStorm__snowConditions takes nothing returns boolean
    return SNOWSTORM
endfunction

function snowStorm__conditions takes nothing returns boolean
    return TIME == "winter" and not SNOWSTORM and Chance(snowStormChance)
endfunction

function snowStorm__init takes nothing returns nothing
    call addPeriodicTrigger(function snowStorm__spawnIce , function snowStorm__snowConditions , snowStorm__PERIODIC)
    call addPeriodicTrigger(function snowStorm__stormStart , function snowStorm__conditions , SNOWSTORM_SPAWN_PERIODIC)
endfunction
