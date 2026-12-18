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
    local periodicSpell spell = periodicSpell.structFromTimer(bj_timer)
    call ShowEffect(spell.spellStruct.eff , false)
endfunction

function timedAlarm takes unit caster, integer red, integer green, integer blue, real x, real y, real time, real scale, string spellname returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.name = "TimedAlarm"
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.eff = AddSpecialEffect("Effect\\Alarm.mdx", x, y)
    set spellStruct.isExpired = true
    set spellStruct.onEndMethod = "libEffect_onEnd"
    call SetEffectScale(spellStruct.eff , scale)
    call SetEffectColourEx(spellStruct.eff , red , green , blue , 255)

    call spellStruct.toUnit(caster, spellname)
    call periodicSpell.newWithStruct(spellStruct)

endfunction

function timedEffect takes string path, real x, real y, real time, real scale returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.name = "TimedSpecEffect"
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.eff = AddSpecialEffect(path, x, y)
    set spellStruct.isExpired = true
    set spellStruct.onEndMethod = "libEffect_onEnd"
    call SetEffectScale(spellStruct.eff , scale)

    call periodicSpell.newWithStruct(spellStruct)
endfunction

function timedEffectTarget takes string path, unit target, string attach, real time, real scale returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.name = "TimedSpecEffectTarget"
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.eff = AddSpecialEffectTarget(path, target, attach)
    set spellStruct.isExpired = true
    set spellStruct.onEndMethod = "libEffect_onEnd"
    call SetEffectScale(spellStruct.eff , scale)

    call periodicSpell.newWithStruct(spellStruct)
endfunction

function timedLightning takes string codeName, boolean checkVisibility, real x, real y, real z, real x1, real y1, real z1, real time returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.name = "TimedLightning"
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.light = AddLightningEx(codeName, checkVisibility, x, y, z, x1, y1, z1)
    set spellStruct.isExpired = true

    call periodicSpell.newWithStruct(spellStruct)
endfunction

function timedLightningTarget takes string codeName, boolean checkVisibility, unit caster, unit target, real time returns nothing
    call timedLightning(codeName , checkVisibility , GetUnitX(caster) , GetUnitY(caster) , GetUnitFlyHeight(caster) , GetUnitX(target) , GetUnitY(target) , GetUnitFlyHeight(target) , time)
endfunction

function unitEffect takes string path, unit target, string attach returns nothing
    local effect eff = AddSpecialEffectTarget(path, target, attach)
    call DestroyEffect(eff)
endfunction
