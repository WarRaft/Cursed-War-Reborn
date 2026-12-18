function disgustingsixes_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call user.disableUnits()
    call user.disableEliteUnits()

    call SetPlayerTechResearched(user.playerObj, 'R00V', 1)
    call SetPlayerState(user.playerObj, PLAYER_STATE_RESOURCE_FOOD_CAP, GetPlayerState(Player(currentUserId), PLAYER_STATE_RESOURCE_FOOD_CAP) + DISGUSTING_SIXES_FOOD)
endfunction
