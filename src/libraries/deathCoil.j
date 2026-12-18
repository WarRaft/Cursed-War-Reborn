constant integer deathCoil_SPELL_ID = 'A02W'
constant integer deathCoil_BASE_ALLY_HEAL = 10
constant integer deathCoil_ALLY_HEAL_PER_LEVEL = 10
constant integer deathCoil_BASE_DAMAGE = 40
constant integer deathCoil_DAMAGE_PER_LEVEL = 10
constant real deathCoil_BASE_ALLY_DAMAGE_BUFF = 1.5
constant real deathCoil_ALLY_DAMAGE_BUFF_PER_LEVEL = 0.5
constant real deathCoil_RANGE = 600.
constant string deathCoil_EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"

function deathCoil_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, deathCoil_SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , deathCoil_BASE_DAMAGE + deathCoil_DAMAGE_PER_LEVEL * level + counter * ( deathCoil_BASE_ALLY_DAMAGE_BUFF + deathCoil_ALLY_DAMAGE_BUFF_PER_LEVEL * level ))
        call instantEffectTarget(deathCoil_EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call healUnit(caster , dummy , deathCoil_BASE_ALLY_HEAL + deathCoil_ALLY_HEAL_PER_LEVEL * level + counter * ( deathCoil_BASE_ALLY_DAMAGE_BUFF + deathCoil_ALLY_DAMAGE_BUFF_PER_LEVEL * level ) , false , false , true)
        call instantEffectTarget(deathCoil_EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function deathCoil_conditions takes nothing returns boolean
    return GetSpellAbilityId() == deathCoil_SPELL_ID
endfunction

function deathCoil_init takes nothing returns nothing
    call addCastTrigger(function deathCoil_actions , function deathCoil_conditions)
endfunction
