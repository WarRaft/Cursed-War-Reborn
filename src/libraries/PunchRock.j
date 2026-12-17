constant integer PunchRock___SPELL_ID = 'A03L'
constant real PunchRock___STEAL_PERCENT = 0.2
constant real PunchRock___STEAL_CHANCE = 0.3
constant real PunchRock___TIME = 45.
constant integer PunchRock___CASTER_KEY = 20
constant integer PunchRock___TARGET_KEY = 21
constant integer PunchRock___HP_KEY = 22
constant integer PunchRock___MANA_KEY = 23

function PunchRock___timeOut takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), PunchRock___CASTER_KEY)
    local unit target = LoadUnitHandle(hash, GetHandleId(t), PunchRock___TARGET_KEY)
    local real hp = LoadReal(hash, GetHandleId(t), PunchRock___HP_KEY)
    local real mana = LoadReal(hash, GetHandleId(t), PunchRock___MANA_KEY)

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) - mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) + mana)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function PunchRock___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()
    local real hp = GetUnitState(target, UNIT_STATE_MAX_LIFE) * PunchRock___STEAL_PERCENT
    local real mana = GetUnitState(target, UNIT_STATE_MAX_MANA) * PunchRock___STEAL_PERCENT

    call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) + hp)
    call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) - hp)
    call SetUnitMaxMana(caster , GetUnitState(caster, UNIT_STATE_MAX_MANA) + mana)
    call SetUnitMaxMana(target , GetUnitState(target, UNIT_STATE_MAX_MANA) - mana)

    call SaveUnitHandle(hash, GetHandleId(t), PunchRock___CASTER_KEY, caster)
    call SaveUnitHandle(hash, GetHandleId(t), PunchRock___TARGET_KEY, target)
    call SaveReal(hash, GetHandleId(t), PunchRock___HP_KEY, hp)
    call SaveReal(hash, GetHandleId(t), PunchRock___MANA_KEY, mana)
    call TimerStart(t, PunchRock___TIME, false, function PunchRock___timeOut)

endfunction

//============================================
function PunchRock___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), PunchRock___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___DOOMGUARD_GRADE_ID, true) > 2 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(PunchRock___STEAL_CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function PunchRock___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function PunchRock___actions , function PunchRock___conditions)
endfunction
