integer si__Vector2_F = 0
integer si__Vector2_I = 0
integer array si__Vector2_V
unit array s__Vector2_target
real array s__Vector2_targetX
real array s__Vector2_targetY
trigger st__Vector2_makeFromPoint
trigger st__Vector2_getX
trigger st__Vector2_getY
trigger st__Vector2_destroy

//Generated method caller for Vector2.makeFromPoint
function sc__Vector2_makeFromPoint takes real x, real y returns integer
    set f__arg_real1 = x
    set f__arg_real2 = y
    call TriggerEvaluate(st__Vector2_makeFromPoint)
    return f__result_integer
endfunction

//Generated method caller for Vector2.getX
function sc__Vector2_getX takes integer this_ returns real
    if s__Vector2_target[this_] != null then
        return GetUnitX(s__Vector2_target[this_])
    elseif s__Vector2_targetX[this_] != null then
        return s__Vector2_targetX[this_]
    endif
    return 0.
endfunction

//Generated method caller for Vector2.getY
function sc__Vector2_getY takes integer this_ returns real
    if s__Vector2_target[this_] != null then
        return GetUnitY(s__Vector2_target[this_])
    elseif s__Vector2_targetY[this_] != null then
        return s__Vector2_targetY[this_]
    endif
    return 0.
endfunction

//Generated method caller for Vector2.destroy
function sc__Vector2_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Vector2_destroy)
endfunction

//Generated allocator of Vector2
function s__Vector2__allocate takes nothing returns integer
    local integer this_ = si__Vector2_F
    if this_ != 0 then
        set si__Vector2_F = si__Vector2_V[this_]
    else
        set si__Vector2_I = si__Vector2_I + 1
        set this_ = si__Vector2_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Vector2_V[this_] = -1
    return this_
endfunction

//Generated destructor of Vector2
function s__Vector2_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Vector2_V[this_] != -1 then
        return
    endif
    set si__Vector2_V[this_] = si__Vector2_F
    set si__Vector2_F = this_
endfunction

function s__Vector2_makeFromUnit takes unit target returns integer
    local integer vector = s__Vector2__allocate()

    set s__Vector2_target[vector] = target

    return vector
endfunction

function s__Vector2_makeFromPoint takes real x, real y returns integer
    local integer vector = s__Vector2__allocate()

    set s__Vector2_targetX[vector] = x
    set s__Vector2_targetY[vector] = y

    return vector
endfunction

function s__Vector2_fromXY takes real x, real y returns integer
    return s__Vector2_makeFromPoint(x , y)
endfunction

function s__Vector2__get_x takes integer this_ returns real
    return sc__Vector2_getX(this_)
endfunction

function s__Vector2__get_y takes integer this_ returns real
    return sc__Vector2_getY(this_)
endfunction

function s__Vector2_getPolarX takes integer this_, real range, real angle returns real
    return polarX(sc__Vector2_getX(this_) , range , angle)
endfunction

function s__Vector2_getPolarY takes integer this_, real range, real angle returns real
    return polarY(sc__Vector2_getY(this_) , range , angle)
endfunction

function s__Vector2_destroy takes integer this_ returns nothing
    set s__Vector2_target[this_] = null
    set s__Vector2_targetX[this_] = 0.
    set s__Vector2_targetY[this_] = 0.

    call s__Vector2_deallocate(this_)
endfunction

function sa__Vector2_makeFromPoint takes nothing returns boolean
    local real x = f__arg_real1
    local real y = f__arg_real2
    local integer vector = s__Vector2__allocate()
    set s__Vector2_targetX[vector] = x
    set s__Vector2_targetY[vector] = y
    set f__result_integer = vector
    return true
endfunction

function sa__Vector2_getX takes nothing returns boolean
    local integer this_ = f__arg_this
    if s__Vector2_target[this_] != null then
        set f__result_real = GetUnitX(s__Vector2_target[this_])
        return true
    elseif s__Vector2_targetX[this_] != null then
        set f__result_real = s__Vector2_targetX[this_]
        return true
    endif
    set f__result_real = 0.
    return true
endfunction

function sa__Vector2_getY takes nothing returns boolean
    local integer this_ = f__arg_this
    if s__Vector2_target[this_] != null then
        set f__result_real = GetUnitY(s__Vector2_target[this_])
        return true
    elseif s__Vector2_targetY[this_] != null then
        set f__result_real = s__Vector2_targetY[this_]
        return true
    endif
    set f__result_real = 0.
    return true
endfunction

function sa__Vector2_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__Vector2_target[this_] = null
    set s__Vector2_targetX[this_] = 0.
    set s__Vector2_targetY[this_] = 0.
    call s__Vector2_deallocate(this_)
    return true
endfunction
