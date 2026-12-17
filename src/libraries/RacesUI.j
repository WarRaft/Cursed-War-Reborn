integer si__RacesUI_arrI = 0
integer si__RacesUI_arrN = 0
integer array si__RacesUI_arr
integer array si__RacesUI_arrV
trigger st__RacesUI_getByStrId
function s__RacesUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__RacesUI_bg[this_])
    call s__Title_hide(s__RacesUI_title[this_])
    call s__Title_hide(s__RacesUI_name[this_])
    call s__Text_hide(s__RacesUI_description[this_])

    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_hide(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__RacesUI_onUIInit takes integer this_ returns nothing
    set s__RacesUI_bg[this_] = s__Background_make("RacesBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.4 , .3))
    set s__RacesUI_title[this_] = s__Title_make("RacesTitle" , s__Background_frame[s__RacesUI_bg[this_]] , "ВЫБОР РАСЫ" , s__Vector2_makeFromPoint(.32 , .5))
    set s__RacesUI_name[this_] = s__Title_make("RaceName" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .3))
    set s__RacesUI_description[this_] = s__Text_make("RaceDescription" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .28))
    call SetCLayoutFrameWidth(s__Text_frame[s__RacesUI_description[this_]] , .35)

    set lj_int = this_
    call ExecuteFunc("s__RacesUI_makeButtons")

    set lj_selector = s__Selector_make("raceSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))

    call sc__RacesUI_hide(this_)
endfunction

function s__RacesUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__RacesUI_bg[this_])
    call s__Title_show(s__RacesUI_title[this_])

    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_show(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__RacesUI_updateInfo takes integer this_, integer raceId returns nothing
    call s__Title_setText(s__RacesUI_name[this_], s__RaceTitle[raceId])
    call s__Text_setText(s__RacesUI_description[this_], s__RaceDesc[raceId])

    call s__Title_show(s__RacesUI_name[this_])
    call s__Text_show(s__RacesUI_description[this_])
endfunction

//Generated method caller for RacesUI.hide
function sc__RacesUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[39])
endfunction

//Generated method caller for RacesUI.onUIInit
function sc__RacesUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[39])
endfunction

//Generated method caller for RacesUI.show
function sc__RacesUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[39])
endfunction

//Generated allocator of RacesUI
function s__RacesUI__allocate takes nothing returns integer
    local integer kthis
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
    set si__uiElement_type[this_] = 39
    if si__RacesUI_arrN == 0 then
        set si__RacesUI_arrI = si__RacesUI_arrI + 1
        set kthis = si__RacesUI_arrI
        if kthis > 126 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__RacesUI_arrV[si__RacesUI_arrN]
        set si__RacesUI_arrN = si__RacesUI_arrN - 1
    endif
    set si__RacesUI_arr[this_] = kthis
    set s__RacesUI_btns[this_] = (kthis - 1) * 64
    set si__uiElement_V[this_] = -1
    return this_
endfunction

function s__RacesUI_make takes string id returns integer
    local integer obj = s__RacesUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__RacesUI_onInit takes nothing returns nothing
    call s__RacesUI_make("RaceWindow")
endfunction

function sa__RacesUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__RacesUI_arrN = si__RacesUI_arrN + 1
    set kthis = si__RacesUI_arr[this_]
    set si__RacesUI_arrV[si__RacesUI_arrN] = kthis
    return true
endfunction

function sa__RacesUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__RacesUI_bg[this_] = s__Background_make("RacesBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.4 , .3))
    set s__RacesUI_title[this_] = s__Title_make("RacesTitle" , s__Background_frame[s__RacesUI_bg[this_]] , "ВЫБОР РАСЫ" , s__Vector2_makeFromPoint(.32 , .5))
    set s__RacesUI_name[this_] = s__Title_make("RaceName" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .3))
    set s__RacesUI_description[this_] = s__Text_make("RaceDescription" , s__Background_frame[s__RacesUI_bg[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .28))
    call SetCLayoutFrameWidth(s__Text_frame[s__RacesUI_description[this_]] , .35)
    set lj_int = this_
    call ExecuteFunc("s__RacesUI_makeButtons")
    set lj_selector = s__Selector_make("raceSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))
    call sc__RacesUI_hide(this_)
    return true
endfunction

function sa__RacesUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__RacesUI_bg[this_])
    call s__Title_hide(s__RacesUI_title[this_])
    call s__Title_hide(s__RacesUI_name[this_])
    call s__Text_hide(s__RacesUI_description[this_])
    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_hide(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction

function sa__RacesUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__RacesUI_bg[this_])
    call s__Title_show(s__RacesUI_title[this_])
    loop
        exitwhen i > PICK_FRAMES_COUNT
        call sc__RaceButtonUI_show(s___RacesUI_btns[s__RacesUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
