integer si__Title_F = 0
integer si__Title_I = 0
integer array si__Title_V
string array s__Title_id
integer array s__Title_index
integer array s__Title_frame
string array s__Title_text
integer array s__Title_pos

//Generated allocator of Title
function s__Title__allocate takes nothing returns integer
    local integer this_ = si__Title_F
    if this_ != 0 then
        set si__Title_F = si__Title_V[this_]
    else
        set si__Title_I = si__Title_I + 1
        set this_ = si__Title_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Title_V[this_] = -1
    return this_
endfunction

//Generated destructor of Title
function s__Title_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Title_V[this_] != -1 then
        return
    endif
    set si__Title_V[this_] = si__Title_F
    set si__Title_F = this_
endfunction

function s__Title_setText takes integer this_, string text returns nothing
    set s__Title_text[this_] = text
    call SetFrameText(s__Title_frame[this_] , text)
endfunction

function s__Title_hide takes integer this_ returns nothing
    call HideCLayer(s__Title_frame[this_])
endfunction        

function s__Title_show takes integer this_ returns nothing
    call ShowCLayer(s__Title_frame[this_])
endfunction     

function s__Title_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameTitle___HASH_ID + "|" + id), StringHash(libFrameTitle___HASH_ID))
endfunction

function s__Title_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameTitle___HASH_ID + "|" + id), StringHash(libFrameTitle___HASH_ID), obj)
endfunction

function s__Title_incIndex takes nothing returns nothing
    set libFrameTitle___CUR_INDEX = libFrameTitle___CUR_INDEX + 1
    if libFrameTitle___CUR_INDEX > libFrameTitle___START + libFrameTitle___SIZE then
        set libFrameTitle___CUR_INDEX = libFrameTitle___START
    endif
endfunction

function s__Title_make takes string id, integer parent, string text, integer pos returns integer
    local integer obj = s__Title__allocate()

    set s__Title_id[obj] = id
    set s__Title_index[obj] = libFrameTitle___START + libFrameTitle___CUR_INDEX
    set s__Title_frame[obj] = CreateCFrameByTagNameEx(libFrameTitle___FRAME_TYPE , parent , 0 , 0 , s__Title_index[obj])
    set s__Title_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Title_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Title_frame[obj] , text)
    call HideCLayer(s__Title_frame[obj])

    call s__Title_incIndex()
    call s__Title_setObj(id , obj)

    return obj
endfunction 
