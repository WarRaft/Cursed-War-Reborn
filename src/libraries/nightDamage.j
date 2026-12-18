constant integer nightDamage_SPELL_ID = 'A022'
constant real nightDamage_DAMAGE_COEF = .35

function nightDamage_onDamageActions takes nothing returns nothing
    local unit u = GetEventDamageSource()
    local real damage = GetEventDamage()

    call dealSpellDamage(u , GetTriggerUnit() , damage * nightDamage_DAMAGE_COEF)

endfunction

function nightDamage_onDamageConditions takes nothing returns boolean
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) >= 18. and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), 'R00M', true) >= 2 and GetUnitAbilityLevel(GetEventDamageSource(), nightDamage_SPELL_ID) > 0
endfunction

function nightDamage_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nightDamage_onDamageActions , function nightDamage_onDamageConditions)
endfunction
