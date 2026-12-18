constant integer speedUp_GRADE_LEVEL = 1
constant integer speedUp_SPELL_ID = 'A04L'
constant integer speedUp_CAST_ID = 'A04M'
constant real speedUp_CHANCE = .15

function speedUp_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()

    call UnitAddAbility(caster, speedUp_CAST_ID)
    call IssueImmediateOrder(caster, "berserk")
    call ShowUnitAbility(caster , speedUp_CAST_ID , false)
    // call UnitRemoveAbility( caster, CAST_ID )

endfunction

function speedUp_conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , speedUp_SPELL_ID) and towerHasAbility(GetEventDamageSource() , speedUp_GRADE_LEVEL) and Chance(speedUp_CHANCE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function speedUp_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function speedUp_actions , function speedUp_conditions)
endfunction
