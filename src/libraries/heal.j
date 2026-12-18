constant integer heal_SPELL_ID = 'A000'
constant real heal_HEAL = 100.

function heal_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit target = GetSpellTargetUnit()

    call healUnit(caster , target , heal_HEAL , false , false , true)
    //call CastAbilityTargetSelf('Aprg', caster, 1)
    call TriggerSleepAction(1.0)
    call IssueImmediateOrder(caster, "stop")

endfunction

function heal_conditions takes nothing returns boolean
    return GetSpellAbilityId() == heal_SPELL_ID
endfunction

function heal_init takes nothing returns nothing
    call addCastTrigger(function heal_actions , function heal_conditions)
endfunction
