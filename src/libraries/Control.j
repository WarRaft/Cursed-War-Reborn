constant integer Control_ATTACK_ID = 'A00T'
constant integer Control_MOVE_ID = 'A00U'
constant integer Control_KEEP_ID = 'A00V'

function Control_attackActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if GetSpellTargetUnit() != null then
            call IssueTargetOrder(dummy, "attack", GetSpellTargetUnit())
        else
            call IssuePointOrder(dummy, "attack", GetSpellTargetX(), GetSpellTargetY())
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function Control_moveActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call IssuePointOrder(dummy, "move", GetSpellTargetX(), GetSpellTargetY())
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function Control_keepActions takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsOfPlayer(g, GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call IssueImmediateOrder(dummy, "holdposition")
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

//===========================================================================
function Control_attackConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control_ATTACK_ID
endfunction

function Control_moveConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control_MOVE_ID
endfunction

function Control_keepConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control_KEEP_ID
endfunction

function Control_init takes nothing returns nothing
    call addCastTrigger(function Control_attackActions , function Control_attackConditions)
    call addCastTrigger(function Control_moveActions , function Control_moveConditions)
    call addCastTrigger(function Control_keepActions , function Control_keepConditions)
endfunction
