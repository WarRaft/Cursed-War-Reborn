constant integer freshMeat_SPELL_ID = 'A02K'
constant real freshMeat_PERCENT = .5
constant string freshMeat_EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function freshMeat_actions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit kill = GetTriggerUnit()
    local real perc = GetUnitState(kill, UNIT_STATE_MAX_LIFE) * freshMeat_PERCENT
    local effect eff

    set eff = AddSpecialEffectTarget(freshMeat_EFFECT_PATH, caster, "origin")
    call DestroyEffect(eff)
    call addUnitHealth(caster , perc)

endfunction

//============================================
function freshMeat_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), freshMeat_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades_FULL_BELLY_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetKillingUnit())
endfunction

function freshMeat_init takes nothing returns nothing
    call addDeathTrigger(function freshMeat_actions , function freshMeat_conditions)
endfunction
