function elitary_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call SetPlayerTechResearched(user.playerObj, 'R00F', 1)
    set user.maxEliteUnits = ELITARY_LIMIT

endfunction
