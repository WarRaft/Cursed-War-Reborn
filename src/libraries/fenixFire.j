constant integer fenixFire_SPELL_ID = 'A033'
constant integer fenixFire_SUMMON_ID = 'h00X'
constant real fenixFire_RANGE = 500.
constant real fenixFire_TIME = 12.
constant real fenixFire_PERIODIC = 0.03
constant real fenixFire_SPEED = 5.

function fenixFire_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    set spell.angle = spell.angle + fenixFire_SPEED
    call SetUnitFacing(spell.dummy, GetUnitFacing(spell.dummy) + 2.)
    call SetUnitX(spell.dummy, spell.vector.getPolarX(fenixFire_RANGE, spell.angle))
    call SetUnitY(spell.dummy, spell.vector.getPolarY(fenixFire_RANGE, spell.angle))
endfunction

function fenixFire_actions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.caster = GetTriggerUnit()
    set spell.vector = Vector2.makeFromUnit(spell.caster)
    set spell.dummy = summonUnit(GetOwningPlayer(spell.caster) , fenixFire_SUMMON_ID , spell.vector.getX() , spell.vector.getY() , 0. , fenixFire_TIME)
    set spell.periodic = fenixFire_PERIODIC
    set spell.time = fenixFire_TIME
    set spell.isExpired = true
    set spell.onLoopMethod = "fenixFire_onLoop"

    call periodicSpell.newWithStruct(spell)
endfunction

function fenixFire_conditions takes nothing returns boolean
    return GetSpellAbilityId() == fenixFire_SPELL_ID
endfunction

function fenixFire_init takes nothing returns nothing
    call addCastTrigger(function fenixFire_actions , function fenixFire_conditions)
endfunction
