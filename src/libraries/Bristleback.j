constant integer Bristleback_DSPELL_ID = 'A02I'
constant integer Bristleback_SPELL_ID = 'A02H'
constant real Bristleback_CHANCE = .15

function Bristleback_onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    if Chance(Bristleback_CHANCE) then
        call CastAbilityTargetWidget(Bristleback_DSPELL_ID , caster , caster , 1 , true)
    endif

endfunction

function Bristleback_onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Bristleback_SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE) and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), 'R00O', true) > 1
endfunction

function Bristleback_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bristleback_onDamageActions , function Bristleback_onDamageConditions)
endfunction
