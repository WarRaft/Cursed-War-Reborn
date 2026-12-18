//import "rfAlliance.vj"
function Lose_actions takes nothing returns nothing
    local group g
    local unit u

    set g = GetUnitsOfPlayerMatching(GetOwningPlayer(GetTriggerUnit()), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call KillUnit(u)
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function Lose_conditions takes nothing returns boolean
    local User user = User.get(getOwnerId(GetTriggerUnit()))
    return user.isUnitPlayerBase(GetTriggerUnit())
endfunction

//===========================================================================
function Lose_init takes nothing returns nothing
    call addDeathTrigger(function Lose_actions , function Lose_conditions)
endfunction
