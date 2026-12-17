constant integer trollRegen___SPELL_ID = 'A05B'
constant real trollRegen___HEAL = 100.
constant real trollRegen___COOLDOWN_TIME = 5

function trollRegen___actions takes nothing returns nothing
    local unit caster = GetKillingUnit()

    call healUnit(caster , caster , trollRegen___HEAL , false , false , true)
    call StartUnitAbilityCooldown(caster , trollRegen___SPELL_ID , trollRegen___COOLDOWN_TIME)

endfunction

//============================================
function trollRegen___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), trollRegen___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___HEAD_HUNTER_GRADE_ID, true) > 1 and not IsUnitAbilityOnCooldown(GetKillingUnit() , trollRegen___SPELL_ID) and not isUnitAlly(GetKillingUnit() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function trollRegen___init takes nothing returns nothing
    call addDeathTrigger(function trollRegen___actions , function trollRegen___conditions)
endfunction
