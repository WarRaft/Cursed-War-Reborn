function getTeamAlivePlayersCount takes integer team returns integer
    local integer count = 0
    local integer start = 0
    local integer end = 2

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if isPlayerAlive(Player(start)) then
            set count = count + 1
        endif
        set start = start + 1
    endloop

    return count
endfunction

function getPlayerTeam takes integer pid returns integer
    if pid <= 2 then
        return 1
    endif
    return 2
endfunction

function libTeam__playerLeaveAction takes nothing returns nothing
    local player leaver = GetTriggerPlayer()
    local integer team = getPlayerTeam(GetPlayerId(leaver))
    local integer gold = GetPlayerState(leaver, PLAYER_STATE_RESOURCE_GOLD)
    local integer count = getTeamAlivePlayersCount(team)
    local integer start = 0
    local integer end = 2

    local integer goldForPlayer = gold / count

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if not isPlayerDead(Player(start)) then
            call SetPlayerAllianceStateBJ(leaver, Player(start), bj_ALLIANCE_ALLIED_ADVUNITS)
            call AdjustPlayerStateBJ(goldForPlayer, Player(start), PLAYER_STATE_RESOURCE_GOLD)
        endif
        set start = start + 1
    endloop

endfunction

function libTeam__playerLeaveCondition takes nothing returns boolean
    return REJIME == "teams"
endfunction

function libTeam__init takes nothing returns nothing
    call addLeaveTrigger(function libTeam__playerLeaveAction , function libTeam__playerLeaveCondition)
endfunction

function getAlivePlayersCount takes nothing returns integer
    local integer count = 0
    local integer i = 0

    loop
        exitwhen i > 5
        if isPlayerAlive(Player(i)) then
            set count = count + 1
        endif
        set i = i + 1
    endloop

    return count
endfunction

function getFirstAlivePlayer takes nothing returns player
    local integer i = 0

    loop
        exitwhen i > 5
        if isPlayerAlive(Player(i)) then
            return Player(i)
        endif
        set i = i + 1
    endloop
    return null
endfunction

function isPlayerAlive takes player target returns boolean
    local integer user = sc__User_get(GetPlayerId(target))
    return s__User_isAlive(user)
endfunction

function isPlayerDead takes player target returns boolean
    local integer user = sc__User_get(GetPlayerId(target))
    return s__User_isDead(user)
endfunction
