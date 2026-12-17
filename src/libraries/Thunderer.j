constant integer Thunderer___SPELL_ID = 'A02N'
constant integer Thunderer___UNIT_ID = 'o003'
constant integer Thunderer___COUNT = 1
constant integer Thunderer___MIN_DAMAGE = 20
constant integer Thunderer___DAMAGE_PER_LEVEL = 2
constant integer Thunderer___MIN_HEALTH = 250
constant integer Thunderer___HEALTH_PER_LEVEL = 25
constant integer Thunderer___MIN_ARMOR = 2
constant real Thunderer___ARMOR_PER_LEVEL = 0.5
constant real Thunderer___RANGE = 300.
constant real Thunderer___TIME = 40.
constant string Thunderer___EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function Thunderer___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetHeroLevel(caster)
    local real casterX = GetUnitX(caster)
    local real casterY = GetUnitY(caster)
    local real x = 0.
    local real y = 0.

    local real angle = 360. / Thunderer___COUNT
    local integer damage = Thunderer___MIN_DAMAGE + Thunderer___DAMAGE_PER_LEVEL * level
    local integer health = Thunderer___MIN_HEALTH + Thunderer___HEALTH_PER_LEVEL * level
    local integer armor = Thunderer___MIN_ARMOR + R2I(Thunderer___ARMOR_PER_LEVEL * level)

    local integer count = 0

    loop
        exitwhen count == Thunderer___COUNT
        set x = polarX(casterX , Thunderer___RANGE , angle * count)
        set y = polarY(casterY , Thunderer___RANGE , angle * count)

        set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(caster) , Thunderer___UNIT_ID , x , y , angle * count , Thunderer___TIME)
        call instantEffectTarget(Thunderer___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)

        call SetUnitMaxLife(bj_lastCreatedUnit , health)
        call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, health)
        call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , damage)
        call SetUnitArmour(bj_lastCreatedUnit , armor)

        set count = count + 1
    endloop

endfunction

function Thunderer___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Thunderer___SPELL_ID
endfunction

function Thunderer___init takes nothing returns nothing
    call addCastTrigger(function Thunderer___actions , function Thunderer___conditions)
endfunction
