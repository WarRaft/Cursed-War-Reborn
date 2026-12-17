constant integer darkArrow___UNIT_ID = 'u004'
constant integer darkArrow___SPELL_ID = 'A01G'
constant integer darkArrow___DEFAULT_DAMAGE = 10
constant integer darkArrow___DEFAULT_HEALTH = 100
constant integer darkArrow___DEFAULT_ARMOR = 1
constant integer darkArrow___DAMAGE = 5
constant integer darkArrow___HEALTH = 50
constant integer darkArrow___ARMOR = 1
constant real darkArrow___TIME = 30.
constant string darkArrow___EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function darkArrow___deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer level = GetUnitAbilityLevel(caster, darkArrow___SPELL_ID) - 1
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
function darkArrow___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), darkArrow___SPELL_ID) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function darkArrow___init takes nothing returns nothing
    call addDeathTrigger(function darkArrow___deathActions , function darkArrow___deathConditions)
endfunction

function createDarkSkeleton takes player owner, integer level, real x, real y returns unit
    set bj_lastCreatedUnit = summonUnit(owner , darkArrow___UNIT_ID , x , y , 270. , darkArrow___TIME)
    call instantEffectTarget(darkArrow___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

    call SetUnitMaxLife(bj_lastCreatedUnit , darkArrow___DEFAULT_HEALTH + darkArrow___HEALTH * level)
    call SetUnitState(bj_lastCreatedUnit, UNIT_STATE_LIFE, darkArrow___DEFAULT_HEALTH + darkArrow___HEALTH * level)
    call SetUnitAttackOffsetValue(bj_lastCreatedUnit , 0xA0 , darkArrow___DEFAULT_DAMAGE + darkArrow___DAMAGE * level)
    call SetUnitArmour(bj_lastCreatedUnit , darkArrow___DEFAULT_ARMOR + darkArrow___ARMOR * level)
    return bj_lastCreatedUnit
endfunction 
