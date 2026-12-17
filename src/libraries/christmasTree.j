constant real CHRISTMAS_TREE_PERIODIC = 25.

function christmasTree__spawnGifts takes nothing returns nothing
    local group g
    local unit u
    local real x
    local real y

    set g = GetUnitsOfTypeIdAll(christmasTreeId)
    loop
        set u = FirstOfGroup(g)
        set x = GetUnitX(u)
        set y = GetUnitY(u)

        set x = x + GetRandomReal(- 300, 300)
        set y = y + GetRandomReal(- 300, 300)
        if u != null then
            call CreateItem(giftId, x, y)
        endif

        exitwhen u == null
        call GroupRemoveUnit(g, u)
    endloop

    call DestroyGroup(g)
endfunction

function christmasTree__init takes nothing returns nothing
    call addPeriodicTrigger(function christmasTree__spawnGifts , function iceSnowman__conditions , CHRISTMAS_TREE_PERIODIC)
endfunction
