constant integer hawkEye_GRADE_LEVEL = 2
constant integer hawkEye_SPELL_ID = 'A04J'
constant real hawkEye_DISTANCE = 50.
constant real hawkEye_DAMAGE_PER_DIST = 2.5

function hawkEye_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = dist / hawkEye_DISTANCE * hawkEye_DAMAGE_PER_DIST

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function hawkEye_conditions takes nothing returns boolean
    return unitHasAbility(GetEventDamageSource() , hawkEye_SPELL_ID) and towerHasAbility(GetEventDamageSource() , hawkEye_GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function hawkEye_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function hawkEye_actions , function hawkEye_conditions)
endfunction
