constant integer zeusLightning_SPELL_ID = 'A999'
constant real zeusLightning_PERIODIC = 1.
constant real zeusLightning_TIME = 10.
constant real zeusLightning_DAMAGE = 50.
constant string zeusLightning_EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function zeusLightning_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call dealSpellDamage(s__Spell_caster[spell] , s__Spell_target[spell] , s__Spell_damage[spell])
    call instantEffect(zeusLightning_EFFECT_PATH , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , 1.)

    if not UnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
    set spell = 0
endfunction

function zeusLightning_spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "ZeusLightning"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_damage[spell] = zeusLightning_DAMAGE
    set s__Spell_time[spell] = zeusLightning_TIME
    set s__Spell_periodic[spell] = zeusLightning_PERIODIC
    set s__Spell_vector[spell] = s__Vector2_makeFromUnit(s__Spell_caster[spell])
    set s__Spell_isDispersible[spell] = true
    set s__Spell_onLoopMethod[spell] = "zeusLightning_onLoop"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function zeusLightning_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == zeusLightning_SPELL_ID
endfunction

function zeusLightning_init takes nothing returns nothing
    call addCastTrigger(function zeusLightning_spellActions , function zeusLightning_spellConditions)
endfunction
