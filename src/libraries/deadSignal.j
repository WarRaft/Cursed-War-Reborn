function deadSignal__heroDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(heroDeathSignal)
endfunction

function deadSignal__unitDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(unitDeathSignal)
endfunction

function deadSignal__unitDeathConditions takes nothing returns boolean
    return isUnitJustUnit(GetTriggerUnit())
endfunction

function deadSignal__init takes nothing returns nothing
    call addDeathTrigger(function deadSignal__unitDeathActions , function deadSignal__unitDeathConditions)
    call addDeathTrigger(function deadSignal__heroDeathActions , function libHero__checkUnitType)
endfunction
