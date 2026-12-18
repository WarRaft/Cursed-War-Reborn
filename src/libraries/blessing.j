constant integer blessing_SPELL_ID = 'A05D'
constant integer blessing_BASE_HEAL = 35
constant integer blessing_HEAL_PER_LEVEL = 35
constant integer blessing_BASE_MAX_COUNT = 2
constant integer blessing_MAX_COUNT_LEVEL = 2
constant real blessing_RANGE = 400.
constant real blessing_RES_COEF = .5
constant string blessing_EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
constant string blessing_RES_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"

function blessing_actions takes nothing returns nothing
    local group g = CreateGroup()
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, blessing_SPELL_ID)
    local boolexpr filter
    local unit dummy
    local real count = 0

    local real value = blessing_HEAL_PER_LEVEL * level + blessing_BASE_HEAL
    local real max_count = blessing_MAX_COUNT_LEVEL * level + blessing_BASE_MAX_COUNT


    set lj_unit = caster

    set filter = Filter(function allyLifeFilter)


    call healUnit(caster , caster , value , false , false , true)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , value , false , false , true)

        call instantEffectTarget(blessing_EFFECT_PATH , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    set filter = Filter(function allyDeadOrganicNoHeroFilter)

    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), blessing_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max_count

        call reviveUnit(dummy , blessing_RES_EFFECT_PATH)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, GetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE) * blessing_RES_COEF)
        set count = count + 1
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//===========================================================================
function blessing_conditions takes nothing returns boolean
    return GetSpellAbilityId() == blessing_SPELL_ID
endfunction

function blessing_init takes nothing returns nothing
    call addCastTrigger(function blessing_actions , function blessing_conditions)
endfunction
