constant integer ghoulRage__SPELL_ID = 'A039'
constant integer ghoulRage__BUFF_SPELL_ID = 'A03A'

function addOnHealthChangedEvent takes trigger trig, real value, boolean isPercentage, boolean isLower, integer abilId returns nothing
    call SaveTriggerHandle(hash, StringHash("libEvent"), StringHash("healthChangedTrigger" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), trig)
    call SaveReal(hash, StringHash("libEvent"), StringHash("healthChangedTriggerValue" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), value)
    call SaveBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsPercentage" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), isPercentage)
    call SaveBoolean(hash, StringHash("libEvent"), StringHash("healthChangedTriggerIsLower" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), isLower)
    call SaveInteger(hash, StringHash("libEvent"), StringHash("healthChangedTriggerAbilId" + I2S(libEvent__HEALTH_CHANGED_TRIGGERS_COUNT)), abilId)
    set libEvent__HEALTH_CHANGED_TRIGGERS_COUNT = libEvent__HEALTH_CHANGED_TRIGGERS_COUNT + 1
endfunction

function addHealthChangedTrigger takes code actionFunc, code conditionFunc, real value, boolean isPercentage, boolean isLower, integer abilId returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call addOnHealthChangedEvent(t , value , isPercentage , isLower , abilId)
endfunction

function ghoulRage__greaterActions takes nothing returns nothing
    call UnitRemoveAbility(lj_unit, ghoulRage__BUFF_SPELL_ID)
endfunction

function ghoulRage__lowerActions takes nothing returns nothing
    call UnitAddAbility(lj_unit, ghoulRage__BUFF_SPELL_ID)
endfunction

//============================================
function ghoulRage__lowerConditions takes nothing returns boolean
    return GetPlayerTechCount(GetOwningPlayer(lj_unit), libGrades___POWER_OF_THE_DAMNED_ID, true) > 2 and GetUnitAbilityLevel(lj_unit, ghoulRage__BUFF_SPELL_ID) == 0
endfunction

function ghoulRage__greaterConditions takes nothing returns boolean
    return GetPlayerTechCount(GetOwningPlayer(lj_unit), libGrades___POWER_OF_THE_DAMNED_ID, true) > 2 and GetUnitAbilityLevel(lj_unit, ghoulRage__BUFF_SPELL_ID) == 1
endfunction

function ghoulRage__init takes nothing returns nothing
    call addHealthChangedTrigger(function ghoulRage__lowerActions , function ghoulRage__lowerConditions , 0.3 , true , true , ghoulRage__SPELL_ID)
    call addHealthChangedTrigger(function ghoulRage__greaterActions , function ghoulRage__greaterConditions , 0.3 , true , false , ghoulRage__SPELL_ID)
endfunction
