integer ChooseBackdrop
integer si__BoldText_F = 0
integer si__BoldText_I = 0
integer array si__BoldText_V
string array s__BoldText_id
integer array s__BoldText_index
integer array s__BoldText_frame
string array s__BoldText_text
integer array s__BoldText_pos

//Generated allocator of BoldText
function s__BoldText__allocate takes nothing returns integer
    local integer this_ = si__BoldText_F
    if this_ != 0 then
        set si__BoldText_F = si__BoldText_V[this_]
    else
        set si__BoldText_I = si__BoldText_I + 1
        set this_ = si__BoldText_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__BoldText_V[this_] = -1
    return this_
endfunction

//Generated destructor of BoldText
function s__BoldText_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__BoldText_V[this_] != -1 then
        return
    endif
    set si__BoldText_V[this_] = si__BoldText_F
    set si__BoldText_F = this_
endfunction

function s__BoldText_setText takes integer this_, string text returns nothing
    set s__BoldText_text[this_] = text
    call SetFrameText(s__BoldText_frame[this_] , text)
endfunction

function s__BoldText_hide takes integer this_ returns nothing
    call HideCLayer(s__BoldText_frame[this_])
endfunction        

function s__BoldText_show takes integer this_ returns nothing
    call ShowCLayer(s__BoldText_frame[this_])
endfunction     

function s__BoldText_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameBoldText___HASH_ID + "|" + id), StringHash(libFrameBoldText___HASH_ID))
endfunction

function s__BoldText_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameBoldText___HASH_ID + "|" + id), StringHash(libFrameBoldText___HASH_ID), obj)
endfunction

function s__BoldText_incIndex takes nothing returns nothing
    set libFrameBoldText___CUR_INDEX = libFrameBoldText___CUR_INDEX + 1
    if libFrameBoldText___CUR_INDEX > libFrameBoldText___START + libFrameBoldText___SIZE then
        set libFrameBoldText___CUR_INDEX = libFrameBoldText___START
    endif
endfunction

function s__BoldText_make takes string id, string text, integer pos returns integer
    local integer obj = s__BoldText__allocate()

    set s__BoldText_id[obj] = id
    set s__BoldText_index[obj] = libFrameBoldText___START + libFrameBoldText___CUR_INDEX
    set s__BoldText_frame[obj] = CreateCFrameByTagNameEx(libFrameBoldText___FRAME_TYPE , ChooseBackdrop , 0 , 0 , s__BoldText_index[obj])
    set s__BoldText_pos[obj] = pos

    call SetFrameAbsolutePoint(s__BoldText_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__BoldText_frame[obj] , text)
    call HideCLayer(s__BoldText_frame[obj])

    call s__BoldText_incIndex()
    call s__BoldText_setObj(id , obj)

    return obj
endfunction 
