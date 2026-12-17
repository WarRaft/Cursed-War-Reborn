constant integer waterSurface___SPELL_ID = 'A05F'
constant string waterSurface___EFFECT_PATH = "Aqua\\Effect\\ArcaneExplosion.mdx"
constant string waterSurface___WARNING_EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"
constant real waterSurface___BASE_DAMAGE = 20
constant real waterSurface___DAMAGE_PER_LEVEL = 12
constant real waterSurface___HEAL_PER_LEVEL = 16
constant real waterSurface___DAMAGE_UNDEAD_COEF = 1.5
constant real waterSurface___RANGE = 400
constant integer waterSurface___BOOL_KEY = 55
constant real waterSurface___END = 2
constant real waterSurface___SCALE = 1.75
constant real waterSurface___PERIODIC = 5

function waterSurface___new takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local boolean bool = false

    call SaveBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY, bool)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local real x = LoadReal(hash, GetHandleId(t), StringHash("x"))
    local real y = LoadReal(hash, GetHandleId(t), StringHash("y"))
    local integer level = GetUnitAbilityLevel(caster, waterSurface___SPELL_ID)
    local boolexpr filter
    local unit dummy
    local group g = CreateGroup()

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, waterSurface___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , dummy , waterSurface___DAMAGE_PER_LEVEL * level + waterSurface___BASE_DAMAGE)
        else
            call dealSpellDamage(caster , dummy , ( waterSurface___DAMAGE_PER_LEVEL * level + waterSurface___BASE_DAMAGE ) * waterSurface___DAMAGE_UNDEAD_COEF)
        endif

        call GroupRemoveUnit(g, dummy)
    endloop


    set lj_casterUnit = caster
    set lj_unit = caster

    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, x, y, waterSurface___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call healUnit(caster , dummy , waterSurface___HEAL_PER_LEVEL * level , false , false , true)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    call instantEffect(waterSurface___EFFECT_PATH , x , y , waterSurface___SCALE)

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function waterSurface___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetEventDamageSource()
    local timer t
    local timer tEnd
    local boolean bool = LoadBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY)
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    if not bool then
        set tEnd = CreateTimer()
        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(tEnd), StringHash("caster"), caster)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("x"), x)
        call SaveReal(hash, GetHandleId(tEnd), StringHash("y"), y)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)

        call SaveBoolean(hash, GetHandleId(caster), waterSurface___BOOL_KEY, true)

        call timedEffect(waterSurface___WARNING_EFFECT_PATH , x , y , waterSurface___END , waterSurface___SCALE * 1.875)

        call TimerStart(tEnd, waterSurface___END, false, function waterSurface___periodic)
        call TimerStart(t, waterSurface___PERIODIC, false, function waterSurface___new)
    endif
endfunction

function waterSurface___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), waterSurface___SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function waterSurface___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function waterSurface___onDamageActions , function waterSurface___onDamageConditions)
endfunction
