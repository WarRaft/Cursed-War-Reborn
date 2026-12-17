function uncontrolCmd___action takes nothing returns nothing
    local group g = GetUnitsSelectedAll(GetTriggerPlayer())
    local unit d = null

    loop
        set d = FirstOfGroup(g)
        exitwhen d == null
        call SetUnitOwner(d, Player(11), true)
        call GroupRemoveUnit(g, d)
    endloop
endfunction

function uncontrolCmd___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-uncontrol", false)
        set i = i + 1
    endloop
    call TriggerAddCondition(t, Condition(function levelCmd__conditions))
    call TriggerAddAction(t, function uncontrolCmd___action)
endfunction
