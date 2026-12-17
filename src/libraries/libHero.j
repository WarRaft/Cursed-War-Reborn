integer heroReviveTextFrame = 0
integer heroReviveText
integer array s__playerHeroLifesFrame

function createKillerTextTag takes unit whichUnit, string whichString returns texttag
    return createTextTag(whichString + "!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 55 , 255 , 55 , 25 , 1.0)
endfunction

function libHero__showHeroLifes takes integer playerId returns nothing
    local integer user = sc__User_get(playerId)
    local integer i = 0

    loop
        exitwhen i > HERO_LIFES
        if i >= s__User_heroLifes[user] then
            if s__User_isLocalPlayer(user) then
                call s__Icon_hide(s__playerHeroLifesFrame[i])
            endif
        else
            if s__User_isLocalPlayer(user) then
                call s__Icon_show(s__playerHeroLifesFrame[i])
            endif
        endif
        set i = i + 1
    endloop
endfunction

function libHero__checkUnitType takes nothing returns boolean
    return IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function libHero_onReviveEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(s__Spell_ownerId[spell])

    call ReviveHero(s__Spell_target[spell], s__User_startLocX[user], s__User_startLocY[user], true)

    if s__User_isLocalPlayer(user) then
        call s__Title_hide(heroReviveTextFrame)
    endif
endfunction

function libHero_reviveLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(s__Spell_ownerId[spell])
    local string text = I2S(R2I(s__Spell_time[spell]))

    if UnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
        return
    endif

    if s__Spell_time[spell] < 10 then
        set text = "0" + I2S(R2I(s__Spell_time[spell]))
    endif

    if s__User_isLocalPlayer(user) then
        call s__Title_setText(heroReviveTextFrame, "|c00FFFFFF" + text + "|r")
    endif
endfunction

function libHero__StartRev takes nothing returns nothing
    local integer spell = s__Spell_make()
    local unit u = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(u))
    local string nameKiller = GetPlayerName(GetOwningPlayer(GetKillingUnit()))
    local real resTime = s__User_getHeroReviveTime(user)

    if resTime <= 0 then
        call error(GetPlayerName(GetOwningPlayer(u)) + " Incorrect res time: " + R2S(resTime))
    endif

    call createKillerTextTag(u , nameKiller)

    if not s__User_isBaseAlive(user) then
        if GetKillingUnit() != null then
            call s__User_decreaseHeroLifes(user)
        endif
        call createLocalTextTag(s__User_playerObj[user] , "Осталось жизней: " + I2S(s__User_heroLifes[user]) , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        call libHero__showHeroLifes(s__User_id[user])
    endif

    if s__User_isBaseAlive(user) or s__User_isHeroHasLifes(user) then
        if s__User_isLocalPlayer(user) then
            call s__Title_show(heroReviveTextFrame)
            call s__Title_setText(heroReviveTextFrame, "|c00FFFFFF" + I2S(R2I(resTime)) + "|r")
        endif

        set s__Spell_name[spell] = "HeroRevive"
        set s__Spell_ownerId[spell] = s__User_id[user]
        set s__Spell_target[spell] = u
        set s__Spell_time[spell] = resTime
        set s__Spell_isExpired[spell] = true
        set s__Spell_periodic[spell] = 1.
        set s__Spell_onLoopMethod[spell] = "libHero_reviveLoop"
        set s__Spell_onEndMethod[spell] = "libHero_onReviveEnd"

        call s__periodicSpell_newWithStruct(spell)
    else
        call s__Spell_destroy(spell)
    endif

endfunction

function libHero__createReviveTextFrame takes nothing returns nothing
    local integer i = 0

    loop
        exitwhen i >= HERO_LIFES
        set s__playerHeroLifesFrame[i] = s__Icon_make("playerHeroLifesIcon|" + I2S(i) , GetGameUI() , "ReplaceableTextures\\CommandButtons\\BTNSkillz.tga" , s__Vector2_makeFromPoint(.055 + .0155 * i , .56) , s__Vector2_makeFromPoint(.0225 , .0225))
        set i = i + 1
    endloop

    set heroReviveTextFrame = s__Title_make("heroReviveText" , GetGameUI() , "0" , s__Vector2_makeFromPoint(.016 , .5625))
endfunction

function libHero__init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call addTimeTrigger(function libHero__createReviveTextFrame , null , .1)

    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
    call TriggerAddCondition(t, Condition(function libHero__checkUnitType))
    call TriggerAddAction(t, function libHero__StartRev)

endfunction
