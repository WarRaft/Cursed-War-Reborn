constant integer spiritOwl_UNIT_ID = 'n012'
constant integer spiritOwl_SPELL_ID = 'A057'
constant real spiritOwl_CHANCE = .4
constant real spiritOwl_TIME = 15.
constant string spiritOwl_EFFECT_PATH = ""

function spiritOwl_deathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)


    call summonUnit(GetOwningPlayer(target) , spiritOwl_UNIT_ID , x , y , 270. , spiritOwl_TIME)
    call instantEffect(spiritOwl_EFFECT_PATH , x , y , 1.)

endfunction

//============================================
function spiritOwl_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spiritOwl_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades_HUNTRESS_GRADE_ID, true) > 2 and Chance(spiritOwl_CHANCE)
endfunction

function spiritOwl_init takes nothing returns nothing
    call addDeathTrigger(function spiritOwl_deathActions , function spiritOwl_deathConditions)
endfunction
