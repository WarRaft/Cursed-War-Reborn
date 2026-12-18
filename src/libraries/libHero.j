integer heroReviveTextFrame = 0
integer heroReviveText
integer array s__playerHeroLifesFrame

function createKillerTextTag takes unit whichUnit, string whichString returns texttag
    return createTextTag(whichString + "!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 55 , 255 , 55 , 25 , 1.0)
endfunction

function libHero_showHeroLifes takes integer playerId returns nothing
    local User user = User.get(playerId)
    local integer i = 0

    loop
        exitwhen i > HERO_LIFES
        if i >= user.heroLifes then
            if user.isLocalPlayer() then
                call Icon(s__playerHeroLifesFrame[i]).hide()
            endif
        else
            if user.isLocalPlayer() then
                call Icon(s__playerHeroLifesFrame[i]).show()
            endif
        endif
        set i = i + 1
    endloop
endfunction

function libHero_checkUnitType takes nothing returns boolean
    return IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function libHero_onReviveEnd takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local User user = User.get(spell.ownerId)

    call ReviveHero(spell.target, user.startLocX, user.startLocY, true)

    if user.isLocalPlayer() then
        call Title(heroReviveTextFrame).hide()
    endif
endfunction

function libHero_reviveLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local User user = User.get(spell.ownerId)
    local string text = I2S(R2I(spell.time))

    if UnitAlive(spell.target) then
        call ps.destroy()
        return
    endif

    if spell.time < 10 then
        set text = "0" + I2S(R2I(spell.time))
    endif

    if user.isLocalPlayer() then
        call Title(heroReviveTextFrame).setText("|c00FFFFFF" + text + "|r")
    endif
endfunction

function libHero_StartRev takes nothing returns nothing
    local Spell spell = Spell.make()
    local unit u = GetTriggerUnit()
    local User user = User.get(getOwnerId(u))
    local string nameKiller = GetPlayerName(GetOwningPlayer(GetKillingUnit()))
    local real resTime = user.getHeroReviveTime()

    if resTime <= 0 then
        call error(GetPlayerName(GetOwningPlayer(u)) + " Incorrect res time: " + R2S(resTime))
    endif

    call createKillerTextTag(u , nameKiller)

    if not user.isBaseAlive() then
        if GetKillingUnit() != null then
            call user.decreaseHeroLifes()
        endif
        call createLocalTextTag(user.playerObj , "Осталось жизней: " + I2S(user.heroLifes) , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        call libHero_showHeroLifes(user.id)
    endif

    if user.isBaseAlive() or user.isHeroHasLifes() then
        if user.isLocalPlayer() then
            call Title(heroReviveTextFrame).show()
            call Title(heroReviveTextFrame).setText("|c00FFFFFF" + I2S(R2I(resTime)) + "|r")
        endif

        set spell.name = "HeroRevive"
        set spell.ownerId = user.id
        set spell.target = u
        set spell.time = resTime
        set spell.isExpired = true
        set spell.periodic = 1.
        set spell.onLoopMethod = "libHero_reviveLoop"
        set spell.onEndMethod = "libHero_onReviveEnd"

        call periodicSpell.newWithStruct(spell)
    else
        call spell.destroy()
    endif

endfunction

function libHero_createReviveTextFrame takes nothing returns nothing
    local integer i = 0

    loop
        exitwhen i >= HERO_LIFES
        set s__playerHeroLifesFrame[i] = Icon.make("playerHeroLifesIcon|" + I2S(i), GetGameUI(), "ReplaceableTextures\\CommandButtons\\BTNSkillz.tga", Vector2.makeFromPoint(.055 + .0155 * i, .56), Vector2.makeFromPoint(.0225, .0225))
        set i = i + 1
    endloop

    set heroReviveTextFrame = Title.make("heroReviveText", GetGameUI(), "0", Vector2.makeFromPoint(.016, .5625))
endfunction

function libHero_init takes nothing returns nothing
    local trigger t = CreateTrigger()

    call addTimeTrigger(function libHero_createReviveTextFrame , null , .1)

    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
    call TriggerAddCondition(t, Condition(function libHero_checkUnitType))
    call TriggerAddAction(t, function libHero_StartRev)

endfunction
