function commander_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call SetPlayerHandicap(user.playerObj, 1. + COMMANDER_COEF)
endfunction
