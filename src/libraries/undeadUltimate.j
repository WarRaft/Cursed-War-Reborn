constant integer undeadUltimate___SPELL_ID = 'A01K'
constant integer undeadUltimate___UNIT_ID = 'u006'
constant real undeadUltimate___RANGE = 1000.
constant real undeadUltimate___TIME = 20.
constant string undeadUltimate___REVIVE_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string undeadUltimate___CONTROL_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"

function undeadUltimate___onResurrect takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())

    call ShowUnit(GetEnumUnit(), false)
    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(lj_unit) , undeadUltimate___UNIT_ID , x , y , 270. , undeadUltimate___TIME)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call instantEffect(undeadUltimate___REVIVE_PATH , x , y , 2.)
endfunction

function undeadUltimate___onControl takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())
    if not IsUnitType(GetEnumUnit(), UNIT_TYPE_HERO) then
        call SetUnitOwner(GetEnumUnit(), GetOwningPlayer(lj_unit), true)
        call instantEffect(undeadUltimate___CONTROL_PATH , x , y , 2.)
    endif
endfunction

function undeadUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit caster = GetTriggerUnit()
    local boolexpr filter

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), undeadUltimate___SPELL_ID)

    set lj_unit = caster
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call doActionInRange(function undeadUltimate___onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate___RANGE , filter)
    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call doActionInRange(function undeadUltimate___onControl , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate___RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function undeadUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == undeadUltimate___SPELL_ID
endfunction

function undeadUltimate___init takes nothing returns nothing
    call addCastTrigger(function undeadUltimate___actions , function undeadUltimate___conditions)
endfunction
