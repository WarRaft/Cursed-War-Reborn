constant integer Explosion_SPELL_ID = 'A040'
constant string Explosion_SPELL_NAME = "Explosion"
constant real Explosion_RANGE = 600
constant real Explosion_STUN_TIME = 5.
constant real Explosion_DAMAGE = 150.
constant real Explosion_DAMAGE_LEVEL_COEF = 250
constant real Explosion_BUILD_DMG_COEF = 0.75
constant real Explosion_TIME_CAST = 7.
constant real Explosion_TIME_SLEEP = 15.
constant real Explosion_MEGA_EXPLOSION_COEF = 2.
constant string Explosion_EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"

function Explosion_sleepEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))

    call PauseUnit(u, false)
    call SetUnitAnimation(u, "stand")
    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Explosion_time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit dummy = LoadUnitHandle(hash, GetHandleId(t), MAZOKU_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY)
    local unit dummyk
    local real level = GetUnitAbilityLevel(caster, 'A03Y')
    local real x = GetUnitX(dummy)
    local real y = GetUnitY(dummy)
    local real range = MAZOKU_RANGE * Explosion_MEGA_EXPLOSION_COEF
    local boolexpr filter
    local group g = CreateGroup()

    if IsUnitAliveBJ(dummy) then
        set lj_unit = dummy
        set filter = Filter(function enemyLifeFilter)

        call GroupEnumUnitsInRange(g, x, y, range, filter)
        loop
            set dummyk = FirstOfGroup(g)
            exitwhen dummyk == null

            call dealSpellDamage(caster , dummyk , level * MAZOKU_DAMAGE)

            call GroupRemoveUnit(g, dummyk)
        endloop
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif
    set g = null
    call DestroyGroup(g)
endfunction

function Explosion_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real level = GetUnitAbilityLevel(caster, Explosion_SPELL_ID)
    local real x = LoadReal(hash, GetHandleId(caster), StringHash("x"))
    local real y = LoadReal(hash, GetHandleId(caster), StringHash("y"))
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy
    local timer t = CreateTimer()
    local timer tt

    local real ddamage = 0.


    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    call instantEffect(Explosion_EFFECT_PATH , x , y , 15.)
    call GroupEnumUnitsInRange(g, x, y, Explosion_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set ddamage = Explosion_DAMAGE + Explosion_DAMAGE_LEVEL_COEF * level
        else
            set ddamage = Explosion_DAMAGE + Explosion_DAMAGE_LEVEL_COEF * level * Explosion_BUILD_DMG_COEF
        endif
        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Explosion_STUN_TIME / 2)
        else
            call stunUnit(dummy , Explosion_STUN_TIME)
        endif


        call dealSpellDamage(caster , dummy , ddamage)

        call GroupRemoveUnit(g, dummy)
    endloop

    if GetUnitAbilityLevel(caster, 'A03Y') >= 1 then
        set dummy = CreateUnit(GetOwningPlayer(caster), 'h016', x, y, 270.)
        call SetUnitAbilityLevel(dummy, 'S001', GetUnitAbilityLevel(caster, 'A03Y'))
        call UnitApplyTimedLife(dummy, 'BTLF', MAZOKU_TIME)
        call SetUnitScale(dummy, 2., 2., 2.)
        set tt = CreateTimer()
        call SaveUnitHandle(hash, GetHandleId(tt), MAZOKU_KEY, dummy)
        call SaveUnitHandle(hash, GetHandleId(tt), MAZOKUU_KEY, caster)
        call TimerStart(tt, 1., true, function Explosion_time)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    call PauseUnit(caster, true)
    call SetUnitAnimation(caster, "spell channel five")
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), caster)
    call TimerStart(t, Explosion_TIME_SLEEP, false, function Explosion_sleepEnd)
endfunction

function Explosion_onCast takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local unit caster = GetTriggerUnit()
    call SaveReal(hash, GetHandleId(caster), StringHash("x"), x)
    call SaveReal(hash, GetHandleId(caster), StringHash("y"), y)
    call timedAlarm(caster , 255 , 0 , 0 , x , y , Explosion_TIME_CAST , 5 , Explosion_SPELL_NAME)
endfunction

function Explosion_onCancel takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , Explosion_SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , Explosion_SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function Explosion_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Explosion_SPELL_ID
endfunction

function Explosion_init takes nothing returns nothing
    call addStartCastTrigger(function Explosion_onCast , function Explosion_conditions)
    call addCancelCastTrigger(function Explosion_onCancel , function Explosion_conditions)
    call addFinishCastTrigger(function Explosion_actions , function Explosion_conditions)
    call addDeathTrigger(function Explosion_onCancel , function sleep_onDeathConditions)
endfunction
