constant integer chomusukeFirst__SPELL_ID = 'A03W'
constant integer chomusukeFirst__UNIT_ID = 'o006'
constant integer chomusukeFirst__COUNT = 1
constant integer chomusukeFirst__MIN_DAMAGE = 14
constant integer chomusukeFirst__DAMAGE_PER_LEVEL = 5
constant integer chomusukeFirst__MIN_HEALTH = 315
constant integer chomusukeFirst__HEALTH_PER_LEVEL = 35
constant integer chomusukeFirst__MIN_ARMOR = 5
constant integer CHOMUSUKE_KEY = 33
constant real chomusukeFirst__BASE_CHANCE = 0.5
constant real chomusukeFirst__RANGE = 300.
constant string chomusukeFirst__EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"

function chomusukeFirst__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.
    local unit u

    local real angle = 360. / chomusukeFirst__COUNT
    local integer damage = chomusukeFirst__MIN_DAMAGE + chomusukeFirst__DAMAGE_PER_LEVEL * level
    local integer health = chomusukeFirst__MIN_HEALTH + chomusukeFirst__HEALTH_PER_LEVEL * level
    local integer armor = chomusukeFirst__MIN_ARMOR

    local integer count = 0

    loop
        exitwhen count == chomusukeFirst__COUNT
        set x = polarX(casterX , chomusukeFirst__RANGE , angle * count)
        set y = polarY(casterY , chomusukeFirst__RANGE , angle * count)

        set u = LoadUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY)
        call KillUnit(u)
        call ShowUnit(u, false)

        set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(caster), chomusukeFirst__UNIT_ID, x, y, angle * count)
        call instantEffectTarget(chomusukeFirst__EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        call SaveUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY, bj_lastCreatedUnit)
        call SaveUnitHandle(hash, GetHandleId(bj_lastCreatedUnit), MEGUMIN_KEY, caster)
        set count = count + 1
    endloop

endfunction

function chomusukeFirst__onDamageActions takes nothing returns nothing
    local unit meguminUnit = GetTriggerUnit()
    local unit dummy = GetEventDamageSource()
    local unit chomusukeUnit = LoadUnitHandle(hash, GetHandleId(meguminUnit), CHOMUSUKE_KEY)
    if Chance(chomusukeFirst__BASE_CHANCE) and IsUnitAliveBJ(chomusukeUnit) then
        call dealSpellDamage(dummy , chomusukeUnit , GetEventDamage())
        //call setEventDamage(0)
        call addUnitHealth(meguminUnit , GetEventDamage())
    endif
endfunction

function chomusukeFirst__onDamageConditions takes nothing returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'H015'
endfunction

function chomusukeFirst__conditions takes nothing returns boolean
    return GetSpellAbilityId() == chomusukeFirst__SPELL_ID
endfunction

function chomusukeFirst__init takes nothing returns nothing
    call addCastTrigger(function chomusukeFirst__actions , function chomusukeFirst__conditions)
    call addOnPhysicDamageTrigger(function chomusukeFirst__onDamageActions , function chomusukeFirst__onDamageConditions)
endfunction
