constant integer undeadUltimate_SPELL_ID = 'A01K'
constant integer undeadUltimate_UNIT_ID = 'u006'
constant real undeadUltimate_RANGE = 1000.
constant real undeadUltimate_TIME = 20.
constant string undeadUltimate_REVIVE_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string undeadUltimate_CONTROL_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"

function undeadUltimate_onResurrect takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())

    call ShowUnit(GetEnumUnit(), false)
    set bj_lastCreatedUnit = summonUnit(GetOwningPlayer(lj_unit) , undeadUltimate_UNIT_ID , x , y , 270. , undeadUltimate_TIME)
    call SetUnitAnimation(bj_lastCreatedUnit, "birth")
    call instantEffect(undeadUltimate_REVIVE_PATH , x , y , 2.)
endfunction

function undeadUltimate_onControl takes nothing returns nothing
    local real x = GetUnitX(GetEnumUnit())
    local real y = GetUnitY(GetEnumUnit())
    if not IsUnitType(GetEnumUnit(), UNIT_TYPE_HERO) then
        call SetUnitOwner(GetEnumUnit(), GetOwningPlayer(lj_unit), true)
        call instantEffect(undeadUltimate_CONTROL_PATH , x , y , 2.)
    endif
endfunction

function undeadUltimate_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit caster = GetTriggerUnit()
    local boolexpr filter

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), undeadUltimate_SPELL_ID)

    set lj_unit = caster
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call doActionInRange(function undeadUltimate_onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate_RANGE , filter)
    call DestroyBoolExpr(filter)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call doActionInRange(function undeadUltimate_onControl , GetUnitX(lj_unit) , GetUnitY(lj_unit) , undeadUltimate_RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function undeadUltimate_conditions takes nothing returns boolean
    return GetSpellAbilityId() == undeadUltimate_SPELL_ID
endfunction

function undeadUltimate_init takes nothing returns nothing
    call addCastTrigger(function undeadUltimate_actions , function undeadUltimate_conditions)
endfunction
