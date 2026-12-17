constant integer nightDamage___SPELL_ID = 'A022'
constant real nightDamage___DAMAGE_COEF = .35

function nightDamage___onDamageActions takes nothing returns nothing
    local unit u = GetEventDamageSource()
    local real damage = GetEventDamage()

    call dealSpellDamage(u , GetTriggerUnit() , damage * nightDamage___DAMAGE_COEF)

endfunction

function nightDamage___onDamageConditions takes nothing returns boolean
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) >= 18. and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), 'R00M', true) >= 2 and GetUnitAbilityLevel(GetEventDamageSource(), nightDamage___SPELL_ID) > 0
endfunction

function nightDamage___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nightDamage___onDamageActions , function nightDamage___onDamageConditions)
endfunction
