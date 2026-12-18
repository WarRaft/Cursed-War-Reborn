constant integer fireIce_SPELL_ID = 'A047'
constant integer fireIce_SPELL_DUMMY_ID = 'A048'
constant real fireIce_CHANCE = .15

function fireIce_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()

    if Chance(fireIce_CHANCE) then
        call CastAbilityTargetWidget(fireIce_SPELL_DUMMY_ID , target , target , 1 , true)
    endif

endfunction

//============================================
function fireIce_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), fireIce_SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function fireIce_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function fireIce_actions , function fireIce_conditions)
endfunction
