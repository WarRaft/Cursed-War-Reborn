constant integer occultism_SPELL_ID = 'AZ11'
constant integer occultism_SUMMON_ID = 'n00I'
constant real occultism_SPAWN_PERIODIC = 0.3
constant real occultism_SUMMON_TIME = 30.
constant integer occultism_COUNT = 5
constant real occultism_RANGE = 400.
constant string occultism_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function occultism_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    local real x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism_RANGE)
    local real y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism_RANGE)

    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , occultism_SUMMON_ID , x , y , 270. , occultism_SUMMON_TIME)
    call SetUnitAnimation(s__Spell_dummy[spell], "birth")
    call instantEffect(occultism_EFFECT_PATH , x , y , 1.)

    set s__Spell_dummy[spell] = null

    set x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism_RANGE)
    set y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism_RANGE)
    call CreateCorpse(GetOwningPlayer(s__Spell_caster[spell]), occultism_SUMMON_ID, x, y, 270.)

    set ps = 0
    set spell = 0
endfunction

function occultism_spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Occultism"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_time[spell] = occultism_COUNT * occultism_SPAWN_PERIODIC + occultism_SPAWN_PERIODIC
    set s__Spell_periodic[spell] = occultism_SPAWN_PERIODIC
    set s__Spell_onLoopMethod[spell] = "occultism_onLoop"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function occultism_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == occultism_SPELL_ID
endfunction

function occultism_init takes nothing returns nothing
    call addCastTrigger(function occultism_spellActions , function occultism_spellConditions)
endfunction
