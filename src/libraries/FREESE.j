function Trig_FREESE_Conditions takes nothing returns boolean
    return GetSpellAbilityId() == 'A01P'
endfunction

function Trig_FREESE_Func001001003 takes nothing returns boolean
    return IsUnitEnemy(GetFilterUnit(), GetOwningPlayer(GetSpellAbilityUnit())) and IsUnitAliveBJ(GetFilterUnit()) and GetUnitTypeId(GetFilterUnit()) != 'h00T'
endfunction

function Trig_FREESE_Func001A takes nothing returns nothing
    local location loc = GetSpellTargetLoc()
    call CreateNUnitsAtLoc(1, 'h00T', GetOwningPlayer(GetSpellAbilityUnit()), loc, AngleBetweenPoints(GetSpellTargetLoc(), GetUnitLoc(GetEnumUnit())))
    call UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', 1.00)
    call UnitAddAbility(bj_lastCreatedUnit, 'A01Q')
    call IssueTargetOrder(bj_lastCreatedUnit, "thunderbolt", GetEnumUnit())
    call RemoveLocation(loc)
endfunction

function Trig_FREESE_Actions takes nothing returns nothing
    local location loc = GetSpellTargetLoc()
    call ForGroupBJ(GetUnitsInRangeOfLocMatching(400.00, loc, Condition(function Trig_FREESE_Func001001003)), function Trig_FREESE_Func001A)
    call RemoveLocation(loc)
endfunction

//===========================================================================
function FREESE___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    call TriggerAddCondition(t, Condition(function Trig_FREESE_Conditions))
    call TriggerAddAction(t, function Trig_FREESE_Actions)
endfunction
