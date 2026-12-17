function instantEffect takes string path, real x, real y, real scale returns nothing
    set bj_lastCreatedEffect = AddSpecialEffect(path, x, y)
    call SetEffectScale(bj_lastCreatedEffect , scale)
    call DestroyEffect(bj_lastCreatedEffect)
endfunction

function instantEffectTarget takes string path, unit target, string attach, real scale returns nothing
    set bj_lastCreatedEffect = AddSpecialEffectTarget(path, target, attach)
    call SetEffectScale(bj_lastCreatedEffect , scale)
    call DestroyEffect(bj_lastCreatedEffect)
endfunction

function libEffect_onEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[spell]] , false)
endfunction

function timedAlarm takes unit caster, integer red, integer green, integer blue, real x, real y, real time, real scale, string spellname returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedAlarm"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect("Effect\\Alarm.mdx", x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)
    call SetEffectColourEx(s__Spell_eff[spellStruct] , red , green , blue , 255)

    call s__Spell_toUnit(spellStruct, caster , spellname)
    call s__periodicSpell_newWithStruct(spellStruct)

endfunction

function timedEffect takes string path, real x, real y, real time, real scale returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedSpecEffect"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect(path, x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function timedEffectTarget takes string path, unit target, string attach, real time, real scale returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedSpecEffectTarget"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffectTarget(path, target, attach)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function timedLightning takes string codeName, boolean checkVisibility, real x, real y, real z, real x1, real y1, real z1, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_name[spellStruct] = "TimedLightning"
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_light[spellStruct] = AddLightningEx(codeName, checkVisibility, x, y, z, x1, y1, z1)
    set s__Spell_isExpired[spellStruct] = true

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function timedLightningTarget takes string codeName, boolean checkVisibility, unit caster, unit target, real time returns nothing
    call timedLightning(codeName , checkVisibility , GetUnitX(caster) , GetUnitY(caster) , GetUnitFlyHeight(caster) , GetUnitX(target) , GetUnitY(target) , GetUnitFlyHeight(target) , time)
endfunction

function unitEffect takes string path, unit target, string attach returns nothing
    local effect eff = AddSpecialEffectTarget(path, target, attach)
    call DestroyEffect(eff)
endfunction
