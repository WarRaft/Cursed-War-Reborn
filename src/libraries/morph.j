constant integer morph_DEMON_ID = 'E005'
constant real morph_HEAL = 0.1
constant string morph_EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function morph_actions takes nothing returns nothing
    local unit illidan = GetKillingUnit()
    call addUnitHealth(illidan , GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_LIFE) * morph_HEAL)
    call instantEffectTarget(morph_EFFECT_PATH , illidan , "head" , 1.)
endfunction

//===========================================================================
function morph_conditions takes nothing returns boolean
    local User user = User.get(getOwnerId(GetKillingUnit()))
    return GetUnitTypeId(GetKillingUnit()) == morph_DEMON_ID and not isUnitAlly(GetTriggerUnit() , GetKillingUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and user.hasSoloHero()
endfunction

function morph_init takes nothing returns nothing
    call addDeathTrigger(function morph_actions , function morph_conditions)
endfunction
