function proletariandictature_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableHero(user)
    call SetPlayerTechResearched(s__User_playerObj[user], 'R000', 1) // Железные щиты
    call SetPlayerTechResearched(s__User_playerObj[user], 'R001', 1) // Железные мечи
    call SetPlayerTechResearched(s__User_playerObj[user], 'R007', 1) // Золотоискатель 
    call SetPlayerTechResearched(s__User_playerObj[user], 'R00C', 1) // Обработка камней
    call sc__User_decreaseSpawnTime(user, PROLETARIAN_DICTATURE_TIME)
endfunction
