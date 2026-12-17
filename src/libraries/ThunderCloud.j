constant integer ThunderCloud__MIN_DAMAGE_PER_LEVEL = 2
constant integer ThunderCloud__MAX_DAMAGE_PER_LEVEL = 4
constant real ThunderCloud__RANGE = 550.
constant real ThunderCloud__TIME = 5.
constant real ThunderCloud__TIME_COEF_PER_LEVEL = .5
constant real ThunderCloud__TIME_PERIODIC = 0.5
constant string ThunderCloud__LIGHTNING_NAME = "CLPB"
constant string ThunderCloud__EFFECT_PATH = "Abilities\\Weapons\\ChimaeraLightningMissile\\ChimaeraLightningMissile.mdl"

function instantLightning takes string codeName, boolean checkVisibility, real x, real y, real z, real x1, real y1, real z1 returns nothing
    local lightning light = AddLightningEx(codeName, checkVisibility, x, y, z, x1, y1, z1)
    call TriggerSleepAction(0.05)
    call DestroyLightning(light)
endfunction

function thunderCloudOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A00O')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getThunderCloudBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function thunderCloudOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 650. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getThunderCloudBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B008') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getThunderCloudBuffOwner(target), 'A00O')
endfunction

function hasThunderCloudBuff takes unit target returns boolean
    return getThunderCloudBuffLevel(target) > 0
endfunction

function ThunderCloud__makeThunder takes unit caster returns nothing
    local integer level = getThunderCloudBuffLevel(caster)
    local integer user = sc__User_get(getOwnerId(getThunderCloudBuffOwner(caster)))
    local real damage = GetRandomInt(ThunderCloud__MIN_DAMAGE_PER_LEVEL * level, ThunderCloud__MAX_DAMAGE_PER_LEVEL * level)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)

    local boolexpr filter = null
    local unit dummy = null

    if s__User_hasSoloHero(user) then
        set damage = ThunderCloud__MAX_DAMAGE_PER_LEVEL * level
    endif

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    set dummy = pickRandomUnitInRange(casterX , casterY , ThunderCloud__RANGE , filter)

    if dummy != null then
        call dealSpellDamage(caster , dummy , damage)
        call instantLightning(ThunderCloud__LIGHTNING_NAME , true , casterX , casterY , 100 , GetUnitX(dummy) , GetUnitY(dummy) , 25)
        call instantEffectTarget(ThunderCloud__EFFECT_PATH , dummy , "origin" , 1.)
    endif

    call DestroyBoolExpr(filter)

endfunction

function ThunderCloud__incThunderTime takes unit target returns boolean
    local integer id = GetHandleId(target)
    local integer level = getThunderCloudBuffLevel(target)
    local real time = LoadReal(hash, id, StringHash("ThunderCloud | Time")) + ThunderCloud__TIME_PERIODIC
    local boolean result = false

    if time >= ThunderCloud__TIME - ThunderCloud__TIME_COEF_PER_LEVEL * ( level - 1 ) then
        set result = true
        set time = 0.
    endif

    call SaveReal(hash, id, StringHash("ThunderCloud | Time"), time)

    return result
endfunction

function ThunderCloud__unitFilter takes nothing returns boolean
    return hasThunderCloudBuff(GetFilterUnit()) and UnitAlive(GetFilterUnit())
endfunction

function ThunderCloud__actions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    set filter = Filter(function ThunderCloud__unitFilter)

    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if ThunderCloud__incThunderTime(dummy) then
            call ThunderCloud__makeThunder(dummy)
        endif

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function ThunderCloud__init takes nothing returns nothing
    call addPeriodicTrigger(function ThunderCloud__actions , null , ThunderCloud__TIME_PERIODIC)
endfunction
