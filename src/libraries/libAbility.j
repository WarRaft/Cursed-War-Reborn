function getHolyArmorBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B001') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getHolyArmorBuffOwner(target), 'A00C')
endfunction

function holyArmorOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A00C')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getHolyArmorBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function holyArmorOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function hasHolyArmorBuff takes unit target returns boolean
    return getHolyArmorBuffLevel(target) > 0
endfunction

function hasValorShieldUp takes unit target returns boolean
    return s__Spell_isSavedWithUnit(target , VALOR_SHIELD_ID)
endfunction
