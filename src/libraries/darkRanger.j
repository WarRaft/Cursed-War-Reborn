constant integer darkRanger___ITEM_ID = 'I00A'
constant real darkRanger___DAMAGE_PER_SHOT = 3.

function darkRanger___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local integer spell = s__periodicSpell_fromUnit(caster , "DarkRanger | Spell")
    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "DarkRanger"
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_damage[spell] = darkRanger___DAMAGE_PER_SHOT
        call s__Spell_toUnit(spell, caster , "DarkRanger | Spell")
    else
        if s__Spell_target[spell] == target then
            set s__Spell_damage[spell] = s__Spell_damage[spell] + darkRanger___DAMAGE_PER_SHOT
            if s__Spell_damage[spell] > 40. then
                set s__Spell_damage[spell] = 40.
            endif
        else
            set s__Spell_damage[spell] = darkRanger___DAMAGE_PER_SHOT
            set s__Spell_target[spell] = target
        endif
    endif

    set lj_damageType = DAMAGE_FROM_HAND
    call UnitDamageTarget(s__Spell_caster[spell], s__Spell_target[spell], s__Spell_damage[spell], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)
    set lj_damageType = ""

endfunction

function darkRanger___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), darkRanger___ITEM_ID)
endfunction

function darkRanger___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function darkRanger___actions , function darkRanger___conditions)
endfunction
