constant integer daemonUltimate_SPELL_ID = 'A03N'

function daemonUltimate_actions takes nothing returns nothing
    local User user = User.get(getOwnerId(GetTriggerUnit()))

    set user.isUltimateUsed = true
    call UnitRemoveAbility(GetTriggerUnit(), daemonUltimate_SPELL_ID)
endfunction

function daemonUltimate_conditions takes nothing returns boolean
    return GetSpellAbilityId() == daemonUltimate_SPELL_ID
endfunction

function daemonUltimate_init takes nothing returns nothing
    call addFinishCastTrigger(function daemonUltimate_actions , function daemonUltimate_conditions)
    call addCancelCastTrigger(function daemonUltimate_actions , function daemonUltimate_conditions)
endfunction
