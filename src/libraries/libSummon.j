function makeUnitTemp takes unit target, real time returns nothing
    call UnitApplyTimedLife(target, 'BTLF', time)
endfunction

function summonUnit takes player owner, integer unitId, real x, real y, real facing, real time returns unit
    set bj_lastCreatedUnit = CreateUnit(owner, unitId, x, y, facing)
    call UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', time)
    call UnitAddType(bj_lastCreatedUnit, UNIT_TYPE_SUMMONED)
    return bj_lastCreatedUnit
endfunction
