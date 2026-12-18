function levelCmd_action takes nothing returns nothing
    local User user = User.get(GetPlayerId(GetTriggerPlayer()))
    local integer level = S2I(SubStringBJ(GetEventPlayerChatString(), 8, 10))

    call SetHeroLevel(user.hero, level, true)
endfunction

function levelCmd_conditions takes nothing returns boolean
    local User user = User.get(GetPlayerId(GetTriggerPlayer()))
    local string name = user.defaultName

    return name == "loliconshik3" or name == "sdlvt" or name == "ImNoobTarenas" and getAlivePlayersCount() == 1
endfunction

function levelCmd_init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-level", false)
        set i = i + 1
    endloop
    call TriggerAddCondition(t, Condition(function levelCmd_conditions))
    call TriggerAddAction(t, function levelCmd_action)
endfunction
