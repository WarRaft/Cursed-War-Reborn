function zombieapocalypsis_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    set s__User_canUseBarrack[user] = false
    call s__User_disableEliteUnits(user)
endfunction
