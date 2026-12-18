function zombieapocalypsis_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    set user.canUseBarrack = false
    call user.disableEliteUnits()
endfunction
