function killCmd_action takes nothing returns nothing
    local integer index = S2I(SubStringBJ(GetEventPlayerChatString(), 7, 8))
    local User targetUser = User.get(index)
    call targetUser.kill()
endfunction

function killCmd_init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-kill", false)
        call TriggerAddCondition(t, Condition(function kickCmd_conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function killCmd_action)
endfunction
