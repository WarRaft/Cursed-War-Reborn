constant integer fullBelly__SPELL_ID = 'A01O'
constant integer fullBelly__UNIT_ID = 'u000'
constant real fullBelly__DAMAGE = 75.
constant real fullBelly__RANGE = 250.
constant real fullBelly__TIME = 60.
constant string fullBelly__EFFECT_PATH = "SpellBloodExplosive-Explosive.mdx"

function fullBelly__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , fullBelly__DAMAGE , false , "" , x , y , fullBelly__RANGE , filter)
    call instantEffect(fullBelly__EFFECT_PATH , x , y , 1.)
    call summonUnit(GetOwningPlayer(caster) , fullBelly__UNIT_ID , x , y , 270. , fullBelly__TIME)
    call summonUnit(GetOwningPlayer(caster) , fullBelly__UNIT_ID , x , y , 270. , fullBelly__TIME)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function fullBelly__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), fullBelly__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___FULL_BELLY_ID, true) > 1
endfunction

function fullBelly__init takes nothing returns nothing
    call addDeathTrigger(function fullBelly__actions , function fullBelly__conditions)
endfunction
