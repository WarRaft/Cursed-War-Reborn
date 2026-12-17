constant integer blessing___SPELL_ID = 'A05D'
constant integer blessing___BASE_HEAL = 35
constant integer blessing___HEAL_PER_LEVEL = 35
constant integer blessing___BASE_MAX_COUNT = 2
constant integer blessing___MAX_COUNT_LEVEL = 2
constant real blessing___RANGE = 400.
constant real blessing___RES_COEF = .5
constant string blessing___EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
constant string blessing___RES_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"

function blessing___actions takes nothing returns nothing
    local group g = CreateGroup()
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, blessing___SPELL_ID)
    local boolexpr filter
    local unit dummy
    local real count = 0

    local real value = blessing___HEAL_PER_LEVEL * level + blessing___BASE_HEAL
    local real max_count = blessing___MAX_COUNT_LEVEL * level + blessing___BASE_MAX_COUNT


    set lj_unit = caster

    set filter = Filter(function allyLifeFilter)


    call healUnit(caster , caster , value , false , false , true)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , value , false , false , true)

        call instantEffectTarget(blessing___EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    set filter = Filter(function allyDeadOrganicNoHeroFilter)

    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max_count

        call reviveUnit(dummy , blessing___RES_EFFECT_PATH)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, GetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE) * blessing___RES_COEF)
        set count = count + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//===========================================================================
function blessing___conditions takes nothing returns boolean
    return GetSpellAbilityId() == blessing___SPELL_ID
endfunction

function blessing___init takes nothing returns nothing
    call addCastTrigger(function blessing___actions , function blessing___conditions)
endfunction
