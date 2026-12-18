function damageSignal_baseDamageActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(castleDamaged)

    if getUnitHealthPercent(lj_unit) < 0.15 then
        call s__Signal_emit(castleReceiveDamageAtLowHP)
    endif
endfunction

function damageSignal_init takes nothing returns nothing
    call addOnAnyDamageTrigger(function damageSignal_baseDamageActions , function Lose_conditions)
endfunction
