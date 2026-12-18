constant integer chomusukeSecond_SPELL_ID = 'A05I'
constant integer chomusukeSecond_UNIT_ID = 'o006'
constant real chomusukeSecond_DAMAGE = 15.
constant real chomusukeSecond_RANGE = 250.
constant real chomusukeSecond_NEED_MANA = 85.

function chomusukeSecond_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit u = LoadUnitHandle(hash, GetHandleId(caster), MEGUMIN_KEY)
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    local real dmg = GetUnitState(u, UNIT_STATE_MANA) / chomusukeSecond_NEED_MANA * chomusukeSecond_DAMAGE

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , dmg , false , "" , x , y , chomusukeSecond_RANGE , filter)
    call instantEffect(SUICIDE_SQUAD_EFFECT_PATH , x , y , 2.5)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function chomusukeSecond_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), chomusukeSecond_SPELL_ID) > 0 and GetUnitTypeId(GetTriggerUnit()) == chomusukeSecond_UNIT_ID
endfunction

function chomusukeSecond_init takes nothing returns nothing
    call addDeathTrigger(function chomusukeSecond_actions , function chomusukeSecond_conditions)
endfunction
