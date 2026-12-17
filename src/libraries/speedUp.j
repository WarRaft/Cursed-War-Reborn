constant integer speedUp__GRADE_LEVEL = 1
constant integer speedUp__SPELL_ID = 'A04L'
constant integer speedUp__CAST_ID = 'A04M'
constant real speedUp__CHANCE = .15

function speedUp__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()

    call UnitAddAbility(caster, speedUp__CAST_ID)
    call IssueImmediateOrder(caster, "berserk")
    call ShowUnitAbility(caster , speedUp__CAST_ID , false)
    // call UnitRemoveAbility( caster, CAST_ID )

endfunction

function speedUp__conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , speedUp__SPELL_ID) and towerHasAbility(GetEventDamageSource() , speedUp__GRADE_LEVEL) and Chance(speedUp__CHANCE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function speedUp__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function speedUp__actions , function speedUp__conditions)
endfunction
