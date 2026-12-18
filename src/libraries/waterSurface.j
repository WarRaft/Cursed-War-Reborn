constant integer waterSurface_SPELL_ID = 'A05F'
constant string waterSurface_EFFECT_PATH = "Aqua\\Effect\\ArcaneExplosion.mdx"
constant string waterSurface_WARNING_EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"
constant real waterSurface_BASE_DAMAGE = 20
constant real waterSurface_DAMAGE_PER_LEVEL = 12
constant real waterSurface_HEAL_PER_LEVEL = 16
constant real waterSurface_DAMAGE_UNDEAD_COEF = 1.5
constant real waterSurface_RANGE = 400
constant integer waterSurface_BOOL_KEY = 55
constant real waterSurface_END = 2
constant real waterSurface_SCALE = 1.75
constant real waterSurface_PERIODIC = 5

function waterSurface_new takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local boolean bool = false

    call SaveBoolean(hash, GetHandleId(caster), waterSurface_BOOL_KEY, bool)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local real x = LoadReal(hash, GetHandleId(t), StringHash("x"))
    local real y = LoadReal(hash, GetHandleId(t), StringHash("y"))
    local integer level = GetUnitAbilityLevel(caster, waterSurface_SPELL_ID)
    local boolexpr filter
    local unit dummy
    local group g = CreateGroup()

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, waterSurface_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , dummy , waterSurface_DAMAGE_PER_LEVEL * level + waterSurface_BASE_DAMAGE)
        else
            call dealSpellDamage(caster , dummy , ( waterSurface_DAMAGE_PER_LEVEL * level + waterSurface_BASE_DAMAGE ) * waterSurface_DAMAGE_UNDEAD_COEF)
        endif

        call GroupRemoveUnit(g, dummy)
    endloop


    set lj_casterUnit = caster
    set lj_unit = caster

    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, waterSurface_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , waterSurface_HEAL_PER_LEVEL * level , false , false , true)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    call instantEffect(waterSurface_EFFECT_PATH , x , y , waterSurface_SCALE)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface_onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetEventDamageSource()
    local timer t
    local timer tEnd
    local boolean bool = LoadBoolean(hash, GetHandleId(caster), waterSurface_BOOL_KEY)
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    if not bool then
        set tEnd = CreateTimer()
        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(tEnd), StringHash("caster"), caster)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("x"), x)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("y"), y)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)

        call SaveBoolean(hash, GetHandleId(caster), waterSurface_BOOL_KEY, true)

        call timedEffect(waterSurface_WARNING_EFFECT_PATH , x , y , waterSurface_END , waterSurface_SCALE * 1.875)

        call TimerStart(tEnd, waterSurface_END, false, function waterSurface_periodic)
        call TimerStart(t, waterSurface_PERIODIC, false, function waterSurface_new)
    endif
endfunction

function waterSurface_onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), waterSurface_SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function waterSurface_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function waterSurface_onDamageActions , function waterSurface_onDamageConditions)
endfunction
