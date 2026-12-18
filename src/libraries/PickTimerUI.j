trigger st__PickTimerUI_getByStrId
function s__PickTimerUI_createFrame takes string id, real time, Vector2 pos returns integer
    local integer obj = sc__PickTimerUI_make(id)

    set s__PickTimerUI_bg[obj] = Background.make("BackgroundTimer|" + id, pos, Vector2.makeFromPoint(.12, .035))
    set s__PickTimerUI_title[obj] = Text.make("TimerTitle|" + id, Background(s__PickTimerUI_bg[obj]).frame, "Осталось времени: ", Vector2.makeFromPoint(pos.getX() - .05, pos.getY() + .005))
    set s__PickTimerUI_timerui[obj] = sc__TimerUI_createFrame("TimerUI" + id , Background(s__PickTimerUI_bg[obj]).frame , time , Vector2.makeFromPoint(pos.getX() + .03, pos.getY() + .005))
    call sc__PickTimerUI_show(obj)

    return obj
endfunction

function s__PickTimerUI_hide takes integer this_ returns nothing
    call Background(s__PickTimerUI_bg[this_]).hide()
    call Text(s__PickTimerUI_title[this_]).hide()
    call sc__TimerUI_hide(s__PickTimerUI_timerui[this_])
endfunction

function s__PickTimerUI_make takes string id returns integer
    local integer obj = s__PickTimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__PickTimerUI_show takes integer this_ returns nothing
    call Background(s__PickTimerUI_bg[this_]).show()
    call Text(s__PickTimerUI_title[this_]).show()
    call sc__TimerUI_show(s__PickTimerUI_timerui[this_])
endfunction

//Generated allocator of PickTimerUI
function s__PickTimerUI__allocate takes nothing returns integer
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
    set si__uiElement_type[this_] = 42

    set si__uiElement_V[this_] = -1
    return this_
endfunction

//Generated method caller for PickTimerUI.hide
function sc__PickTimerUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[42])
endfunction

//Generated method caller for PickTimerUI.make
function sc__PickTimerUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__PickTimerUI_make)
    return f__result_integer
endfunction

//Generated method caller for PickTimerUI.show
function sc__PickTimerUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[42])
endfunction

function sa__PickTimerUI_createFrame takes nothing returns boolean
    local string id = f__arg_string1
    local real time = f__arg_real1
    local Vector2 pos = f__arg_integer1
    local integer obj = sc__PickTimerUI_make(id)
    set s__PickTimerUI_bg[obj] = Background.make("BackgroundTimer|" + id, pos, Vector2.makeFromPoint(.12, .035))
    set s__PickTimerUI_title[obj] = Text.make("TimerTitle|" + id, Background(s__PickTimerUI_bg[obj]).frame, "Осталось времени: ", Vector2.makeFromPoint(pos.getX() - .05, pos.getY() + .005))
    set s__PickTimerUI_timerui[obj] = sc__TimerUI_createFrame("TimerUI" + id , Background(s__PickTimerUI_bg[obj]).frame , time , Vector2.makeFromPoint(pos.getX() + .03, pos.getY() + .005))
    call sc__PickTimerUI_show(obj)
    set f__result_integer = obj
    return true
endfunction

function sa__PickTimerUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call Background(s__PickTimerUI_bg[this_]).show()
    call Text(s__PickTimerUI_title[this_]).show()
    call sc__TimerUI_show(s__PickTimerUI_timerui[this_])
    return true
endfunction

function sa__PickTimerUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call Background(s__PickTimerUI_bg[this_]).hide()
    call Text(s__PickTimerUI_title[this_]).hide()
    call sc__TimerUI_hide(s__PickTimerUI_timerui[this_])
    return true
endfunction

function sa__PickTimerUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__PickTimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
