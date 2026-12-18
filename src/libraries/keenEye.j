constant integer keenEye_SPELL_ID = 'A018'
constant real keenEye_DISTANCE = 100.
constant real keenEye_CHANCE_PER_DIST = 0.01
constant real keenEye_MIN_CHANCE = 0.08
constant real keenEye_DAMAGE_PER_DIST = 3.
constant real keenEye_MIN_DAMAGE = 15.
constant real keenEye_STUN_PER_DIST = 0.1
constant real keenEye_MIN_STUN = 0.5

function keenEye_conditions takes nothing returns boolean
    local unit u1 = GetEventDamageSource()
    local unit u2 = GetTriggerUnit()

    local real x = GetUnitX(u1)
    local real y = GetUnitY(u1)
    local real x1 = GetUnitX(u2)
    local real y1 = GetUnitY(u2)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)

    local integer level = GetUnitAbilityLevel(u1, keenEye_SPELL_ID)
    local integer gradeLevel = GetPlayerTechCount(GetOwningPlayer(u1), libGrades_ALIANCE_SNIPER_ID, true)
    local real chance = keenEye_MIN_CHANCE + dist / keenEye_DISTANCE * keenEye_CHANCE_PER_DIST

    return level > 0 and Chance(chance) and gradeLevel > 0 and IsUnitEnemy(u1, GetOwningPlayer(u2)) and not IsUnitType(u2, UNIT_TYPE_STRUCTURE)
endfunction

function keenEye_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function keenEye_actions , function keenEye_conditions)
endfunction

function keenEye_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = keenEye_MIN_DAMAGE + dist / keenEye_DISTANCE * keenEye_DAMAGE_PER_DIST
    local real stun = keenEye_MIN_STUN + dist / keenEye_DISTANCE * keenEye_STUN_PER_DIST

    call dealSpellDamage(caster , target , damage)
    if not IsUnitType(target, UNIT_TYPE_HERO) then
        call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , stun)
    endif

endfunction
