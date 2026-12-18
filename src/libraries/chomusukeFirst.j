constant integer chomusukeFirst_SPELL_ID = 'A03W'
constant integer chomusukeFirst_UNIT_ID = 'o006'
constant integer chomusukeFirst_COUNT = 1
constant integer chomusukeFirst_MIN_DAMAGE = 14
constant integer chomusukeFirst_DAMAGE_PER_LEVEL = 5
constant integer chomusukeFirst_MIN_HEALTH = 315
constant integer chomusukeFirst_HEALTH_PER_LEVEL = 35
constant integer chomusukeFirst_MIN_ARMOR = 5
constant integer CHOMUSUKE_KEY = 33
constant real chomusukeFirst_BASE_CHANCE = 0.5
constant real chomusukeFirst_RANGE = 300.
constant string chomusukeFirst_EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"

function chomusukeFirst_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.
    local unit u

    local real angle = 360. / chomusukeFirst_COUNT
    local integer damage = chomusukeFirst_MIN_DAMAGE + chomusukeFirst_DAMAGE_PER_LEVEL * level
    local integer health = chomusukeFirst_MIN_HEALTH + chomusukeFirst_HEALTH_PER_LEVEL * level
    local integer armor = chomusukeFirst_MIN_ARMOR

    local integer count = 0

    loop
        exitwhen count == chomusukeFirst_COUNT
        set x = polarX(casterX , chomusukeFirst_RANGE , angle * count)
        set y = polarY(casterY , chomusukeFirst_RANGE , angle * count)

        set u = LoadUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY)
        call KillUnit(u)
        call ShowUnit(u, false)

        set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(caster), chomusukeFirst_UNIT_ID, x, y, angle * count)
        call instantEffectTarget(chomusukeFirst_EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        call SaveUnitHandle(hash, GetHandleId(caster), CHOMUSUKE_KEY, bj_lastCreatedUnit)
        call SaveUnitHandle(hash, GetHandleId(bj_lastCreatedUnit), MEGUMIN_KEY, caster)
        set count = count + 1
    endloop

endfunction

function chomusukeFirst_onDamageActions takes nothing returns nothing
    local unit meguminUnit = GetTriggerUnit()
    local unit dummy = GetEventDamageSource()
    local unit chomusukeUnit = LoadUnitHandle(hash, GetHandleId(meguminUnit), CHOMUSUKE_KEY)
    if Chance(chomusukeFirst_BASE_CHANCE) and IsUnitAliveBJ(chomusukeUnit) then
        call dealSpellDamage(dummy , chomusukeUnit , GetEventDamage())
        //call setEventDamage(0)
        call addUnitHealth(meguminUnit , GetEventDamage())
    endif
endfunction

function chomusukeFirst_onDamageConditions takes nothing returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'H015'
endfunction

function chomusukeFirst_conditions takes nothing returns boolean
    return GetSpellAbilityId() == chomusukeFirst_SPELL_ID
endfunction

function chomusukeFirst_init takes nothing returns nothing
    call addCastTrigger(function chomusukeFirst_actions , function chomusukeFirst_conditions)
    call addOnPhysicDamageTrigger(function chomusukeFirst_onDamageActions , function chomusukeFirst_onDamageConditions)
endfunction
