function commander_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerHandicap(s__User_playerObj[user], 1. + COMMANDER_COEF)
endfunction
