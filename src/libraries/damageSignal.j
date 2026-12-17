function damageSignal__baseDamageActions takes nothing returns nothing
    set lj_unit = GetTriggerUnit()
    call s__Signal_emit(castleDamaged)

    if getUnitHealthPercent(lj_unit) < 0.15 then
        call s__Signal_emit(castleReceiveDamageAtLowHP)
    endif
endfunction

function damageSignal__init takes nothing returns nothing
    call addOnAnyDamageTrigger(function damageSignal__baseDamageActions , function Lose___conditions)
endfunction
