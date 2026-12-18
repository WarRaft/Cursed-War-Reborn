constant integer darkRanger_ITEM_ID = 'I00A'
constant real darkRanger_DAMAGE_PER_SHOT = 3.

function darkRanger_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local Spell spell = periodicSpell.fromUnit(caster, "DarkRanger | Spell")
    if spell == 0 then
        set spell = Spell.make()
        set spell.name = "DarkRanger"
        set spell.caster = caster
        set spell.target = target
        set spell.damage = darkRanger_DAMAGE_PER_SHOT
        call spell.toUnit(caster, "DarkRanger | Spell")
    else
        if spell.target == target then
            set spell.damage = spell.damage + darkRanger_DAMAGE_PER_SHOT
            if spell.damage > 40. then
                set spell.damage = 40.
            endif
        else
            set spell.damage = darkRanger_DAMAGE_PER_SHOT
            set spell.target = target
        endif
    endif

    set lj_damageType = DAMAGE_FROM_HAND
    call UnitDamageTarget(spell.caster, spell.target, spell.damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)
    set lj_damageType = ""

endfunction

function darkRanger_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), darkRanger_ITEM_ID)
endfunction

function darkRanger_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function darkRanger_actions , function darkRanger_conditions)
endfunction
