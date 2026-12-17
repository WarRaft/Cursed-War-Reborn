player libStartGame__pickedPlayer
string libStartGame__pickedPlayerName
trigger libStartGame__sgl_settingsTrigger = CreateTrigger()
trigger libStartGame__sgl_setSettingsTrigger = CreateTrigger()
trigger libStartGame__sgl_startGameTrigger = CreateTrigger()
integer array libStartGame__centerBuilds
integer libStartGame__size = 0
location CENTER_POINT
unit CENTER_UNIT
constant string TALENT_DISABLED_STATE = "disabled"
real PICK_TIME = 180.
real INCOME_PERIODIC = 2.00
integer INIT_GOLD_COUNT = 0
integer BANNED_RACES = 0
integer BANNED_TALANTS = 0
string CHOICE_REJIME = "std"
boolean RACE_LIMIT = true
string GAME_TYPE = "prod"
constant real GIFTS_SPAWN_PERIODIC = 45.
constant real SNOWMAN_SPAWN_PERIODIC = 30.
timer timerWinter = null
timer timerSnowman = null
force array s__libStartGame__udg_PlayerGroup
integer array s__Choose
integer array s__playerName
integer array s__playerGoldIcon
integer array s__playerUnitsIcon

//Generated method caller for PickTimerUI.createFrame
function sc__PickTimerUI_createFrame takes string id, real time, integer pos returns integer
    set f__arg_string1 = id
    set f__arg_real1 = time
    set f__arg_integer1 = pos
    call TriggerEvaluate(st__PickTimerUI_createFrame)
    return f__result_integer
endfunction

function initIncome takes nothing returns nothing
    local trigger t = CreateTrigger()
    call libIncome___setupIncomeBuildings()

    call TriggerRegisterTimerEvent(t, INCOME_PERIODIC, true)
    call TriggerAddAction(t, function libIncome___income)

endfunction

//добавить ландшафт
function SetTerrainRectMatching takes rect re, integer terrainType, integer terrainTypeCurrent returns nothing


    local real r = 128.00
    local real x = GetRectMinX(re)
    local real y
    local real maxx = GetRectMaxX(re)
    local real maxy = GetRectMaxY(re)

    loop
        exitwhen x > maxx
        set y = GetRectMinY(re)
        loop
            exitwhen y > maxy
            if terrainTypeCurrent == GetTerrainType(x, y) then
                call SetTerrainType(x, y, terrainType, - 1, 1, 1)
            endif
            set y = y + r
        endloop
        set x = x + r
    endloop


endfunction

function showStatsToPlayer takes integer caster, integer target returns nothing
    if GetLocalPlayer() == Player(caster) then
        call ShowCLayer(s__playerTalent[target])
        call ShowCLayer(s__playerRace[target])
        call ShowCLayer(s__playerName[target])
        call ShowCLayer(s__playerGoldIcon[target])
        call ShowCLayer(s__playerGold[target])
        call ShowCLayer(s__playerUnitsIcon[target])
        call ShowCLayer(s__playerUnits[target])
    endif
endfunction

function showStatsToTeam takes integer team returns nothing
    local integer start = 0
    local integer end = 2

    if team == 2 then
        set start = 3
        set end = 5
    endif

    loop
        exitwhen start > end
        if team == 1 then
            call showStatsToPlayer(start , 0)
            call showStatsToPlayer(start , 1)
            call showStatsToPlayer(start , 2)
        else
            call showStatsToPlayer(start , 3)
            call showStatsToPlayer(start , 4)
            call showStatsToPlayer(start , 5)
        endif
        set start = start + 1
    endloop

endfunction

function libStartGame__mB2S takes boolean var returns string
    if var then
        return "true"
    else
        return "false"
    endif
endfunction

function libStartGame__mS2B takes string var returns boolean
    if var == "true" then
        return true
    else
        return false
    endif
endfunction

function libStartGame__regCenterBuilding takes integer unitId returns nothing
    set libStartGame__centerBuilds[libStartGame__size] = unitId
    set libStartGame__size = libStartGame__size + 1
endfunction

function choosePlayer takes nothing returns string
    local string name = ""
    local string array players
    local integer index = 0

    set players[0] = "|c00FF0303" + GetPlayerName(Player(0)) + "|r"
    set players[1] = "|c000042FF" + GetPlayerName(Player(1)) + "|r"
    set players[2] = "|c001CE6B9" + GetPlayerName(Player(2)) + "|r"
    set players[3] = "|c00540081" + GetPlayerName(Player(3)) + "|r"
    set players[4] = "|c00FFFC01" + GetPlayerName(Player(4)) + "|r"
    set players[5] = "|c00fEBA0E" + GetPlayerName(Player(5)) + "|r"

    loop
        exitwhen index > 5
        set name = GetPlayerName(Player(index))
        if name == "loliconshik3" or name == "sdlvt" or name == "ImNoobTarenas" then
            set libStartGame__pickedPlayer = Player(index)
            return players[index]
        endif
        set index = index + 1
    endloop

    set index = 0
    loop
        exitwhen index > 5
        if players[index] != null and players[index] != "" and GetPlayerSlotState(Player(index)) == PLAYER_SLOT_STATE_PLAYING and GetPlayerController(Player(index)) == MAP_CONTROL_USER then
            set libStartGame__pickedPlayer = Player(index)
            return players[index]
        endif
        set index = index + 1
    endloop

    return ""
endfunction

function displaySettings takes nothing returns nothing
    local string array stringArray
    local integer arrayIndex = 1
    local integer i = 0

    call ClearTextMessages()
    set stringArray[1] = "|cffffcc00Настройки|r"
    set stringArray[2] = "Может вводить лишь " + libStartGame__pickedPlayerName + "."
    set stringArray[3] = "Для ввода используйте символ - , например: -ip 25."
    set stringArray[4] = "    |cffffcc00-ip 1, 99|r - Периодичность инкома (сек) (тек: " + I2S(R2I(INCOME_PERIODIC)) + ")."
    set stringArray[5] = "    |cffffcc00-sg 0, 9999|r - Стандартное кол-во золота (тек: " + I2S(INIT_GOLD_COUNT) + ")."
    set stringArray[6] = "    |cffffcc00-si 0, 99|r - Стандартный инком (тек: " + I2S(INIT_INCOME) + ")."
    set stringArray[7] = "    |cffffcc00-rj ffa, teams, capture|r - Режим игры (тек: " + REJIME + ")."
    set stringArray[8] = "    |cffffcc00-bt 0, 10|r - Лимит забаненных талантов (тек: " + I2S(BANNED_TALANTS) + ")."
    set stringArray[9] = "    |cffffcc00-br 0, 10|r - Лимит забаненных рас (тек: " + I2S(BANNED_RACES) + ")."
    set stringArray[10] = "    |cffffcc00-cr std, rand|r - Режим выбора талантов и рас (тек: " + CHOICE_REJIME + ")."
    set stringArray[11] = "    |cffffcc00-pt 0, 999|r - Время выбора таланта/расы в сек. (0 - безлимит) (тек: " + I2S(R2I(PICK_TIME)) + ")."
    set stringArray[12] = "    |cffffcc00-rl false, true|r - Запрет брать одинаковые расы (тек: " + libStartGame__mB2S(RACE_LIMIT) + ")."
    set stringArray[13] = "    |cffffcc00-tm summer, winter|r - Время года (тек: " + TIME + ")."
    set stringArray[14] = "    |cffffcc00-gt prod, dev|r - Вид игры (тек: " + GAME_TYPE + ")."
    set stringArray[15] = "Для старта игры напишите |cffffcc00-start|r."

    loop
        exitwhen i > 11
        set arrayIndex = 1
        loop
            exitwhen stringArray[arrayIndex] == "" or stringArray[arrayIndex] == null
            call DisplayTimedTextToPlayer(Player(i), 0, 0, 999999999, stringArray[arrayIndex])
            set arrayIndex = arrayIndex + 1
        endloop
        set i = i + 1
    endloop
endfunction

function inputSettings takes nothing returns nothing
    local string s = GetEventPlayerChatString()
    local string sub = SubString(s, 1, 3)
    local string argument7 = SubString(s, 4, 11)
    local string argument6 = SubString(s, 4, 10)
    local string argument5 = SubString(s, 4, 9)
    local string argument4 = SubString(s, 4, 8)
    local string argument3 = SubString(s, 4, 7)
    local integer arg = S2I(argument5)

    if s == "-start" then
        return
    endif

    if sub == "ip" then
        if arg >= 1 and arg <= 99 then
            set INCOME_PERIODIC = arg
        endif
    elseif sub == "sg" then
        if arg >= 0 and arg <= 9999 then
            set INIT_GOLD_COUNT = arg
        endif
    elseif sub == "si" then
        if arg >= 1 and arg <= 99 then
            set INIT_INCOME = arg
        endif
    elseif sub == "bt" then
        if arg >= 0 and arg <= 10 then
            set BANNED_TALANTS = arg
        endif
    elseif sub == "br" then
        if arg >= 0 and arg <= 10 then
            set BANNED_RACES = arg
        endif
    elseif sub == "rj" then
        if argument5 == "teams" then
            set REJIME = argument5
        elseif argument3 == "ffa" then
            set REJIME = argument3
        elseif argument7 == "capture" then
            set REJIME = argument7
        endif
    elseif sub == "cr" then
        if argument3 == "std" then
            set CHOICE_REJIME = argument3
        elseif argument4 == "rand" then
            set CHOICE_REJIME = argument4
        endif
    elseif sub == "pt" then
        if arg >= 0 and arg <= 999 then
            set PICK_TIME = arg
        endif
    elseif sub == "rl" then
        if argument5 == "false" then
            set RACE_LIMIT = libStartGame__mS2B(argument5)
        elseif argument4 == "true" then
            set RACE_LIMIT = libStartGame__mS2B(argument4)
        endif
    elseif sub == "tm" then
        if argument6 == "summer" then
            set TIME = argument6
        elseif argument6 == "winter" then
            set TIME = argument6
        endif
    elseif sub == "gt" then
        if argument4 == "prod" then
            set GAME_TYPE = argument4
        elseif argument3 == "dev" then
            set GAME_TYPE = argument3
        endif
    endif

    call displaySettings()
endfunction

//Зимние нативки
function DecoWinter takes nothing returns nothing
    local real x = GetDestructableX(GetEnumDestructable())
    local real y = GetDestructableY(GetEnumDestructable())

    call RemoveDestructable(GetEnumDestructable())
    call CreateDestructable('WTst', x, y, GetRandomReal(0, 360), 1, GetRandomInt(1, 3))
endfunction

function NewYearGifts takes nothing returns nothing
    local real x = GetRandomReal(GetRectMinX(bj_mapInitialPlayableArea), GetRectMaxX(bj_mapInitialPlayableArea))
    local real y = GetRandomReal(GetRectMinY(bj_mapInitialPlayableArea), GetRectMaxY(bj_mapInitialPlayableArea))
    call GetRandomLocInRect(bj_mapInitialPlayableArea)

    if not IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY) then
        call CreateItem(giftId, x, y)
    else
        call NewYearGifts()
    endif
endfunction

function NewYearSnowman takes nothing returns nothing
    local real x = GetRandomReal(GetRectMinX(bj_mapInitialPlayableArea), GetRectMaxX(bj_mapInitialPlayableArea))
    local real y = GetRandomReal(GetRectMinY(bj_mapInitialPlayableArea), GetRectMaxY(bj_mapInitialPlayableArea))
    call GetRandomLocInRect(bj_mapInitialPlayableArea)

    if not IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY) then
        call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), snowmanId, x, y, 255)
    else
        call NewYearSnowman()
    endif
endfunction

//Конец зимних нативок
function libStartGame__regNewYearBuildings takes nothing returns nothing
    //call regCenterBuilding('n006') // Рудник
    //call regCenterBuilding('n007') // Чистилище
    //call regCenterBuilding('n00C') // Фонтанчик 
    call libStartGame__regCenterBuilding(christmasTreeId) // Ёлка
endfunction

function libStartGame__regBuildings takes nothing returns nothing
    call libStartGame__regCenterBuilding('n006') // Рудник
    call libStartGame__regCenterBuilding('n007') // Чистилище
    call libStartGame__regCenterBuilding('n00C') // Фонтанчик
endfunction

function startGame takes nothing returns nothing
    local integer tlwindow = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer timerui = sc__PickTimerUI_createFrame("PickTimer" , PICK_TIME , s__Vector2_makeFromPoint(.15 , .52))
    local integer index = 0
    local integer i = 0

    if PICK_TIME <= 0 then
        call sc__TimerUI_stop(s__PickTimerUI_timerui[timerui])
        call sc__PickTimerUI_hide(timerui)
    endif

    if TIME != "winter" then
        call libStartGame__regBuildings()
    else
        call libStartGame__regCenterBuilding(christmasTreeId)
    endif

    set CENTER_POINT = GetRectCenter(gg_rct_Center)

    set index = GetRandomInt(0, libStartGame__size - 1)

    set CENTER_UNIT = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), libStartGame__centerBuilds[i], GetLocationX(CENTER_POINT), GetLocationY(CENTER_POINT), 270.)

    call DisableTrigger(libStartGame__sgl_settingsTrigger)
    call DisableTrigger(libStartGame__sgl_startGameTrigger)
    call DisableTrigger(libStartGame__sgl_setSettingsTrigger)
    call ClearTextMessages()
    set index = 0

    call initIncome()
    //call TriggerExecute(FRAME_TRIGGER)

    call s__Signal_connect(s__TimerUI_timeout[s__PickTimerUI_timerui[timerui]], "onPickTimerTimeout")
    call sc__TalentsUI_show(tlwindow)

    set s__libStartGame__udg_PlayerGroup[1] = CreateForce()
    set s__libStartGame__udg_PlayerGroup[2] = CreateForce()

    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(0))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(1))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[1], Player(2))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(3))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(4))
    call ForceAddPlayer(s__libStartGame__udg_PlayerGroup[2], Player(5))

    if REJIME == "teams" or REJIME == "capture" then
        call showStatsToTeam(1)
        call showStatsToTeam(2)
    endif

    if GAME_TYPE == "dev" then
        set index = 0
        loop
            exitwhen i > 32
            if s__TalentsState[i] == TALENT_ON_UPDATE_STATE or s__TalentsState[i] == TALENT_DISABLED_STATE then
                set s__TalentsState[i] = TALENT_ACTIVE_STATE
                call SetCBackDropFrameTexture(s__Choose[i] , "ReplaceableTextures\\CommandButtons\\" + s__TalentsChoosePath[i] , false)
            endif
            set i = i + 1
        endloop
    endif

    loop
        exitwhen index > 5
        call AdjustPlayerStateBJ(INIT_GOLD_COUNT, Player(index), PLAYER_STATE_RESOURCE_GOLD)
        if REJIME == "teams" or REJIME == "capture" then
            call SetForceAllianceStateBJ(s__libStartGame__udg_PlayerGroup[1], s__libStartGame__udg_PlayerGroup[1], bj_ALLIANCE_ALLIED_VISION)
            call SetForceAllianceStateBJ(s__libStartGame__udg_PlayerGroup[2], s__libStartGame__udg_PlayerGroup[2], bj_ALLIANCE_ALLIED_VISION)
        else
            call showStatsToPlayer(index , i)
        endif
        set index = index + 1
    endloop

    if TIME == "winter" then
        call UnitAddAbility(CENTER_UNIT, 'A02L')
        set bj_lastCreatedWeatherEffect = AddWeatherEffect(bj_mapInitialPlayableArea, 'SNls')
        call EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)
        call SetTerrainRectMatching(bj_mapInitialPlayableArea , 'Wgrs' , 'Ygsb')
        call EnumDestructablesInRect(bj_mapInitialPlayableArea, null, function DecoWinter)
        set timerWinter = CreateTimer()
        set timerSnowman = CreateTimer()
        call TimerStart(timerWinter, GIFTS_SPAWN_PERIODIC, true, function NewYearGifts)
        call TimerStart(timerSnowman, SNOWMAN_SPAWN_PERIODIC, true, function NewYearSnowman)
    endif

    call PauseAllUnitsBJ(false)
    set GAME_START = true


endfunction

function libStartGame__init takes nothing returns nothing

    set libStartGame__pickedPlayerName = choosePlayer()
    call PauseAllUnitsBJ(true)


    call TriggerRegisterTimerEvent(libStartGame__sgl_settingsTrigger, 0.01, false)
    call TriggerAddAction(libStartGame__sgl_settingsTrigger, function displaySettings)

    call TriggerRegisterPlayerChatEvent(libStartGame__sgl_startGameTrigger, libStartGame__pickedPlayer, "-start", true)
    call TriggerAddAction(libStartGame__sgl_startGameTrigger, function startGame)

    call TriggerRegisterPlayerChatEvent(libStartGame__sgl_setSettingsTrigger, libStartGame__pickedPlayer, "-", false)
    call TriggerAddAction(libStartGame__sgl_setSettingsTrigger, function inputSettings)

endfunction
