constant string StatsUI_UNKNOWN_ICON = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
constant string StatsUI_UNITS_ICON = "ReplaceableTextures\\CommandButtons\\BTNFootman.blp"
constant string StatsUI_KILLS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSteelMelee.blp"
constant string StatsUI_DEATHS_ICON = "ReplaceableTextures\\CommandButtons\\BTNSkeletonWarrior.blp"

constant integer AVAILABLE_RACES = 5
constant integer ZOMBIE_APOCALYPSIS_UNIT_ID = 'n00W'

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
    local TalentsUI tlwindow = WaitForPlayersUI.getByStrId("TalentsWindow")
    local integer wfwin = WaitForPlayersUI.getByStrId("WaitForPlayersWin")
    local integer rcwindow = WaitForPlayersUI.getByStrId("RaceWindow")
    local integer picktimer = WaitForPlayersUI.getByStrId("PickTimer")
    local integer stats = WaitForPlayersUI.getByStrId("Stats")

    call PickTimerUI(picktimer).timerui.stop()
    set uiElement(wfwin).isPeriodic = false
    call tlwindow.hide()
    call RacesUI(rcwindow).hide()
    call PickTimerUI(picktimer).hide()
    call WaitForPlayersUI(wfwin).hide()
    call StatsUI(stats).show()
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

struct StatsUI extends uiElement
    integer nickname
    integer talent
    integer talentBtn
    integer units
    integer killed
    integer lost

    // uiElement's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.isPeriodic = true
        set this.isHovering = true
        return this
    endmethod

    method isHovered takes nothing returns boolean
        return FindCLayerUnderCursor() == Button(this.talentBtn).frame
    endmethod

    method onHover takes nothing returns nothing
        //call error(u.talentId)
    endmethod

    method onPeriodic takes real period returns nothing
        local integer i = 0
        local User u

        loop
            exitwhen i == 6
            set u = User.get(i)
            if u.isLocalPlayer() then
                call Text(this.nickname).setText(u.defaultName)
                if u.isTalentPicked() then
                    call Icon(this.talent).setTexture(getTalentIcon(u.talentId))
                endif
                call Attribute(this.units).setText(I2S(u.getUnitsCount()) + "/" + I2S(u.maxUnits))
                call Attribute(this.killed).setText(I2S(u.stats.unitsKilled) + "/" + I2S(u.stats.heroKills))
                call Attribute(this.lost).setText(I2S(u.stats.unitsDead) + "/" + I2S(u.stats.heroDeaths))
            endif
            set i = i + 1
        endloop
    endmethod

    method onUIInit takes nothing returns nothing
        local Vector2 iconSize = Vector2.makeFromPoint(.02, .02)

        set this.talent = Icon.make("talentIcon", GetGameUI(), StatsUI_UNKNOWN_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
        set this.talentBtn = Button.make("talentButton", GetGameUI(), StatsUI_UNITS_ICON, Vector2.makeFromPoint(.01, .515), iconSize)
        set this.nickname = Text.make("NicknameText", GetGameUI(), "whoami", Vector2.makeFromPoint(.016, .52))
        set this.units = Attribute.make("unitsAttr", "0/36", StatsUI_UNITS_ICON, Vector2.makeFromPoint(.018, .5), Vector2.makeFromPoint(.012, .495), iconSize)
        set this.killed = Attribute.make("killedAttr", "0/0", StatsUI_KILLS_ICON, Vector2.makeFromPoint(.018, .485), Vector2.makeFromPoint(.012, .48), iconSize)
        set this.lost = Attribute.make("lostAttr", "0/0", StatsUI_DEATHS_ICON, Vector2.makeFromPoint(.018, .47), Vector2.makeFromPoint(.012, .465), iconSize)
    endmethod

    method show takes nothing returns nothing
        call Icon(this.talent).show()
        call Button(this.talentBtn).show()
        call Text(this.nickname).show()
        call Attribute(this.units).show()
        call Attribute(this.killed).show()
        call Attribute(this.lost).show()
    endmethod

    static method make takes string id returns StatsUI
        local StatsUI obj = StatsUI.allocateWithDefaults()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call StatsUI.make("Stats")
    endmethod
endstruct
