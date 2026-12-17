trigger st__StatsUI_getByStrId
constant string StatsUI___UNKNOWN_ICON = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
constant string StatsUI___UNITS_ICON = "ReplaceableTextures\\CommandButtons\\BTNFootman.blp"
constant string StatsUI___KILLS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSteelMelee.blp"
constant string StatsUI___DEATHS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSkeletonWarrior.blp"

function s__StatsUI_isHovered takes integer this_ returns boolean
    return FindCLayerUnderCursor() == s__Button_frame[s__StatsUI_talentBtn[this_]]
endfunction

function s__StatsUI_onHover takes integer this_ returns nothing
    //call error(u.talentId)
endfunction

function s__StatsUI_onPeriodic takes integer this_, real period returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isLocalPlayer(u) then
            call s__Text_setText(s__StatsUI_nickname[this_], s__User_defaultName[u])
            if sc__User_isTalentPicked(u) then
                call s__Icon_setTexture(s__StatsUI_talent[this_], getTalentIcon(s__User_talentId[u]))
            endif
            call s__Attribute_setText(s__StatsUI_units[this_], I2S(s__User_getUnitsCount(u)) + "/" + I2S(s__User_maxUnits[u]))
            call s__Attribute_setText(s__StatsUI_killed[this_], I2S(s__Stats_unitsKilled[s__User_stats[u]]) + "/" + I2S(s__Stats_heroKills[s__User_stats[u]]))
            call s__Attribute_setText(s__StatsUI_lost[this_], I2S(s__Stats_unitsDead[s__User_stats[u]]) + "/" + I2S(s__Stats_heroDeaths[s__User_stats[u]]))
        endif
        set i = i + 1
    endloop
endfunction

function s__StatsUI_onUIInit takes integer this_ returns nothing
    local integer iconSize = s__Vector2_makeFromPoint(.02 , .02)

    set s__StatsUI_talent[this_] = s__Icon_make("talentIcon" , GetGameUI() , StatsUI___UNKNOWN_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_talentBtn[this_] = s__Button_make("talentButton" , GetGameUI() , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_nickname[this_] = s__Text_make("NicknameText" , GetGameUI() , "whoami" , s__Vector2_makeFromPoint(.016 , .52))
    set s__StatsUI_units[this_] = s__Attribute_make("unitsAttr" , "0/36" , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.018 , .5) , s__Vector2_makeFromPoint(.012 , .495) , iconSize)
    set s__StatsUI_killed[this_] = s__Attribute_make("killedAttr" , "0/0" , StatsUI___KILLS_ICON , s__Vector2_makeFromPoint(.018 , .485) , s__Vector2_makeFromPoint(.012 , .48) , iconSize)
    set s__StatsUI_lost[this_] = s__Attribute_make("lostAttr" , "0/0" , StatsUI___DEATHS_ICON , s__Vector2_makeFromPoint(.018 , .47) , s__Vector2_makeFromPoint(.012 , .465) , iconSize)
endfunction

function s__StatsUI_show takes integer this_ returns nothing
    call s__Icon_show(s__StatsUI_talent[this_])
    call s__Button_show(s__StatsUI_talentBtn[this_])
    call s__Text_show(s__StatsUI_nickname[this_])
    call s__Attribute_show(s__StatsUI_units[this_])
    call s__Attribute_show(s__StatsUI_killed[this_])
    call s__Attribute_show(s__StatsUI_lost[this_])
endfunction

constant integer AVAILABLE_RACES = 5
constant integer ZOMBIE_APOCALYPSIS_UNIT_ID = 'n00W'

//Generated method caller for StatsUI.show
function sc__StatsUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[44])
endfunction

function setPlayerRaceIcon takes integer id, string path returns nothing
    call SetCBackDropFrameTexture(s__playerRace[id] , path , false)
endfunction

function pickRace takes integer userId, string raceId returns nothing
    local integer user = sc__User_get(userId)
    local integer raceObj = 0

    if not s__User_isRacePicked(user) then
        if raceId == RANDOM_RACE_ID then
            set raceId = s__RaceId[GetRandomInt(0, AVAILABLE_RACES - 1)]
            call playerAddGold(s__User_playerObj[user] , RANDOM_RACE_GOLD)
        endif
        set raceObj = s__Race_get(raceId)

        set s__User_raceId[user] = raceId
        set s__User_currentUnit[user] = s__Race_unitId[raceObj]
        if s__User_hasZombieApocalypsis(user) then
            set s__User_currentUnit[user] = ZOMBIE_APOCALYPSIS_UNIT_ID
        endif

        set RaceMethods___currentUserId = userId
        call setPlayerRaceIcon(userId , getRaceIcon(raceId))
        call RaceMethods___createBuildings(userId , raceId)
        if s__User_canSpawnUnits[user] then
            call startSpawn(s__User_base[user] , s__User_barrack[user])
        endif
        call ExecuteFunc("RaceMethods_" + raceId)
        set RaceMethods___currentUserId = - 1
    endif

endfunction 

function getRandomTalent takes nothing returns string
    local string array availableTalents
    local integer index = 0
    local integer i = 0
    local string state
    local string id

    loop
        set state = s__TalentsState[i]
        set id = s__TalentsId[i]
        exitwhen id == EMPTY_ID

        if state == TALENT_ACTIVE_STATE then
            set availableTalents[index] = id
            set index = index + 1
        endif

        set i = i + 1
    endloop

    return availableTalents[GetRandomInt(0, index - 1)]
endfunction

function pickTalent takes integer userId, string talentId returns nothing
    local integer user = sc__User_get(userId)

    if sc__User_isTalentPicked(user) then
        return
    endif

    if talentId == RANDOM_TALENT_ID then
        set talentId = getRandomTalent()
        call playerAddGold(s__User_playerObj[user] , RANDOM_TALENT_GOLD)
    endif

    if talentId == AQUA_ID and GetPlayerName(s__User_playerObj[user]) == "Sinamaru" then
        call SetPlayerName(s__User_playerObj[user], "Фута-демон")
    endif

    set s__User_talentId[user] = talentId
    set currentUserId = userId
    call setPlayerTalentIcon(userId , getTalentIcon(talentId))
    //call ExecuteFunc("TalentMethods_" + talentId)
    call ExecuteFunc(talentId + "_start")
    set currentUserId = - 1
endfunction 

function onAllPlayersPicked takes nothing returns nothing
    local integer tlwindow = sc__WaitForPlayersUI_getByStrId("TalentsWindow")
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwindow = sc__WaitForPlayersUI_getByStrId("RaceWindow")
    local integer picktimer = sc__WaitForPlayersUI_getByStrId("PickTimer")
    local integer stats = sc__WaitForPlayersUI_getByStrId("Stats")

    call sc__TimerUI_stop(s__PickTimerUI_timerui[picktimer])
    set s__uiElement_isPeriodic[wfwin] = false
    call sc__TalentsUI_hide(tlwindow)
    call sc__RacesUI_hide(rcwindow)
    call sc__PickTimerUI_hide(picktimer)
    call sc__WaitForPlayersUI_hide(wfwin)
    call sc__StatsUI_show(stats)
endfunction

function onPickTimerTimeout takes nothing returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call pickTalent(i , RANDOM_TALENT_ID)
            else
                call pickTalent(i , s__User_prePickedTalentId[u])
            endif

            if not s__User_isRacePrePicked(u) then
                call pickRace(i , RANDOM_RACE_ID)
            else
                call pickRace(i , s__User_prePickedRaceId[u])
            endif
        endif
        set i = i + 1
    endloop

    call onAllPlayersPicked()
endfunction

//Generated method caller for StatsUI.isHovered
function sc__StatsUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[44])
    return f__result_boolean
endfunction

//Generated method caller for StatsUI.onHover
function sc__StatsUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[44])
endfunction

//Generated method caller for StatsUI.onPeriodic
function sc__StatsUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[44])
endfunction

//Generated method caller for StatsUI.onUIInit
function sc__StatsUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[44])
endfunction

//Generated allocator of StatsUI
function s__StatsUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 44

    set s__uiElement_isPeriodic[this_] = true
    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

function s__StatsUI_make takes string id returns integer
    local integer obj = s__StatsUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__StatsUI_onInit takes nothing returns nothing
    call s__StatsUI_make("Stats")
endfunction

function sa__StatsUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    local integer u
    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isLocalPlayer(u) then
            call s__Text_setText(s__StatsUI_nickname[this_], s__User_defaultName[u])
            if sc__User_isTalentPicked(u) then
                call s__Icon_setTexture(s__StatsUI_talent[this_], getTalentIcon(s__User_talentId[u]))
            endif
            call s__Attribute_setText(s__StatsUI_units[this_], I2S(s__User_getUnitsCount(u)) + "/" + I2S(s__User_maxUnits[u]))
            call s__Attribute_setText(s__StatsUI_killed[this_], I2S(s__Stats_unitsKilled[s__User_stats[u]]) + "/" + I2S(s__Stats_heroKills[s__User_stats[u]]))
            call s__Attribute_setText(s__StatsUI_lost[this_], I2S(s__Stats_unitsDead[s__User_stats[u]]) + "/" + I2S(s__Stats_heroDeaths[s__User_stats[u]]))
        endif
        set i = i + 1
    endloop
    return true
endfunction

function sa__StatsUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer iconSize = s__Vector2_makeFromPoint(.02 , .02)
    set s__StatsUI_talent[this_] = s__Icon_make("talentIcon" , GetGameUI() , StatsUI___UNKNOWN_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_talentBtn[this_] = s__Button_make("talentButton" , GetGameUI() , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.01 , .515) , iconSize)
    set s__StatsUI_nickname[this_] = s__Text_make("NicknameText" , GetGameUI() , "whoami" , s__Vector2_makeFromPoint(.016 , .52))
    set s__StatsUI_units[this_] = s__Attribute_make("unitsAttr" , "0/36" , StatsUI___UNITS_ICON , s__Vector2_makeFromPoint(.018 , .5) , s__Vector2_makeFromPoint(.012 , .495) , iconSize)
    set s__StatsUI_killed[this_] = s__Attribute_make("killedAttr" , "0/0" , StatsUI___KILLS_ICON , s__Vector2_makeFromPoint(.018 , .485) , s__Vector2_makeFromPoint(.012 , .48) , iconSize)
    set s__StatsUI_lost[this_] = s__Attribute_make("lostAttr" , "0/0" , StatsUI___DEATHS_ICON , s__Vector2_makeFromPoint(.018 , .47) , s__Vector2_makeFromPoint(.012 , .465) , iconSize)
    return true
endfunction

function sa__StatsUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Icon_show(s__StatsUI_talent[this_])
    call s__Button_show(s__StatsUI_talentBtn[this_])
    call s__Text_show(s__StatsUI_nickname[this_])
    call s__Attribute_show(s__StatsUI_units[this_])
    call s__Attribute_show(s__StatsUI_killed[this_])
    call s__Attribute_show(s__StatsUI_lost[this_])
    return true
endfunction

function sa__StatsUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = FindCLayerUnderCursor() == s__Button_frame[s__StatsUI_talentBtn[this_]]
    return true
endfunction
