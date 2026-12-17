function doActionInRange takes code action, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    call ForGroup(g, action)
    call DestroyGroup(g)

endfunction

function pickFirstUnitInRange takes real x, real y, real range, boolexpr filter returns unit
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    set dummy = FirstOfGroup(g)
    call DestroyGroup(g)

    return dummy
endfunction

function pickRandomUnitInRange takes real x, real y, real range, boolexpr filter returns unit
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    set dummy = GroupPickRandomUnit(g)
    call DestroyGroup(g)

    return dummy
endfunction
