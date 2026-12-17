constant integer chomusukeSecond___SPELL_ID = 'A05I'
constant integer chomusukeSecond___UNIT_ID = 'o006'
constant real chomusukeSecond___DAMAGE = 15.
constant real chomusukeSecond___RANGE = 250.
constant real chomusukeSecond___NEED_MANA = 85.

function chomusukeSecond___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local unit u = LoadUnitHandle(hash, GetHandleId(caster), MEGUMIN_KEY)
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter

    local real dmg = GetUnitState(u, UNIT_STATE_MANA) / chomusukeSecond___NEED_MANA * chomusukeSecond___DAMAGE

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call dealSpellDamageAround(caster , dmg , false , "" , x , y , chomusukeSecond___RANGE , filter)
    call instantEffect(SUICIDE_SQUAD_EFFECT_PATH , x , y , 2.5)

    call DestroyBoolExpr(filter)

endfunction

//============================================
function chomusukeSecond___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), chomusukeSecond___SPELL_ID) > 0 and GetUnitTypeId(GetTriggerUnit()) == chomusukeSecond___UNIT_ID
endfunction

function chomusukeSecond___init takes nothing returns nothing
    call addDeathTrigger(function chomusukeSecond___actions , function chomusukeSecond___conditions)
endfunction
