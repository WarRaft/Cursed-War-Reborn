constant string heavyArmor___ON_ORDER_ID = "defend"
constant string heavyArmor___OFF_ORDER_ID = "undefend"
constant integer heavyArmor___GRADE_LEVEL = 3
constant integer heavyArmor___SPELL_ID = 'AZ13'
constant integer heavyArmor___BUFF_ID = 'AZ14'

function heavyArmor___actions takes nothing returns nothing
    local boolean status = OrderId(heavyArmor___ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()

    if status then
        call UnitAddAbility(caster, heavyArmor___BUFF_ID)
    else
        call UnitRemoveAbility(caster, heavyArmor___BUFF_ID)
    endif

endfunction

//===========================================================================
function heavyArmor___conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades___ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, heavyArmor___SPELL_ID)

    local boolean result = OrderId(heavyArmor___ON_ORDER_ID) == orderId or OrderId(heavyArmor___OFF_ORDER_ID) == orderId and gradeLevel >= heavyArmor___GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function heavyArmor___init takes nothing returns nothing
    call addOrderTrigger(function heavyArmor___actions , function heavyArmor___conditions)
endfunction
