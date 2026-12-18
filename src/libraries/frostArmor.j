constant integer frostArmor_SPELL_ID = 'A02O'
constant integer frostArmor_CAST_SPELL_ID = 'A02P'

function hasFrostArmorBuff takes unit target returns boolean
    return GetUnitAbilityLevel(target, 'B009') > 0
endfunction

function frostArmor_onDamageActions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local unit u = GetEventDamageSource()
    local integer level = GetUnitAbilityLevel(c, frostArmor_SPELL_ID)

    if level == 0 then
        set level = 5
    endif

    call CastAbilityTargetWidget(frostArmor_CAST_SPELL_ID , c , u , level , true)

endfunction

function frostArmor_onDamageConditions takes nothing returns boolean
    return hasFrostArmorBuff(GetTriggerUnit()) and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource())
endfunction

function frostArmor_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function frostArmor_onDamageActions , function frostArmor_onDamageConditions)
endfunction
