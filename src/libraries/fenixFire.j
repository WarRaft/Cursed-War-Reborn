constant integer fenixFire__SPELL_ID = 'A033'
constant integer fenixFire__SUMMON_ID = 'h00X'
constant real fenixFire__RANGE = 500.
constant real fenixFire__TIME = 12.
constant real fenixFire__PERIODIC = 0.03
constant real fenixFire__SPEED = 5.

function fenixFire_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    set s__Spell_angle[spell] = s__Spell_angle[spell] + fenixFire__SPEED
    call SetUnitFacing(s__Spell_dummy[spell], GetUnitFacing(s__Spell_dummy[spell]) + 2.)
    call SetUnitX(s__Spell_dummy[spell], s__Vector2_getPolarX(s__Spell_vector[spell], fenixFire__RANGE , s__Spell_angle[spell]))
    call SetUnitY(s__Spell_dummy[spell], s__Vector2_getPolarY(s__Spell_vector[spell], fenixFire__RANGE , s__Spell_angle[spell]))
endfunction

function fenixFire__actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_vector[spell] = s__Vector2_makeFromUnit(s__Spell_caster[spell])
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , fenixFire__SUMMON_ID , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , 0. , fenixFire__TIME)
    set s__Spell_periodic[spell] = fenixFire__PERIODIC
    set s__Spell_time[spell] = fenixFire__TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "fenixFire_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function fenixFire__conditions takes nothing returns boolean
    return GetSpellAbilityId() == fenixFire__SPELL_ID
endfunction

function fenixFire__init takes nothing returns nothing
    call addCastTrigger(function fenixFire__actions , function fenixFire__conditions)
endfunction
