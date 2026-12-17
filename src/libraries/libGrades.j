constant real libGrades___ARMY_ROTATION_PERIODIC_BUFF = 1.
constant integer libGrades___GOLD_DIGGER_ID = 'R007'
constant integer libGrades___ARMY_ROTATION_ID = 'R00D'
constant integer libGrades___ALIANCE_RECRUTION_ID = 'R005'
constant integer libGrades___ALIANCE_SNIPER_ID = 'R006'
constant integer libGrades___POWER_OF_THE_DAMNED_ID = 'R002'
constant integer libGrades___NECROMANCER_INITIATION_ID = 'R00I'
constant integer libGrades___DOOMGUARD_GRADE_ID = 'R00U'
constant integer libGrades___LORD_GRADE_ID = 'R00X'
constant integer libGrades___WARLOCK_GRADE_ID = 'R00W'
constant integer libGrades___HELLDOG_GRADE_ID = 'R00Y'
constant integer libGrades___FULL_BELLY_ID = 'R00J'
constant integer libGrades___HEALER_INITIATION_ID = 'R004'
constant integer libGrades___HEROIZM_ID = 'R00Q'
constant integer libGrades___ORC_POWER_ID = 'R008'
constant integer libGrades___HUNTRESS_GRADE_ID = 'R00L'
constant integer libGrades___HEAD_HUNTER_GRADE_ID = 'R009'
constant integer libGrades___ORC_TOWER_GUN_ID = 'R00Z'
constant integer libGrades___TOWER_FIRST_ABILITY_ID = 'R00S'
constant integer libGrades___TOWER_SECOND_ABILITY_ID = 'R00K'
constant integer libGrades___TOWER_THIRD_ABILITY_ID = 'R00R'
constant integer libGrades___TOWER_FOURTH_ABILITY_ID = 'R00E'

function libGrades___onFinish takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer tech = GetResearched()

    if tech == libGrades___ARMY_ROTATION_ID then
        call sc__User_decreaseSpawnTime(user, libGrades___ARMY_ROTATION_PERIODIC_BUFF)
        if sc__User_hasHolodomor(user) then
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 2
        else
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 6
        endif
    endif

    if tech == libGrades___TOWER_SECOND_ABILITY_ID then

        call SetPlayerTechResearched(GetTriggerPlayer(), libGrades___ORC_TOWER_GUN_ID, 1)

    endif

    if tech == libGrades___HEROIZM_ID then
        //call SetHeroLevel(hero[userId], GetHeroLevel(hero[userId]) + 2, true)
        //set HEROIZM_BLOCK_RES_TIME_LEVEL[userId] = GetHeroLevel(hero[userId])
        call SetHeroLevel(s__User_hero[user], GetHeroLevel(s__User_hero[user]) + 2, true)
        set s__User_heroLevelAtHeroizmStart[user] = GetHeroLevel(s__User_hero[user])
    endif

endfunction

function libGrades___init takes nothing returns nothing
    local trigger finish = CreateTrigger()

    call TriggerRegisterAnyUnitEventBJ(finish, EVENT_PLAYER_UNIT_RESEARCH_FINISH)
    call TriggerAddAction(finish, function libGrades___onFinish)

endfunction

function getAlianceRecrutionLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ALIANCE_RECRUTION_ID, true)
endfunction

function getAlianceSniperLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ALIANCE_SNIPER_ID, true)
endfunction

function getArmyRotationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ARMY_ROTATION_ID, true)
endfunction

function getDemonDoomGuard takes player target returns integer
    return GetPlayerTechCount(target, libGrades___DOOMGUARD_GRADE_ID, true)
endfunction

function getDemonLord takes player target returns integer
    return GetPlayerTechCount(target, libGrades___LORD_GRADE_ID, true)
endfunction

function getGoldDiggerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___GOLD_DIGGER_ID, true)
endfunction

function getHealerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HEALER_INITIATION_ID, true)
endfunction

function getHellDog takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HELLDOG_GRADE_ID, true)
endfunction

function getHordeHeadHunter takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HEAD_HUNTER_GRADE_ID, true)
endfunction

function getHuntress takes player target returns integer
    return GetPlayerTechCount(target, libGrades___HUNTRESS_GRADE_ID, true)
endfunction

function getNecromancerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___NECROMANCER_INITIATION_ID, true)
endfunction

function getOrcPowerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___ORC_POWER_ID, true)
endfunction

function getPlayerTechLevel takes player target, integer techId returns integer
    return GetPlayerTechCount(target, techId, true)
endfunction

function getUndeadFullBelly takes player target returns integer
    return GetPlayerTechCount(target, libGrades___FULL_BELLY_ID, true)
endfunction

function getUndeadPowerOfTheDamnedLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades___POWER_OF_THE_DAMNED_ID, true)
endfunction

function getWarlock takes player target returns integer
    return GetPlayerTechCount(target, libGrades___WARLOCK_GRADE_ID, true)
endfunction

function towerHasAbility takes unit target, integer level returns boolean
    if level == 1 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_FIRST_ABILITY_ID, true) > 0
    endif

    if level == 2 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_SECOND_ABILITY_ID, true) > 0
    endif

    if level == 3 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_THIRD_ABILITY_ID, true) > 0
    endif

    if level == 4 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades___TOWER_FOURTH_ABILITY_ID, true) > 0
    endif
    return false
endfunction
