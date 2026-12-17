constant integer deathCoil___SPELL_ID = 'A02W'
constant integer deathCoil___BASE_ALLY_HEAL = 10
constant integer deathCoil___ALLY_HEAL_PER_LEVEL = 10
constant integer deathCoil___BASE_DAMAGE = 40
constant integer deathCoil___DAMAGE_PER_LEVEL = 10
constant real deathCoil___BASE_ALLY_DAMAGE_BUFF = 1.5
constant real deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL = 0.5
constant real deathCoil___RANGE = 600.
constant string deathCoil___EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"

function deathCoil___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, deathCoil___SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set counter = counter + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , deathCoil___BASE_DAMAGE + deathCoil___DAMAGE_PER_LEVEL * level + counter * ( deathCoil___BASE_ALLY_DAMAGE_BUFF + deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL * level ))
        call instantEffectTarget(deathCoil___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathCoil___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call healUnit(caster , dummy , deathCoil___BASE_ALLY_HEAL + deathCoil___ALLY_HEAL_PER_LEVEL * level + counter * ( deathCoil___BASE_ALLY_DAMAGE_BUFF + deathCoil___ALLY_DAMAGE_BUFF_PER_LEVEL * level ) , false , false , true)
        call instantEffectTarget(deathCoil___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function deathCoil___conditions takes nothing returns boolean
    return GetSpellAbilityId() == deathCoil___SPELL_ID
endfunction

function deathCoil___init takes nothing returns nothing
    call addCastTrigger(function deathCoil___actions , function deathCoil___conditions)
endfunction
