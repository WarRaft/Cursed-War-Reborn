function AntiSaveSystemInit takes nothing returns nothing
    local trigger AntiSaveLocalTrigger = CreateTrigger()
    call TriggerRegisterGameEvent(AntiSaveLocalTrigger, EVENT_GAME_SAVE)
    call TriggerAddCondition(AntiSaveLocalTrigger, Filter(function PreventSave___StopSave))
endfunction
