function elitary_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00F', 1)
    set s__User_maxEliteUnits[user] = ELITARY_LIMIT


endfunction
