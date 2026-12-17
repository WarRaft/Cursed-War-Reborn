constant integer demonPower__SPELL_ID = 'A045'
constant real demonPower__CLEAVE_RANGE = 250
constant real demonPower__CLEAVE_COEF = 1.
constant real demonPower__CLEAVE_CHANCE = .25
constant string demonPower__EFFECT_PATH = ""
constant real LORD_BLOOD_RAMPAGE_CHANCE = 0.45

function demonPower__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real angle = Angle(GetUnitX(caster) , GetUnitY(caster) , GetUnitX(target) , GetUnitY(target))
    local real x = GetUnitX(target) + demonPower__CLEAVE_RANGE * Cos(angle)
    local real y = GetUnitY(target) + demonPower__CLEAVE_RANGE * Sin(angle)
    local boolexpr filter

    set lj_unit = caster
    if GetUnitAbilityLevel(GetEventDamageSource(), LORD_BLOOD_RAMPAGE_BUFF_ID) > 0 then
        if Chance(LORD_BLOOD_RAMPAGE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower__CLEAVE_COEF , false , demonPower__EFFECT_PATH , x , y , demonPower__CLEAVE_RANGE , filter)
        endif
    else

        if Chance(demonPower__CLEAVE_CHANCE) then
            set filter = Filter(function enemyLifeFilter)

            call dealSpellDamageAround(caster , GetEventDamage() * demonPower__CLEAVE_COEF , false , demonPower__EFFECT_PATH , x , y , demonPower__CLEAVE_RANGE , filter)
        endif
    endif
    call DestroyBoolExpr(filter)
endfunction

//============================================
function demonPower__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), demonPower__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___LORD_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function demonPower__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function demonPower__actions , function demonPower__conditions)
endfunction
