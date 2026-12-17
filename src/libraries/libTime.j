integer GAME_TIME = 0
integer libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT = 0
integer timeUI = 0
integer periodicSpellCountUI = 0
integer spellCountUI = 0

function updateTime takes nothing returns nothing
    local integer minutes = GAME_TIME / 60
    local integer seconds = GAME_TIME - minutes * 60

    local string minutesStr = I2S(minutes)
    local string secondsStr = I2S(seconds)

    if minutes < 10 then
        set minutesStr = "0" + minutesStr
    endif

    if seconds < 10 then
        set secondsStr = "0" + secondsStr
    endif

    call s__Text_setText(timeUI, minutesStr + ":" + secondsStr)
    call s__Text_setText(periodicSpellCountUI, I2S(PERIODIC_SPELLS_COUNT))
    call s__Text_setText(spellCountUI, I2S(SPELLS_COUNT))
    //call SetFrameText(TimeFrame, minutesStr+":"+secondsStr)
    //call HideFrame(TimeFrame)
endfunction

function updatePlayersGold takes nothing returns nothing
    local integer i = 0

    loop
        exitwhen i == 6
        call SetFrameText(s__playerGold[i] , "|c00FFFFFF" + I2S(getPlayerGold(i)) + "|r")
        set i = i + 1
    endloop
endfunction

function updatePlayersUnits takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i == 6
        set user = sc__User_get(i)
        call SetFrameText(s__playerUnits[i] , "|c00FFFFFF" + I2S(s__User_getUnitsCount(user)) + "/" + I2S(s__User_maxUnits[user]) + "|r")
        set i = i + 1
    endloop
endfunction

function libTime___onPeriodic takes nothing returns nothing
    local trigger trig = null
    local integer i = 0

    if timeUI == 0 then
        set timeUI = s__Text_make("gameTime" , GetGameUI() , "00:00" , s__Vector2_makeFromPoint(.775 , .575))
        call s__Text_show(timeUI)
        set periodicSpellCountUI = s__Text_make("periodicSpellCount" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.780 , .565))
        call s__Text_show(periodicSpellCountUI)
        set spellCountUI = s__Text_make("spellCount" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.780 , .555))
        call s__Text_show(spellCountUI)
    endif

    set GAME_TIME = GAME_TIME + 1
    call updateTime()
    call updatePlayersGold()
    call updatePlayersUnits()

    loop
        exitwhen i == libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT
        set trig = LoadTriggerHandle(hash, StringHash("libTime"), StringHash("everySecondEvent" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function libTime___init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call TriggerAddAction(t, function libTime___onPeriodic)
    call TriggerRegisterTimerEvent(t, 1.0, true)

endfunction

function onEverySecondEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libTime"), StringHash("everySecondEvent" + I2S(libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT)), t)
    set libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT = libTime___EVERY_SECOND_EVENT_TRIGGERS_COUNT + 1
endfunction
