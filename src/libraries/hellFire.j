constant integer hellFire___GRADE_LEVEL = 1
constant integer hellFire___SPELL_ID = 'A04U'
constant integer hellFire___SPELL_BUFF_ID = 'A04T'
constant integer hellFire___BUFF_ID = 'B00M'
constant real hellFire___NEED_STUCK = 3
constant integer hellFire___HELL_FIRE = 29
constant integer hellFire___HELL_TIMER = 30
constant real hellFire___DAMAGE_PER_SECOND = 15
constant real hellFire___DAMAGE_EXPLOSION = 50
constant real hellFire___RANGE = 300.
constant real hellFire___PERIODIC = 0.1
constant string hellFire___EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"

function hellFire___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, hellFire___BUFF_ID) then
        call dealSpellDamage(caster , target , hellFire___DAMAGE_PER_SECOND * hellFire___PERIODIC * LoadReal(hash, GetHandleId(target), hellFire___HELL_FIRE))
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function hellFire___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real count = LoadReal(hash, GetHandleId(target), hellFire___HELL_FIRE)

    local timer t = LoadTimerHandle(hash, GetHandleId(target), hellFire___HELL_TIMER)

    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set count = count + 1
    if count >= hellFire___NEED_STUCK then

        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), hellFire___RANGE, filter)
        call instantEffect(hellFire___EFFECT_PATH , GetUnitX(target) , GetUnitY(target) , 3.)
        loop

            set dummy = FirstOfGroup(g)

            call dealSpellDamage(caster , dummy , hellFire___DAMAGE_EXPLOSION)


            exitwhen dummy == null
            call GroupRemoveUnit(g, dummy)

        endloop

        call DestroyTimer(t)
        set count = 0
        call SaveReal(hash, GetHandleId(target), hellFire___HELL_FIRE, count)
    else
        if t == null then
            set t = CreateTimer()

            call SaveTimerHandle(hash, GetHandleId(target), hellFire___HELL_TIMER, t)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)



            call TimerStart(t, hellFire___PERIODIC, true, function hellFire___periodic)
        endif

        call CastAbilityTargetWidget(hellFire___SPELL_BUFF_ID , target , target , 1 , true)
        call SaveReal(hash, GetHandleId(target), hellFire___HELL_FIRE, count)
    endif

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function hellFire___conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hellFire___SPELL_ID) and towerHasAbility(GetEventDamageSource() , hellFire___GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function hellFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hellFire___actions , function hellFire___conditions)
endfunction
