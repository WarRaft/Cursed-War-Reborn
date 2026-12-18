constant string WaitForPlayersUI_WAIT_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
constant string WaitForPlayersUI_DISABLED_PLAYER_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNCancel.blp"
constant string WaitForPlayersUI_READY_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSkillz.blp"

struct WaitForPlayersUI extends uiElement
    integer bg
    integer title
    integer repickTooltip
    integer array playersNicks[5]
    integer array playersIcons[5]
    integer array playersTalent[5]
    integer array playersRace[5]

    // uiElement's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.isPeriodic = true
        return this
    endmethod

    method clearUserPick takes integer uid returns nothing
        call Icon(this.playersTalent[uid]).setTexture(WaitForPlayersUI_WAIT_TEXTURE)
        call Icon(this.playersRace[uid]).setTexture(WaitForPlayersUI_WAIT_TEXTURE)
    endmethod

    method hide takes nothing returns nothing
        local integer i = 0

        call Background(this.bg).hide()
        call Title(this.title).hide()

        loop
            exitwhen i == 6
            call Text(this.playersNicks[i]).hide()
            call Icon(this.playersIcons[i]).hide()
            call Icon(this.playersTalent[i]).hide()
            call Icon(this.playersRace[i]).hide()
            set i = i + 1
        endloop

        call Text(this.repickTooltip).hide()
    endmethod

    method onPeriodic takes real period returns nothing
        local integer i = 0
        local integer j = 0
        local User u1
        local User u

        loop
            exitwhen i == 6
            set u = User.get(i)
            if u.isActive() then
                if not u.isTalentPrePicked() then
                    call Text(this.playersNicks[i]).setText(u.getColorHex() + u.defaultName + "|r выбирает талант...")
                elseif not u.isRacePrePicked() then
                    call Icon(this.playersTalent[i]).setTexture(getTalentIcon(u.prePickedTalentId))
                    call Text(this.playersNicks[i]).setText(u.getColorHex() + u.defaultName + "|r выбирает расу...")
                else
                    call Icon(this.playersRace[i]).setTexture(getRaceIcon(u.prePickedRaceId))
                    call Text(this.playersNicks[i]).setText(u.getColorHex() + u.defaultName + "|r готов.")
                    call Icon(this.playersIcons[i]).setTexture(WaitForPlayersUI_READY_TEXTURE)
                endif

                set j = 0
                loop
                    exitwhen j == 6
                    set u1 = User.get(j)
                    if u1.isActive() and isAlly(u.playerObj , u1.playerObj) then
                        if u.isLocalPlayer() then
                            call Icon(this.playersRace[j]).show()
                            call Icon(this.playersTalent[j]).show()
                        endif
                    else
                        if u.isLocalPlayer() then
                            call Icon(this.playersRace[j]).hide()
                            call Icon(this.playersTalent[j]).hide()
                        endif
                    endif
                    set j = j + 1
                endloop
            else
                call Icon(this.playersIcons[i]).setTexture(WaitForPlayersUI_DISABLED_PLAYER_TEXTURE)
                call Text(this.playersNicks[i]).setText("|c00808080Неактивен...|r")
            endif
            set i = i + 1
        endloop
    endmethod

    method onUIInit takes nothing returns nothing
        local Vector2 iconSize = Vector2.makeFromPoint(.025, .025)
        local integer i = 0

        set this.bg = Background.make("WaitForPlayersWinBg", Vector2.makeFromPoint(.4, .395), Vector2.makeFromPoint(.2, .23))
        set this.title = Title.make("WaitForPlayersWinTitle", Background(this.bg).frame, "ОЖИДАНИЕ ИГРОКОВ", Vector2.makeFromPoint(.33, .485))

        loop
            exitwhen i == 6
            set this.playersIcons[i] = Icon.make("WaitForPlayersIcon" + I2S(i), Background(this.bg).frame, WaitForPlayersUI_WAIT_TEXTURE, Vector2.makeFromPoint(.32, .445 - .025 * i), iconSize)
            set this.playersNicks[i] = Text.make("WaitForPlayersText" + I2S(i), Background(this.bg).frame, GetPlayerName(Player(i)), Vector2.makeFromPoint(.33, .45 - .025 * i))
            set this.playersTalent[i] = Icon.make("WaitForPlayersTalentIcon" + I2S(i), Background(this.bg).frame, WaitForPlayersUI_DISABLED_PLAYER_TEXTURE, Vector2.makeFromPoint(.465, .445 - .025 * i), iconSize)
            set this.playersRace[i] = Icon.make("WaitForPlayersRaceIcon" + I2S(i), Background(this.bg).frame, WaitForPlayersUI_DISABLED_PLAYER_TEXTURE, Vector2.makeFromPoint(.485, .445 - .025 * i), iconSize)
            set i = i + 1
        endloop

        set this.repickTooltip = Text.make("repickTooltip", Background(this.bg).frame, "-repick чтобы перевыбрать талант и расу.", Vector2.makeFromPoint(.3125, .3))
    endmethod

    method show takes nothing returns nothing
        local integer i = 0

        call Background(this.bg).show()
        call Title(this.title).show()

        loop
            exitwhen i == 6
            call Text(this.playersNicks[i]).show()
            call Icon(this.playersIcons[i]).show()
            set i = i + 1
        endloop

        call Text(this.repickTooltip).show()
    endmethod

    static method getByStrId takes string id returns TalentsUI
        return LoadInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"))
    endmethod

    static method make takes string id returns WaitForPlayersUI
        local WaitForPlayersUI obj = WaitForPlayersUI.allocateWithDefaults()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call WaitForPlayersUI.make("WaitForPlayersWin")
    endmethod
endstruct
