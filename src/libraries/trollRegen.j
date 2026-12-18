constant integer trollRegen_SPELL_ID = 'A05B'
constant real trollRegen_HEAL = 100.
constant real trollRegen_COOLDOWN_TIME = 5

function trollRegen_actions takes nothing returns nothing
    local unit caster = GetKillingUnit()

    call healUnit(caster , caster , trollRegen_HEAL , false , false , true)
    call StartUnitAbilityCooldown(caster , trollRegen_SPELL_ID , trollRegen_COOLDOWN_TIME)

endfunction

//============================================
function trollRegen_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), trollRegen_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades_HEAD_HUNTER_GRADE_ID, true) > 1 and not IsUnitAbilityOnCooldown(GetKillingUnit() , trollRegen_SPELL_ID) and not isUnitAlly(GetKillingUnit() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function trollRegen_init takes nothing returns nothing
    call addDeathTrigger(function trollRegen_actions , function trollRegen_conditions)
endfunction
