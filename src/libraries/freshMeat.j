constant integer freshMeat__SPELL_ID = 'A02K'
constant real freshMeat__PERCENT = .5
constant string freshMeat__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function freshMeat__actions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit kill = GetTriggerUnit()
    local real perc = GetUnitState(kill, UNIT_STATE_MAX_LIFE) * freshMeat__PERCENT
    local effect eff

    set eff = AddSpecialEffectTarget(freshMeat__EFFECT_PATH, caster, "origin")
    call DestroyEffect(eff)
    call addUnitHealth(caster , perc)

endfunction

//============================================
function freshMeat__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), freshMeat__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetKillingUnit()), libGrades___FULL_BELLY_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetKillingUnit())
endfunction

function freshMeat__init takes nothing returns nothing
    call addDeathTrigger(function freshMeat__actions , function freshMeat__conditions)
endfunction
