constant integer Control__ATTACK_ID = 'A00T'
constant integer Control__MOVE_ID = 'A00U'
constant integer Control__KEEP_ID = 'A00V'

function Control__attackActions takes nothing returns nothing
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

function Control__moveActions takes nothing returns nothing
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

function Control__keepActions takes nothing returns nothing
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
function Control__attackConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__ATTACK_ID
endfunction

function Control__moveConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__MOVE_ID
endfunction

function Control__keepConditions takes nothing returns boolean
    return GetSpellAbilityId() == Control__KEEP_ID
endfunction

function Control__init takes nothing returns nothing
    call addCastTrigger(function Control__attackActions , function Control__attackConditions)
    call addCastTrigger(function Control__moveActions , function Control__moveConditions)
    call addCastTrigger(function Control__keepActions , function Control__keepConditions)
endfunction
