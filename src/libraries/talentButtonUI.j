integer lj_talent
integer RESOURCES_TALENTS_COUNT = 0

integer ARMY_TALENTS_COUNT = 0

integer HERO_TALENTS_COUNT = 0

struct TalentButtonUI extends uiElement
    integer icon
    integer btn
    integer talentId
    static string objType = "Talent"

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

    //Implemented from module buttonModuleUI:
    method isHovered takes nothing returns boolean
        return this.isHovering and FindCLayerUnderCursor() == Button(this.btn).frame
    endmethod

    static method make takes string id returns TalentButtonUI
        local TalentButtonUI obj = TalentButtonUI.allocateWithDefaults()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    method onClick takes nothing returns nothing
        local integer tlwin = this.parent
        local integer rcwin = 0
        local User u = User.get(lj_int3)

        if not u.isTalentPrePicked() and s__TalentsId[this.talentId] != EMPTY_ID and s__TalentsState[this.talentId] == TALENT_ACTIVE_STATE then
            call SyncChoose(this.talentId , EndTransT)
            set rcwin = WaitForPlayersUI.getByStrId("RaceWindow")
            call RacesUI(rcwin).show()
            call TalentsUI(tlwin).hide()
        endif
    endmethod

    method onHover takes nothing returns nothing
        local Selector sel = Selector.get("talentSelector")
        local integer win = this.parent
        call sel.setPos(Button(this.btn).pos)
        call sel.show()
        call TalentsUI(win).updateInfo(this.talentId)
    endmethod

    method onUnhover takes nothing returns nothing
        local Selector sel = Selector.get("talentSelector")
        call sel.hide()
    endmethod

    method show takes nothing returns nothing
        call Button(this.btn).show()
        call Icon(this.icon).show()
    endmethod

    static method createTalentFrame takes integer id, Talent talent, Vector2 pos returns nothing
        local TalentButtonUI obj = TalentButtonUI.make(TalentButtonUI.objType + "Button" + I2S(id))
        local Vector2 size = Vector2.makeFromPoint(.05, .05)
        local integer frameParent = lj_int3

        set obj.talentId = id
        set obj.btn = Button.make(TalentButtonUI.objType + "Button|" + I2S(id), frameParent, talent.getIcon(), pos, size)
        set obj.icon = Icon.make(TalentButtonUI.objType + "ButtonIcon|" + I2S(id), frameParent, talent.getIcon(), pos, size)

        set lj_int2 = obj
    endmethod

    static method createResourcesFrame takes nothing returns nothing
        local TalentsUI obj = lj_int
        local integer id = 0

        local real x = .335
        local real y = .42

        set RESOURCES_TALENTS_COUNT = RESOURCES_TALENTS_COUNT + 1
        set id = RESOURCES_TALENTS_COUNT + MAX_TALENT_CAT_SLOTS

        if RESOURCES_TALENTS_COUNT >= 4 then
            set y = y - .041
            set x = .335
        endif

        if RESOURCES_TALENTS_COUNT >= 8 then
            set y = y - .041
            set x = .335
        endif

        set lj_int3 = Background(obj.resBg).frame

        call TalentButtonUI.createTalentFrame(id, lj_talent, Vector2.makeFromPoint(x, y))

        set obj.btns[id] = lj_int2
        set uiElement(obj.btns[id]).parent = obj
    endmethod

    static method createArmyFrame takes nothing returns nothing
        set ARMY_TALENTS_COUNT = ARMY_TALENTS_COUNT + 1
    endmethod

    static method createHeroFrame takes nothing returns nothing
        set HERO_TALENTS_COUNT = HERO_TALENTS_COUNT + 1
    endmethod

    static method createFrame takes nothing returns nothing
        local TalentButtonUI obj = TalentButtonUI.make(TalentButtonUI.objType + "Button" + I2S(lj_int2))
        local Vector2 pos = Vector2.makeFromPoint(lj_real, lj_real2)
        local Vector2 size = Vector2.makeFromPoint(.05, .05)
        local integer frameParent = lj_int3
        local integer id = lj_int2

        local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
        local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
        local string textureCat = enabledTextureCat

        if s__TalentsId[id] == EMPTY_ID or s__TalentsState[id] != TALENT_ACTIVE_STATE then
            set textureCat = disabledTextureCat
        endif

        set obj.talentId = id
        set obj.btn = Button.make(TalentButtonUI.objType + "Button|" + I2S(id), frameParent, s__TalentsChoosePath[id], pos, size)
        set obj.icon = Icon.make(TalentButtonUI.objType + "ButtonIcon|" + I2S(id), frameParent, textureCat + s__TalentsChoosePath[id], pos, size)

        set lj_int2 = obj
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function TalentButtonUI_createArmyFrame takes nothing returns nothing
    call TalentButtonUI.createArmyFrame()
endfunction

function TalentButtonUI_createFrame takes nothing returns nothing
    call TalentButtonUI.createFrame()
endfunction

function TalentButtonUI_createHeroFrame takes nothing returns nothing
    call TalentButtonUI.createHeroFrame()
endfunction

function TalentButtonUI_createResourcesFrame takes nothing returns nothing
    call TalentButtonUI.createResourcesFrame()
endfunction
