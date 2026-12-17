constant integer morph___DEMON_ID = 'E005'
constant real morph___HEAL = 0.1
constant string morph___EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function morph___actions takes nothing returns nothing
    local unit illidan = GetKillingUnit()
    call addUnitHealth(illidan , GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_LIFE) * morph___HEAL)
    call instantEffectTarget(morph___EFFECT_PATH , illidan , "head" , 1.)
endfunction

//===========================================================================
function morph___conditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetKillingUnit()))
    return GetUnitTypeId(GetKillingUnit()) == morph___DEMON_ID and not isUnitAlly(GetTriggerUnit() , GetKillingUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and s__User_hasSoloHero(user)
endfunction

function morph___init takes nothing returns nothing
    call addDeathTrigger(function morph___actions , function morph___conditions)
endfunction
