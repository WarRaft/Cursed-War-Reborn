integer si__Race_F = 0
integer si__Race_I = 0
integer array si__Race_V
string array s__Race_id
integer array s__Race_unitId
integer array s__Race_baseId
integer array s__Race_towerId
integer array s__Race_barrackId

//Generated allocator of Race
function s__Race__allocate takes nothing returns integer
    local integer this_ = si__Race_F
    if this_ != 0 then
        set si__Race_F = si__Race_V[this_]
    else
        set si__Race_I = si__Race_I + 1
        set this_ = si__Race_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Race_V[this_] = -1
    return this_
endfunction

//Generated destructor of Race
function s__Race_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Race_V[this_] != -1 then
        return
    endif
    set si__Race_V[this_] = si__Race_F
    set si__Race_F = this_
endfunction

function s__Race_get takes string id returns integer
    return LoadInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"))
endfunction

function s__Race_make takes string id, integer unitId, integer baseId, integer towerId, integer barrackId returns integer
    local integer obj = s__Race__allocate()

    set s__Race_id[obj] = id
    set s__Race_unitId[obj] = unitId
    set s__Race_baseId[obj] = baseId
    set s__Race_towerId[obj] = towerId
    set s__Race_barrackId[obj] = barrackId

    call SaveInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"), obj)

    return obj
endfunction
