integer si__Text_F = 0
integer si__Text_I = 0
integer array si__Text_V
string array s__Text_id
integer array s__Text_index
integer array s__Text_frame
string array s__Text_text
integer array s__Text_pos
string s__Text_HASH_ID = "FrameTextStruct"
string s__Text_FRAME_TYPE = "ChatText1"
integer s__Text_START = 1600
integer s__Text_CUR_INDEX = 0
integer s__Text_SIZE = 100

//Generated allocator of Text
function s__Text__allocate takes nothing returns integer
    local integer this_ = si__Text_F
    if this_ != 0 then
        set si__Text_F = si__Text_V[this_]
    else
        set si__Text_I = si__Text_I + 1
        set this_ = si__Text_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Text_V[this_] = -1
    return this_
endfunction

//Generated destructor of Text
function s__Text_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Text_V[this_] != -1 then
        return
    endif
    set si__Text_V[this_] = si__Text_F
    set si__Text_F = this_
endfunction

function s__Text_hide takes integer this_ returns nothing
    call HideCLayer(s__Text_frame[this_])
endfunction        

function s__Text_show takes integer this_ returns nothing
    call ShowCLayer(s__Text_frame[this_])
endfunction     

function s__Text_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Text_HASH_ID + "|" + id), StringHash(s__Text_HASH_ID))
endfunction

function s__Text_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Text_HASH_ID + "|" + id), StringHash(s__Text_HASH_ID), obj)
endfunction

function s__Text_incIndex takes nothing returns nothing
    set s__Text_CUR_INDEX = s__Text_CUR_INDEX + 1
    if s__Text_CUR_INDEX > s__Text_START + s__Text_SIZE then
        set s__Text_CUR_INDEX = s__Text_START
    endif
endfunction

function s__Text_setText takes integer this_, string text returns nothing
    set s__Text_text[this_] = text
    call SetFrameText(s__Text_frame[this_] , text)
endfunction

function s__Text_make takes string id, integer parent, string text, integer pos returns integer
    local integer obj = s__Text__allocate()

    set s__Text_id[obj] = id
    set s__Text_index[obj] = s__Text_START + s__Text_CUR_INDEX
    set s__Text_frame[obj] = CreateCFrameByTagNameEx(s__Text_FRAME_TYPE , parent , 0 , 0 , s__Text_index[obj])
    set s__Text_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Text_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Text_frame[obj] , text)
    call HideCLayer(s__Text_frame[obj])

    call s__Text_incIndex()
    call s__Text_setObj(id , obj)

    return obj
endfunction 
