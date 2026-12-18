constant integer hellFire_GRADE_LEVEL = 1
constant integer hellFire_SPELL_ID = 'A04U'
constant integer hellFire_SPELL_BUFF_ID = 'A04T'
constant integer hellFire_BUFF_ID = 'B00M'
constant real hellFire_NEED_STUCK = 3
constant integer hellFire_HELL_FIRE = 29
constant integer hellFire_HELL_TIMER = 30
constant real hellFire_DAMAGE_PER_SECOND = 15
constant real hellFire_DAMAGE_EXPLOSION = 50
constant real hellFire_RANGE = 300.
constant real hellFire_PERIODIC = 0.1
constant string hellFire_EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"

function hellFire_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, hellFire_BUFF_ID) then
        call dealSpellDamage(caster , target , hellFire_DAMAGE_PER_SECOND * hellFire_PERIODIC * LoadReal(hash, GetHandleId(target), hellFire_HELL_FIRE))
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function hellFire_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real count = LoadReal(hash, GetHandleId(target), hellFire_HELL_FIRE)

    local timer t = LoadTimerHandle(hash, GetHandleId(target), hellFire_HELL_TIMER)

    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set count = count + 1
    if count >= hellFire_NEED_STUCK then

        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), hellFire_RANGE, filter)
        call instantEffect(hellFire_EFFECT_PATH , GetUnitX(target) , GetUnitY(target) , 3.)
        loop

            set dummy = FirstOfGroup(g)

            call dealSpellDamage(caster , dummy , hellFire_DAMAGE_EXPLOSION)


            exitwhen dummy == null
            call GroupRemoveUnit(g, dummy)

        endloop

        call DestroyTimer(t)
        set count = 0
        call SaveReal(hash, GetHandleId(target), hellFire_HELL_FIRE, count)
    else
        if t == null then
            set t = CreateTimer()

            call SaveTimerHandle(hash, GetHandleId(target), hellFire_HELL_TIMER, t)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
            call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)



            call TimerStart(t, hellFire_PERIODIC, true, function hellFire_periodic)
        endif

        call CastAbilityTargetWidget(hellFire_SPELL_BUFF_ID , target , target , 1 , true)
        call SaveReal(hash, GetHandleId(target), hellFire_HELL_FIRE, count)
    endif

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function hellFire_conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hellFire_SPELL_ID) and towerHasAbility(GetEventDamageSource() , hellFire_GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function hellFire_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hellFire_actions , function hellFire_conditions)
endfunction
