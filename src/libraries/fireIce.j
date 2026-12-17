constant integer fireIce___SPELL_ID = 'A047'
constant integer fireIce___SPELL_DUMMY_ID = 'A048'
constant real fireIce___CHANCE = .15

function fireIce___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()

    if Chance(fireIce___CHANCE) then
        call CastAbilityTargetWidget(fireIce___SPELL_DUMMY_ID , target , target , 1 , true)
    endif

endfunction

//============================================
function fireIce___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), fireIce___SPELL_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function fireIce___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function fireIce___actions , function fireIce___conditions)
endfunction
