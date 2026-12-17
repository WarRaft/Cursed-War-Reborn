constant integer inferno__SPELL_ID = 'A036'
constant real inferno__PERIODIC = 0.03
constant real inferno__BASE_DAMAGE = 0.1
constant real inferno__DAMAGE_PER_ITERATION = 0.01
constant real inferno__DAMAGE_PER_LEVEL = 0.1
constant real inferno__TIME = 10.
constant string inferno__EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilMissile.mdl"
constant string inferno__EFFECT_END_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"

function inferno_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call instantEffectTarget(inferno__EFFECT_END_PATH , s__Spell_target[spell] , "origin" , 1.)

    set ps = 0
    set spell = 0
endfunction

function inferno_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call dealSpellDamage(s__Spell_caster[spell] , s__Spell_target[spell] , s__Spell_damage[spell])
    set s__Spell_damage[spell] = s__Spell_damage[spell] + inferno__DAMAGE_PER_ITERATION

    if not UnitAlive(s__Spell_target[spell]) then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
    set spell = 0
endfunction

function inferno__spellActions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Inferno"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_eff[spell] = AddSpecialEffectTarget(inferno__EFFECT_PATH, s__Spell_target[spell], "overhead")
    set s__Spell_isExpired[spell] = true
    set s__Spell_damage[spell] = inferno__BASE_DAMAGE + GetHeroLevel(s__Spell_caster[spell]) * inferno__DAMAGE_PER_LEVEL
    set s__Spell_time[spell] = inferno__TIME
    set s__Spell_periodic[spell] = inferno__PERIODIC
    set s__Spell_isDispersible[spell] = true
    set s__Spell_onLoopMethod[spell] = "inferno_onLoop"
    set s__Spell_onEndMethod[spell] = "inferno_onEnd"

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function inferno__spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == inferno__SPELL_ID
endfunction

function inferno__init takes nothing returns nothing
    call addCastTrigger(function inferno__spellActions , function inferno__spellConditions)
endfunction
