constant integer PoisonFeathers_BUFF_ID = 'B003'
constant integer PoisonFeathers_POISON_ID = 'B004'
constant integer PoisonFeathers_SPELL_ID = 'A02E'
constant real PoisonFeathers_DAMAGE = 8.
constant real PoisonFeathers_PERIODIC = 1.
constant integer PoisonFeathers_CASTER_KEY = 16
constant integer PoisonFeathers_DAMAGER_KEY = 18

function PoisonFeathers_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers_CASTER_KEY)
    local unit damage = LoadUnitHandle(hash, GetHandleId(t), PoisonFeathers_DAMAGER_KEY)

    if GetUnitAbilityLevel(damage, PoisonFeathers_POISON_ID) > 0 then
        call dealSpellDamage(caster , damage , PoisonFeathers_DAMAGE)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers_onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit damage = GetEventDamageSource()
    local timer t = CreateTimer()

    if GetUnitAbilityLevel(damage, PoisonFeathers_POISON_ID) < 1 then
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers_DAMAGER_KEY, damage)
        call SaveUnitHandle(hash, GetHandleId(t), PoisonFeathers_CASTER_KEY, caster)
        call CastAbilityTargetWidget(PoisonFeathers_SPELL_ID , damage , damage , 1 , true)

        call TimerStart(t, PoisonFeathers_PERIODIC, true, function PoisonFeathers_periodic)
    else
        call DestroyTimer(t)
    endif

endfunction

function PoisonFeathers_onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), PoisonFeathers_BUFF_ID) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_STRUCTURE)
endfunction

function PoisonFeathers_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PoisonFeathers_onDamageActions , function PoisonFeathers_onDamageConditions)
endfunction
