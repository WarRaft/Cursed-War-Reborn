function disgustingsixes_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableUnits(user)
    call s__User_disableEliteUnits(user)

    call SetPlayerTechResearched(s__User_playerObj[user], 'R00V', 1)
    call SetPlayerState(s__User_playerObj[user], PLAYER_STATE_RESOURCE_FOOD_CAP, GetPlayerState(Player(currentUserId), PLAYER_STATE_RESOURCE_FOOD_CAP) + DISGUSTING_SIXES_FOOD)
endfunction
