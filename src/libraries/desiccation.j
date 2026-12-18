constant integer desiccation_GRADE_LEVEL = 1
constant integer desiccation_SPELL_ID = 'A04W'
constant integer desiccation_SPELL_BUFF_ID = 'A04V'
constant integer desiccation_BUFF_ID = 'B00N'
constant integer desiccation_UNIT_ID = 'u00B'
constant real desiccation_DAMAGE_PER_SECOND = 15
constant real desiccation_TIME = 15.
constant real desiccation_PERIODIC = 0.1
constant string desiccation_EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function desiccation_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, desiccation_BUFF_ID) then
        call dealSpellDamage(caster , target , desiccation_DAMAGE_PER_SECOND * desiccation_PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function desiccation_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()

    if not UnitHasBuffBJ(target, desiccation_BUFF_ID) then
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)

        call TimerStart(t, desiccation_PERIODIC, true, function desiccation_periodic)

        call CastAbilityTargetWidget(desiccation_SPELL_BUFF_ID , target , target , 1 , true)
    else
        call DestroyTimer(t)
    endif

endfunction

function desiccation_deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , desiccation_UNIT_ID , x , y , 270. , desiccation_TIME)
    call instantEffectTarget(desiccation_EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

endfunction

function desiccation_conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , desiccation_SPELL_ID) and towerHasAbility(GetEventDamageSource() , desiccation_GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function desiccation_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), desiccation_BUFF_ID) > 0 and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function desiccation_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function desiccation_actions , function desiccation_conditions)
    call addOnAnyDamageTrigger(function desiccation_deathActions , function desiccation_deathConditions)
endfunction
