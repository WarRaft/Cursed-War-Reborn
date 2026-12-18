constant integer zeusLightning_SPELL_ID = 'A999'
constant real zeusLightning_PERIODIC = 1.
constant real zeusLightning_TIME = 10.
constant real zeusLightning_DAMAGE = 50.
constant string zeusLightning_EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function zeusLightning_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    call dealSpellDamage(spell.caster , spell.target , spell.damage)
    call instantEffect(zeusLightning_EFFECT_PATH , spell.vector.getX() , spell.vector.getY() , 1.)

    if not UnitAlive(spell.target) then
        call ps.destroy()
    endif

    set ps = 0
    set spell = 0
endfunction

function zeusLightning_spellActions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "ZeusLightning"
    set spell.caster = GetTriggerUnit()
    set spell.target = GetSpellTargetUnit()
    set spell.isExpired = true
    set spell.damage = zeusLightning_DAMAGE
    set spell.time = zeusLightning_TIME
    set spell.periodic = zeusLightning_PERIODIC
    set spell.vector = Vector2.makeFromUnit(spell.caster)
    set spell.isDispersible = true
    set spell.onLoopMethod = "zeusLightning_onLoop"

    call periodicSpell.newWithStruct(spell)

    set spell = 0
endfunction

function zeusLightning_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == zeusLightning_SPELL_ID
endfunction

function zeusLightning_init takes nothing returns nothing
    call addCastTrigger(function zeusLightning_spellActions , function zeusLightning_spellConditions)
endfunction
