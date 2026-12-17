constant integer kenariusHorn__SPELL_ID = 'A04G'
constant string kenariusHorn__RANGE_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl"
constant string kenariusHorn__TARGET_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl"
constant string kenariusHorn__EFFECT_PATH = "buildings\\other\\HornOfCenarius\\HornOfCenarius.mdl"
constant real kenariusHorn__TIME = 20.
constant real kenariusHorn__RANGE = 750.
constant real kenariusHorn__HP_REGEN = 15.
constant real kenariusHorn__PERIODIC = 0.25

function kenariusHorn_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], kenariusHorn__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(kenariusHorn__TARGET_EFFECT_PATH , dummy , "origin" , 1.)
        call healUnit(s__Spell_caster[spell] , dummy , kenariusHorn__HP_REGEN * kenariusHorn__PERIODIC , false , false , true)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function kenariusHorn__actions takes nothing returns nothing
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(kenariusHorn__EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn__TIME , 0.7)
    call timedEffect(kenariusHorn__RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , kenariusHorn__TIME , 1)

    set s__Spell_time[spell] = kenariusHorn__TIME
    set s__Spell_periodic[spell] = kenariusHorn__PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "kenariusHorn_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function kenariusHorn__conditions takes nothing returns boolean
    return GetSpellAbilityId() == kenariusHorn__SPELL_ID
endfunction

function kenariusHorn__init takes nothing returns nothing
    call addCastTrigger(function kenariusHorn__actions , function kenariusHorn__conditions)
endfunction
