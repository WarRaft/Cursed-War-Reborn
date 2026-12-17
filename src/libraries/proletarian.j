constant integer PROLETARIAN_BUILDER_LIMIT = 4

function proletarian_start takes nothing returns nothing
    call SetPlayerTechResearched(Player(currentUserId), 'R00T', 1)
    call SetPlayerTechMaxAllowed(Player(currentUserId), 'h00Y', PROLETARIAN_BUILDER_LIMIT)
endfunction
