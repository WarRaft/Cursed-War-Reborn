function isDay takes nothing returns boolean
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY) >= 6. and GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 18.
endfunction
