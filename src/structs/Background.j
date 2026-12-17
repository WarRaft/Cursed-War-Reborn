integer si__Background_F = 0
integer si__Background_I = 0
integer array si__Background_V
string array s__Background_id
integer array s__Background_index
integer array s__Background_frame
integer array s__Background_pos
integer array s__Background_size

//Generated allocator of Background
function s__Background__allocate takes nothing returns integer
    local integer this_ = si__Background_F
    if this_ != 0 then
        set si__Background_F = si__Background_V[this_]
    else
        set si__Background_I = si__Background_I + 1
        set this_ = si__Background_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Background_V[this_] = -1
    return this_
endfunction

//Generated destructor of Background
function s__Background_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Background_V[this_] != -1 then
        return
    endif
    set si__Background_V[this_] = si__Background_F
    set si__Background_F = this_
endfunction

function s__Background_hide takes integer this_ returns nothing
    call HideCLayer(s__Background_frame[this_])
endfunction        

function s__Background_show takes integer this_ returns nothing
    call ShowCLayer(s__Background_frame[this_])
endfunction     

function s__Background_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameBackground__HASH_ID + "|" + id), StringHash(libFrameBackground__HASH_ID))
endfunction

function s__Background_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameBackground__HASH_ID + "|" + id), StringHash(libFrameBackground__HASH_ID), obj)
endfunction

function s__Background_incIndex takes nothing returns nothing
    set libFrameBackground__CUR_INDEX = libFrameBackground__CUR_INDEX + 1
    if libFrameBackground__CUR_INDEX > libFrameBackground__START + libFrameBackground__SIZE then
        set libFrameBackground__CUR_INDEX = libFrameBackground__START
    endif
endfunction

function s__Background_make takes string id, integer pos, integer size returns integer
    local integer obj = s__Background__allocate()

    set s__Background_id[obj] = id
    set s__Background_index[obj] = libFrameBackground__START + libFrameBackground__CUR_INDEX
    set s__Background_frame[obj] = CreateCFrameByTagNameEx(libFrameBackground__FRAME_TYPE , GetGameUI() , 0 , 0 , s__Background_index[obj])
    set s__Background_pos[obj] = pos
    set s__Background_size[obj] = size

    call SetCLayoutFrameSize(s__Background_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Background_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Background_frame[obj])

    call s__Background_incIndex()
    call s__Background_setObj(id , obj)

    return obj
endfunction 
