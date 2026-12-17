constant integer oversaturation___SPELL_ID = 'A04B'
constant real oversaturation___DRAIN_HEAL = 5
constant real oversaturation___DRAIN_HEAL_PER_LEVEL = 5
constant real oversaturation___DRAIN_MANA = 2
constant real oversaturation___RANGE = 550.
constant real oversaturation___PERIODIC = 0.5
constant real oversaturation___DURATION_BASE = 30
constant integer oversaturation___TIMER_KEY = 38
constant integer oversaturation___TIMEREND_KEY = 39
constant integer oversaturation___UNIT_KEY = 40
constant integer oversaturation___HEAL_KEY = 41
constant integer oversaturation___MANA_KEY = 42
constant real oversaturation___DRAIN_COEF = .35
constant string oversaturation___EFFECT_PATH = "Abilities\\Spells\\Human\\Banish\\BanishTarget.mdl"

function oversaturation___onEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY)
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, 0)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

endfunction

function oversaturation___onPeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY)
    local real level = GetUnitAbilityLevel(caster, oversaturation___SPELL_ID)
    local real drainHeal = ( oversaturation___DRAIN_HEAL + oversaturation___DRAIN_HEAL_PER_LEVEL * level ) * oversaturation___PERIODIC
    local real drainMana = oversaturation___DRAIN_MANA * oversaturation___PERIODIC * level
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
    local group g = CreateGroup()
    local unit ug
    local boolexpr filter
    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), oversaturation___RANGE, filter)
    loop
        set ug = FirstOfGroup(g)
        call dealSpellDamage(caster , ug , drainHeal)
        call AddUnitMaxLife(caster , drainHeal * oversaturation___DRAIN_COEF)
        call addUnitHealth(caster , drainHeal * oversaturation___DRAIN_COEF * 2)
        set heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
        set mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
        call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, heal + drainHeal * oversaturation___DRAIN_COEF)
        if GetUnitState(ug, UNIT_STATE_MANA) > 0 then
            call addUnitMana(ug , drainMana * - 1)
            call AddUnitMaxMana(caster , drainMana * oversaturation___DRAIN_COEF)
            call addUnitMana(caster , drainMana * oversaturation___DRAIN_COEF)
            call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, mana + drainMana * oversaturation___DRAIN_COEF)
        endif
        call instantEffectTarget(oversaturation___EFFECT_PATH , ug , "origin" , 0.8)
        exitwhen ug == null
        call GroupRemoveUnit(g, ug)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function oversaturation___onDeathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real heal = LoadReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY)
    local real mana = LoadReal(hash, GetHandleId(caster), oversaturation___MANA_KEY)
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY)
    local timer tEnd = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMEREND_KEY)

    call AddUnitMaxLife(caster , heal * - 1)
    call AddUnitMaxMana(caster , mana * - 1)

    call PauseTimer(t)
    call PauseTimer(tEnd)
    call DestroyTimer(t)
    call DestroyTimer(tEnd)
    call SaveReal(hash, GetHandleId(caster), oversaturation___HEAL_KEY, 0)
    call SaveReal(hash, GetHandleId(caster), oversaturation___MANA_KEY, 0)

endfunction

function oversaturation___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY, t)
    call SaveUnitHandle(hash, GetHandleId(t), oversaturation___UNIT_KEY, caster)
    call TimerStart(t, oversaturation___PERIODIC, true, function oversaturation___onPeriodic)
    //call CreateTimedPentagram(GetUnitX(caster), GetUnitY(caster), 600, "DRAL", 15)

endfunction

function oversaturation___stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = LoadTimerHandle(hash, GetHandleId(caster), oversaturation___TIMER_KEY)
    local timer tEnd = CreateTimer()
    local real duration = oversaturation___DURATION_BASE


    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

    call SaveUnitHandle(hash, GetHandleId(tEnd), oversaturation___UNIT_KEY, caster)
    call SaveTimerHandle(hash, GetHandleId(caster), oversaturation___TIMEREND_KEY, tEnd)

    call TimerStart(tEnd, duration, false, function oversaturation___onEnd)

endfunction

function oversaturation___onDeathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), oversaturation___SPELL_ID) > 0
endfunction

function oversaturation___conditions takes nothing returns boolean
    return GetSpellAbilityId() == oversaturation___SPELL_ID
endfunction

function oversaturation___init takes nothing returns nothing
    call addStartCastTrigger(function oversaturation___actions , function oversaturation___conditions)
    call addFinishCastTrigger(function oversaturation___stopActions , function oversaturation___conditions)
    call addCancelCastTrigger(function oversaturation___stopActions , function oversaturation___conditions)
    call addDeathTrigger(function oversaturation___onDeathActions , function oversaturation___onDeathConditions)
endfunction
