constant real CAPITALIST_WAIT_TIME_MEDIUM = 900.
constant real CAPITALIST_WAIT_TIME_END = 1800.

function capitalist__onCapitalistTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , CAPITALIST_GOLD_END)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist__onCapitalistMediumTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , CAPITALIST_GOLD_MEDIUM)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist__init takes nothing returns nothing
    call addTimeTrigger(function capitalist__onCapitalistTimeAction , null , CAPITALIST_WAIT_TIME_END)
    call addTimeTrigger(function capitalist__onCapitalistMediumTimeAction , null , CAPITALIST_WAIT_TIME_MEDIUM)
endfunction

function capitalist_start takes nothing returns nothing
    call AdjustPlayerStateBJ(CAPITALIST_GOLD_START, Player(currentUserId), PLAYER_STATE_RESOURCE_GOLD)
endfunction
