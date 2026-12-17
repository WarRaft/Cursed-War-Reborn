function isTeamDead takes integer team returns boolean
    if team == 1 then
        if isPlayerDead(Player(0)) and isPlayerDead(Player(1)) and isPlayerDead(Player(2)) then
            return true
        endif
    else
        if isPlayerDead(Player(3)) and isPlayerDead(Player(4)) and isPlayerDead(Player(5)) then
            return true
        endif
    endif
    return false
endfunction

function isTeamAlive takes integer team returns boolean
    if team == 1 then
        if isPlayerAlive(Player(0)) or isPlayerAlive(Player(1)) or isPlayerAlive(Player(2)) then
            return true
        endif
    else
        if isPlayerAlive(Player(3)) or isPlayerAlive(Player(4)) or isPlayerAlive(Player(5)) then
            return true
        endif
    endif
    return false
endfunction

function isGameEnd takes nothing returns boolean
    if REJIME == "teams" then
        if isTeamAlive(1) and isTeamDead(2) then
            return true
        elseif isTeamAlive(2) and isTeamDead(1) then
            return true
        endif
    else
        if getAlivePlayersCount() <= 1 then
            return true
        endif
    endif
    return false
endfunction

function libEndGame__actions takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    call TriggerSleepAction(1.)

    if REJIME == "teams" then
        if isTeamAlive(1) then
            call CustomVictoryBJ(Player(0), true, true)
            call CustomVictoryBJ(Player(1), true, true)
            call CustomVictoryBJ(Player(2), true, true)
            call CustomDefeatBJ(Player(3), "Вы проиграли!")
            call CustomDefeatBJ(Player(4), "Вы проиграли!")
            call CustomDefeatBJ(Player(5), "Вы проиграли!")
        else
            call CustomVictoryBJ(Player(3), true, true)
            call CustomVictoryBJ(Player(4), true, true)
            call CustomVictoryBJ(Player(5), true, true)
            call CustomDefeatBJ(Player(0), "Вы проиграли!")
            call CustomDefeatBJ(Player(1), "Вы проиграли!")
            call CustomDefeatBJ(Player(2), "Вы проиграли!")
        endif
    else
        loop
            exitwhen i > 5
            set user = sc__User_get(i)
            if s__User_isBaseAlive(user) then
                call CustomVictoryBJ(s__User_playerObj[user], true, true)
            else
                call CustomDefeatBJ(s__User_playerObj[user], "Вы проиграли!")
            endif
            set i = i + 1
        endloop
    endif
endfunction

function libEndGame__conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return sc__User_isUnitPlayerBase(user, GetTriggerUnit()) and isGameEnd()
endfunction

function libEndGame__leaveConditions takes nothing returns boolean
    return isGameEnd()
endfunction

function libEndGame__init takes nothing returns nothing
    call addDeathTrigger(function libEndGame__actions , function libEndGame__conditions)
    call addLeaveTrigger(function libEndGame__actions , function libEndGame__leaveConditions)
endfunction

function libEndGame_Defeat takes player target returns nothing
    call CustomDefeatBJ(target, "Вы проиграли!")
endfunction

function libEndGame_Victory takes player target returns nothing
    call CustomVictoryBJ(target, true, true)
endfunction
