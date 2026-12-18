constant integer pentagram_SPELL_ID = 'A04C'
constant integer pentagram_BUFF_ID = 'A04F'
constant real pentagram_DRAIN_BASE = 5
constant real pentagram_DRAIN_PER_LEVEL = 3
constant real pentagram_RANGE_BASE = 320.
constant real pentagram_RANGE_PER_LEVEL = 30.
constant real pentagram_PERIODIC = 0.1
constant real pentagram_DURATION_BASE = 20
constant real pentagram_DURATION_DEBAFF = 10
constant integer pentagram_MAX_COUNT = 22
constant integer pentagram_TIMER_KEY = 43
constant integer pentagram_UNIT_KEY = 44
constant integer pentagram_DRAIN_KEY = 45
constant integer pentagram_RANGE_KEY = 46
constant integer pentagram_X_KEY = 47
constant integer pentagram_Y_KEY = 48
constant integer pentagram_GROUP_KEY = 49
constant integer pentagram_DEBUFF_KEY = 50
constant integer pentagram_REGEN_KEY = 51
constant real pentagram_SOLOHERO_DRAIN_COEF = .35
constant real pentagram_SOLOHERO_BASE_HP = 250.
constant integer pentagram_SOLOHERO_BASE_DMG = 25
constant real pentagram_SOLOHERO_BASE_ARM = 2.
constant real pentagram_SOLOHERO_DURATION = 60.
constant integer pentagram_SOLOHERO_UNIT_ID = 'n00Z'
constant integer pentagram_SOLOHERO_HP_KEY = 52
constant integer pentagram_SOLOHERO_DMG_KEY = 53
constant integer pentagram_SOLOHERO_ARM_KEY = 54
constant string pentagram_SOLOHERO_EFFECT_PATH = "Abilities\\Spells\\Undead\\Darksummoning\\DarkSummonTarget.mdl"
constant string pentagram_SOLOHERO_EFFECT_TARGET = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
constant string pentagram_EFFECT_PENT = "Abilities\\Spells\\Undead\\DarkSummoning\\DarkSummonMissile.mdl"
constant string pentagram_EFFECT_PENTAGRAM = "DRAL"

function CreateTimedPentagram takes real x, real y, real distance, string light, string eff, real time returns nothing
    local real array xStar
    local real array yStar
    local integer vertexStar = 360 / 5
    local real randAngle = GetRandomReal(- 360, 360)
    local integer i = 0
    local integer k

    loop
        exitwhen i > 5
        set xStar[i] = x + distance * Cos(vertexStar * i * bj_DEGTORAD + randAngle)
        set yStar[i] = y + distance * Sin(vertexStar * i * bj_DEGTORAD + randAngle)


        set i = i + 1
    endloop

    set i = 0

    loop
        exitwhen i > 5
        set k = i + 2

        if k > 5 then
            set k = k - 5
        endif

        call timedEffect(eff , xStar[i] , yStar[i] , time , 1.)
        call timedLightning(light , true , xStar[i] , yStar[i] , 0 , xStar[k] , yStar[k] , 0 , time)

        set i = i + 1
    endloop

    set i = 0

    loop
        exitwhen i > 5
        set k = i + 1

        if k > 5 then
            set k = k - 5
        endif

        call timedLightning(light , true , xStar[i] , yStar[i] , 0 , xStar[k] , yStar[k] , 0 , time)

        set i = i + 1
    endloop

endfunction

function pentagram_onDebuff takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local group g = LoadGroupHandle(hash, GetHandleId(t), pentagram_GROUP_KEY)
    local unit ug
    local boolean result

    loop
        set ug = FirstOfGroup(g)

        set result = LoadBoolean(hash, GetHandleId(ug), pentagram_DEBUFF_KEY)
        if result then
            call AddUnitLifeRegen(ug , LoadReal(hash, GetHandleId(ug), pentagram_REGEN_KEY))
            call SaveReal(hash, GetHandleId(ug), pentagram_REGEN_KEY, 0)
            call SaveBoolean(hash, GetHandleId(ug), pentagram_DEBUFF_KEY, false)
        endif
        exitwhen ug == null
        call GroupRemoveUnit(g, ug)
    endloop

    call FlushChildHashtable(hash, GetHandleId(t))
    call DestroyGroup(g)
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function pentagram_onEnd takes nothing returns nothing
    local timer tEnd = GetExpiredTimer()
    local timer t = LoadTimerHandle(hash, GetHandleId(tEnd), pentagram_TIMER_KEY)
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), pentagram_UNIT_KEY)
    local integer user = sc__User_get(getOwnerId(caster))
    local real pentX = LoadReal(hash, GetHandleId(t), pentagram_X_KEY)
    local real pentY = LoadReal(hash, GetHandleId(t), pentagram_Y_KEY)
    local real health = LoadReal(hash, GetHandleId(t), pentagram_SOLOHERO_HP_KEY)
    local integer damage = LoadInteger(hash, GetHandleId(t), pentagram_SOLOHERO_DMG_KEY)
    local real armor = pentagram_SOLOHERO_BASE_ARM + LoadReal(hash, GetHandleId(t), pentagram_SOLOHERO_ARM_KEY)

    if s__User_hasSoloHero(user) then
        set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , pentagram_SOLOHERO_UNIT_ID , pentX , pentY , 0 , pentagram_SOLOHERO_DURATION)
        call instantEffectTarget(pentagram_SOLOHERO_EFFECT_TARGET , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , pentagram_SOLOHERO_BASE_HP + health * pentagram_SOLOHERO_DRAIN_COEF)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, pentagram_SOLOHERO_BASE_HP + health * pentagram_SOLOHERO_DRAIN_COEF)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , pentagram_SOLOHERO_BASE_DMG + R2I(I2R(damage) * pentagram_SOLOHERO_DRAIN_COEF / 20))
        call SetUnitArmour(bj_lastCreatedUnit , pentagram_SOLOHERO_BASE_ARM + armor * pentagram_SOLOHERO_DRAIN_COEF / 75)
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call FlushChildHashtable(hash, GetHandleId(tEnd))
    call PauseTimer(t)
    call PauseTimer(tEnd)
    call DestroyTimer(t)
    call DestroyTimer(tEnd)

endfunction

function pentagram_onPeriodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local timer tDebaff = CreateTimer()

    local unit caster = LoadUnitHandle(hash, GetHandleId(t), pentagram_UNIT_KEY)
    local real radius = LoadReal(hash, GetHandleId(t), pentagram_RANGE_KEY)
    local real pentX = LoadReal(hash, GetHandleId(t), pentagram_X_KEY)
    local real pentY = LoadReal(hash, GetHandleId(t), pentagram_Y_KEY)
    local real drainHeal = LoadReal(hash, GetHandleId(t), pentagram_DRAIN_KEY)
    local group g = CreateGroup()
    local group gDebuff = CreateGroup()
    local boolexpr filter
    local unit ug
    local boolean result
    local integer count = 0

    local integer user = sc__User_get(getOwnerId(caster))
    local real health
    local integer damage
    local real armor

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, pentX, pentY, radius, filter)
    call GroupEnumUnitsInRange(gDebuff, pentX, pentY, radius, filter)

    call SaveGroupHandle(hash, GetHandleId(tDebaff), pentagram_GROUP_KEY, gDebuff)

    loop
        set ug = FirstOfGroup(g)

        set result = LoadBoolean(hash, GetHandleId(ug), pentagram_DEBUFF_KEY)
        if not result then
            call SaveReal(hash, GetHandleId(ug), pentagram_REGEN_KEY, GetWidgetLifeRegen(ug))
            call AddUnitLifeRegen(ug , GetWidgetLifeRegen(ug) * - 1)
            call CastAbilityTargetSelf(pentagram_BUFF_ID , ug , 1)
            call SaveBoolean(hash, GetHandleId(ug), pentagram_DEBUFF_KEY, true)
        endif
        call dealSpellDamage(caster , ug , drainHeal)
        if s__User_hasSoloHero(user) then

            set health = LoadReal(hash, GetHandleId(t), pentagram_SOLOHERO_HP_KEY)
            set damage = LoadInteger(hash, GetHandleId(t), pentagram_SOLOHERO_DMG_KEY)
            set armor = LoadReal(hash, GetHandleId(t), pentagram_SOLOHERO_ARM_KEY)

            call SaveReal(hash, GetHandleId(t), pentagram_SOLOHERO_ARM_KEY, armor + drainHeal)
            call SaveReal(hash, GetHandleId(t), pentagram_SOLOHERO_HP_KEY, health + drainHeal)
            call SaveInteger(hash, GetHandleId(t), pentagram_SOLOHERO_DMG_KEY, R2I(damage + drainHeal))

        endif
        exitwhen ug == null or count > pentagram_MAX_COUNT
        call GroupRemoveUnit(g, ug)
        set count = count + 1
    endloop

    call TimerStart(tDebaff, pentagram_DURATION_DEBAFF, false, function pentagram_onDebuff)


    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function pentagram_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()
    local timer tEnd = CreateTimer()
    local real level = GetUnitAbilityLevel(caster, pentagram_SPELL_ID)
    local real radius = pentagram_RANGE_BASE + pentagram_RANGE_PER_LEVEL * level
    local real pentX = GetUnitX(caster)
    local real pentY = GetUnitY(caster)
    local real drainHeal = ( pentagram_DRAIN_BASE + pentagram_DRAIN_PER_LEVEL * level ) * pentagram_PERIODIC
    local integer user = sc__User_get(getOwnerId(caster))

    call SaveUnitHandle(hash, GetHandleId(t), pentagram_UNIT_KEY, caster)
    call SaveReal(hash, GetHandleId(t), pentagram_X_KEY, pentX)
    call SaveReal(hash, GetHandleId(t), pentagram_Y_KEY, pentY)
    call SaveReal(hash, GetHandleId(t), pentagram_RANGE_KEY, radius)
    call SaveReal(hash, GetHandleId(t), pentagram_DRAIN_KEY, drainHeal)

    call TimerStart(t, pentagram_PERIODIC, true, function pentagram_onPeriodic)

    call SaveTimerHandle(hash, GetHandleId(tEnd), pentagram_TIMER_KEY, t)

    call TimerStart(tEnd, pentagram_DURATION_BASE, false, function pentagram_onEnd)

    call CreateTimedPentagram(pentX , pentY , radius , pentagram_EFFECT_PENTAGRAM , pentagram_EFFECT_PENT , pentagram_DURATION_BASE)

    if s__User_hasSoloHero(user) then
        call timedEffect(pentagram_SOLOHERO_EFFECT_PATH , pentX , pentY , pentagram_DURATION_BASE , 1)
    endif

endfunction

function pentagram_conditions takes nothing returns boolean
    return GetSpellAbilityId() == pentagram_SPELL_ID
endfunction

function pentagram_init takes nothing returns nothing
    call addCastTrigger(function pentagram_actions , function pentagram_conditions)
endfunction
