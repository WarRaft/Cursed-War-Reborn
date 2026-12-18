function s__QRCodeUI_get takes integer id returns integer
    return LoadInteger(hash, StringHash("customUI" + "|" + I2S(id)), StringHash("customUIObj"))
endfunction

function s__QRCodeUI_onUIInit takes integer this_ returns nothing
    set s__QRCodeUI_qrcode[this_] = Icon.make("QRCode", GetGameUI(), "qrtg.tga", Vector2.makeFromPoint(.005, .0125), Vector2.makeFromPoint(.075, .075))
    call Icon(s__QRCodeUI_qrcode[this_]).show()

    set s__QRCodeUI_url[this_] = Text.make("QRText", GetGameUI(), "t.me/librehub", Vector2.makeFromPoint(.0385, .019))
    call Text(s__QRCodeUI_url[this_]).show()
endfunction

//Generated allocator of QRCodeUI
function s__QRCodeUI__allocate takes nothing returns integer
    local integer this_ = si__uiElement_F
    if this_ != 0 then
        set si__uiElement_F = si__uiElement_V[this_]
    else
        set si__uiElement_I = si__uiElement_I + 1
        set this_ = si__uiElement_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__uiElement_parent[this_] = 0
    set s__uiElement_isHovering[this_] = false
    set s__uiElement_isPreviousHovered[this_] = false
    set s__uiElement_isPeriodic[this_] = false
    set si__uiElement_type[this_] = 35

    set si__uiElement_V[this_] = -1
    return this_
endfunction

function s__QRCodeUI_make takes string id returns integer
    local integer obj = s__QRCodeUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__QRCodeUI_onInit takes nothing returns nothing
    call s__QRCodeUI_make("QRCode")
endfunction

function sa__QRCodeUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__QRCodeUI_qrcode[this_] = Icon.make("QRCode", GetGameUI(), "qrtg.tga", Vector2.makeFromPoint(.005, .0125), Vector2.makeFromPoint(.075, .075))
    call Icon(s__QRCodeUI_qrcode[this_]).show()
    set s__QRCodeUI_url[this_] = Text.make("QRText", GetGameUI(), "t.me/librehub", Vector2.makeFromPoint(.0385, .019))
    call Text(s__QRCodeUI_url[this_]).show()
    return true
endfunction

//Generated method caller for QRCodeUI.onUIInit
function sc__QRCodeUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[35])
endfunction
