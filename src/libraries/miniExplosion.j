constant string miniExplosion__SPELL_TEXT_ID = "miniExplosion"
constant integer miniExplosion__SPELL_ID = 'A03X'
constant integer miniExplosion__RANGE_PER_LEVEL = 25
constant real miniExplosion__RANGE = 275.
constant string miniExplosion__EFFECT_PATH = "Talent\\Effect\\FireNova.mdx"
constant real miniExplosion__DAMAGE_COEF_BASE = 0.25
constant real miniExplosion__MANA_COEF = 0.15
constant real miniExplosion__DAMAGE_COEF_PER_LEVEL = 0.05
constant real miniExplosion__DAMAGE_BASE = 40
constant real miniExplosion__DAMAGE_PER_LEVEL = 10
constant real miniExplosion__MAX_DAMAGE_BASE = 225
constant real miniExplosion__MAX_DAMAGE_PER_LEVEL = 25
constant real miniExplosion__TIME_CAST = 4.0
constant integer miniExplosion__MAX_COUNT = 22
constant integer miniExplosion__MEG_X = 31
constant integer miniExplosion__MEG_Y = 32

function miniExplosion__time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit dummy = LoadUnitHandle(hash, GetHandleId(t), MAZOKU_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY)
    local unit dummyk
    local real level = GetUnitAbilityLevel(caster, 'A03Y')
    local real x = GetUnitX(dummy)
    local real y = GetUnitY(dummy)
    local real range = MAZOKU_RANGE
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
    call DestroyBoolExpr(filter)
endfunction

function miniExplosion__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real sx = LoadReal(hash, GetHandleId(caster), miniExplosion__MEG_X)
    local real sy = LoadReal(hash, GetHandleId(caster), miniExplosion__MEG_Y)
    local group g = CreateGroup()
    local integer level = GetUnitAbilityLevel(caster, miniExplosion__SPELL_ID)
    local boolexpr filter
    local unit dummy
    local integer max = 0
    local real max_damage = miniExplosion__MAX_DAMAGE_BASE + miniExplosion__MAX_DAMAGE_PER_LEVEL * level

    local real range = miniExplosion__RANGE + level * miniExplosion__RANGE_PER_LEVEL
    local real ddamage = ( GetUnitState(caster, UNIT_STATE_MANA) + GetAbilityBaseManaCostById(miniExplosion__SPELL_ID , level) ) * ( miniExplosion__DAMAGE_COEF_BASE + miniExplosion__DAMAGE_COEF_PER_LEVEL * level ) + ( miniExplosion__DAMAGE_BASE + miniExplosion__DAMAGE_PER_LEVEL * level )
    local timer t
    call SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) * miniExplosion__MANA_COEF)


    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)



    call instantEffect(miniExplosion__EFFECT_PATH , sx , sy , 0.8 + level * 0.2)
    call GroupEnumUnitsInRange(g, sx, sy, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or max >= miniExplosion__MAX_COUNT
        //call instantEffectTarget(EFFECT_PATH, dummy, "origin", 1.)
        if ddamage > max_damage then
            call dealSpellDamage(caster , dummy , ddamage)
        else
            call dealSpellDamage(caster , dummy , max_damage)
        endif
        set max = max + 1
        call GroupRemoveUnit(g, dummy)
    endloop
    if GetUnitAbilityLevel(caster, 'A03Y') >= 1 then
        set dummy = CreateUnit(GetOwningPlayer(caster), 'h016', sx, sy, 270.)
        call SetUnitAbilityLevel(dummy, 'S001', GetUnitAbilityLevel(caster, 'A03Y'))
        call UnitApplyTimedLife(dummy, 'BTLF', MAZOKU_TIME)
        set t = CreateTimer()
        call SaveUnitHandle(hash, GetHandleId(t), MAZOKU_KEY, dummy)
        call SaveUnitHandle(hash, GetHandleId(t), MAZOKUU_KEY, caster)
        call TimerStart(t, 1., true, function miniExplosion__time)
    endif
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function miniExplosion__start takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    call timedAlarm(caster , 255 , 0 , 0 , GetSpellTargetX() , GetSpellTargetY() , miniExplosion__TIME_CAST , 3 , miniExplosion__SPELL_TEXT_ID)
    call SaveReal(hash, GetHandleId(caster), miniExplosion__MEG_X, GetSpellTargetX())
    call SaveReal(hash, GetHandleId(caster), miniExplosion__MEG_Y, GetSpellTargetY())

endfunction

function miniExplosion__onCancel takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , miniExplosion__SPELL_TEXT_ID)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , miniExplosion__SPELL_TEXT_ID)
        call s__Spell_destroy(spell)
    endif

endfunction

function miniExplosion__conditions takes nothing returns boolean
    return GetSpellAbilityId() == miniExplosion__SPELL_ID
endfunction

function miniExplosion__init takes nothing returns nothing
    call addCastTrigger(function miniExplosion__start , function miniExplosion__conditions)
    call addFinishCastTrigger(function miniExplosion__actions , function miniExplosion__conditions)
    call addCancelCastTrigger(function miniExplosion__onCancel , function miniExplosion__conditions)
endfunction
