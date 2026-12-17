constant integer hawkEye__GRADE_LEVEL = 2
constant integer hawkEye__SPELL_ID = 'A04J'
constant real hawkEye__DISTANCE = 50.
constant real hawkEye__DAMAGE_PER_DIST = 2.5

function hawkEye__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = dist / hawkEye__DISTANCE * hawkEye__DAMAGE_PER_DIST

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function hawkEye__conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hawkEye__SPELL_ID) and towerHasAbility(GetEventDamageSource() , hawkEye__GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function hawkEye__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hawkEye__actions , function hawkEye__conditions)
endfunction
