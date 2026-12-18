function stunUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , time)
endfunction

function libStun_unStunUnit takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    call UnitSetStunFlag(ps.spellStruct.target , false)

    call ps.clearUnit(ps.spellStruct.target, ps.spellStruct.spellId)
endfunction

// Если разные айдишники ставить то есть вероятность что кастанешь ты заморозку и стан а они блядь вместе наложатся и
// потом криво стан будет сниматься, один снимется, второй - нет
function stunUnitEx takes string spellId, string path, string anchor, unit target, real time returns nothing
    local Spell spell = Spell.make()
    local integer ps = periodicSpell.fromUnit(target, spellId)

    if ps == 0 then
        set spell.name = "Stun"
        set spell.target = target
        set spell.eff = AddSpecialEffectTarget(path, target, anchor)
        set spell.time = time
        set spell.periodic = time
        set spell.isExpired = true
        set spell.spellId = spellId
        set spell.onEndMethod = "libStun_unStunUnit"

        call UnitSetStunFlag(target , true)

        set ps = periodicSpell.newWithStruct(spell)
        call periodicSpell(ps).toUnit(target, spellId)
    else
        call periodicSpell(ps).reload(time, time, true)
    endif
endfunction
