function holodomor___onDeathHolodomorAction takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()

    call healUnit(caster , caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) , false , false , true)
    call instantEffect("Objects\\Spawnmodels\\Orc\\Orcblood\\BattrollBlood.mdl" , GetUnitX(target) , GetUnitY(target) , 1.)
    call ShowUnit(target, false)

endfunction

function holodomor___onDeathHolodomorCondition takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetKillingUnit()))
    return not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and sc__User_hasHolodomor(user) and not IsUnitType(GetKillingUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetKillingUnit(), UNIT_TYPE_HERO)
endfunction

function holodomor___onUnitEnteredHolodomorAction takes nothing returns nothing
    call UnitAddAbility(GetTriggerUnit(), 'A01B')
    call UnitMakeAbilityPermanent(GetTriggerUnit(), true, 'A01B')
endfunction

function holodomor___onUnitEnteredHolodomorCondition takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and sc__User_hasHolodomor(user)
endfunction
