unit lifeSteal__cast
unit lifeSteal__target
real lifeSteal__unitx
real lifeSteal__unity
real lifeSteal__unitax
real lifeSteal__unitay
constant real lifeSteal__BBlCOTA = 100.
constant integer lifeSteal__SPELL_ID = 'A04D'
constant integer lifeSteal__MAX_COUNT = 3
constant real lifeSteal__TIME = 10.
constant real lifeSteal__PERIODIC = 0.05
constant real lifeSteal__DRAIN_BASE = 9
constant real lifeSteal__DRAIN_PER_LEVEL = 3
constant real lifeSteal__MAX_DISTANCE = 1400
constant real lifeSteal__RANGE = 300.
constant integer lifeSteal__SOLOHERO_MAX_COUNT = 5
constant real lifeSteal__SOLOHERO_DRAIN_COEF = 1.3

function enemyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and not isUnitAlly(lj_casterUnit , f)
    return result
endfunction

function lifeSteal__SetTime takes nothing returns nothing
    local timer timerz = GetExpiredTimer()
    local unit lcast = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena"))
    local unit ltarget = LoadUnitHandle(hash, GetHandleId(timerz), StringHash("Zamena1"))
    local real timez = LoadReal(hash, GetHandleId(timerz), StringHash("Zamena3"))
    local lightning llig
    local integer user = sc__User_get(getOwnerId(lcast))
    local real drainHeal = LoadReal(hash, GetHandleId(timerz), StringHash("Drain"))
    set llig = LoadLightningHandle(hash, GetHandleId(timerz), StringHash("Zamena4"))
    set timez = timez - lifeSteal__PERIODIC
    set lifeSteal__unitx = GetUnitX(lcast)
    set lifeSteal__unity = GetUnitY(lcast)
    set lifeSteal__unitax = GetUnitX(ltarget)
    set lifeSteal__unitay = GetUnitY(ltarget)
    call MoveLightningEx(llig, true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
    if timez <= 0 or distanceBetweenPoints(lifeSteal__unitx , lifeSteal__unity , lifeSteal__unitax , lifeSteal__unitay) > lifeSteal__MAX_DISTANCE or not IsUnitAliveBJ(lcast) or not IsUnitAliveBJ(ltarget) then
        call DestroyLightning(llig)
        set timez = 0
        call DestroyTimer(timerz)
        call FlushChildHashtable(hash, GetHandleId(timerz))
    else
        call dealSpellDamage(lcast , ltarget , drainHeal)
        if not s__User_hasSoloHero(user) then
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1)
        else
            call dealSpellDamage(ltarget , lcast , drainHeal * - 1 * lifeSteal__SOLOHERO_DRAIN_COEF)
        endif
        call SaveReal(hash, GetHandleId(timerz), StringHash("Zamena3"), timez)
    endif
endfunction

function lifeSteal__actions takes nothing returns nothing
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
    local integer max = lifeSteal__MAX_COUNT
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    if s__User_hasSoloHero(user) then
        set max = lifeSteal__SOLOHERO_MAX_COUNT
    endif

    set timerz[1] = CreateTimer()
    set lifeSteal__target = GetSpellTargetUnit()
    set lifeSteal__cast = GetTriggerUnit()
    set level = GetUnitAbilityLevel(lifeSteal__cast, lifeSteal__SPELL_ID)
    set drainHeal = ( lifeSteal__DRAIN_BASE + lifeSteal__DRAIN_PER_LEVEL * level ) * lifeSteal__PERIODIC
    set timez = lifeSteal__TIME
    set lifeSteal__unitx = GetUnitX(lifeSteal__cast)
    set lifeSteal__unity = GetUnitY(lifeSteal__cast)
    set lifeSteal__unitax = GetUnitX(lifeSteal__target)
    set lifeSteal__unitay = GetUnitY(lifeSteal__target)
    set angle = Angle(GetUnitX(lifeSteal__cast) , GetUnitY(lifeSteal__cast) , GetUnitX(lifeSteal__target) , GetUnitY(lifeSteal__target))
    set x = GetUnitX(lifeSteal__target) + lifeSteal__RANGE * Cos(angle)
    set y = GetUnitY(lifeSteal__target) + lifeSteal__RANGE * Sin(angle)
    set lig = AddLightningEx("DRAL", true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena"), lifeSteal__cast)
    call SaveUnitHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena1"), lifeSteal__target)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Zamena3"), timez)
    call SaveReal(hash, GetHandleId(timerz[1]), StringHash("Drain"), drainHeal)
    call SaveLightningHandle(hash, GetHandleId(timerz[1]), StringHash("Zamena4"), lig)
    call TimerStart(timerz[1], lifeSteal__PERIODIC, true, function lifeSteal__SetTime)
    set count = count + 1

    set lj_casterUnit = lifeSteal__cast
    set lj_unit = lifeSteal__target
    set filter = Filter(function enemyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, lifeSteal__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or count >= max
        if lifeSteal__target != dummy then
            set timerz[R2I(count) + 1] = CreateTimer()
            set lig = AddLightningEx("DRAL", true, lifeSteal__unitx, lifeSteal__unity, lifeSteal__BBlCOTA, lifeSteal__unitax, lifeSteal__unitay, lifeSteal__BBlCOTA)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena"), lifeSteal__cast)
            call SaveUnitHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena1"), dummy)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena3"), timez)
            call SaveReal(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Drain"), drainHeal)
            call SaveLightningHandle(hash, GetHandleId(timerz[R2I(count) + 1]), StringHash("Zamena4"), lig)
            call TimerStart(timerz[R2I(count) + 1], lifeSteal__PERIODIC, true, function lifeSteal__SetTime)
            set count = count + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
endfunction

//===========================================================================
function lifeSteal__conditions takes nothing returns boolean
    return GetSpellAbilityId() == lifeSteal__SPELL_ID
endfunction

function lifeSteal__init takes nothing returns nothing
    call addCastTrigger(function lifeSteal__actions , function lifeSteal__conditions)
endfunction
