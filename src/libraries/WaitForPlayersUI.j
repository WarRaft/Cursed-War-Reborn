integer si__WaitForPlayersUI_arrI = 0
integer si__WaitForPlayersUI_arrN = 0
integer array si__WaitForPlayersUI_arr
integer array si__WaitForPlayersUI_arrV
trigger st__WaitForPlayersUI_getByStrId
constant string WaitForPlayersUI___WAIT_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp"
constant string WaitForPlayersUI___DISABLED_PLAYER_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNCancel.blp"
constant string WaitForPlayersUI___READY_TEXTURE = "ReplaceableTextures\\CommandButtons\\BTNSkillz.blp"

function s__WaitForPlayersUI_clearUserPick takes integer this_, integer uid returns nothing
    call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
endfunction

function s__WaitForPlayersUI_hide takes integer this_ returns nothing
    local integer i = 0

    call s__Background_hide(s__WaitForPlayersUI_bg[this_])
    call s__Title_hide(s__WaitForPlayersUI_title[this_])

    loop
        exitwhen i == 6
        call s__Text_hide(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i])
        set i = i + 1
    endloop

    call s__Text_hide(s__WaitForPlayersUI_repickTooltip[this_])
endfunction

function s__WaitForPlayersUI_onPeriodic takes integer this_, real period returns nothing
    local integer i = 0
    local integer j = 0
    local integer u1
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает талант...")
            elseif not s__User_isRacePrePicked(u) then
                call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i], getTalentIcon(s__User_prePickedTalentId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает расу...")
            else
                call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i], getRaceIcon(s__User_prePickedRaceId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r готов.")
                call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___READY_TEXTURE)
            endif

            set j = 0
            loop
                exitwhen j == 6
                set u1 = sc__User_get(j)
                if s__User_isActive(u1) and isAlly(s__User_playerObj[u] , s__User_playerObj[u1]) then
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_show(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_show(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                else
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                endif
                set j = j + 1
            endloop
        else
            call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___DISABLED_PLAYER_TEXTURE)
            call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], "|c00808080Неактивен...|r")
        endif
        set i = i + 1
    endloop
endfunction

function s__WaitForPlayersUI_onUIInit takes integer this_ returns nothing
    local integer iconSize = s__Vector2_makeFromPoint(.025 , .025)
    local integer i = 0

    set s__WaitForPlayersUI_bg[this_] = s__Background_make("WaitForPlayersWinBg" , s__Vector2_makeFromPoint(.4 , .395) , s__Vector2_makeFromPoint(.2 , .23))
    set s__WaitForPlayersUI_title[this_] = s__Title_make("WaitForPlayersWinTitle" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "ОЖИДАНИЕ ИГРОКОВ" , s__Vector2_makeFromPoint(.33 , .485))

    loop
        exitwhen i == 6
        set s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i] = s__Icon_make("WaitForPlayersIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___WAIT_TEXTURE , s__Vector2_makeFromPoint(.32 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i] = s__Text_make("WaitForPlayersText" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , GetPlayerName(Player(i)) , s__Vector2_makeFromPoint(.33 , .45 - .025 * i))
        set s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i] = s__Icon_make("WaitForPlayersTalentIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.465 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i] = s__Icon_make("WaitForPlayersRaceIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.485 , .445 - .025 * i) , iconSize)
        set i = i + 1
    endloop

    set s__WaitForPlayersUI_repickTooltip[this_] = s__Text_make("repickTooltip" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "-repick чтобы перевыбрать талант и расу." , s__Vector2_makeFromPoint(.3125 , .3))
endfunction

function s__WaitForPlayersUI_show takes integer this_ returns nothing
    local integer i = 0

    call s__Background_show(s__WaitForPlayersUI_bg[this_])
    call s__Title_show(s__WaitForPlayersUI_title[this_])

    loop
        exitwhen i == 6
        call s__Text_show(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_show(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        set i = i + 1
    endloop

    call s__Text_show(s__WaitForPlayersUI_repickTooltip[this_])
endfunction

//Generated method caller for WaitForPlayersUI.getByStrId
function sc__WaitForPlayersUI_getByStrId takes string id returns integer
    return LoadInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"))
endfunction

//Generated method caller for WaitForPlayersUI.hide
function sc__WaitForPlayersUI_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[45])
endfunction

//Generated method caller for WaitForPlayersUI.onPeriodic
function sc__WaitForPlayersUI_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[45])
endfunction

//Generated method caller for WaitForPlayersUI.onUIInit
function sc__WaitForPlayersUI_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[45])
endfunction

//Generated method caller for WaitForPlayersUI.show
function sc__WaitForPlayersUI_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[45])
endfunction

//Generated allocator of WaitForPlayersUI
function s__WaitForPlayersUI__allocate takes nothing returns integer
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
    set si__uiElement_type[this_] = 45
    if si__WaitForPlayersUI_arrN == 0 then
        set si__WaitForPlayersUI_arrI = si__WaitForPlayersUI_arrI + 1
        set kthis = si__WaitForPlayersUI_arrI
        if kthis > 1637 then
            set si__uiElement_V[this_] = si__uiElement_F
            set si__uiElement_F = this_
            return 0
        endif
    else
        set kthis = si__WaitForPlayersUI_arrV[si__WaitForPlayersUI_arrN]
        set si__WaitForPlayersUI_arrN = si__WaitForPlayersUI_arrN - 1
    endif
    set si__WaitForPlayersUI_arr[this_] = kthis
    set s__WaitForPlayersUI_playersNicks[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersIcons[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersTalent[this_] = (kthis - 1) * 5
    set s__WaitForPlayersUI_playersRace[this_] = (kthis - 1) * 5
    set s__uiElement_isPeriodic[this_] = true
    set si__uiElement_V[this_] = -1
    return this_
endfunction

function s__WaitForPlayersUI_make takes string id returns integer
    local integer obj = s__WaitForPlayersUI__allocate()
    set s__uiElement_id[obj] = id
    call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
    call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
    set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
    return obj
endfunction

function s__WaitForPlayersUI_onInit takes nothing returns nothing
    call s__WaitForPlayersUI_make("WaitForPlayersWin")
endfunction

function sa__WaitForPlayersUI__disposeArrays takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer kthis
    set si__WaitForPlayersUI_arrN = si__WaitForPlayersUI_arrN + 1
    set kthis = si__WaitForPlayersUI_arr[this_]
    set si__WaitForPlayersUI_arrV[si__WaitForPlayersUI_arrN] = kthis
    return true
endfunction

function sa__WaitForPlayersUI_clearUserPick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer uid = f__arg_integer1
    call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + uid], WaitForPlayersUI___WAIT_TEXTURE)
    return true
endfunction

function sa__WaitForPlayersUI_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    local integer j = 0
    local integer u1
    local integer u
    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) then
            if not s__User_isTalentPrePicked(u) then
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает талант...")
            elseif not s__User_isRacePrePicked(u) then
                call s__Icon_setTexture(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i], getTalentIcon(s__User_prePickedTalentId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r выбирает расу...")
            else
                call s__Icon_setTexture(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i], getRaceIcon(s__User_prePickedRaceId[u]))
                call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], s__User_getColorHex(u) + s__User_defaultName[u] + "|r готов.")
                call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___READY_TEXTURE)
            endif
            set j = 0
            loop
                exitwhen j == 6
                set u1 = sc__User_get(j)
                if s__User_isActive(u1) and isAlly(s__User_playerObj[u] , s__User_playerObj[u1]) then
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_show(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_show(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                else
                    if s__User_isLocalPlayer(u) then
                        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + j])
                        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + j])
                    endif
                endif
                set j = j + 1
            endloop
        else
            call s__Icon_setTexture(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i], WaitForPlayersUI___DISABLED_PLAYER_TEXTURE)
            call s__Text_setText(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i], "|c00808080Неактивен...|r")
        endif
        set i = i + 1
    endloop
    return true
endfunction

function sa__WaitForPlayersUI_onUIInit takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer iconSize = s__Vector2_makeFromPoint(.025 , .025)
    local integer i = 0
    set s__WaitForPlayersUI_bg[this_] = s__Background_make("WaitForPlayersWinBg" , s__Vector2_makeFromPoint(.4 , .395) , s__Vector2_makeFromPoint(.2 , .23))
    set s__WaitForPlayersUI_title[this_] = s__Title_make("WaitForPlayersWinTitle" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "ОЖИДАНИЕ ИГРОКОВ" , s__Vector2_makeFromPoint(.33 , .485))
    loop
        exitwhen i == 6
        set s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i] = s__Icon_make("WaitForPlayersIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___WAIT_TEXTURE , s__Vector2_makeFromPoint(.32 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i] = s__Text_make("WaitForPlayersText" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , GetPlayerName(Player(i)) , s__Vector2_makeFromPoint(.33 , .45 - .025 * i))
        set s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i] = s__Icon_make("WaitForPlayersTalentIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.465 , .445 - .025 * i) , iconSize)
        set s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i] = s__Icon_make("WaitForPlayersRaceIcon" + I2S(i) , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , WaitForPlayersUI___DISABLED_PLAYER_TEXTURE , s__Vector2_makeFromPoint(.485 , .445 - .025 * i) , iconSize)
        set i = i + 1
    endloop
    set s__WaitForPlayersUI_repickTooltip[this_] = s__Text_make("repickTooltip" , s__Background_frame[s__WaitForPlayersUI_bg[this_]] , "-repick чтобы перевыбрать талант и расу." , s__Vector2_makeFromPoint(.3125 , .3))
    return true
endfunction

function sa__WaitForPlayersUI_show takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_show(s__WaitForPlayersUI_bg[this_])
    call s__Title_show(s__WaitForPlayersUI_title[this_])
    loop
        exitwhen i == 6
        call s__Text_show(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_show(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        set i = i + 1
    endloop
    call s__Text_show(s__WaitForPlayersUI_repickTooltip[this_])
    return true
endfunction

function sa__WaitForPlayersUI_hide takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer i = 0
    call s__Background_hide(s__WaitForPlayersUI_bg[this_])
    call s__Title_hide(s__WaitForPlayersUI_title[this_])
    loop
        exitwhen i == 6
        call s__Text_hide(s___WaitForPlayersUI_playersNicks[s__WaitForPlayersUI_playersNicks[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersIcons[s__WaitForPlayersUI_playersIcons[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersTalent[s__WaitForPlayersUI_playersTalent[this_] + i])
        call s__Icon_hide(s___WaitForPlayersUI_playersRace[s__WaitForPlayersUI_playersRace[this_] + i])
        set i = i + 1
    endloop
    call s__Text_hide(s__WaitForPlayersUI_repickTooltip[this_])
    return true
endfunction

function sa__WaitForPlayersUI_getByStrId takes nothing returns boolean
    local string id = f__arg_string1
    set f__result_integer = LoadInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"))
    return true
endfunction
