constant integer keenEye___SPELL_ID = 'A018'
constant real keenEye___DISTANCE = 100.
constant real keenEye___CHANCE_PER_DIST = 0.01
constant real keenEye___MIN_CHANCE = 0.08
constant real keenEye___DAMAGE_PER_DIST = 3.
constant real keenEye___MIN_DAMAGE = 15.
constant real keenEye___STUN_PER_DIST = 0.1
constant real keenEye___MIN_STUN = 0.5

function keenEye___conditions takes nothing returns boolean
    local unit u1 = GetEventDamageSource()
    local unit u2 = GetTriggerUnit()

    local real x = GetUnitX(u1)
    local real y = GetUnitY(u1)
    local real x1 = GetUnitX(u2)
    local real y1 = GetUnitY(u2)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)

    local integer level = GetUnitAbilityLevel(u1, keenEye___SPELL_ID)
    local integer gradeLevel = GetPlayerTechCount(GetOwningPlayer(u1), libGrades___ALIANCE_SNIPER_ID, true)
    local real chance = keenEye___MIN_CHANCE + dist / keenEye___DISTANCE * keenEye___CHANCE_PER_DIST

    return level > 0 and Chance(chance) and gradeLevel > 0 and IsUnitEnemy(u1, GetOwningPlayer(u2)) and not IsUnitType(u2, UNIT_TYPE_STRUCTURE)
endfunction

function keenEye___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function keenEye_actions , function keenEye___conditions)
endfunction

function keenEye_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real x1 = GetUnitX(target)
    local real y1 = GetUnitY(target)

    local real dist = distanceBetweenPoints(x , y , x1 , y1)
    local real damage = keenEye___MIN_DAMAGE + dist / keenEye___DISTANCE * keenEye___DAMAGE_PER_DIST
    local real stun = keenEye___MIN_STUN + dist / keenEye___DISTANCE * keenEye___STUN_PER_DIST

    call dealSpellDamage(caster , target , damage)
    if not IsUnitType(target, UNIT_TYPE_HERO) then
        call stunUnitEx("STUN_SPELL" , STUN_EFFECT_PATH , "overhead" , target , stun)
    endif

endfunction
