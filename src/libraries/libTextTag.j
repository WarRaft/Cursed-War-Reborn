function createStaticTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha returns texttag
    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, true)

    return tt
endfunction

function createCaptureTextTag takes player target, real time, real x, real y returns texttag
    return createStaticTextTag(target , R2SW(time, 0, 1) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255)
endfunction

function createGoldTextTag takes player target, integer value, real x, real y returns texttag
    return createLocalTextTag(target , "+" + I2S(value) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255 , 3.0)
endfunction

function createInfoTextTag takes string text, real x, real y returns texttag
    return createTextTag(text , 0.023 , x , y , 0 , 150 , 255 , 150 , 255 , 3.0)
endfunction

function createLocalInfoTextTag takes player target, string text, real x, real y returns texttag
    return createLocalTextTag(target , text , 0.023 , x , y , 0 , 150 , 255 , 150 , 255 , 3.0)
endfunction

function createLocalTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, 0.0, 0.03)

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createTextTag takes string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, 0.0, 0.03)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createXpTextTag takes player target, integer value, real x, real y returns texttag
    return createLocalTextTag(target , "+" + I2S(value) + "xp" , 0.023 , x , y , 0 , 0 , 0 , 255 , 255 , 3.0)
endfunction

constant real VALOR_SHIELD_HEAL_BUFF = 1.3

function createRandomLocalTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha, real time returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, false)
    call SetTextTagVelocity(tt, GetRandomReal(- 0.015, 0.015), GetRandomReal(- 0.015, 0.015))

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    call SetTextTagLifespan(tt, time)
    call SetTextTagFadepoint(tt, 0.0)

    return tt

endfunction

function createHealTextTag takes unit target, real value returns texttag
    return createRandomLocalTextTag(GetOwningPlayer(target) , "+" + R2SW(value, 2, 0) , 0.015 , GetUnitX(target) , GetUnitY(target) , 0 , 0 , 255 , 0 , 255 , 1.0)
endfunction

function healUnit takes unit caster, unit target, real value, boolean isPercent, boolean wait, boolean showTextTag returns nothing
    local real health = GetUnitState(target, UNIT_STATE_LIFE)
    local real maxHealth = GetUnitState(target, UNIT_STATE_MAX_LIFE)

    if Spell.isSavedWithUnit(target, VALOR_SHIELD_ID) then
        set value = value * VALOR_SHIELD_HEAL_BUFF
    endif

    if isUnitElite(GetUnitTypeId(target)) then
        set value = value * 1.15
    endif

    if isPercent then
        set value = GetUnitState(target, UNIT_STATE_MAX_LIFE) * value
    endif

    if health + value > maxHealth then
        set value = maxHealth - health
    endif

    if showTextTag then
        call createHealTextTag(target , value)
    endif

    if wait then
        call TriggerSleepAction(0.)
    endif

    call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + value)
endfunction

function createLocalStaticTextTag takes player target, string value, real size, real x, real y, real z, integer red, integer green, integer blue, integer alpha returns texttag

    local texttag tt = CreateTextTag()

    call SetTextTagText(tt, value, size)
    call SetTextTagPos(tt, x, y, z)
    call SetTextTagColor(tt, red, green, blue, alpha)
    call SetTextTagPermanent(tt, true)

    call SetTextTagVisibility(tt, GetLocalPlayer() == target)

    return tt

endfunction

function createSpawnTextTag takes player target, real time, real x, real y returns texttag
    return createLocalStaticTextTag(target , R2SW(time, 0, 1) , 0.023 , x , y , 0 , 0 , 255 , 0 , 255)
endfunction

function libSpawn_onEnd takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local User user = User.get(ps.spellStruct.ownerId)
    local real price = 0

    if user.canBuildUnits() then
        if isUnitElite(user.currentUnit) then
            if not user.hasElitary() then
                set price = getEliteUnitPrice(user.currentUnit)
            else
                set price = getEliteUnitPrice(user.currentUnit) * ELITARY_PRICE_COEF
            endif

            if user.canBuildEliteUnit() then
                set lj_int = ps
                call libSpawn_spawn(user.id)
                call AdjustPlayerStateBJ(- R2I(price), user.playerObj, PLAYER_STATE_RESOURCE_GOLD)
            endif
        else
            set lj_int = ps
            call libSpawn_spawn(user.id)
        endif
    endif

    set ps.spellStruct.time = user.getUnitSpawnTime()
    call SetTextTagText(ps.spellStruct.tt, "0.0", 0.030)

    set ps = 0
endfunction

function libSpawn_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    call SetTextTagText(ps.spellStruct.tt, R2SW(ps.spellStruct.time, 0, 1), 0.030)

    if not UnitAlive(ps.spellStruct.target) or ps.spellStruct.ownerId != getOwnerId(ps.spellStruct.target) then
        call ps.destroy()
    endif

    set ps = 0
endfunction

function startSpawn takes unit caster, unit target returns nothing
    local User user = User.get(getOwnerId(caster))
    local integer ps = 0
    local Spell spell = 0

    set ps = periodicSpell.fromUnit(target, "SpawnUnit | Spawner")
    if ps != 0 then
        call periodicSpell(ps).destroy()
    endif

    set spell = Spell.make()

    set spell.name = "UnitSpawn"
    set spell.caster = caster
    set spell.target = target
    set spell.time = user.getUnitSpawnTime()
    set spell.tt = createSpawnTextTag(user.playerObj , spell.time , GetUnitX(caster) , GetUnitY(caster))
    set spell.ownerId = user.id
    set spell.periodic = 0.1
    set spell.isExpired = true
    set spell.isOnce = false
    set spell.onLoopMethod = "libSpawn_onLoop"
    set spell.onEndMethod = "libSpawn_onEnd"

    set ps = periodicSpell.newWithStruct(spell)
    call periodicSpell(ps).toUnit(target, "SpawnUnit | Spawner")

    set ps = 0
    set spell = 0
endfunction
