function repickCmd_action takes nothing returns nothing
    local User user = User.get(GetPlayerId(GetTriggerPlayer()))
    local TalentsUI tui = WaitForPlayersUI.getByStrId("TalentsWindow")
    local integer rui = WaitForPlayersUI.getByStrId("RaceWindow")
    local integer wui = WaitForPlayersUI.getByStrId("WaitForPlayersWin")

    set user.prePickedTalentId = ""
    set user.prePickedRaceId = ""

    call WaitForPlayersUI(wui).clearUserPick(user.id)

    if user.isLocalPlayer() then
        call tui.show()
        call RacesUI(rui).hide()
        call WaitForPlayersUI(wui).hide()
    endif
endfunction

function repickCmd_conditions takes nothing returns boolean
    local integer t = WaitForPlayersUI.getByStrId("PickTimer")
    return PickTimerUI(t).timerui.isPeriodic
endfunction

function repickCmd_init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i == 6
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-repick", false)
        call TriggerAddCondition(t, Condition(function repickCmd_conditions))
        set i = i + 1
    endloop
    call TriggerAddAction(t, function repickCmd_action)
endfunction
