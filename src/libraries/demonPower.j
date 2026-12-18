constant integer demonPower_SPELL_ID = 'A045'
constant real demonPower_CLEAVE_RANGE = 250
constant real demonPower_CLEAVE_COEF = 1.
constant real demonPower_CLEAVE_CHANCE = .25
constant string demonPower_EFFECT_PATH = ""
constant real LORD_BLOOD_RAMPAGE_CHANCE = 0.45

function demonPower_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real angle = Angle(GetUnitX(caster) , GetUnitY(caster) , GetUnitX(target) , GetUnitY(target))
    local real x = GetUnitX(target) + demonPower_CLEAVE_RANGE * Cos(angle)
    local real y = GetUnitY(target) + demonPower_CLEAVE_RANGE * Sin(angle)
    local boolexpr filter

    set lj_unit = caster
    if GetUnitAbilityLevel(GetEventDamageSource(), LORD_BLOOD_RAMPAGE_BUFF_ID) > 0 then
        if Chance(LORD_BLOOD_RAMPAGE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower_CLEAVE_COEF , false , demonPower_EFFECT_PATH , x , y , demonPower_CLEAVE_RANGE , filter)
        endif
    else

        if Chance(demonPower_CLEAVE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower_CLEAVE_COEF , false , demonPower_EFFECT_PATH , x , y , demonPower_CLEAVE_RANGE , filter)
        endif
    endif
    call DestroyBoolExpr(filter)
endfunction

//============================================
function demonPower_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), demonPower_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_LORD_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function demonPower_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function demonPower_actions , function demonPower_conditions)
endfunction
