function proletariandictature_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call user.disableHero()
    call SetPlayerTechResearched(user.playerObj, 'R000', 1) // Железные щиты
    call SetPlayerTechResearched(user.playerObj, 'R001', 1) // Железные мечи
    call SetPlayerTechResearched(user.playerObj, 'R007', 1) // Золотоискатель 
    call SetPlayerTechResearched(user.playerObj, 'R00C', 1) // Обработка камней
    call user.decreaseSpawnTime(PROLETARIAN_DICTATURE_TIME)
endfunction
