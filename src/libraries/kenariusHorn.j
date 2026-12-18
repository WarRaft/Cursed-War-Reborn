constant integer kenariusHorn_SPELL_ID = 'A04G'
constant string kenariusHorn_RANGE_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl"
constant string kenariusHorn_TARGET_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl"
constant string kenariusHorn_EFFECT_PATH = "buildings\\other\\HornOfCenarius\\HornOfCenarius.mdl"
constant real kenariusHorn_TIME = 20.
constant real kenariusHorn_RANGE = 750.
constant real kenariusHorn_HP_REGEN = 15.
constant real kenariusHorn_PERIODIC = 0.25

function kenariusHorn_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], kenariusHorn_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(kenariusHorn_TARGET_EFFECT_PATH , dummy , "origin" , 1.)
        call healUnit(s__Spell_caster[spell] , dummy , kenariusHorn_HP_REGEN * kenariusHorn_PERIODIC , false , false , true)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function kenariusHorn_actions takes nothing returns nothing
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(kenariusHorn_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn_TIME , 0.7)
    call timedEffect(kenariusHorn_RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn_TIME , 1)

    set s__Spell_time[spell] = kenariusHorn_TIME
    set s__Spell_periodic[spell] = kenariusHorn_PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "kenariusHorn_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function kenariusHorn_conditions takes nothing returns boolean
    return GetSpellAbilityId() == kenariusHorn_SPELL_ID
endfunction

function kenariusHorn_init takes nothing returns nothing
    call addCastTrigger(function kenariusHorn_actions , function kenariusHorn_conditions)
endfunction
