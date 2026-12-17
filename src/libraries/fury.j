constant integer fury___SPELL_ID = 'A00E'
constant integer fury___BUFF_ID = 'A00F'
constant real fury___HEAL = 35.
constant real fury___DAMAGE_COEF = 0.3
constant real fury___PERIODIC = 0.1

function fury___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("unit"))
    local real hp = LoadReal(hash, GetHandleId(t), StringHash("hp"))
    local real dmg = LoadReal(hash, GetHandleId(t), StringHash("dmg"))

    if not UnitHasBuffBJ(caster, 'B000') then
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
        call SetUnitAttackOffsetValue(caster , 0xA0 , GetUnitAttackOffsetValue(caster , 0xA0) - R2I(dmg))
        call SetUnitMaxLife(caster , GetUnitState(caster, UNIT_STATE_MAX_LIFE) - hp)
    endif

endfunction

function fury___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real hp = fury___HEAL
    local real chp = GetUnitStatePercent(caster, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE)
    local real dmg = GetUnitAttackOffsetValue(caster , 0xA0) * fury___DAMAGE_COEF
    local timer t = CreateTimer()

    if GetUnitAbilityLevel(caster, 'Bspl') > 0 then
        set hp = hp * 1.25
        set dmg = dmg * 1.25
    endif

    call AddUnitBaseDamage(caster , R2I(dmg))
    call AddUnitMaxLife(caster , hp)
    call SetUnitLifePercentBJ(caster, chp)
    call CastAbilityTargetWidget(fury___BUFF_ID , caster , caster , 1 , true)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("unit"), caster)
    call SaveReal(hash, GetHandleId(t), StringHash("hp"), hp)
    call SaveReal(hash, GetHandleId(t), StringHash("dmg"), dmg)

    call TimerStart(t, fury___PERIODIC, true, function fury___periodic)

endfunction

//===========================================================================
function fury___conditions takes nothing returns boolean
    return GetSpellAbilityId() == fury___SPELL_ID
endfunction

function fury___init takes nothing returns nothing
    call addCastTrigger(function fury___actions , function fury___conditions)
endfunction
