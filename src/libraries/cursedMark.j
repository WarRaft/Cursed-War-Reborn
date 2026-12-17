constant integer cursedMark__BUFF_ID = 'B00E'
constant real cursedMark__UP_DAMAGE_COEF = .25

function cursedMark__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call dealSpellDamage(caster , target , GetEventDamage() * cursedMark__UP_DAMAGE_COEF)

endfunction

//============================================
function cursedMark__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cursedMark__BUFF_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function cursedMark__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function cursedMark__actions , function cursedMark__conditions)
endfunction
