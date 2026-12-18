constant string heavyArmor_ON_ORDER_ID = "defend"
constant string heavyArmor_OFF_ORDER_ID = "undefend"
constant integer heavyArmor_GRADE_LEVEL = 3
constant integer heavyArmor_SPELL_ID = 'AZ13'
constant integer heavyArmor_BUFF_ID = 'AZ14'

function heavyArmor_actions takes nothing returns nothing
    local boolean status = OrderId(heavyArmor_ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()

    if status then
        call UnitAddAbility(caster, heavyArmor_BUFF_ID)
    else
        call UnitRemoveAbility(caster, heavyArmor_BUFF_ID)
    endif

endfunction

//===========================================================================
function heavyArmor_conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades_ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, heavyArmor_SPELL_ID)

    local boolean result = OrderId(heavyArmor_ON_ORDER_ID) == orderId or OrderId(heavyArmor_OFF_ORDER_ID) == orderId and gradeLevel >= heavyArmor_GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function heavyArmor_init takes nothing returns nothing
    call addOrderTrigger(function heavyArmor_actions , function heavyArmor_conditions)
endfunction
