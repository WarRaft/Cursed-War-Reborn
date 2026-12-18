constant integer cursedMark_BUFF_ID = 'B00E'
constant real cursedMark_UP_DAMAGE_COEF = .25

function cursedMark_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call dealSpellDamage(caster , target , GetEventDamage() * cursedMark_UP_DAMAGE_COEF)

endfunction

//============================================
function cursedMark_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cursedMark_BUFF_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function cursedMark_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function cursedMark_actions , function cursedMark_conditions)
endfunction
