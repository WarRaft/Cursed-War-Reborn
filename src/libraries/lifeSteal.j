unit lifeSteal_cast
unit lifeSteal_target
real lifeSteal_unitx
real lifeSteal_unity
real lifeSteal_unitax
real lifeSteal_unitay
constant real lifeSteal_BBlCOTA = 100.
constant integer lifeSteal_SPELL_ID = 'A04D'
constant integer lifeSteal_MAX_COUNT = 3
constant real lifeSteal_TIME = 10.
constant real lifeSteal_PERIODIC = 0.05
constant real lifeSteal_DRAIN_BASE = 9
constant real lifeSteal_DRAIN_PER_LEVEL = 3
constant real lifeSteal_MAX_DISTANCE = 1400
constant real lifeSteal_RANGE = 300.
constant integer lifeSteal_SOLOHERO_MAX_COUNT = 5
constant real lifeSteal_SOLOHERO_DRAIN_COEF = 1.3

function enemyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and not isUnitAlly(lj_casterUnit , f)
    return result
endfunction

function lifeSteal_SetTime takes nothing returns nothing
    local timer timerz = GetExpiredTimer()
    local unit lcast = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena"))
    local unit ltarget = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena1"))
    local real timez = LoadReal(hash, GetHandleId(timerz), StringHash("Zamena3"))
    local lightning llig
    local integer user = sc__User_get(getOwnerId(lcast))
    local real drainHeal = LoadReal(hash, GetHandleId(timerz), StringHash("Drain"))
    set llig = LoadLightningHandle(hash, GetHandleId(timerz), StringHash("Zamena4"))
    set timez = timez - lifeSteal_PERIODIC
    set lifeSteal_unitx = GetUnitX(lcast)
    set lifeSteal_unity = GetUnitY(lcast)
    set lifeSteal_unitax = GetUnitX(ltarget)
    set lifeSteal_unitay = GetUnitY(ltarget)
    call MoveLightningEx(llig, true, lifeSteal_unitx, lifeSteal_unity, lifeSteal_BBlCOTA, lifeSteal_unitax, lifeSteal_unitay, lifeSteal_BBlCOTA)
    if timez <= 0 or distanceBetweenPoints(lifeSteal_unitx , lifeSteal_unity , lifeSteal_unitax , lifeSteal_unitay) > lifeSteal_MAX_DISTANCE or not IsUnitAliveBJ(lcast) or not IsUnitAliveBJ(ltarget) then
        call DestroyLightning(llig)
        set timez = 0
        call DestroyTimer(timerz)
        call FlushChildHashtable(hash, GetHandleId(timerz))
    else
        call dealSpellDamage(lcast , ltarget , drainHeal)
        if not s__User_hasSoloHero(user) then
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1)
        else
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1 * lifeSteal_SOLOHERO_DRAIN_COEF)
        endif
        call SaveReal(hash, GetHandleId(timerz), StringHash("Zamena3"), timez)
    endif
endfunction

function lifeSteal_actions takes nothing returns nothing
    local timer array timerz
    local lightning lig
    local real timez
    local real level
    local real drainHeal
    local real count = 0
    local boolexpr filter
    local group g = CreateGroup()
    local real angle
    local real x
    local real y
    local unit dummy
    local integer max = lifeSteal_MAX_COUNT
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    if s__User_hasSoloHero(user) then
        set max = lifeSteal_SOLOHERO_MAX_COUNT
    endif

    set timerz[1] = CreateTimer()
    set lifeSteal_target = GetSpellTargetUnit()
    set lifeSteal_cast = GetTriggerUnit()
    set level = GetUnitAbilityLevel(lifeSteal_cast, lifeSteal_SPELL_ID)
    set drainHeal = ( lifeSteal_DRAIN_BASE + lifeSteal_DRAIN_PER_LEVEL * level ) * lifeSteal_PERIODIC
    set timez = lifeSteal_TIME
    set lifeSteal_unitx = GetUnitX(lifeSteal_cast)
    set lifeSteal_unity = GetUnitY(lifeSteal_cast)
    set lifeSteal_unitax = GetUnitX(lifeSteal_target)
    set lifeSteal_unitay = GetUnitY(lifeSteal_target)
    set angle = Angle(GetUnitX(lifeSteal_cast) , GetUnitY(lifeSteal_cast) , GetUnitX(lifeSteal_target) , GetUnitY(lifeSteal_target))
    set x = GetUnitX(lifeSteal_target) + lifeSteal_RANGE * Cos(angle)
    set y = GetUnitY(lifeSteal_target) + lifeSteal_RANGE * Sin(angle)
    set lig = AddLightningEx("DRAL", true, lifeSteal_unitx, lifeSteal_unity, lifeSteal_BBlCOTA, lifeSteal_unitax, lifeSteal_unitay, lifeSteal_BBlCOTA)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena"), lifeSteal_cast)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena1"), lifeSteal_target)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Zamena3"), timez)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Drain"), drainHeal)
    call SaveLightningHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena4"), lig)
    call TimerStart(timerz[1], lifeSteal_PERIODIC, true, function lifeSteal_SetTime)
    set count = count + 1

    set lj_casterUnit = lifeSteal_cast
    set lj_unit = lifeSteal_target
    set filter = Filter(function enemyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, lifeSteal_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max
        if lifeSteal_target != dummy then
            set timerz[R2I(count) + 1] = CreateTimer()
            set lig = AddLightningEx("DRAL", true, lifeSteal_unitx, lifeSteal_unity, lifeSteal_BBlCOTA, lifeSteal_unitax, lifeSteal_unitay, lifeSteal_BBlCOTA)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena"), lifeSteal_cast)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena1"), dummy)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena3"), timez)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Drain"), drainHeal)
            call SaveLightningHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena4"), lig)
            call TimerStart(timerz[R2I(count) + 1], lifeSteal_PERIODIC, true, function lifeSteal_SetTime)
            set count = count + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
endfunction

//===========================================================================
function lifeSteal_conditions takes nothing returns boolean
    return GetSpellAbilityId() == lifeSteal_SPELL_ID
endfunction

function lifeSteal_init takes nothing returns nothing
    call addCastTrigger(function lifeSteal_actions , function lifeSteal_conditions)
endfunction
