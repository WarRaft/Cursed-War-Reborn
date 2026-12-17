constant integer heal___SPELL_ID = 'A000'
constant real heal___HEAL = 100.

function heal___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit target = GetSpellTargetUnit()

    call healUnit(caster , target , heal___HEAL , false , false , true)
    //call CastAbilityTargetSelf('Aprg', caster, 1)
    call TriggerSleepAction(1.0)
    call IssueImmediateOrder(caster, "stop")

endfunction

function heal___conditions takes nothing returns boolean
    return GetSpellAbilityId() == heal___SPELL_ID
endfunction

function heal___init takes nothing returns nothing
    call addCastTrigger(function heal___actions , function heal___conditions)
endfunction
