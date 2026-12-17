function s__RaceButtonUI_hide takes integer this_ returns nothing
    call s__Button_hide(s__RaceButtonUI_btn[this_])
    call s__Icon_hide(s__RaceButtonUI_icon[this_])
endfunction

function s__RaceButtonUI_isHovered takes integer this_ returns boolean
    return s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__RaceButtonUI_btn[this_]]
endfunction

function s__RaceButtonUI_make takes string id returns integer
    local integer obj = s__RaceButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__RaceButtonUI_onClick takes integer this_ returns nothing
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwin = s__uiElement_parent[this_]

    if s__RaceId[s__RaceButtonUI_raceId[this_]] != EMPTY_ID then
        call SyncChoose(s__RaceButtonUI_raceId[this_] , EndTrans)
        call s__RacesUI_hide(rcwin)
        call sc__WaitForPlayersUI_show(wfwin)
    endif
endfunction

function s__RaceButtonUI_onHover takes integer this_ returns nothing
    local integer sel = s__Selector_get("raceSelector")
    local integer rcwin = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__RaceButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call s__RacesUI_updateInfo(rcwin, s__RaceButtonUI_raceId[this_])
endfunction

function s__RaceButtonUI_onUnhover takes integer this_ returns nothing
    local integer sel = s__Selector_get("raceSelector")
    call s__Selector_hide(sel)
endfunction

function s__RaceButtonUI_show takes integer this_ returns nothing
    call s__Button_show(s__RaceButtonUI_btn[this_])
    call s__Icon_show(s__RaceButtonUI_icon[this_])
endfunction

//Generated allocator of RaceButtonUI
function s__RaceButtonUI__allocate takes nothing returns integer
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
    set si__uiElement_type[this_] = 41

    set s__uiElement_isHovering[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

//Generated method caller for RaceButtonUI.make
function sc__RaceButtonUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__RaceButtonUI_make)
    return f__result_integer
endfunction

function s__RacesUI_makeButtons takes nothing returns nothing
    local integer obj = lj_int

    local integer i = 0
    local real x = .255
    local real y = .455

    loop
        exitwhen i == PICK_FRAMES_COUNT
        set lj_int2 = i
        set lj_int3 = s__Background_frame[s__RacesUI_bg[obj]]
        set lj_real = x
        set lj_real2 = y

        call ExecuteFunc("s__RaceButtonUI_createFrame")

        set s___RacesUI_btns[s__RacesUI_btns[obj] + i] = lj_int2
        set s__uiElement_parent[s___RacesUI_btns[s__RacesUI_btns[obj] + i]] = obj

        set x = x + .041
        if i == 7 or i == 15 or i == 23 then
            set y = y - .041
            set x = .255
        endif
        set i = i + 1
    endloop
endfunction

function s__RaceButtonUI_createFrame takes nothing returns nothing
    local integer obj = sc__RaceButtonUI_make("RaceButton" + I2S(lj_int2))
    local integer size = s__Vector2_makeFromPoint(.05 , .05)
    local integer pos = s__Vector2_makeFromPoint(lj_real , lj_real2)
    local integer raceId = lj_int2
    local integer frameParent = lj_int3

    local string enabledTextureCat = "ReplaceableTextures\\CommandButtons\\"
    local string disabledTextureCat = "ReplaceableTextures\\CommandButtonsDisabled\\DIS"
    local string textureCat = ""

    set textureCat = enabledTextureCat
    if s__RaceId[raceId] == EMPTY_ID then
        set textureCat = disabledTextureCat
    endif

    set s__RaceButtonUI_raceId[obj] = raceId
    set s__RaceButtonUI_btn[obj] = s__Button_make("RaceButton|" + I2S(raceId) , frameParent , s__RaceChoosePath[raceId] , pos , size)
    set s__RaceButtonUI_icon[obj] = s__Icon_make("RaceButtonIcon|" + I2S(raceId) , frameParent , textureCat + s__RaceChoosePath[raceId] , pos , size)

    set lj_int2 = obj
endfunction

//Generated method caller for RaceButtonUI.hide
function sc__RaceButtonUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[41])
endfunction

//Generated method caller for RaceButtonUI.isHovered
function sc__RaceButtonUI_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_isHovered[41])
    return f__result_boolean
endfunction

//Generated method caller for RaceButtonUI.onClick
function sc__RaceButtonUI_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[41])
endfunction

//Generated method caller for RaceButtonUI.onHover
function sc__RaceButtonUI_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[41])
endfunction

//Generated method caller for RaceButtonUI.onUnhover
function sc__RaceButtonUI_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[41])
endfunction

//Generated method caller for RaceButtonUI.show
function sc__RaceButtonUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[41])
endfunction

function sa__RaceButtonUI_onClick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer wfwin = sc__WaitForPlayersUI_getByStrId("WaitForPlayersWin")
    local integer rcwin = s__uiElement_parent[this_]
    if s__RaceId[s__RaceButtonUI_raceId[this_]] != EMPTY_ID then
        call SyncChoose(s__RaceButtonUI_raceId[this_] , EndTrans)
        call s__RacesUI_hide(rcwin)
        call sc__WaitForPlayersUI_show(wfwin)
    endif
    return true
endfunction

function sa__RaceButtonUI_onHover takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer sel = s__Selector_get("raceSelector")
    local integer rcwin = s__uiElement_parent[this_]
    call s__Selector_setPos(sel, s__Button_pos[s__RaceButtonUI_btn[this_]])
    call s__Selector_show(sel)
    call s__RacesUI_updateInfo(rcwin, s__RaceButtonUI_raceId[this_])
    return true
endfunction

function sa__RaceButtonUI_onUnhover takes nothing returns boolean
    local integer sel = s__Selector_get("raceSelector")
    call s__Selector_hide(sel)
    return true
endfunction

function sa__RaceButtonUI_isHovered takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__uiElement_isHovering[this_] and FindCLayerUnderCursor() == s__Button_frame[s__RaceButtonUI_btn[this_]]
    return true
endfunction

function sa__RaceButtonUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_show(s__RaceButtonUI_btn[this_])
    call s__Icon_show(s__RaceButtonUI_icon[this_])
    return true
endfunction

function sa__RaceButtonUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Button_hide(s__RaceButtonUI_btn[this_])
    call s__Icon_hide(s__RaceButtonUI_icon[this_])
    return true
endfunction

function sa__RaceButtonUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__RaceButtonUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
