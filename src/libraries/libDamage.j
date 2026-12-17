constant trigger libDamage__STARTUP_TRIGGER = CreateTrigger()
constant trigger libDamage__ON_DAMAGE_TRIGGER = CreateTrigger()
constant trigger libDamage__ON_MAP_ENTERED_TRIGGER = CreateTrigger()
integer libDamage__ANY_DAMAGE_TRIGGERS_COUNT = 0
integer libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT = 0
integer libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT = 0
integer libDamage__SPELL_DAMAGE_TRIGGERS_COUNT = 0

function libDamage__onDamage takes unit source, unit target, real damage, string dmgType, integer trigCount returns nothing
    local trigger trig = null
    local integer i = 0

    loop
        exitwhen i == trigCount
        set trig = LoadTriggerHandle(hash, StringHash("libDamage"), StringHash(dmgType + "DamageTrigger" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function onUnitDamagedHandler takes unit source, unit target, real dmg returns nothing
    if BlzGetEventIsAttack() then // Non-Spell Damage
        set lj_isDamagePhysic = true
        call libDamage__onDamage(source , target , dmg , "physic" , libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT)
        if BlzGetEventAttackType() == ATTACK_TYPE_MAGIC then
            call libDamage__onDamage(source , target , dmg , "magic" , libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT)
        endif
        set lj_isDamagePhysic = false
    else
        call libDamage__onDamage(source , target , dmg , "spell" , libDamage__SPELL_DAMAGE_TRIGGERS_COUNT)
    endif
endfunction

function libDamage__onAnyDamage takes nothing returns nothing
    local unit source = GetEventDamageSource()
    local real damage = GetEventDamage()
    local unit target = GetTriggerUnit()
    local trigger trig = null
    local integer i = 0

    call onUnitDamagedHandler(source , target , damage)

    loop
        exitwhen i == libDamage__ANY_DAMAGE_TRIGGERS_COUNT
        set trig = LoadTriggerHandle(hash, StringHash("libDamage"), StringHash("anyDamageTrigger" + I2S(i)))
        if TriggerEvaluate(trig) then
            call TriggerExecute(trig)
        endif
        set i = i + 1
    endloop

endfunction

function libDamage__onMapEntered takes nothing returns nothing
    local unit target = GetTriggerUnit()

    call TriggerRegisterUnitEvent(libDamage__ON_DAMAGE_TRIGGER, target, EVENT_UNIT_DAMAGED)

endfunction

function libDamage__addUnits takes nothing returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call TriggerRegisterUnitEvent(libDamage__ON_DAMAGE_TRIGGER, dummy, EVENT_UNIT_DAMAGED)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function libDamage__init takes nothing returns nothing
    call TriggerRegisterTimerEvent(libDamage__STARTUP_TRIGGER, 0.1, false)
    call TriggerAddAction(libDamage__STARTUP_TRIGGER, function libDamage__addUnits)

    call TriggerRegisterEnterRectSimple(libDamage__ON_MAP_ENTERED_TRIGGER, bj_mapInitialPlayableArea)
    call TriggerAddAction(libDamage__ON_MAP_ENTERED_TRIGGER, function libDamage__onMapEntered)

    call TriggerAddAction(libDamage__ON_DAMAGE_TRIGGER, function libDamage__onAnyDamage)
endfunction

function onPhysicDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("physicDamageTrigger" + I2S(libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT = libDamage__PHYSIC_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function addOnPhysicDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onPhysicDamageEvent(t)
endfunction

function onSpellDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("spellDamageTrigger" + I2S(libDamage__SPELL_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__SPELL_DAMAGE_TRIGGERS_COUNT = libDamage__SPELL_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function addOnSpellDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onSpellDamageEvent(t)
endfunction

function dealHandDamage takes unit caster, unit target, real damage returns boolean
    return UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)
endfunction

function dealSpellDamage takes unit caster, unit target, real damage returns boolean
    if isUnitElite(GetUnitTypeId(target)) then
        set damage = damage * 0.85
    endif

    return UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, null)
endfunction

function dealSpellDamageAround takes unit caster, real damage, boolean isPercent, string effectPath, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if isPercent then
            call dealSpellDamage(caster , dummy , GetUnitState(dummy, UNIT_STATE_MAX_LIFE) * damage)
        else
            call dealSpellDamage(caster , dummy , damage)
        endif

        if effectPath != "" then
            call instantEffectTarget(effectPath , dummy , "origin" , 1.)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function isDamageCritical takes unit target, real damage returns boolean
    return GetUnitState(target, UNIT_STATE_LIFE) - damage < 0.405
endfunction

function isDamageFromHand takes nothing returns boolean
    return lj_damageType == DAMAGE_FROM_HAND or lj_isDamagePhysic
endfunction

function onAnyDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("anyDamageTrigger" + I2S(libDamage__ANY_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__ANY_DAMAGE_TRIGGERS_COUNT = libDamage__ANY_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function setEventDamage takes real damage returns nothing
    call BlzSetEventDamage(damage)
endfunction
