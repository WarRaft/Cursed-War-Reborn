constant integer callOfTheCold_SPELL_ID = 'A02Q'
constant integer callOfTheCold_SUMMON_ID = 'u007'
constant integer callOfTheCold_GRADE_ID = 'R00P'
constant real callOfTheCold_TIME = 60.

function callOfTheCold_actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, callOfTheCold_SPELL_ID)
    local real facing = GetUnitFacing(c)
    local real cx = GetUnitX(c)
    local real cy = GetUnitY(c)

    local real x = polarX(cx , 250. , facing)
    local real y = polarY(cy , 250. , facing)

    call summonUnit(GetOwningPlayer(c) , callOfTheCold_SUMMON_ID , x , y , facing , callOfTheCold_TIME)
    call SetPlayerTechResearched(GetOwningPlayer(c), callOfTheCold_GRADE_ID, level)

endfunction

//===========================================================================
function callOfTheCold_conditions takes nothing returns boolean
    return GetSpellAbilityId() == callOfTheCold_SPELL_ID
endfunction

function callOfTheCold_init takes nothing returns nothing
    call addFinishCastTrigger(function callOfTheCold_actions , function callOfTheCold_conditions)
endfunction
