constant integer infection_ELITE_UNIT_ID = 'n00X'
constant integer infection_ZOMBIE_UNIT_ID = 'n00W'
constant integer infection_SPELL_ID = 'A03V'
constant string infection_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function infection_deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer killerId = infection_ZOMBIE_UNIT_ID

    if IsUnitType(caster, UNIT_TYPE_HERO) and not isUnitAlly(caster , target) then
        set killerId = infection_ELITE_UNIT_ID
    endif

    call ShowUnit(target, false)
    call instantEffect(infection_EFFECT_PATH , x , y , 1.)
    set lj_unit = CreateUnit(s__User_playerObj[user], killerId, x, y, 270.)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

//============================================
function infection_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), infection_SPELL_ID) > 0 and isUnitJustUnit(GetTriggerUnit()) // and not isUnitAlly(GetKillingUnit(), GetTriggerUnit())
endfunction

function infection_init takes nothing returns nothing
    call addDeathTrigger(function infection_deathActions , function infection_deathConditions)
endfunction
