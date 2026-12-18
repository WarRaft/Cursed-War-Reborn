constant integer darkArrow_UNIT_ID = 'u004'
constant integer darkArrow_SPELL_ID = 'A01G'
constant integer darkArrow_DEFAULT_DAMAGE = 10
constant integer darkArrow_DEFAULT_HEALTH = 100
constant integer darkArrow_DEFAULT_ARMOR = 1
constant integer darkArrow_DAMAGE = 5
constant integer darkArrow_HEALTH = 50
constant integer darkArrow_ARMOR = 1
constant real darkArrow_TIME = 30.
constant string darkArrow_EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function darkArrow_deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer level = GetUnitAbilityLevel(caster, darkArrow_SPELL_ID) - 1
    local integer count = 1

    if s__User_hasSoloHero(user) then
        set count = 2
    endif

    call ShowUnit(target, false)
    loop
        exitwhen count == 0

        call createDarkSkeleton(s__User_playerObj[user] , level , x , y)

        set count = count - 1
    endloop

endfunction

//============================================
function darkArrow_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), darkArrow_SPELL_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function darkArrow_init takes nothing returns nothing
    call addDeathTrigger(function darkArrow_deathActions , function darkArrow_deathConditions)
endfunction

function createDarkSkeleton takes player owner, integer level, real x, real y returns unit
    set bj_lastCreatedUnit = summonUnit(owner , darkArrow_UNIT_ID , x , y , 270. , darkArrow_TIME)
    call instantEffectTarget(darkArrow_EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

    call SetUnitMaxLife(bj_lastCreatedUnit , darkArrow_DEFAULT_HEALTH + darkArrow_HEALTH * level)
    call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, darkArrow_DEFAULT_HEALTH + darkArrow_HEALTH * level)
    call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , darkArrow_DEFAULT_DAMAGE + darkArrow_DAMAGE * level)
    call SetUnitArmour(bj_lastCreatedUnit , darkArrow_DEFAULT_ARMOR + darkArrow_ARMOR * level)
    return bj_lastCreatedUnit
endfunction 
