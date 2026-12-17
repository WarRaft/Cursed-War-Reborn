//import "rfAlliance.vj"
function Lose___actions takes nothing returns nothing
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

function Lose___conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return sc__User_isUnitPlayerBase(user, GetTriggerUnit())
endfunction

//===========================================================================
function Lose___init takes nothing returns nothing
    call addDeathTrigger(function Lose___actions , function Lose___conditions)
endfunction
