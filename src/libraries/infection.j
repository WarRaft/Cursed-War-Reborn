constant integer infection__ELITE_UNIT_ID = 'n00X'
constant integer infection__ZOMBIE_UNIT_ID = 'n00W'
constant integer infection__SPELL_ID = 'A03V'
constant string infection__EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function infection__deathActions takes nothing returns nothing
    local unit caster = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)

    local integer killerId = infection__ZOMBIE_UNIT_ID

    if IsUnitType(caster, UNIT_TYPE_HERO) and not isUnitAlly(caster , target) then
        set killerId = infection__ELITE_UNIT_ID
    endif

    call ShowUnit(target, false)
    call instantEffect(infection__EFFECT_PATH , x , y , 1.)
    set lj_unit = CreateUnit(s__User_playerObj[user], killerId, x, y, 270.)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

//============================================
function infection__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), infection__SPELL_ID) > 0 and isUnitJustUnit(GetTriggerUnit()) // and not isUnitAlly(GetKillingUnit(), GetTriggerUnit())
endfunction

function infection__init takes nothing returns nothing
    call addDeathTrigger(function infection__deathActions , function infection__deathConditions)
endfunction
