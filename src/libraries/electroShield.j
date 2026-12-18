function s__electroShield_onCast takes integer this_, spellData data returns nothing
    local Spell spell = Spell.make()

    set spell.caster = data.caster
    set spell.target = data.target
    set spell.damage = s__electroShield_BASE_DAMAGE[this_] + s__electroShield_DAMAGE_PER_LEVEL[this_] * data.level
    set spell.range = s__electroShield_RANGE[this_]

    set spell.isDispersible = true
    set spell.time = s__electroShield_TIME[this_]
    set spell.periodic = .03
    set spell.isExpired = true
    set spell.onLoopMethod = "s__electroShield_onLoopActions"

    if spell.target != null then
        if IsUnitType(spell.target, UNIT_TYPE_HERO) then
            set spell.time = spell.time * 0.5
        endif

        set spell.vector = data.targetPos
        set spell.eff = AddSpecialEffectTarget(s__electroShield_GENERATOR_EFF_PATH, spell.target, "origin")
    else
        set spell.vector = data.pointPos
        set spell.eff = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, spell.vector.getX(), spell.vector.getY())
    endif

    call periodicSpell.newWithStruct(spell)
endfunction
