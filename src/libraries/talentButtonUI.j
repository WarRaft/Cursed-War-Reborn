function s__TalentButtonUI_hide takes integer this_ returns nothing
    call s__Button_hide(s__TalentButtonUI_btn[this_])
    call s__Icon_hide(s__TalentButtonUI_icon[this_])
endfunction

//Implemented from module buttonModuleUI:
function s__TalentButtonUI_isHovered takes integer this_ returns boolean
    return s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__TalentButtonUI_btn[this_]]
endfunction

function s__TalentButtonUI_make takes string id returns integer
    local integer obj = s__TalentButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__TalentButtonUI_onClick takes integer this_ returns nothing
    local integer tlwin = s__uiElement_parent[this_]
    local integer rcwin = 0
    local integer u = sc__User_get(lj_int3)

    if not s__User_isTalentPrePicked(u) and s__TalentsId[s__TalentButtonUI_talentId[this_]] != EMPTY_ID and s__TalentsState[s__TalentButtonUI_talentId[this_]] == TALENT_ACTIVE_STATE then
        call SyncChoose(s__TalentButtonUI_talentId[this_] , EndTransT)
        set rcwin = sc__WaitForPlayersUI_getByStrId("RaceWindow")
        call sc__RacesUI_show(rcwin)
        call sc__TalentsUI_hide(tlwin)
    endif
endfunction

function s__TalentButtonUI_onHover takes integer this_ returns nothing
    local integer sel = s__Selector_get("talentSelector")
    local integer win = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__TalentButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call sc__TalentsUI_updateInfo(win, s__TalentButtonUI_talentId[this_])
endfunction

function s__TalentButtonUI_onUnhover takes integer this_ returns nothing
    local integer sel = s__Selector_get("talentSelector")
    call s__Selector_hide(sel)
endfunction

function s__TalentButtonUI_show takes integer this_ returns nothing
    call s__Button_show(s__TalentButtonUI_btn[this_])
    call s__Icon_show(s__TalentButtonUI_icon[this_])
endfunction

integer lj_talent
integer RESOURCES_TALENTS_COUNT = 0

function s__TalentButtonUI_createTalentFrame takes integer id, integer talent, integer pos returns nothing
    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(id))
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3

    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , sc__Talent_getIcon(talent) , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , sc__Talent_getIcon(talent) , pos , size)

    set lj_int2 = obj
endfunction

function s__TalentButtonUI_createResourcesFrame takes nothing returns nothing
    local integer obj = lj_int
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

    set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]

    call s__TalentButtonUI_createTalentFrame(id , lj_talent , s__Vector2_makeFromPoint(x , y))

    set s___TalentsUI_btns[s__TalentsUI_btns[obj] + id] = lj_int2
    set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + id]] = obj
endfunction

function s__TalentsUI_makeAllButtons takes nothing returns nothing
    local integer talent = 0
    local integer i = 0

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS

        set talent = s__TalentManager_get(i)
        if talent > 0 then
            if sc__Talent_isResource(talent) then
                set lj_talent = talent
                call ExecuteFunc("s__TalentButtonUI_createResourcesFrame")
            endif
        endif

        set i = i + 1
    endloop
endfunction

integer ARMY_TALENTS_COUNT = 0

function s__TalentButtonUI_createArmyFrame takes nothing returns nothing
    set ARMY_TALENTS_COUNT = ARMY_TALENTS_COUNT + 1
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

function s__TalentsUI_makeAttButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = 0
    local real x = .085
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_attBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createArmyFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 4 or i == 8 then
            set y = y - .041
            set x = .085
        endif
    endloop
endfunction

integer HERO_TALENTS_COUNT = 0

function s__TalentButtonUI_createHeroFrame takes nothing returns nothing
    set HERO_TALENTS_COUNT = HERO_TALENTS_COUNT + 1
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

function s__TalentsUI_makeHeroButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = MAX_TALENT_CAT_SLOTS * 2
    local real x = .59
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS * 3
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_heroBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createHeroFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 28 or i == 32 then
            set y = y - .041
            set x = .59
        endif
    endloop
endfunction

function s__TalentButtonUI_createFrame takes nothing returns nothing
    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(lj_int2))
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3
    local integer id = lj_int2

    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = enabledTextureCat

    if s__TalentsId[id] == EMPTY_ID or s__TalentsState[id] != TALENT_ACTIVE_STATE then
        set textureCat = disabledTextureCat
    endif

    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , s__TalentsChoosePath[id] , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , textureCat + s__TalentsChoosePath[id] , pos , size)

    set lj_int2 = obj
endfunction

function s__TalentsUI_makeResButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = MAX_TALENT_CAT_SLOTS
    local real x = .335
    local real y = .42

    loop
        exitwhen i == MAX_TALENT_CAT_SLOTS * 2
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__TalentButtonUI_createFrame")

        set s___TalentsUI_btns[s__TalentsUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + i]] = obj

        set i = i + 1

        set x = x + .041
        if i == 16 or i == 20 then
            set y = y - .041
            set x = .335
        endif
    endloop

    set lj_int2 = 36
    set lj_int3 = s__Background_frame[s__TalentsUI_resBg[obj]]
    set lj_real = .4
    set lj_real2 = .275
    call ExecuteFunc("s__TalentButtonUI_createFrame")
    set s___TalentsUI_btns[s__TalentsUI_btns[obj] + 36] = lj_int2
    set s__uiElement_parent[s___TalentsUI_btns[s__TalentsUI_btns[obj] + 36]] = obj
endfunction

//Generated allocator of TalentButtonUI
function s__TalentButtonUI__allocate takes nothing returns integer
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
    set si__uiElement_type[this_] = 36

    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

//Generated method caller for TalentButtonUI.createFrame
function sc__TalentButtonUI_createFrame takes nothing returns nothing
    call TriggerEvaluate(st__TalentButtonUI_createFrame)
endfunction

//Generated method caller for TalentButtonUI.hide
function sc__TalentButtonUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[36])
endfunction

//Generated method caller for TalentButtonUI.isHovered
function sc__TalentButtonUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[36])
    return f__result_boolean
endfunction

//Generated method caller for TalentButtonUI.make
function sc__TalentButtonUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__TalentButtonUI_make)
    return f__result_integer
endfunction

//Generated method caller for TalentButtonUI.onClick
function sc__TalentButtonUI_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[36])
endfunction

//Generated method caller for TalentButtonUI.onHover
function sc__TalentButtonUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[36])
endfunction

//Generated method caller for TalentButtonUI.onUnhover
function sc__TalentButtonUI_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[36])
endfunction

//Generated method caller for TalentButtonUI.show
function sc__TalentButtonUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[36])
endfunction

function sa__TalentButtonUI_createFrame takes nothing returns boolean

    local integer obj = sc__TalentButtonUI_make(s__TalentButtonUI_objType + "Button" + I2S(lj_int2))
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer frameParent = lj_int3
    local integer id = lj_int2
    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = enabledTextureCat
    if s__TalentsId[id] == EMPTY_ID or s__TalentsState[id] != TALENT_ACTIVE_STATE then
        set textureCat = disabledTextureCat
    endif
    set s__TalentButtonUI_talentId[obj] = id
    set s__TalentButtonUI_btn[obj] = s__Button_make(s__TalentButtonUI_objType + "Button|" + I2S(id) , frameParent , s__TalentsChoosePath[id] , pos , size)
    set s__TalentButtonUI_icon[obj] = s__Icon_make(s__TalentButtonUI_objType + "ButtonIcon|" + I2S(id) , frameParent , textureCat + s__TalentsChoosePath[id] , pos , size)
    set lj_int2 = obj
    return true
endfunction

function sa__TalentButtonUI_onClick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer tlwin = s__uiElement_parent[this_]
    local integer rcwin = 0
    local integer u = sc__User_get(lj_int3)
    if not s__User_isTalentPrePicked(u) and s__TalentsId[s__TalentButtonUI_talentId[this_]] != EMPTY_ID and s__TalentsState[s__TalentButtonUI_talentId[this_]] == TALENT_ACTIVE_STATE then
        call SyncChoose(s__TalentButtonUI_talentId[this_] , EndTransT)
        set rcwin = sc__WaitForPlayersUI_getByStrId("RaceWindow")
        call sc__RacesUI_show(rcwin)
        call sc__TalentsUI_hide(tlwin)
    endif
    return true
endfunction

function sa__TalentButtonUI_onHover takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer sel = s__Selector_get("talentSelector")
    local integer win = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__TalentButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call sc__TalentsUI_updateInfo(win, s__TalentButtonUI_talentId[this_])
    return true
endfunction

function sa__TalentButtonUI_onUnhover takes nothing returns boolean
    local integer sel = s__Selector_get("talentSelector")
    call s__Selector_hide(sel)
    return true
endfunction

function sa__TalentButtonUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__TalentButtonUI_btn[this_]]
    return true
endfunction

function sa__TalentButtonUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_show(s__TalentButtonUI_btn[this_])
    call s__Icon_show(s__TalentButtonUI_icon[this_])
    return true
endfunction

function sa__TalentButtonUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_hide(s__TalentButtonUI_btn[this_])
    call s__Icon_hide(s__TalentButtonUI_icon[this_])
    return true
endfunction

function sa__TalentButtonUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__TalentButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
