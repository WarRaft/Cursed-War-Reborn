function solohero_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call SetPlayerTechResearched(user.playerObj, 'R00B', 1)
    call user.disableUnits()
    call user.disableEliteUnits()
    call user.disableArmyControlSpells()
endfunction
