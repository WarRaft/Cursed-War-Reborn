function Trig_techn_Actions takes nothing returns nothing
    call UnitAddAbility(GetTriggerUnit(), 'A020')
endfunction

function Trig_techn_Cond takes nothing returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'e003' and GetPlayerTechResearched(GetOwningPlayer(GetTriggerUnit()), 'R00M', true)
endfunction

function inivisible___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterEnterRectSimple(t, bj_mapInitialPlayableArea)
    call TriggerAddAction(t, function Trig_techn_Actions)
    call TriggerAddCondition(t, Condition(function Trig_techn_Cond))
endfunction
