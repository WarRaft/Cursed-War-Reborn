integer si__Icon_F = 0
integer si__Icon_I = 0
integer array si__Icon_V
string array s__Icon_id
integer array s__Icon_index
integer array s__Icon_frame
string array s__Icon_texture
integer array s__Icon_pos
integer array s__Icon_size
string s__Icon_HASH_ID = "FrameIconStruct"
string s__Icon_FRAME_TYPE = "HeroBackdrop"
integer s__Icon_START = 1900
integer s__Icon_CUR_INDEX = 0
integer s__Icon_SIZE = 100

//Generated allocator of Icon
function s__Icon__allocate takes nothing returns integer
    local integer this_ = si__Icon_F
    if this_ != 0 then
        set si__Icon_F = si__Icon_V[this_]
    else
        set si__Icon_I = si__Icon_I + 1
        set this_ = si__Icon_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Icon_V[this_] = -1
    return this_
endfunction

//Generated destructor of Icon
function s__Icon_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Icon_V[this_] != -1 then
        return
    endif
    set si__Icon_V[this_] = si__Icon_F
    set si__Icon_F = this_
endfunction

function s__Icon_hide takes integer this_ returns nothing
    call HideCLayer(s__Icon_frame[this_])
endfunction        

function s__Icon_show takes integer this_ returns nothing
    call ShowCLayer(s__Icon_frame[this_])
endfunction     

function s__Icon_get takes string id returns integer
    return LoadInteger(hash, StringHash(s__Icon_HASH_ID + "|" + id), StringHash(s__Icon_HASH_ID))
endfunction

function s__Icon_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(s__Icon_HASH_ID + "|" + id), StringHash(s__Icon_HASH_ID), obj)
endfunction

function s__Icon_incIndex takes nothing returns nothing
    set s__Icon_CUR_INDEX = s__Icon_CUR_INDEX + 1
    if s__Icon_CUR_INDEX > s__Icon_START + s__Icon_SIZE then
        set s__Icon_CUR_INDEX = s__Icon_START
    endif
endfunction

function s__Icon_setTexture takes integer this_, string value returns nothing
    call SetCBackDropFrameTexture(s__Icon_frame[this_] , value , false)
endfunction

function s__Icon_make takes string id, integer parent, string texture, integer pos, integer size returns integer
    local integer obj = s__Icon__allocate()

    set s__Icon_id[obj] = id
    set s__Icon_index[obj] = s__Icon_START + s__Icon_CUR_INDEX
    set s__Icon_frame[obj] = CreateCFrameByTagNameEx(s__Icon_FRAME_TYPE , parent , 0 , 0 , s__Icon_index[obj])
    set s__Icon_texture[obj] = texture
    set s__Icon_pos[obj] = pos
    set s__Icon_size[obj] = size

    call SetCBackDropFrameTexture(s__Icon_frame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Icon_frame[obj] , sc__Vector2_getX(size) , sc__Vector2_getY(size))
    call SetFrameAbsolutePoint(s__Icon_frame[obj] , 4 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call HideCLayer(s__Icon_frame[obj])

    call s__Icon_incIndex()
    call s__Icon_setObj(id , obj)

    return obj
endfunction 
