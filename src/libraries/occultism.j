constant integer occultism__SPELL_ID = 'AZ11'
constant integer occultism__SUMMON_ID = 'n00I'
constant real occultism__SPAWN_PERIODIC = 0.3
constant real occultism__SUMMON_TIME = 30.
constant integer occultism__COUNT = 5
constant real occultism__RANGE = 400.
constant string occultism__EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function occultism_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    local real x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism__RANGE)
    local real y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism__RANGE)

    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , occultism__SUMMON_ID , x , y , 270. , occultism__SUMMON_TIME)
    call SetUnitAnimation(s__Spell_dummy[spell], "birth")
    call instantEffect(occultism__EFFECT_PATH , x , y , 1.)

    set s__Spell_dummy[spell] = null

    set x = getRandomXInRange(GetUnitX(s__Spell_caster[spell]) , occultism__RANGE)
    set y = getRandomXInRange(GetUnitY(s__Spell_caster[spell]) , occultism__RANGE)
    call CreateCorpse(GetOwningPlayer(s__Spell_caster[spell]), occultism__SUMMON_ID, x, y, 270.)

    set ps = 0
    set spell = 0
endfunction

function occultism__spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Occultism"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_isExpired[spell] = true
    set s__Spell_time[spell] = occultism__COUNT * occultism__SPAWN_PERIODIC + occultism__SPAWN_PERIODIC
    set s__Spell_periodic[spell] = occultism__SPAWN_PERIODIC
    set s__Spell_onLoopMethod[spell] = "occultism_onLoop"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function occultism__spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == occultism__SPELL_ID
endfunction

function occultism__init takes nothing returns nothing
    call addCastTrigger(function occultism__spellActions , function occultism__spellConditions)
endfunction
