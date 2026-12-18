constant integer Sadomasohism_SPELL_ID = 'A02J'
constant integer Sadomasohism_DAMAGE = 3
constant real Sadomasohism_TIME = 5.
constant integer Sadomasohism_CASTER_KEY = 19

function Sadomasohism_timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Sadomasohism_CASTER_KEY)

    call AddUnitBaseDamage(caster , Sadomasohism_DAMAGE * - 1)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Sadomasohism_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call AddUnitBaseDamage(caster , Sadomasohism_DAMAGE)
    call SaveUnitHandle(hash, GetHandleId(t), Sadomasohism_CASTER_KEY, caster)
    call TimerStart(t, Sadomasohism_TIME, false, function Sadomasohism_timeOut)

endfunction

//============================================
function Sadomasohism_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Sadomasohism_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades_FULL_BELLY_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource())
endfunction

function Sadomasohism_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Sadomasohism_actions , function Sadomasohism_conditions)
endfunction
