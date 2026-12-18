constant integer occultism_SPELL_ID = 'AZ11'
constant integer occultism_SUMMON_ID = 'n00I'
constant real occultism_SPAWN_PERIODIC = 0.3
constant real occultism_SUMMON_TIME = 30.
constant integer occultism_COUNT = 5
constant real occultism_RANGE = 400.
constant string occultism_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function occultism_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    local real x = getRandomXInRange(GetUnitX(spell.caster) , occultism_RANGE)
    local real y = getRandomXInRange(GetUnitY(spell.caster) , occultism_RANGE)

    set spell.dummy = summonUnit(GetOwningPlayer(spell.caster) , occultism_SUMMON_ID , x , y , 270. , occultism_SUMMON_TIME)
    call SetUnitAnimation(spell.dummy, "birth")
    call instantEffect(occultism_EFFECT_PATH , x , y , 1.)

    set spell.dummy = null

    set x = getRandomXInRange(GetUnitX(spell.caster) , occultism_RANGE)
    set y = getRandomXInRange(GetUnitY(spell.caster) , occultism_RANGE)
    call CreateCorpse(GetOwningPlayer(spell.caster), occultism_SUMMON_ID, x, y, 270.)

    set ps = 0
    set spell = 0
endfunction

function occultism_spellActions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "Occultism"
    set spell.caster = GetTriggerUnit()
    set spell.isExpired = true
    set spell.time = occultism_COUNT * occultism_SPAWN_PERIODIC + occultism_SPAWN_PERIODIC
    set spell.periodic = occultism_SPAWN_PERIODIC
    set spell.onLoopMethod = "occultism_onLoop"

    call periodicSpell.newWithStruct(spell)

    set spell = 0
endfunction

function occultism_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == occultism_SPELL_ID
endfunction

function occultism_init takes nothing returns nothing
    call addCastTrigger(function occultism_spellActions , function occultism_spellConditions)
endfunction
