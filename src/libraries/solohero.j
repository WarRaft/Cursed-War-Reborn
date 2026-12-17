function solohero_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00B', 1)
    call s__User_disableUnits(user)
    call s__User_disableEliteUnits(user)
    call s__User_disableArmyControlSpells(user)
endfunction
