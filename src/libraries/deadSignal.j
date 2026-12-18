function deadSignal_heroDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call Signal(heroDeathSignal).emit()
endfunction

function deadSignal_unitDeathActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call Signal(unitDeathSignal).emit()
endfunction

function deadSignal_unitDeathConditions takes nothing returns boolean
    return isUnitJustUnit(GetTriggerUnit())
endfunction

function deadSignal_init takes nothing returns nothing
    call addDeathTrigger(function deadSignal_unitDeathActions , function deadSignal_unitDeathConditions)
    call addDeathTrigger(function deadSignal_heroDeathActions , function libHero_checkUnitType)
endfunction
