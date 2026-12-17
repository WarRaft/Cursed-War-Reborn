integer si__Signal_F = 0
integer si__Signal_I = 0
integer array si__Signal_V
string array s__Signal_id
string array s___Signal_triggers
integer array s__Signal_triggers
integer array s__Signal_size
trigger st__Signal_make

//Generated method caller for Signal.make
function sc__Signal_make takes string id returns integer
    set f__arg_string1 = id
    call TriggerEvaluate(st__Signal_make)
    return f__result_integer
endfunction

//Generated allocator of Signal
function s__Signal__allocate takes nothing returns integer
    local integer this_ = si__Signal_F
    if this_ != 0 then
        set si__Signal_F = si__Signal_V[this_]
    else
        set si__Signal_I = si__Signal_I + 1
        set this_ = si__Signal_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__Signal_triggers[this_] = (this_ - 1) * 32
    set s__Signal_size[this_] = 0
    set si__Signal_V[this_] = -1
    return this_
endfunction

//Generated destructor of Signal
function s__Signal_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Signal_V[this_] != -1 then
        return
    endif
    set si__Signal_V[this_] = si__Signal_F
    set si__Signal_F = this_
endfunction

function s__Signal_emit takes integer this_ returns nothing
    local integer i = 0

    loop
        exitwhen s___Signal_triggers[s__Signal_triggers[this_] + i] == null or i > s__Signal_size[this_]
        call ExecuteFunc(s___Signal_triggers[s__Signal_triggers[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__Signal_connect takes integer this_, string trig returns nothing
    set s___Signal_triggers[s__Signal_triggers[this_] + s__Signal_size[this_]] = trig
    set s__Signal_size[this_] = s__Signal_size[this_] + 1
    if s__Signal_size[this_] >= 32 then
        call error("Signal " + s__Signal_id[this_] + " array is full")
    endif
endfunction

function s__Signal_get takes string id returns integer
    return LoadInteger(hash, StringHash("Signal|" + id), StringHash("SignalObj"))
endfunction

function s__Signal_make takes string id returns integer
    local integer obj = s__Signal__allocate()

    set s__Signal_id[obj] = id

    call SaveInteger(hash, StringHash("Signal|" + id), StringHash("Signal"), obj)
    return obj
endfunction

function sa__Signal_make takes nothing returns boolean
    local string id = f__arg_string1
    local integer obj = s__Signal__allocate()
    set s__Signal_id[obj] = id
    call SaveInteger(hash, StringHash("Signal|" + id), StringHash("Signal"), obj)
    set f__result_integer = obj
    return true
endfunction
