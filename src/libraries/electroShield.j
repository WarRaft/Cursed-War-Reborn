function s__electroShield_onCast takes integer this_, integer data returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_target[spell] = s__spellData_target[data]
    set s__Spell_damage[spell] = s__electroShield_BASE_DAMAGE[this_] + s__electroShield_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    set s__Spell_range[spell] = s__electroShield_RANGE[this_]

    set s__Spell_isDispersible[spell] = true
    set s__Spell_time[spell] = s__electroShield_TIME[this_]
    set s__Spell_periodic[spell] = .03
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "s__electroShield_onLoopActions"

    if s__Spell_target[spell] != null then
        if IsUnitType(s__Spell_target[spell], UNIT_TYPE_HERO) then
            set s__Spell_time[spell] = s__Spell_time[spell] * 0.5
        endif

        set s__Spell_vector[spell] = s__spellData_targetPos[data]
        set s__Spell_eff[spell] = AddSpecialEffectTarget(s__electroShield_GENERATOR_EFF_PATH, s__Spell_target[spell], "origin")
    else
        set s__Spell_vector[spell] = s__spellData_pointPos[data]
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif

    call s__periodicSpell_newWithStruct(spell)
endfunction
