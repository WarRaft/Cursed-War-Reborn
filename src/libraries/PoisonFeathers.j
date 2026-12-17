constant integer PoisonFeathers___BUFF_ID = 'B003'
constant integer PoisonFeathers___POISON_ID = 'B004'
constant integer PoisonFeathers___SPELL_ID = 'A02E'
constant real PoisonFeathers___DAMAGE = 8.
constant real PoisonFeathers___PERIODIC = 1.
constant integer PoisonFeathers___CASTER_KEY = 16
constant integer PoisonFeathers___DAMAGER_KEY = 18

function PoisonFeathers___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers___CASTER_KEY)
    local unit damage = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers___DAMAGER_KEY)

    if GetUnitAbilityLevel(damage, PoisonFeathers___POISON_ID) > 0 then
        call dealSpellDamage(caster , damage , PoisonFeathers___DAMAGE)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers___onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit damage = GetEventDamageSource()
    local timer t = CreateTimer()

    if GetUnitAbilityLevel(damage, PoisonFeathers___POISON_ID) < 1 then
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers___DAMAGER_KEY, damage)
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers___CASTER_KEY, caster)
        call CastAbilityTargetWidget(PoisonFeathers___SPELL_ID , damage , damage , 1 , true)

        call TimerStart(t, PoisonFeathers___PERIODIC, true, function PoisonFeathers___periodic)
    else
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), PoisonFeathers___BUFF_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE)
endfunction

function PoisonFeathers___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PoisonFeathers___onDamageActions , function PoisonFeathers___onDamageConditions)
endfunction
