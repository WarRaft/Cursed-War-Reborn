constant integer kenariusHorn_SPELL_ID = 'A04G'
constant string kenariusHorn_RANGE_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl"
constant string kenariusHorn_TARGET_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl"
constant string kenariusHorn_EFFECT_PATH = "buildings\\other\\HornOfCenarius\\HornOfCenarius.mdl"
constant real kenariusHorn_TIME = 20.
constant real kenariusHorn_RANGE = 750.
constant real kenariusHorn_HP_REGEN = 15.
constant real kenariusHorn_PERIODIC = 0.25

function kenariusHorn_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = spell.caster
    set lj_casterUnit = spell.caster
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, spell.targetX, spell.targetY, kenariusHorn_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(kenariusHorn_TARGET_EFFECT_PATH , dummy , "origin" , 1.)
        call healUnit(spell.caster , dummy , kenariusHorn_HP_REGEN * kenariusHorn_PERIODIC , false , false , true)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function kenariusHorn_actions takes nothing returns nothing
    local Spell spell = Spell.makeFromPointAbilityCast()

    call timedEffect(kenariusHorn_EFFECT_PATH , spell.targetX , spell.targetY , kenariusHorn_TIME , 0.7)
    call timedEffect(kenariusHorn_RANGE_EFFECT_PATH , spell.targetX , spell.targetY , kenariusHorn_TIME , 1)

    set spell.time = kenariusHorn_TIME
    set spell.periodic = kenariusHorn_PERIODIC
    set spell.isExpired = true
    set spell.onLoopMethod = "kenariusHorn_onLoop"

    call periodicSpell.newWithStruct(spell)
endfunction

function kenariusHorn_conditions takes nothing returns boolean
    return GetSpellAbilityId() == kenariusHorn_SPELL_ID
endfunction

function kenariusHorn_init takes nothing returns nothing
    call addCastTrigger(function kenariusHorn_actions , function kenariusHorn_conditions)
endfunction
