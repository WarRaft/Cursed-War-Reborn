constant integer ghoulefication__UNIT_ID = 'u009'
constant integer ghoulefication__SPELL_ID = 'A038'
constant string ghoulefication__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function ghoulefication__deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    call ShowUnit(target, false)
    call healUnit(caster , caster , 0.2 , true , false , true)
    set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(caster), ghoulefication__UNIT_ID, x, y, 0.)
    call UnitAddType(bj_lastCreatedUnit, UNIT_TYPE_SUMMONED)
    call instantEffect(ghoulefication__EFFECT_PATH , x , y , 1.)

endfunction

//============================================
function ghoulefication__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), ghoulefication__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___POWER_OF_THE_DAMNED_ID, true) > 1 and isUnitJustUnit(GetTriggerUnit())
endfunction

function ghoulefication__init takes nothing returns nothing
    call addDeathTrigger(function ghoulefication__deathActions , function ghoulefication__deathConditions)
endfunction
