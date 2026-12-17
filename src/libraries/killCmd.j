function killCmd__action takes nothing returns nothing
    local integer index = S2I(SubStringBJ(GetEventPlayerChatString(), 7, 8))
    local integer targetUser = sc__User_get(index)
    call s__User_kill(targetUser)
endfunction

function killCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-kill", false)
        call TriggerAddCondition(t, Condition(function kickCmd__conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function killCmd__action)
endfunction
