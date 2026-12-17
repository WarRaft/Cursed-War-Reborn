constant integer daemonUltimate___SPELL_ID = 'A03N'

function daemonUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), daemonUltimate___SPELL_ID)
endfunction

function daemonUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == daemonUltimate___SPELL_ID
endfunction

function daemonUltimate___init takes nothing returns nothing
    call addFinishCastTrigger(function daemonUltimate___actions , function daemonUltimate___conditions)
    call addCancelCastTrigger(function daemonUltimate___actions , function daemonUltimate___conditions)
endfunction
