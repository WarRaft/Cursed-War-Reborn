constant integer raiseOfTheDead__SPELL_ID = 'A01N'
constant integer raiseOfTheDead__SUMMON_ID = 'u00B'
constant integer raiseOfTheDead__SECOND_SUMMON_ID = 'n00J'
constant real raiseOfTheDead__TIME = 30.

function raiseOfTheDead__actions takes nothing returns nothing
    local unit caster = GetSummoningUnit()
    local unit target = GetSummonedUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    call ShowUnit(target, false)
    call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead__SUMMON_ID , x , y , 270. , raiseOfTheDead__TIME)

    if GetPlayerTechCount(GetOwningPlayer(caster), libGrades___NECROMANCER_INITIATION_ID, true) > 1 then
        call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead__SECOND_SUMMON_ID , x , y , 270. , raiseOfTheDead__TIME)
    endif

endfunction

function raiseOfTheDead__conditions takes nothing returns boolean
    return GetUnitTypeId(GetSummonedUnit()) == raiseOfTheDead__SUMMON_ID and GetUnitAbilityLevel(GetSummoningUnit(), raiseOfTheDead__SPELL_ID) > 0
endfunction

function raiseOfTheDead__init takes nothing returns nothing
    call addSummonTrigger(function raiseOfTheDead__actions , function raiseOfTheDead__conditions)
endfunction
