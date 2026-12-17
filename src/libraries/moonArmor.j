constant integer moonArmor__SPELL_ID = 'A056'
constant integer moonArmor__DAMAGE = 30
constant real moonArmor__CHANCE = .2
constant real moonArmor__RANGE = 350.
constant integer moonArmor__MAX_COUNT = 2
constant string moonArmor__EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"

function moonArmor__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local integer count = 0
    local integer max = GetRandomInt(1, moonArmor__MAX_COUNT)
    local unit dummy
    local boolexpr filter


    loop
        exitwhen count >= max
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        set dummy = pickRandomUnitInRange(x , y , moonArmor__RANGE , filter)
        call dealSpellDamage(caster , dummy , moonArmor__DAMAGE)
        call instantEffectTarget(moonArmor__EFFECT_PATH , dummy , "origin" , 1.)
        set count = count + 1
    endloop

    call DestroyBoolExpr(filter)
endfunction

//============================================
function moonArmor__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), moonArmor__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetTriggerUnit()), libGrades___HUNTRESS_GRADE_ID, true) > 1 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and Chance(moonArmor__CHANCE)
endfunction

function moonArmor__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function moonArmor__actions , function moonArmor__conditions)
endfunction
