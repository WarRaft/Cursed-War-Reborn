function stunUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , time)
endfunction

function libStun_unStunUnit takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call UnitSetStunFlag(s__Spell_target[s__periodicSpell_spellStruct[ps]] , false)

    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , s__Spell_spellId[s__periodicSpell_spellStruct[ps]])
endfunction

// Если разные айдишники ставить то есть вероятность что кастанешь ты заморозку и стан а они блядь вместе наложатся и
// потом криво стан будет сниматься, один снимется, второй - нет
function stunUnitEx takes string spellId, string path, string anchor, unit target, real time returns nothing
    local integer spell = s__Spell_make()
    local integer ps = s__periodicSpell_fromUnit(target , spellId)

    if ps == 0 then
        set s__Spell_name[spell] = "Stun"
        set s__Spell_target[spell] = target
        set s__Spell_eff[spell] = AddSpecialEffectTarget(path, target, anchor)
        set s__Spell_time[spell] = time
        set s__Spell_periodic[spell] = time
        set s__Spell_isExpired[spell] = true
        set s__Spell_spellId[spell] = spellId
        set s__Spell_onEndMethod[spell] = "libStun_unStunUnit"

        call UnitSetStunFlag(target , true)

        set ps = s__periodicSpell_newWithStruct(spell)
        call s__periodicSpell_toUnit(ps, target , spellId)
    else
        call s__periodicSpell_reload(ps, time , time , true)
    endif
endfunction
