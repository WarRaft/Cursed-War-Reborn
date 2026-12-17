constant integer Explosion___SPELL_ID = 'A040'
constant string Explosion___SPELL_NAME = "Explosion"
constant real Explosion___RANGE = 600
constant real Explosion___STUN_TIME = 5.
constant real Explosion___DAMAGE = 150.
constant real Explosion___DAMAGE_LEVEL_COEF = 250
constant real Explosion___BUILD_DMG_COEF = 0.75
constant real Explosion___TIME_CAST = 7.
constant real Explosion___TIME_SLEEP = 15.
constant real Explosion___MEGA_EXPLOSION_COEF = 2.
constant string Explosion___EFFECT_PATH = "Abilities\\Weapons\\FragDriller\\FragDriller.mdl"

function Explosion___sleepEnd takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))

    call PauseUnit(u, false)
    call SetUnitAnimation(u, "stand")
    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function Explosion___time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit dummy = LoadUnitHandle(hash, GetHandleId(t), MAZOKU_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY)
    local unit dummyk
    local real level = GetUnitAbilityLevel(caster, 'A03Y')
    local real x = GetUnitX(dummy)
    local real y = GetUnitY(dummy)
    local real range = MAZOKU_RANGE * Explosion___MEGA_EXPLOSION_COEF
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

function Explosion___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real level = GetUnitAbilityLevel(caster, Explosion___SPELL_ID)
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

    call instantEffect(Explosion___EFFECT_PATH , x , y , 15.)
    call GroupEnumUnitsInRange(g, x, y, Explosion___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set ddamage = Explosion___DAMAGE + Explosion___DAMAGE_LEVEL_COEF * level
        else
            set ddamage = Explosion___DAMAGE + Explosion___DAMAGE_LEVEL_COEF * level * Explosion___BUILD_DMG_COEF
        endif
        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Explosion___STUN_TIME / 2)
        else
            call stunUnit(dummy , Explosion___STUN_TIME)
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
        call TimerStart(tt, 1., true, function Explosion___time)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    call PauseUnit(caster, true)
    call SetUnitAnimation(caster, "spell channel five")
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), caster)
    call TimerStart(t, Explosion___TIME_SLEEP, false, function Explosion___sleepEnd)
endfunction

function Explosion___onCast takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local unit caster = GetTriggerUnit()
    call SaveReal(hash, GetHandleId(caster), StringHash("x"), x)
    call SaveReal(hash, GetHandleId(caster), StringHash("y"), y)
    call timedAlarm(caster , 255 , 0 , 0 , x , y , Explosion___TIME_CAST , 5 , Explosion___SPELL_NAME)
endfunction

function Explosion___onCancel takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , Explosion___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , Explosion___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function Explosion___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Explosion___SPELL_ID
endfunction

function Explosion___init takes nothing returns nothing
    call addStartCastTrigger(function Explosion___onCast , function Explosion___conditions)
    call addCancelCastTrigger(function Explosion___onCancel , function Explosion___conditions)
    call addFinishCastTrigger(function Explosion___actions , function Explosion___conditions)
    call addDeathTrigger(function Explosion___onCancel , function sleep__onDeathConditions)
endfunction
