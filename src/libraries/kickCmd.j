function kickCmd_action takes nothing returns nothing
    local integer index = S2I(SubStringBJ(GetEventPlayerChatString(), 7, 8))
    local integer targetUser = sc__User_get(index)
    call CustomDefeatBJ(s__User_playerObj[targetUser], "Вы изгнаны из игры!")
endfunction

function kickCmd_conditions takes nothing returns boolean
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local string name = s__User_defaultName[user]

    return name == "loliconshik3"
endfunction

function kickCmd_init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-kick", false)
        call TriggerAddCondition(t, Condition(function kickCmd_conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function kickCmd_action)
endfunction
