struct RaceButtonUI extends uiElement
    integer icon
    integer btn
    integer raceId

    // uiElement's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.isHovering = true
        return this
    endmethod

    method hide takes nothing returns nothing
        call Button(this.btn).hide()
        call Icon(this.icon).hide()
    endmethod

    method isHovered takes nothing returns boolean
        return this.isHovering and FindCLayerUnderCursor() == Button(this.btn).frame
    endmethod

    static method make takes string id returns RaceButtonUI
        local RaceButtonUI obj = RaceButtonUI.allocateWithDefaults()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    method onClick takes nothing returns nothing
        local integer wfwin = WaitForPlayersUI.getByStrId("WaitForPlayersWin")
        local RacesUI rcwin = this.parent

        if s__RaceId[this.raceId] != EMPTY_ID then
            call SyncChoose(this.raceId , EndTrans)
            call rcwin.hide()
            call WaitForPlayersUI(wfwin).show()
        endif
    endmethod

    method onHover takes nothing returns nothing
        local Selector sel = Selector.get("raceSelector")
        local RacesUI rcwin = this.parent
        call sel.setPos(Button(this.btn).pos)
        call sel.show()
        call rcwin.updateInfo(this.raceId)
    endmethod

    method onUnhover takes nothing returns nothing
        local Selector sel = Selector.get("raceSelector")
        call sel.hide()
    endmethod

    method show takes nothing returns nothing
        call Button(this.btn).show()
        call Icon(this.icon).show()
    endmethod

    static method createFrame takes nothing returns nothing
        local RaceButtonUI obj = RaceButtonUI.make("RaceButton" + I2S(lj_int2))
        local Vector2 size = Vector2.makeFromPoint(.05, .05)
        local Vector2 pos = Vector2.makeFromPoint(lj_real, lj_real2)
        local integer raceId = lj_int2
        local integer frameParent = lj_int3

        local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
        local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
        local string textureCat = ""

        set textureCat = enabledTextureCat
        if s__RaceId[raceId] == EMPTY_ID then
            set textureCat = disabledTextureCat
        endif

        set obj.raceId = raceId
        set obj.btn = Button.make("RaceButton|" + I2S(raceId), frameParent, s__RaceChoosePath[raceId], pos, size)
        set obj.icon = Icon.make("RaceButtonIcon|" + I2S(raceId), frameParent, textureCat + s__RaceChoosePath[raceId], pos, size)

        set lj_int2 = obj
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function RaceButtonUI_createFrame takes nothing returns nothing
    call RaceButtonUI.createFrame()
endfunction
