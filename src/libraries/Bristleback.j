constant integer Bristleback___DSPELL_ID = 'A02I'
constant integer Bristleback___SPELL_ID = 'A02H'
constant real Bristleback___CHANCE = .15

function Bristleback___onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    if Chance(Bristleback___CHANCE) then
        call CastAbilityTargetWidget(Bristleback___DSPELL_ID , caster , caster , 1 , true)
    endif

endfunction

function Bristleback___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Bristleback___SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE) and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), 'R00O', true) > 1
endfunction

function Bristleback___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bristleback___onDamageActions , function Bristleback___onDamageConditions)
endfunction
