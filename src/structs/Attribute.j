integer si__Attribute_F = 0
integer si__Attribute_I = 0
integer array si__Attribute_V
string array s__Attribute_id
integer array s__Attribute_index
integer array s__Attribute_iconIndex
integer array s__Attribute_frame
integer array s__Attribute_iconFrame
string array s__Attribute_text
string array s__Attribute_texture
integer array s__Attribute_pos
integer array s__Attribute_iconPos
integer array s__Attribute_iconSize

//Generated allocator of Attribute
function s__Attribute__allocate takes nothing returns integer
    local integer this_ = si__Attribute_F
    if this_ != 0 then
        set si__Attribute_F = si__Attribute_V[this_]
    else
        set si__Attribute_I = si__Attribute_I + 1
        set this_ = si__Attribute_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Attribute_V[this_] = -1
    return this_
endfunction

//Generated destructor of Attribute
function s__Attribute_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Attribute_V[this_] != -1 then
        return
    endif
    set si__Attribute_V[this_] = si__Attribute_F
    set si__Attribute_F = this_
endfunction

function s__Attribute_setText takes integer this_, string text returns nothing
    set s__Attribute_text[this_] = text
    call SetFrameText(s__Attribute_frame[this_] , text)
endfunction

function s__Attribute_hide takes integer this_ returns nothing
    call HideCLayer(s__Attribute_frame[this_])
    call HideCLayer(s__Attribute_iconFrame[this_])
endfunction        

function s__Attribute_show takes integer this_ returns nothing
    call ShowCLayer(s__Attribute_frame[this_])
    call ShowCLayer(s__Attribute_iconFrame[this_])
endfunction     

function s__Attribute_get takes string id returns integer
    return LoadInteger(hash, StringHash(libFrameAttribute___HASH_ID + "|" + id), StringHash(libFrameAttribute___HASH_ID))
endfunction

function s__Attribute_setObj takes string id, integer obj returns nothing
    call SaveInteger(hash, StringHash(libFrameAttribute___HASH_ID + "|" + id), StringHash(libFrameAttribute___HASH_ID), obj)
endfunction

function s__Attribute_incIndex takes nothing returns nothing
    set libFrameAttribute___CUR_INDEX = libFrameAttribute___CUR_INDEX + 1
    if libFrameAttribute___CUR_INDEX > libFrameAttribute___START + libFrameAttribute___SIZE then
        set libFrameAttribute___CUR_INDEX = libFrameAttribute___START
    endif
endfunction

function s__Attribute_make takes string id, string text, string texture, integer pos, integer iconPos, integer iconSize returns integer
    local integer obj = s__Attribute__allocate()

    set s__Attribute_id[obj] = id
    set s__Attribute_index[obj] = libFrameAttribute___START + libFrameAttribute___CUR_INDEX
    set s__Attribute_frame[obj] = CreateCFrameByTagNameEx(libFrameAttribute___TEXT_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Attribute_index[obj])
    set s__Attribute_pos[obj] = pos

    call SetFrameAbsolutePoint(s__Attribute_frame[obj] , 0 , sc__Vector2_getX(pos) , sc__Vector2_getY(pos))
    call SetFrameText(s__Attribute_frame[obj] , text)
    call HideCLayer(s__Attribute_frame[obj])

    call s__Attribute_incIndex()

    set s__Attribute_iconIndex[obj] = libFrameAttribute___START + libFrameAttribute___CUR_INDEX
    set s__Attribute_iconFrame[obj] = CreateCFrameByTagNameEx(libFrameAttribute___ICON_FRAME_TYPE , GetGameUI() , 0 , 0 , s__Attribute_iconIndex[obj])
    set s__Attribute_texture[obj] = texture
    set s__Attribute_iconPos[obj] = iconPos
    set s__Attribute_iconSize[obj] = iconSize

    call SetCBackDropFrameTexture(s__Attribute_iconFrame[obj] , texture , false)
    call SetCLayoutFrameSize(s__Attribute_iconFrame[obj] , sc__Vector2_getX(iconSize) , sc__Vector2_getY(iconSize))
    call SetFrameAbsolutePoint(s__Attribute_iconFrame[obj] , 4 , sc__Vector2_getX(iconPos) , sc__Vector2_getY(iconPos))
    call HideCLayer(s__Attribute_iconFrame[obj])

    call s__Attribute_incIndex()
    call s__Attribute_setObj(id , obj)

    return obj
endfunction 
