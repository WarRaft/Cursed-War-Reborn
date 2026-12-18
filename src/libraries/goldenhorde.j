function goldenhorde_doGoldenHordeAction takes player target returns nothing
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set filter = Filter(function unitFilter)
    call GroupEnumUnitsOfPlayer(g, target, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call AdjustPlayerStateBJ(GOLDEN_HORDE_GOLD, target, PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(target , GOLDEN_HORDE_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function goldenhorde_onPeriodicGoldenHordeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasGoldenHorde(user) then
            call goldenhorde_doGoldenHordeAction(s__User_playerObj[user])
        endif
        set i = i + 1
    endloop
endfunction

function goldenhorde_init takes nothing returns nothing
    call addPeriodicTrigger(function goldenhorde_onPeriodicGoldenHordeAction , null , GOLDEN_HORDE_PERIODIC)
endfunction
