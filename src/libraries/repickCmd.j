//Generated method caller for WaitForPlayersUI.clearUserPick
function sc__WaitForPlayersUI_clearUserPick takes integer this_, integer uid returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = uid
    call TriggerEvaluate(st__WaitForPlayersUI_clearUserPick)
endfunction

function repickCmd__action takes nothing returns nothing
    local integer user = sc__User_get(GetPlayerId(GetTriggerPlayer()))
    local integer tui = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer rui = sc__WaitForPlayersUI_getByStrId("RaceWindow")
    local integer wui = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")

    set s__User_prePickedTalentId[user] = ""
    set s__User_prePickedRaceId[user] = ""

    call sc__WaitForPlayersUI_clearUserPick(wui, s__User_id[user])

    if s__User_isLocalPlayer(user) then
        call sc__TalentsUI_show(tui)
        call sc__RacesUI_hide(rui)
        call sc__WaitForPlayersUI_hide(wui)
    endif
endfunction

function repickCmd__conditions takes nothing returns boolean
    local integer t = sc__WaitForPlayersUI_getByStrId("PickTimer")
    return s__uiElement_isPeriodic[s__PickTimerUI_timerui[t]]
endfunction

function repickCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i == 6
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-repick", false)
        call TriggerAddCondition(t, Condition(function repickCmd__conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function repickCmd__action)
endfunction
