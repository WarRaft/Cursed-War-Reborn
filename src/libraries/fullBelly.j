constant integer fullBelly_SPELL_ID = 'A01O'
constant integer fullBelly_UNIT_ID = 'u000'
constant real fullBelly_DAMAGE = 75.
constant real fullBelly_RANGE = 250.
constant real fullBelly_TIME = 60.
constant string fullBelly_EFFECT_PATH = "SpellBloodExplosive-Explosive.mdx"

function fullBelly_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , fullBelly_DAMAGE , false , "" , x , y , fullBelly_RANGE , filter)
    call instantEffect(fullBelly_EFFECT_PATH , x , y , 1.)
    call summonUnit(GetOwningPlayer(caster) , fullBelly_UNIT_ID , x , y , 270. , fullBelly_TIME)
    call summonUnit(GetOwningPlayer(caster) , fullBelly_UNIT_ID , x , y , 270. , fullBelly_TIME)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function fullBelly_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), fullBelly_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades_FULL_BELLY_ID, true) > 1
endfunction

function fullBelly_init takes nothing returns nothing
    call addDeathTrigger(function fullBelly_actions , function fullBelly_conditions)
endfunction
