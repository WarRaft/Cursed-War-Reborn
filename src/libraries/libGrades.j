constant real libGrades_ARMY_ROTATION_PERIODIC_BUFF = 1.
constant integer libGrades_GOLD_DIGGER_ID = 'R007'
constant integer libGrades_ARMY_ROTATION_ID = 'R00D'
constant integer libGrades_ALIANCE_RECRUTION_ID = 'R005'
constant integer libGrades_ALIANCE_SNIPER_ID = 'R006'
constant integer libGrades_POWER_OF_THE_DAMNED_ID = 'R002'
constant integer libGrades_NECROMANCER_INITIATION_ID = 'R00I'
constant integer libGrades_DOOMGUARD_GRADE_ID = 'R00U'
constant integer libGrades_LORD_GRADE_ID = 'R00X'
constant integer libGrades_WARLOCK_GRADE_ID = 'R00W'
constant integer libGrades_HELLDOG_GRADE_ID = 'R00Y'
constant integer libGrades_FULL_BELLY_ID = 'R00J'
constant integer libGrades_HEALER_INITIATION_ID = 'R004'
constant integer libGrades_HEROIZM_ID = 'R00Q'
constant integer libGrades_ORC_POWER_ID = 'R008'
constant integer libGrades_HUNTRESS_GRADE_ID = 'R00L'
constant integer libGrades_HEAD_HUNTER_GRADE_ID = 'R009'
constant integer libGrades_ORC_TOWER_GUN_ID = 'R00Z'
constant integer libGrades_TOWER_FIRST_ABILITY_ID = 'R00S'
constant integer libGrades_TOWER_SECOND_ABILITY_ID = 'R00K'
constant integer libGrades_TOWER_THIRD_ABILITY_ID = 'R00R'
constant integer libGrades_TOWER_FOURTH_ABILITY_ID = 'R00E'

function libGrades_onFinish takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer tech = GetResearched()

    if tech == libGrades_ARMY_ROTATION_ID then
        call sc__User_decreaseSpawnTime(user, libGrades_ARMY_ROTATION_PERIODIC_BUFF)
        if sc__User_hasHolodomor(user) then
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 2
        else
            set s__User_maxUnits[user] = s__User_maxUnits[user] + 6
        endif
    endif

    if tech == libGrades_TOWER_SECOND_ABILITY_ID then

        call SetPlayerTechResearched(GetTriggerPlayer(), libGrades_ORC_TOWER_GUN_ID, 1)

    endif

    if tech == libGrades_HEROIZM_ID then
        //call SetHeroLevel(hero[userId], GetHeroLevel(hero[userId]) + 2, true)
        //set HEROIZM_BLOCK_RES_TIME_LEVEL[userId] = GetHeroLevel(hero[userId])
        call SetHeroLevel(s__User_hero[user], GetHeroLevel(s__User_hero[user]) + 2, true)
        set s__User_heroLevelAtHeroizmStart[user] = GetHeroLevel(s__User_hero[user])
    endif

endfunction

function libGrades_init takes nothing returns nothing
    local trigger finish = CreateTrigger()

    call TriggerRegisterAnyUnitEventBJ(finish, EVENT_PLAYER_UNIT_RESEARCH_FINISH)
    call TriggerAddAction(finish, function libGrades_onFinish)

endfunction

function getAlianceRecrutionLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_ALIANCE_RECRUTION_ID, true)
endfunction

function getAlianceSniperLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_ALIANCE_SNIPER_ID, true)
endfunction

function getArmyRotationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_ARMY_ROTATION_ID, true)
endfunction

function getDemonDoomGuard takes player target returns integer
    return GetPlayerTechCount(target, libGrades_DOOMGUARD_GRADE_ID, true)
endfunction

function getDemonLord takes player target returns integer
    return GetPlayerTechCount(target, libGrades_LORD_GRADE_ID, true)
endfunction

function getGoldDiggerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_GOLD_DIGGER_ID, true)
endfunction

function getHealerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_HEALER_INITIATION_ID, true)
endfunction

function getHellDog takes player target returns integer
    return GetPlayerTechCount(target, libGrades_HELLDOG_GRADE_ID, true)
endfunction

function getHordeHeadHunter takes player target returns integer
    return GetPlayerTechCount(target, libGrades_HEAD_HUNTER_GRADE_ID, true)
endfunction

function getHuntress takes player target returns integer
    return GetPlayerTechCount(target, libGrades_HUNTRESS_GRADE_ID, true)
endfunction

function getNecromancerInitiationLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_NECROMANCER_INITIATION_ID, true)
endfunction

function getOrcPowerLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_ORC_POWER_ID, true)
endfunction

function getPlayerTechLevel takes player target, integer techId returns integer
    return GetPlayerTechCount(target, techId, true)
endfunction

function getUndeadFullBelly takes player target returns integer
    return GetPlayerTechCount(target, libGrades_FULL_BELLY_ID, true)
endfunction

function getUndeadPowerOfTheDamnedLevel takes player target returns integer
    return GetPlayerTechCount(target, libGrades_POWER_OF_THE_DAMNED_ID, true)
endfunction

function getWarlock takes player target returns integer
    return GetPlayerTechCount(target, libGrades_WARLOCK_GRADE_ID, true)
endfunction

function towerHasAbility takes unit target, integer level returns boolean
    if level == 1 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades_TOWER_FIRST_ABILITY_ID, true) > 0
    endif

    if level == 2 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades_TOWER_SECOND_ABILITY_ID, true) > 0
    endif

    if level == 3 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades_TOWER_THIRD_ABILITY_ID, true) > 0
    endif

    if level == 4 then
        return GetPlayerTechCount(GetOwningPlayer(target), libGrades_TOWER_FOURTH_ABILITY_ID, true) > 0
    endif
    return false
endfunction
