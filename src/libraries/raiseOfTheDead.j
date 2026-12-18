constant integer raiseOfTheDead_SPELL_ID = 'A01N'
constant integer raiseOfTheDead_SUMMON_ID = 'u00B'
constant integer raiseOfTheDead_SECOND_SUMMON_ID = 'n00J'
constant real raiseOfTheDead_TIME = 30.

function raiseOfTheDead_actions takes nothing returns nothing
    local unit caster = GetSummoningUnit()
    local unit target = GetSummonedUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    call ShowUnit(target, false)
    call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead_SUMMON_ID , x , y , 270. , raiseOfTheDead_TIME)

    if GetPlayerTechCount(GetOwningPlayer(caster), libGrades_NECROMANCER_INITIATION_ID, true) > 1 then
        call summonUnit(GetOwningPlayer(caster) , raiseOfTheDead_SECOND_SUMMON_ID , x , y , 270. , raiseOfTheDead_TIME)
    endif

endfunction

function raiseOfTheDead_conditions takes nothing returns boolean
    return GetUnitTypeId(GetSummonedUnit()) == raiseOfTheDead_SUMMON_ID and GetUnitAbilityLevel(GetSummoningUnit(), raiseOfTheDead_SPELL_ID) > 0
endfunction

function raiseOfTheDead_init takes nothing returns nothing
    call addSummonTrigger(function raiseOfTheDead_actions , function raiseOfTheDead_conditions)
endfunction
