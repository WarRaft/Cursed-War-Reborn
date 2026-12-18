function timelord_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call user.decreaseSpawnTime(TIMELORD_TIME)
endfunction
