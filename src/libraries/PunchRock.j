constant integer PunchRock_SPELL_ID = 'A03L'
constant real PunchRock_STEAL_PERCENT = 0.2
constant real PunchRock_STEAL_CHANCE = 0.3
constant real PunchRock_TIME = 45.
constant integer PunchRock_CASTER_KEY = 20
constant integer PunchRock_TARGET_KEY = 21
constant integer PunchRock_HP_KEY = 22
constant integer PunchRock_MANA_KEY = 23

function PunchRock_timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PunchRock_CASTER_KEY)
    local unit target = LoadUnitHandle(hash, GetHandleId(t), PunchRock_TARGET_KEY)
    local real hp = LoadReal(hash, GetHandleId(t), PunchRock_HP_KEY)
    local real mana = LoadReal(hash, GetHandleId(t), PunchRock_MANA_KEY)

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) - mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) + mana)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function PunchRock_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()
    local real hp = GetUnitState(target, UNIT_STATE_MAX_LIFE) * PunchRock_STEAL_PERCENT
    local real mana = GetUnitState(target, UNIT_STATE_MAX_MANA) * PunchRock_STEAL_PERCENT

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) + mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) - mana)

    call SaveUnitHandle(hash, GetHandleId(t), PunchRock_CASTER_KEY, caster)
    call SaveUnitHandle(hash, GetHandleId(t), PunchRock_TARGET_KEY, target)
    call SaveReal(hash, GetHandleId(t), PunchRock_HP_KEY, hp)
    call SaveReal(hash, GetHandleId(t), PunchRock_MANA_KEY, mana)
    call TimerStart(t, PunchRock_TIME, false, function PunchRock_timeOut)

endfunction

//============================================
function PunchRock_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), PunchRock_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_DOOMGUARD_GRADE_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(PunchRock_STEAL_CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function PunchRock_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PunchRock_actions , function PunchRock_conditions)
endfunction
