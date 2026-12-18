constant integer oversaturation_SPELL_ID = 'A04B'
constant real oversaturation_DRAIN_HEAL = 5
constant real oversaturation_DRAIN_HEAL_PER_LEVEL = 5
constant real oversaturation_DRAIN_MANA = 2
constant real oversaturation_RANGE = 550.
constant real oversaturation_PERIODIC = 0.5
constant real oversaturation_DURATION_BASE = 30
constant integer oversaturation_TIMER_KEY = 38
constant integer oversaturation_TIMEREND_KEY = 39
constant integer oversaturation_UNIT_KEY = 40
constant integer oversaturation_HEAL_KEY = 41
constant integer oversaturation_MANA_KEY = 42
constant real oversaturation_DRAIN_COEF = .35
constant string oversaturation_EFFECT_PATH = "Abilities\\Spells\\Human\\Banish\\BanishTarget.mdl"

function oversaturation_onEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation_UNIT_KEY)
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation_MANA_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call SaveReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation_MANA_KEY, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

endfunction

function oversaturation_onPeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation_UNIT_KEY)
    local real level = GetUnitAbilityLevel(caster, oversaturation_SPELL_ID)
    local real drainHeal = ( oversaturation_DRAIN_HEAL + oversaturation_DRAIN_HEAL_PER_LEVEL * level ) * oversaturation_PERIODIC
    local real drainMana = oversaturation_DRAIN_MANA * oversaturation_PERIODIC * level
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation_MANA_KEY)
    local group g = CreateGroup()
    local unit ug
    local boolexpr filter
    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), oversaturation_RANGE, filter)
    loop
        set ug = FirstOfGroup(g)
        call dealSpellDamage(caster , ug , drainHeal)
        call AddUnitMaxLife(caster , drainHeal * oversaturation_DRAIN_COEF)
        call addUnitHealth(caster , drainHeal * oversaturation_DRAIN_COEF * 2)
        set heal = LoadReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY)
        set mana = LoadReal(hash, GetHandleId(caster), oversaturation_MANA_KEY)
        call SaveReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY, heal + drainHeal * oversaturation_DRAIN_COEF)
        if GetUnitState(ug, UNIT_STATE_MANA) > 0 then
            call addUnitMana(ug , drainMana * - 1)
            call AddUnitMaxMana(caster , drainMana * oversaturation_DRAIN_COEF)
            call addUnitMana(caster , drainMana * oversaturation_DRAIN_COEF)
            call SaveReal(hash, GetHandleId(caster), oversaturation_MANA_KEY, mana + drainMana * oversaturation_DRAIN_COEF)
        endif
        call instantEffectTarget(oversaturation_EFFECT_PATH , ug , "origin" , 0.8)
        exitwhen ug == null
        call GroupRemoveUnit(g, ug)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function oversaturation_onDeathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation_MANA_KEY)
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation_TIMER_KEY)
    local timer tEnd = LoadTimerHandle(hash, GetHandleId(caster), oversaturation_TIMEREND_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call PauseTimer(t)
    call PauseTimer(tEnd)
    call DestroyTimer(t)
    call DestroyTimer(tEnd)
    call SaveReal(hash, GetHandleId(caster), oversaturation_HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation_MANA_KEY, 0)

endfunction

function oversaturation_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation_TIMER_KEY, t)
    call SaveUnitHandle(hash, GetHandleId(t), oversaturation_UNIT_KEY, caster)
    call TimerStart(t, oversaturation_PERIODIC, true, function oversaturation_onPeriodic)
    //call CreateTimedPentagram(GetUnitX(caster), GetUnitY(caster), 600, "DRAL", 15)

endfunction

function oversaturation_stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation_TIMER_KEY)
    local timer tEnd = CreateTimer()
    local real duration = oversaturation_DURATION_BASE


    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

    call SaveUnitHandle(hash, GetHandleId(tEnd), oversaturation_UNIT_KEY, caster)
    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation_TIMEREND_KEY, tEnd)

    call TimerStart(tEnd, duration, false, function oversaturation_onEnd)

endfunction

function oversaturation_onDeathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), oversaturation_SPELL_ID) > 0
endfunction

function oversaturation_conditions takes nothing returns boolean
    return GetSpellAbilityId() == oversaturation_SPELL_ID
endfunction

function oversaturation_init takes nothing returns nothing
    call addStartCastTrigger(function oversaturation_actions , function oversaturation_conditions)
    call addFinishCastTrigger(function oversaturation_stopActions , function oversaturation_conditions)
    call addCancelCastTrigger(function oversaturation_stopActions , function oversaturation_conditions)
    call addDeathTrigger(function oversaturation_onDeathActions , function oversaturation_onDeathConditions)
endfunction
