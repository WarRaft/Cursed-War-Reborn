trigger st__StatsUI_getByStrId
constant string StatsUI_UNKNOWN_ICON = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
constant string StatsUI_UNITS_ICON = "ReplaceableTextures\\CommandButtons\\BTNFootman.blp"
constant string StatsUI_KILLS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSteelMelee.blp"
constant string StatsUI_DEATHS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSkeletonWarrior.blp"

function s__StatsUI_isHovered takes integer this_ returns boolean
    return FindCLayerUnderCursor() == Button(s__StatsUI_talentBtn[this_]).frame
endfunction

function s__StatsUI_onHover takes integer this_ returns nothing
    //call error(u.talentId)
endfunction

function s__StatsUI_onPeriodic takes integer this_, real period returns nothing
    local integer i = 0
    local User u

    loop
        exitwhen i == 6
        set u = User.get(i)
        if u.isLocalPlayer() then
            call Text(s__StatsUI_nickname[this_]).setText(u.defaultName)
            if u.isTalentPicked() then
                call Icon(s__StatsUI_talent[this_]).setTexture(getTalentIcon(u.talentId))
            endif
            call Attribute(s__StatsUI_units[this_]).setText(I2S(u.getUnitsCount()) + "/" + I2S(u.maxUnits))
            call Attribute(s__StatsUI_killed[this_]).setText(I2S(u.stats.unitsKilled) + "/" + I2S(u.stats.heroKills))
            call Attribute(s__StatsUI_lost[this_]).setText(I2S(u.stats.unitsDead) + "/" + I2S(u.stats.heroDeaths))
        endif
        set i = i + 1
    endloop
endfunction

function s__StatsUI_onUIInit takes integer this_ returns nothing
    local Vector2 iconSize = Vector2.makeFromPoint(.02, .02)

    set s__StatsUI_talent[this_] = Icon.make("talentIcon", GetGameUI(), StatsUI_UNKNOWN_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
    set s__StatsUI_talentBtn[this_] = Button.make("talentButton", GetGameUI(), StatsUI_UNITS_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
    set s__StatsUI_nickname[this_] = Text.make("NicknameText", GetGameUI(), "whoami", Vector2.makeFromPoint(.016, .52))
    set s__StatsUI_units[this_] = Attribute.make("unitsAttr", "0/36", StatsUI_UNITS_ICON, Vector2.makeFromPoint(.018, .5), Vector2.makeFromPoint(.012, .495), iconSize)
    set s__StatsUI_killed[this_] = Attribute.make("killedAttr", "0/0", StatsUI_KILLS_ICON, Vector2.makeFromPoint(.018, .485), Vector2.makeFromPoint(.012, .48), iconSize)
    set s__StatsUI_lost[this_] = Attribute.make("lostAttr", "0/0", StatsUI_DEATHS_ICON, Vector2.makeFromPoint(.018, .47), Vector2.makeFromPoint(.012, .465), iconSize)
endfunction

function s__StatsUI_show takes integer this_ returns nothing
    call Icon(s__StatsUI_talent[this_]).show()
    call Button(s__StatsUI_talentBtn[this_]).show()
    call Text(s__StatsUI_nickname[this_]).show()
    call Attribute(s__StatsUI_units[this_]).show()
    call Attribute(s__StatsUI_killed[this_]).show()
    call Attribute(s__StatsUI_lost[this_]).show()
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
    local User user = User.get(userId)
    local Race raceObj = 0

    if not user.isRacePicked() then
        if raceId == RANDOM_RACE_ID then
            set raceId = s__RaceId[GetRandomInt(0, AVAILABLE_RACES - 1)]
            call playerAddGold(user.playerObj , RANDOM_RACE_GOLD)
        endif
        set raceObj = Race.get(raceId)

        set user.raceId = raceId
        set user.currentUnit = raceObj.unitId
        if user.hasZombieApocalypsis() then
            set user.currentUnit = ZOMBIE_APOCALYPSIS_UNIT_ID
        endif

        set RaceMethods_currentUserId = userId
        call setPlayerRaceIcon(userId , getRaceIcon(raceId))
        call RaceMethods_createBuildings(userId , raceId)
        if user.canSpawnUnits then
            call startSpawn(user.base , user.barrack)
        endif
        call ExecuteFunc("RaceMethods_" + raceId)
        set RaceMethods_currentUserId = - 1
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
    local User user = User.get(userId)

    if user.isTalentPicked() then
        return
    endif

    if talentId == RANDOM_TALENT_ID then
        set talentId = getRandomTalent()
        call playerAddGold(user.playerObj , RANDOM_TALENT_GOLD)
    endif

    if talentId == AQUA_ID and GetPlayerName(user.playerObj) == "Sinamaru" then
        call SetPlayerName(user.playerObj, "Фута-демон")
    endif

    set user.talentId = talentId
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
    local User u

    loop
        exitwhen i == 6
        set u = User.get(i)
        if u.isActive() then
            if not u.isTalentPrePicked() then
                call pickTalent(i , RANDOM_TALENT_ID)
            else
                call pickTalent(i , u.prePickedTalentId)
            endif

            if not u.isRacePrePicked() then
                call pickRace(i , RANDOM_RACE_ID)
            else
                call pickRace(i , u.prePickedRaceId)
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
    local User u
    loop
        exitwhen i == 6
        set u = User.get(i)
        if u.isLocalPlayer() then
            call Text(s__StatsUI_nickname[this_]).setText(u.defaultName)
            if u.isTalentPicked() then
                call Icon(s__StatsUI_talent[this_]).setTexture(getTalentIcon(u.talentId))
            endif
            call Attribute(s__StatsUI_units[this_]).setText(I2S(u.getUnitsCount()) + "/" + I2S(u.maxUnits))
            call Attribute(s__StatsUI_killed[this_]).setText(I2S(u.stats.unitsKilled) + "/" + I2S(u.stats.heroKills))
            call Attribute(s__StatsUI_lost[this_]).setText(I2S(u.stats.unitsDead) + "/" + I2S(u.stats.heroDeaths))
        endif
        set i = i + 1
    endloop
    return true
endfunction

function sa__StatsUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    local Vector2 iconSize = Vector2.makeFromPoint(.02, .02)
    set s__StatsUI_talent[this_] = Icon.make("talentIcon", GetGameUI(), StatsUI_UNKNOWN_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
    set s__StatsUI_talentBtn[this_] = Button.make("talentButton", GetGameUI(), StatsUI_UNITS_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
    set s__StatsUI_nickname[this_] = Text.make("NicknameText", GetGameUI(), "whoami", Vector2.makeFromPoint(.016, .52))
    set s__StatsUI_units[this_] = Attribute.make("unitsAttr", "0/36", StatsUI_UNITS_ICON, Vector2.makeFromPoint(.018, .5), Vector2.makeFromPoint(.012, .495), iconSize)
    set s__StatsUI_killed[this_] = Attribute.make("killedAttr", "0/0", StatsUI_KILLS_ICON, Vector2.makeFromPoint(.018, .485), Vector2.makeFromPoint(.012, .48), iconSize)
    set s__StatsUI_lost[this_] = Attribute.make("lostAttr", "0/0", StatsUI_DEATHS_ICON, Vector2.makeFromPoint(.018, .47), Vector2.makeFromPoint(.012, .465), iconSize)
    return true
endfunction

function sa__StatsUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call Icon(s__StatsUI_talent[this_]).show()
    call Button(s__StatsUI_talentBtn[this_]).show()
    call Text(s__StatsUI_nickname[this_]).show()
    call Attribute(s__StatsUI_units[this_]).show()
    call Attribute(s__StatsUI_killed[this_]).show()
    call Attribute(s__StatsUI_lost[this_]).show()
    return true
endfunction

function sa__StatsUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = FindCLayerUnderCursor() == Button(s__StatsUI_talentBtn[this_]).frame
    return true
endfunction
