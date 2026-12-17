function s__TimerUI_createFrame takes string id, integer parent, real time, integer pos returns integer
    local integer obj = sc__TimerUI_make(id)

    set s__TimerUI_text[obj] = s__Text_make("TimerText|" + id , parent , R2SW(time, 0, 2) , pos)
    set s__TimerUI_time[obj] = time
    set s__TimerUI_timeout[obj] = s__Signal_make("TimerTimeout|" + id)
    call s__Signal_connect(s__TimerUI_timeout[obj], "s__TimerUI_onTimeout")
    call sc__TimerUI_show(obj)

    return obj
endfunction

function s__TimerUI_hide takes integer this_ returns nothing
    call s__Text_hide(s__TimerUI_text[this_])
endfunction

function s__TimerUI_make takes string id returns integer
    local integer obj = s__TimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__TimerUI_onPeriodic takes integer this_, real period returns nothing
    set s__TimerUI_time[this_] = s__TimerUI_time[this_] - period
    call s__Text_setText(s__TimerUI_text[this_], R2SW(s__TimerUI_time[this_], 0, 2))

    if s__TimerUI_time[this_] <= 0 then
        set lj_int = this_
        call s__Signal_emit(s__TimerUI_timeout[this_])
    endif
endfunction

function s__TimerUI_onTimeout takes nothing returns nothing
    local integer obj = lj_int
    call sc__TimerUI_hide(obj)
    set s__uiElement_isPeriodic[obj] = false
endfunction

function s__TimerUI_show takes integer this_ returns nothing
    call s__Text_show(s__TimerUI_text[this_])
endfunction

function s__TimerUI_stop takes integer this_ returns nothing
    set s__uiElement_isPeriodic[this_] = false
    call sc__TimerUI_hide(this_)
endfunction

//Generated allocator of TimerUI
function s__TimerUI__allocate takes nothing returns integer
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
    set si__uiElement_type[this_] = 43

    set s__uiElement_isPeriodic[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

//Generated method caller for TimerUI.createFrame
function sc__TimerUI_createFrame takes string id, integer parent, real time, integer pos returns integer
    set f__arg_string1 = id
    set f__arg_integer1 = parent
    set f__arg_real1 = time
    set f__arg_integer2 = pos
    call TriggerEvaluate(st__TimerUI_createFrame)
    return f__result_integer
endfunction

//Generated method caller for TimerUI.hide
function sc__TimerUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[43])
endfunction

//Generated method caller for TimerUI.make
function sc__TimerUI_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__TimerUI_make)
    return f__result_integer
endfunction

//Generated method caller for TimerUI.onPeriodic
function sc__TimerUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[43])
endfunction

//Generated method caller for TimerUI.show
function sc__TimerUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[43])
endfunction

//Generated method caller for TimerUI.stop
function sc__TimerUI_stop takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__TimerUI_stop)
endfunction

function sa__TimerUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local real period = f__arg_real1
    set s__TimerUI_time[this_] = s__TimerUI_time[this_] - period
    call s__Text_setText(s__TimerUI_text[this_], R2SW(s__TimerUI_time[this_], 0, 2))
    if s__TimerUI_time[this_] <= 0 then
        set lj_int = this_
        call s__Signal_emit(s__TimerUI_timeout[this_])
    endif
    return true
endfunction

function sa__TimerUI_createFrame takes nothing returns boolean
    local string id = f__arg_string1
    local integer parent = f__arg_integer1
    local real time = f__arg_real1
    local integer pos = f__arg_integer2
    local integer obj = sc__TimerUI_make(id)
    set s__TimerUI_text[obj] = s__Text_make("TimerText|" + id , parent , R2SW(time, 0, 2) , pos)
    set s__TimerUI_time[obj] = time
    set s__TimerUI_timeout[obj] = s__Signal_make("TimerTimeout|" + id)
    call s__Signal_connect(s__TimerUI_timeout[obj], "s__TimerUI_onTimeout")
    call sc__TimerUI_show(obj)
    set f__result_integer = obj
    return true
endfunction

function sa__TimerUI_stop takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__uiElement_isPeriodic[this_] = false
    call sc__TimerUI_hide(this_)
    return true
endfunction

function sa__TimerUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Text_show(s__TimerUI_text[this_])
    return true
endfunction

function sa__TimerUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    call s__Text_hide(s__TimerUI_text[this_])
    return true
endfunction

function sa__TimerUI_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__TimerUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    set f__result_integer = obj
    return true
endfunction
