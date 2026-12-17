constant integer spiritOwl___UNIT_ID = 'n012'
constant integer spiritOwl___SPELL_ID = 'A057'
constant real spiritOwl___CHANCE = .4
constant real spiritOwl___TIME = 15.
constant string spiritOwl___EFFECT_PATH = ""

function spiritOwl___deathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)


    call summonUnit(GetOwningPlayer(target) , spiritOwl___UNIT_ID , x , y , 270. , spiritOwl___TIME)
    call instantEffect(spiritOwl___EFFECT_PATH , x , y , 1.)

endfunction

//============================================
function spiritOwl___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spiritOwl___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___HUNTRESS_GRADE_ID, true) > 2 and Chance(spiritOwl___CHANCE)
endfunction

function spiritOwl___init takes nothing returns nothing
    call addDeathTrigger(function spiritOwl___deathActions , function spiritOwl___deathConditions)
endfunction
