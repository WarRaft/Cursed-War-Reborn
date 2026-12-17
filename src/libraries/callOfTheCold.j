constant integer callOfTheCold___SPELL_ID = 'A02Q'
constant integer callOfTheCold___SUMMON_ID = 'u007'
constant integer callOfTheCold___GRADE_ID = 'R00P'
constant real callOfTheCold___TIME = 60.

function callOfTheCold___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, callOfTheCold___SPELL_ID)
    local real facing = GetUnitFacing(c)
    local real cx = GetUnitX(c)
    local real cy = GetUnitY(c)

    local real x = polarX(cx , 250. , facing)
    local real y = polarY(cy , 250. , facing)

    call summonUnit(GetOwningPlayer(c) , callOfTheCold___SUMMON_ID , x , y , facing , callOfTheCold___TIME)
    call SetPlayerTechResearched(GetOwningPlayer(c), callOfTheCold___GRADE_ID, level)

endfunction

//===========================================================================
function callOfTheCold___conditions takes nothing returns boolean
    return GetSpellAbilityId() == callOfTheCold___SPELL_ID
endfunction

function callOfTheCold___init takes nothing returns nothing
    call addFinishCastTrigger(function callOfTheCold___actions , function callOfTheCold___conditions)
endfunction
