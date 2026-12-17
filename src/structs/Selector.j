integer si__Selector_F = 0
integer si__Selector_I = 0
integer array si__Selector_V
string array s__Selector_id
integer array s__Selector_index
integer array s__Selector_frame
integer array s__Selector_pos
integer array s__Selector_size

//Generated allocator of Selector
function s__Selector__allocate takes nothing returns integer
    local integer this_ = si__Selector_F
    if this_ != 0 then
        set si__Selector_F = si__Selector_V[this_]
    else
        set si__Selector_I = si__Selector_I + 1
        set this_ = si__Selector_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Selector_V[this_] = -1
    return this_
endfunction

//Generated destructor of Selector
function s__Selector_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Selector_V[this_] != -1 then
        return
    endif
    set si__Selector_V[this_] = si__Selector_F
    set si__Selector_F = this_
endfunction

function s__Selector_hide takes integer this_ returns nothing
    call HideCLayer(s__Selector_frame[this_])
endfunction        

function s__Selector_show takes integer this_ returns nothing
    call ShowCLayer(s__Selector_frame[this_])
endfunction     

function s__Selector_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameSelector__HASH_ID + "|" + id), StringHash(libFrameSelector__HASH_ID))
endfunction

function s__Selector_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameSelector__HASH_ID + "|" + id), StringHash(libFrameSelector__HASH_ID), obj)
endfunction

function s__Selector_incIndex takes nothing returns nothing
    set libFrameSelector__CUR_INDEX = libFrameSelector__CUR_INDEX + 1
    if libFrameSelector__CUR_INDEX > libFrameSelector__START + libFrameSelector__SIZE then
        set libFrameSelector__CUR_INDEX = libFrameSelector__START
    endif
endfunction

function s__Selector_setPos takes integer this_, integer position returns nothing
    set s__Selector_pos[this_] = sc__Vector2_makeFromPoint(sc__Vector2_getX(position) , sc__Vector2_getY(position) + .05)
    call SetFrameAbsolutePoint(s__Selector_frame[this_] , 0 , sc__Vector2_getX(s__Selector_pos[this_]) , sc__Vector2_getY(s__Selector_pos[this_]))
endfunction

function s__Selector_make takes string id, integer pos, integer size returns integer
    local integer obj = s__Selector__allocate()

    set s__Selector_id[obj] = id
    set s__Selector_index[obj] = libFrameSelector__START + libFrameSelector__CUR_INDEX
    set s__Selector_frame[obj] = CreateCFrameByTagNameEx(libFrameSelector__FRAME_TYPE , GetGameUI() , 0 , 0 , s__Selector_index[obj])
    set s__Selector_pos[obj] = pos
    set s__Selector_size[obj] = size

    call SetCLayoutFrameSize(s__Selector_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Selector_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Selector_frame[obj])

    call s__Selector_incIndex()
    call s__Selector_setObj(id , obj)

    return obj
endfunction 
