function addAttackTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_ATTACKED)
endfunction

function addCancelCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_ENDCAST)
endfunction

function addCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_EFFECT)
endfunction

function addDeathTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
endfunction

function addFinishCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_FINISH)
endfunction

function addItemPickupTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_PICKUP_ITEM)
endfunction

function addItemUsedTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_USE_ITEM)
endfunction

function addLeaveTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    local integer i = 0

    loop
        exitwhen i > 5
        call TriggerRegisterPlayerEvent(t, Player(i), EVENT_PLAYER_LEAVE)
        set i = i + 1
    endloop

endfunction

function addOnAnyDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onAnyDamageEvent(t)
endfunction

function addOrderTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_ISSUED_ORDER)
endfunction

function addPeriodicTrigger takes code actionFunc, code conditionFunc, real periodic returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterTimerEvent(t, periodic, true)
endfunction

function addStartCastTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SPELL_CAST)
endfunction

function addSummonTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_SUMMON)
endfunction

function addTimeTrigger takes code actionFunc, code conditionFunc, real time returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterTimerEvent(t, time, false)
endfunction

function createTrigger takes code actionFunc, code conditionFunc returns trigger
    local trigger t = CreateTrigger()
    call TriggerAddCondition(t, Condition(conditionFunc))
    call TriggerAddAction(t, actionFunc)
    return t
endfunction

function addOnMapEnteredTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterEnterRectSimple(t, bj_mapInitialPlayableArea)
endfunction

function holodomor_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)

    set s__User_maxUnits[user] = HOLODOMOR_LIMIT
    set s__User_maxEliteUnits[user] = HOLODOMOR_ELITE_LIMIT
    call s__User_setMaxFood(user, HOLODOMOR_MAX_FOOD)
    //call user.disableFood()

    call addOnMapEnteredTrigger(function holodomor___onUnitEnteredHolodomorAction , function holodomor___onUnitEnteredHolodomorCondition)
    call addDeathTrigger(function holodomor___onDeathHolodomorAction , function holodomor___onDeathHolodomorCondition)
endfunction
