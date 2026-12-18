function damageSignal_baseDamageActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call Signal(castleDamaged).emit()

    if getUnitHealthPercent(lj_unit) < 0.15 then
        call Signal(castleReceiveDamageAtLowHP).emit()
    endif
endfunction

function damageSignal_init takes nothing returns nothing
    call addOnAnyDamageTrigger(function damageSignal_baseDamageActions , function Lose_conditions)
endfunction
