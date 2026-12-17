constant integer Sadomasohism__SPELL_ID = 'A02J'
constant integer Sadomasohism__DAMAGE = 3
constant real Sadomasohism__TIME = 5.
constant integer Sadomasohism__CASTER_KEY = 19

function Sadomasohism__timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Sadomasohism__CASTER_KEY)

    call AddUnitBaseDamage(caster , Sadomasohism__DAMAGE * - 1)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Sadomasohism__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call AddUnitBaseDamage(caster , Sadomasohism__DAMAGE)
    call SaveUnitHandle(hash, GetHandleId(t), Sadomasohism__CASTER_KEY, caster)
    call TimerStart(t, Sadomasohism__TIME, false, function Sadomasohism__timeOut)

endfunction

//============================================
function Sadomasohism__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Sadomasohism__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___FULL_BELLY_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource())
endfunction

function Sadomasohism__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Sadomasohism__actions , function Sadomasohism__conditions)
endfunction
