integer si__Button_F = 0
integer si__Button_I = 0
integer array si__Button_V
string array s__Button_id
integer array s__Button_index
integer array s__Button_frame
string array s__Button_texture
integer array s__Button_pos
integer array s__Button_size
string s__Button_HASH_ID = "ButtonStruct"
string s__Button_FRAME_TYPE = "ButtonChat"
integer s__Button_START = 2200
integer s__Button_CUR_INDEX = 0
integer s__Button_SIZE = 100

//Generated allocator of Button
function s__Button__allocate takes nothing returns integer
    local integer this_ = si__Button_F
    if this_ != 0 then
        set si__Button_F = si__Button_V[this_]
    else
        set si__Button_I = si__Button_I + 1
        set this_ = si__Button_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Button_V[this_] = -1
    return this_
endfunction

//Generated destructor of Button
function s__Button_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Button_V[this_] != -1 then
        return
    endif
    set si__Button_V[this_] = si__Button_F
    set si__Button_F = this_
endfunction

function s__Button_hide takes integer this_ returns nothing
    call HideCLayer(s__Button_frame[this_])
endfunction        

function s__Button_show takes integer this_ returns nothing
    call ShowCLayer(s__Button_frame[this_])
endfunction     

function s__Button_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Button_HASH_ID + "|" + id), StringHash(s__Button_HASH_ID))
endfunction

function s__Button_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Button_HASH_ID + "|" + id), StringHash(s__Button_HASH_ID), obj)
endfunction

function s__Button_incIndex takes nothing returns nothing
    set s__Button_CUR_INDEX = s__Button_CUR_INDEX + 1
    if s__Button_CUR_INDEX > s__Button_START + s__Button_SIZE then
        set s__Button_CUR_INDEX = s__Button_START
    endif
endfunction

function s__Button_make takes string id, integer parent, string texture, integer pos, integer size returns integer
    local integer obj = s__Button__allocate()

    set s__Button_id[obj] = id
    set s__Button_index[obj] = s__Button_START + s__Button_CUR_INDEX
    set s__Button_frame[obj] = CreateCFrameByTagNameEx(s__Button_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Button_index[obj])
    set s__Button_texture[obj] = texture
    set s__Button_pos[obj] = pos
    set s__Button_size[obj] = size

    call SetCBackDropFrameTexture(s__Button_frame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Button_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Button_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetCLayerAlpha(s__Button_frame[obj] , 0)

    call s__Button_incIndex()
    call s__Button_setObj(id , obj)

    return obj
endfunction 
