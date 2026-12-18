constant integer Thunderer_SPELL_ID = 'A02N'
constant integer Thunderer_UNIT_ID = 'o003'
constant integer Thunderer_COUNT = 1
constant integer Thunderer_MIN_DAMAGE = 20
constant integer Thunderer_DAMAGE_PER_LEVEL = 2
constant integer Thunderer_MIN_HEALTH = 250
constant integer Thunderer_HEALTH_PER_LEVEL = 25
constant integer Thunderer_MIN_ARMOR = 2
constant real Thunderer_ARMOR_PER_LEVEL = 0.5
constant real Thunderer_RANGE = 300.
constant real Thunderer_TIME = 40.
constant string Thunderer_EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function Thunderer_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.

    local real angle = 360. / Thunderer_COUNT
    local integer damage = Thunderer_MIN_DAMAGE + Thunderer_DAMAGE_PER_LEVEL * level
    local integer health = Thunderer_MIN_HEALTH + Thunderer_HEALTH_PER_LEVEL * level
    local integer armor = Thunderer_MIN_ARMOR + R2I(Thunderer_ARMOR_PER_LEVEL * level)

    local integer count = 0

    loop
        exitwhen count == Thunderer_COUNT
        set x = polarX(casterX , Thunderer_RANGE , angle * count)
        set y = polarY(casterY , Thunderer_RANGE , angle * count)

        set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , Thunderer_UNIT_ID , x , y , angle * count , Thunderer_TIME)
        call instantEffectTarget(Thunderer_EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        set count = count + 1
    endloop

endfunction

function Thunderer_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Thunderer_SPELL_ID
endfunction

function Thunderer_init takes nothing returns nothing
    call addCastTrigger(function Thunderer_actions , function Thunderer_conditions)
endfunction
