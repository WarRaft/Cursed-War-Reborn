integer si__spellData_F = 0
integer si__spellData_I = 0
integer array si__spellData_V
integer array s__spellData_abilityId
integer array s__spellData_level
unit array s__spellData_caster
unit array s__spellData_target
integer array s__spellData_casterPos
integer array s__spellData_targetPos
integer array s__spellData_pointPos
integer array s__spellData_user
boolean array s__spellData_isTargetAlly

//Generated allocator of spellData
function s__spellData__allocate takes nothing returns integer
    local integer this_ = si__spellData_F
    if this_ != 0 then
        set si__spellData_F = si__spellData_V[this_]
    else
        set si__spellData_I = si__spellData_I + 1
        set this_ = si__spellData_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__spellData_V[this_] = -1
    return this_
endfunction

//Generated destructor of spellData
function s__spellData_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__spellData_V[this_] != -1 then
        return
    endif
    set si__spellData_V[this_] = si__spellData_F
    set si__spellData_F = this_
endfunction
