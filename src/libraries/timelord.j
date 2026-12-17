function timelord_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call sc__User_decreaseSpawnTime(user, TIMELORD_TIME)
endfunction
