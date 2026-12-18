constant integer moonArmor_SPELL_ID = 'A056'
constant integer moonArmor_DAMAGE = 30
constant real moonArmor_CHANCE = .2
constant real moonArmor_RANGE = 350.
constant integer moonArmor_MAX_COUNT = 2
constant string moonArmor_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"

function moonArmor_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local integer count = 0
    local integer max = GetRandomInt(1, moonArmor_MAX_COUNT)
    local unit dummy
    local boolexpr filter


    loop
        exitwhen count >= max
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        set dummy = pickRandomUnitInRange(x , y , moonArmor_RANGE , filter)
        call dealSpellDamage(caster , dummy , moonArmor_DAMAGE)
        call instantEffectTarget(moonArmor_EFFECT_PATH , dummy , "origin" , 1.)
        set count = count + 1
    endloop

    call DestroyBoolExpr(filter)
endfunction

//============================================
function moonArmor_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), moonArmor_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades_HUNTRESS_GRADE_ID, true) > 1 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(moonArmor_CHANCE)
endfunction

function moonArmor_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function moonArmor_actions , function moonArmor_conditions)
endfunction
