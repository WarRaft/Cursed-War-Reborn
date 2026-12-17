group libEvent__EVERY_FRAME_GROUP = CreateGroup()
boolexpr libEvent__EVERY_FRAME_FILTER = null
integer libEvent__HEALTH_CHANGED_TRIGGERS_COUNT = 0
boolean lj_bool = false
boolean lj_bool2 = false

function healthChangedFilter takes nothing returns boolean
    local real hpPercent = getUnitHealthPercent(GetFilterUnit())
    local real hp = GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE)

    if GetUnitAbilityLevel(GetFilterUnit(), lj_int) == 0 then
        return false
    endif

    if lj_bool then // Percent
        if lj_bool2 then // Lower
            return hpPercent <= lj_real
        else
            return hpPercent >= lj_real
        endif
    else
        if lj_bool2 then
            return hp <= lj_real
        else
            return hp >= lj_real
        endif
    endif
endfunction

function libEvent__onEveryFrameAction takes nothing returns nothing
    local unit dummy = null
    local trigger t = null
    local integer i = 0

    loop
        exitwhen i == libEvent__HEALTH_CHANGED_TRIGGERS_COUNT
        set lj_bool = LoadBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsPercentage" + I2S(i)))
        set lj_bool2 = LoadBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsLower" + I2S(i)))
        set lj_real = LoadReal(hash, StringHash("libEvent"), StringHash("healthChangedTriggerValue" + I2S(i)))
        set lj_int = LoadInteger(hash, StringHash("libEvent"), StringHash("healthChangedTriggerAbilId" + I2S(i)))
        set libEvent__EVERY_FRAME_FILTER = Filter(function healthChangedFilter)
        set t = LoadTriggerHandle(hash, StringHash("libEvent"), StringHash("healthChangedTrigger" + I2S(i)))

        call GroupEnumUnitsInRect(libEvent__EVERY_FRAME_GROUP, bj_mapInitialPlayableArea, libEvent__EVERY_FRAME_FILTER)
        loop
            set dummy = FirstOfGroup(libEvent__EVERY_FRAME_GROUP)
            exitwhen dummy == null

            set lj_unit = dummy
            if TriggerEvaluate(t) then
                call TriggerExecute(t)
            endif

            call GroupRemoveUnit(libEvent__EVERY_FRAME_GROUP, dummy)
        endloop

        call DestroyBoolExpr(libEvent__EVERY_FRAME_FILTER)
        set i = i + 1
    endloop

endfunction

function libEvent__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.15, true)
    call TriggerAddAction(t, function libEvent__onEveryFrameAction)
endfunction

function addOnDamageEvent takes trigger trig, unit target returns nothing
    call TriggerRegisterUnitEvent(trig, target, EVENT_UNIT_DAMAGED)
endfunction

function addOnRectEnteredEvent takes trigger trig, rect target returns nothing
    call TriggerRegisterEnterRectSimple(trig, target)
endfunction

function addPeriodicEvent takes trigger trig, real periodic returns nothing
    call TriggerRegisterTimerEvent(trig, periodic, true)
endfunction

function addTimeEvent takes trigger trig, real time returns nothing
    call TriggerRegisterTimerEvent(trig, time, false)
endfunction
