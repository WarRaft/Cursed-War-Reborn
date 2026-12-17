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

    if s__Spell_isSavedWithUnit(target , VALOR_SHIELD_ID) then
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
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer user = sc__User_get(s__Spell_ownerId[s__periodicSpell_spellStruct[ps]])
    local real price = 0

    if sc__User_canBuildUnits(user) then
        if isUnitElite(s__User_currentUnit[user]) then
            if not sc__User_hasElitary(user) then
                set price = getEliteUnitPrice(s__User_currentUnit[user])
            else
                set price = getEliteUnitPrice(s__User_currentUnit[user]) * ELITARY_PRICE_COEF
            endif

            if sc__User_canBuildEliteUnit(user) then
                set lj_int = ps
                call libSpawn___spawn(s__User_id[user])
                call AdjustPlayerStateBJ(- R2I(price), s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
            endif
        else
            set lj_int = ps
            call libSpawn___spawn(s__User_id[user])
        endif
    endif

    set s__Spell_time[s__periodicSpell_spellStruct[ps]] = sc__User_getUnitSpawnTime(user)
    call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[ps]], "0.0", 0.030)

    set ps = 0
endfunction

function libSpawn_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[ps]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[ps]], 0, 1), 0.030)

    if not UnitAlive(s__Spell_target[s__periodicSpell_spellStruct[ps]]) or s__Spell_ownerId[s__periodicSpell_spellStruct[ps]] != getOwnerId(s__Spell_target[s__periodicSpell_spellStruct[ps]]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function startSpawn takes unit caster, unit target returns nothing
    local integer user = sc__User_get(getOwnerId(caster))
    local integer ps = 0
    local integer spell = 0

    set ps = s__periodicSpell_fromUnit(target , "SpawnUnit | Spawner")
    if ps != 0 then
        call s__periodicSpell_destroy(ps)
    endif

    set spell = s__Spell_make()

    set s__Spell_name[spell] = "UnitSpawn"
    set s__Spell_caster[spell] = caster
    set s__Spell_target[spell] = target
    set s__Spell_time[spell] = sc__User_getUnitSpawnTime(user)
    set s__Spell_tt[spell] = createSpawnTextTag(s__User_playerObj[user] , s__Spell_time[spell] , GetUnitX(caster) , GetUnitY(caster))
    set s__Spell_ownerId[spell] = s__User_id[user]
    set s__Spell_periodic[spell] = 0.1
    set s__Spell_isExpired[spell] = true
    set s__Spell_isOnce[spell] = false
    set s__Spell_onLoopMethod[spell] = "libSpawn_onLoop"
    set s__Spell_onEndMethod[spell] = "libSpawn_onEnd"

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, target , "SpawnUnit | Spawner")

    set ps = 0
    set spell = 0
endfunction
