function levelCmd__action takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer level = S2I(SubStringBJ(GetEventPlayerChatString(), 8, 10))

    call SetHeroLevel(s__User_hero[user], level, true)
endfunction

function levelCmd__conditions takes nothing returns boolean
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local string name = s__User_defaultName[user]

    return name == "loliconshik3" or name == "sdlvt" or name == "ImNoobTarenas" and getAlivePlayersCount() == 1
endfunction

function levelCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-level", false)
        set i = i + 1
    endloop
    call TriggerAddCondition(t, Condition(function levelCmd__conditions))
    call TriggerAddAction(t, function levelCmd__action)
endfunction
