integer si__TalentsUI_arrI = 0
integer si__TalentsUI_arrN = 0
integer array si__TalentsUI_arr
integer array si__TalentsUI_arrV
trigger st__TalentsUI_getByStrId
function s__TalentsUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__TalentsUI_header[this_])
    call s__Background_hide(s__TalentsUI_attBg[this_])
    call s__Background_hide(s__TalentsUI_resBg[this_])
    call s__Background_hide(s__TalentsUI_heroBg[this_])
    call s__Background_hide(s__TalentsUI_footer[this_])
    call s__Text_hide(s__TalentsUI_attTitle[this_])
    call s__Text_hide(s__TalentsUI_resTitle[this_])
    call s__Text_hide(s__TalentsUI_heroTitle[this_])
    call s__Title_hide(s__TalentsUI_title[this_])
    call s__Title_hide(s__TalentsUI_name[this_])
    call s__Text_hide(s__TalentsUI_description[this_])

    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_hide(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__TalentsUI_onUIInit takes integer this_ returns nothing
    set s__TalentsUI_header[this_] = s__Background_make("TalentsHeaderBg" , s__Vector2_makeFromPoint(.4 , .52) , s__Vector2_makeFromPoint(.2 , .05))

    //set bg = Background.make("TalentsBg", Vector2.makeFromPoint(.4, .335), Vector2.makeFromPoint(.4, .3))

    set s__TalentsUI_attBg[this_] = s__Background_make("attTalentsBg" , s__Vector2_makeFromPoint(.15 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_resBg[this_] = s__Background_make("resTalentsBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_heroBg[this_] = s__Background_make("heroTalentsBg" , s__Vector2_makeFromPoint(.65 , .365) , s__Vector2_makeFromPoint(.25 , .25))

    set s__TalentsUI_footer[this_] = s__Background_make("TalentsFooterBg" , s__Vector2_makeFromPoint(.4 , .2) , s__Vector2_makeFromPoint(.4 , .075))

    set s__TalentsUI_attTitle[this_] = s__Text_make("attTalentsTitle" , s__Background_frame[s__TalentsUI_attBg[this_]] , "Атака" , s__Vector2_makeFromPoint(.14 , .47))
    set s__TalentsUI_resTitle[this_] = s__Text_make("resTalentsTitle" , s__Background_frame[s__TalentsUI_resBg[this_]] , "Ресурсы" , s__Vector2_makeFromPoint(.38 , .47))
    set s__TalentsUI_heroTitle[this_] = s__Text_make("heroTalentsTitle" , s__Background_frame[s__TalentsUI_heroBg[this_]] , "Герои" , s__Vector2_makeFromPoint(.64 , .47))

    set s__TalentsUI_title[this_] = s__Title_make("TalentsTitle" , s__Background_frame[s__TalentsUI_header[this_]] , "ВЫБОР ТАЛАНТА" , s__Vector2_makeFromPoint(.35 , .525))
    set s__TalentsUI_name[this_] = s__Title_make("TalentName" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .23))
    set s__TalentsUI_description[this_] = s__Text_make("talentDescription" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .21))
    call SetCLayoutFrameWidth(s__Text_frame[s__TalentsUI_description[this_]] , .35)

    set lj_int = this_
    call ExecuteFunc("s__TalentsUI_makeAttButtons")
    call ExecuteFunc("s__TalentsUI_makeResButtons")
    call ExecuteFunc("s__TalentsUI_makeHeroButtons")
    //call ExecuteFunc("s__TalentsUI_makeAllButtons")

    set lj_selector = s__Selector_make("talentSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))

    call sc__TalentsUI_hide(this_)
endfunction

function s__TalentsUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__TalentsUI_header[this_])
    call s__Background_show(s__TalentsUI_attBg[this_])
    call s__Background_show(s__TalentsUI_resBg[this_])
    call s__Background_show(s__TalentsUI_heroBg[this_])
    call s__Background_show(s__TalentsUI_footer[this_])
    call s__Text_show(s__TalentsUI_attTitle[this_])
    call s__Text_show(s__TalentsUI_resTitle[this_])
    call s__Text_show(s__TalentsUI_heroTitle[this_])
    call s__Title_show(s__TalentsUI_title[this_])

    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_show(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
endfunction

function s__TalentsUI_updateInfo takes integer this_, integer talentId returns nothing

    call s__Title_setText(s__TalentsUI_name[this_], s__TalentsTitle[talentId])
    call s__Text_setText(s__TalentsUI_description[this_], s__TalentsDesc[talentId])

    call s__Title_show(s__TalentsUI_name[this_])
    call s__Text_show(s__TalentsUI_description[this_])
endfunction

//Generated method caller for TalentsUI.hide
function sc__TalentsUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[37])
endfunction

//Generated method caller for TalentsUI.onUIInit
function sc__TalentsUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[37])
endfunction

//Generated method caller for TalentsUI.show
function sc__TalentsUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[37])
endfunction

//Generated method caller for TalentsUI.updateInfo
function sc__TalentsUI_updateInfo takes integer this_, integer talentId returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = talentId
    call TriggerEvaluate(st__TalentsUI_updateInfo)
endfunction

//Generated allocator of TalentsUI
function s__TalentsUI__allocate takes nothing returns integer
    local integer kthis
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
    set si__uiElement_type[this_] = 37
    if si__TalentsUI_arrN == 0 then
        set si__TalentsUI_arrI = si__TalentsUI_arrI + 1
        set kthis = si__TalentsUI_arrI
        if kthis > 126 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__TalentsUI_arrV[si__TalentsUI_arrN]
        set si__TalentsUI_arrN = si__TalentsUI_arrN - 1
    endif
    set si__TalentsUI_arr[this_] = kthis
    set s__TalentsUI_btns[this_] = (kthis - 1) * 64
    set si__uiElement_V[this_] = -1
    return this_
endfunction

function s__TalentsUI_make takes string id returns integer
    local integer obj = s__TalentsUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__TalentsUI_onInit takes nothing returns nothing
    call s__TalentsUI_make("TalentsWindow")
endfunction

function sa__TalentsUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__TalentsUI_arrN = si__TalentsUI_arrN + 1
    set kthis = si__TalentsUI_arr[this_]
    set si__TalentsUI_arrV[si__TalentsUI_arrN] = kthis
    return true
endfunction

function sa__TalentsUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    set s__TalentsUI_header[this_] = s__Background_make("TalentsHeaderBg" , s__Vector2_makeFromPoint(.4 , .52) , s__Vector2_makeFromPoint(.2 , .05))
    set s__TalentsUI_attBg[this_] = s__Background_make("attTalentsBg" , s__Vector2_makeFromPoint(.15 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_resBg[this_] = s__Background_make("resTalentsBg" , s__Vector2_makeFromPoint(.4 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_heroBg[this_] = s__Background_make("heroTalentsBg" , s__Vector2_makeFromPoint(.65 , .365) , s__Vector2_makeFromPoint(.25 , .25))
    set s__TalentsUI_footer[this_] = s__Background_make("TalentsFooterBg" , s__Vector2_makeFromPoint(.4 , .2) , s__Vector2_makeFromPoint(.4 , .075))
    set s__TalentsUI_attTitle[this_] = s__Text_make("attTalentsTitle" , s__Background_frame[s__TalentsUI_attBg[this_]] , "Атака" , s__Vector2_makeFromPoint(.14 , .47))
    set s__TalentsUI_resTitle[this_] = s__Text_make("resTalentsTitle" , s__Background_frame[s__TalentsUI_resBg[this_]] , "Ресурсы" , s__Vector2_makeFromPoint(.38 , .47))
    set s__TalentsUI_heroTitle[this_] = s__Text_make("heroTalentsTitle" , s__Background_frame[s__TalentsUI_heroBg[this_]] , "Герои" , s__Vector2_makeFromPoint(.64 , .47))
    set s__TalentsUI_title[this_] = s__Title_make("TalentsTitle" , s__Background_frame[s__TalentsUI_header[this_]] , "ВЫБОР ТАЛАНТА" , s__Vector2_makeFromPoint(.35 , .525))
    set s__TalentsUI_name[this_] = s__Title_make("TalentName" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .23))
    set s__TalentsUI_description[this_] = s__Text_make("talentDescription" , s__Background_frame[s__TalentsUI_footer[this_]] , "???" , s__Vector2_makeFromPoint(.225 , .21))
    call SetCLayoutFrameWidth(s__Text_frame[s__TalentsUI_description[this_]] , .35)
    set lj_int = this_
    call ExecuteFunc("s__TalentsUI_makeAttButtons")
    call ExecuteFunc("s__TalentsUI_makeResButtons")
    call ExecuteFunc("s__TalentsUI_makeHeroButtons")
    set lj_selector = s__Selector_make("talentSelector" , s__Vector2_makeFromPoint(.0 , .0) , s__Vector2_makeFromPoint(.05 , .05))
    call sc__TalentsUI_hide(this_)
    return true
endfunction

function sa__TalentsUI_updateInfo takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer talentId = f__arg_integer1
    call s__Title_setText(s__TalentsUI_name[this_], s__TalentsTitle[talentId])
    call s__Text_setText(s__TalentsUI_description[this_], s__TalentsDesc[talentId])
    call s__Title_show(s__TalentsUI_name[this_])
    call s__Text_show(s__TalentsUI_description[this_])
    return true
endfunction

function sa__TalentsUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__TalentsUI_header[this_])
    call s__Background_show(s__TalentsUI_attBg[this_])
    call s__Background_show(s__TalentsUI_resBg[this_])
    call s__Background_show(s__TalentsUI_heroBg[this_])
    call s__Background_show(s__TalentsUI_footer[this_])
    call s__Text_show(s__TalentsUI_attTitle[this_])
    call s__Text_show(s__TalentsUI_resTitle[this_])
    call s__Text_show(s__TalentsUI_heroTitle[this_])
    call s__Title_show(s__TalentsUI_title[this_])
    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_show(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction

function sa__TalentsUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__TalentsUI_header[this_])
    call s__Background_hide(s__TalentsUI_attBg[this_])
    call s__Background_hide(s__TalentsUI_resBg[this_])
    call s__Background_hide(s__TalentsUI_heroBg[this_])
    call s__Background_hide(s__TalentsUI_footer[this_])
    call s__Text_hide(s__TalentsUI_attTitle[this_])
    call s__Text_hide(s__TalentsUI_resTitle[this_])
    call s__Text_hide(s__TalentsUI_heroTitle[this_])
    call s__Title_hide(s__TalentsUI_title[this_])
    call s__Title_hide(s__TalentsUI_name[this_])
    call s__Text_hide(s__TalentsUI_description[this_])
    loop
        exitwhen i > MAX_TALENT_CAT_SLOTS * 3
        call s__TalentButtonUI_hide(s___TalentsUI_btns[s__TalentsUI_btns[this_] + i])
        set i = i + 1
    endloop
    return true
endfunction
