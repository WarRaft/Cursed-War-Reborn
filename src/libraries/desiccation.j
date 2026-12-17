constant integer desiccation___GRADE_LEVEL = 1
constant integer desiccation___SPELL_ID = 'A04W'
constant integer desiccation___SPELL_BUFF_ID = 'A04V'
constant integer desiccation___BUFF_ID = 'B00N'
constant integer desiccation___UNIT_ID = 'u00B'
constant real desiccation___DAMAGE_PER_SECOND = 15
constant real desiccation___TIME = 15.
constant real desiccation___PERIODIC = 0.1
constant string desiccation___EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function desiccation___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, desiccation___BUFF_ID) then
        call dealSpellDamage(caster , target , desiccation___DAMAGE_PER_SECOND * desiccation___PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function desiccation___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t = CreateTimer()

    if not UnitHasBuffBJ(target, desiccation___BUFF_ID) then
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)

        call TimerStart(t, desiccation___PERIODIC, true, function desiccation___periodic)

        call CastAbilityTargetWidget(desiccation___SPELL_BUFF_ID , target , target , 1 , true)
    else
        call DestroyTimer(t)
    endif

endfunction

function desiccation___deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , desiccation___UNIT_ID , x , y , 270. , desiccation___TIME)
    call instantEffectTarget(desiccation___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

endfunction

function desiccation___conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , desiccation___SPELL_ID) and towerHasAbility(GetEventDamageSource() , desiccation___GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function desiccation___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), desiccation___BUFF_ID) > 0 and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function desiccation___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function desiccation___actions , function desiccation___conditions)
    call addOnAnyDamageTrigger(function desiccation___deathActions , function desiccation___deathConditions)
endfunction
