integer si__Shield_F = 0
integer si__Shield_I = 0
integer array si__Shield_V
unit array s__Shield_target
real array s__Shield_value
real array s__Shield_maxValue
effect array s__Shield_eff

//Generated allocator of Shield
function s__Shield__allocate takes nothing returns integer
    local integer this_ = si__Shield_F
    if this_ != 0 then
        set si__Shield_F = si__Shield_V[this_]
    else
        set si__Shield_I = si__Shield_I + 1
        set this_ = si__Shield_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Shield_V[this_] = -1
    return this_
endfunction

//Generated destructor of Shield
function s__Shield_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Shield_V[this_] != -1 then
        return
    endif
    set si__Shield_V[this_] = si__Shield_F
    set si__Shield_F = this_
endfunction

function s__Shield_get takes unit target returns integer
    return LoadInteger(hash, GetHandleId(target), StringHash("ShieldStruct"))
endfunction

function s__Shield_make takes unit target, real value, real maxValue returns integer
    local integer obj = s__Shield__allocate()

    set s__Shield_target[obj] = target
    set s__Shield_value[obj] = value
    set s__Shield_maxValue[obj] = maxValue
    set s__Shield_eff[obj] = AddSpecialEffectTarget(libShield__EFFECT_PATH, target, libShield__ATTACH)

    call SaveInteger(hash, GetHandleId(target), StringHash("ShieldStruct"), obj)

    return obj
endfunction
