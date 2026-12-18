constant integer fenixFire_SPELL_ID = 'A033'
constant integer fenixFire_SUMMON_ID = 'h00X'
constant real fenixFire_RANGE = 500.
constant real fenixFire_TIME = 12.
constant real fenixFire_PERIODIC = 0.03
constant real fenixFire_SPEED = 5.

function fenixFire_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    set s__Spell_angle[spell] = s__Spell_angle[spell] + fenixFire_SPEED
    call SetUnitFacing(s__Spell_dummy[spell], GetUnitFacing(s__Spell_dummy[spell]) + 2.)
    call SetUnitX(s__Spell_dummy[spell], s__Vector2_getPolarX(s__Spell_vector[spell], fenixFire_RANGE , s__Spell_angle[spell]))
    call SetUnitY(s__Spell_dummy[spell], s__Vector2_getPolarY(s__Spell_vector[spell], fenixFire_RANGE , s__Spell_angle[spell]))
endfunction

function fenixFire_actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_vector[spell] = s__Vector2_makeFromUnit(s__Spell_caster[spell])
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , fenixFire_SUMMON_ID , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , 0. , fenixFire_TIME)
    set s__Spell_periodic[spell] = fenixFire_PERIODIC
    set s__Spell_time[spell] = fenixFire_TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "fenixFire_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function fenixFire_conditions takes nothing returns boolean
    return GetSpellAbilityId() == fenixFire_SPELL_ID
endfunction

function fenixFire_init takes nothing returns nothing
    call addCastTrigger(function fenixFire_actions , function fenixFire_conditions)
endfunction
