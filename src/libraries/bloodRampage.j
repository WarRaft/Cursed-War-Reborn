constant integer bloodRampage___SPELL_ID = 'A046'
constant real bloodRampage___DAMAGE = 6
constant real bloodRampage___PERIODIC = 0.1

function bloodRampage___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("unit"))


    if UnitHasBuffBJ(caster, LORD_BLOOD_RAMPAGE_BUFF_ID) then
        call dealSpellDamage(caster , caster , bloodRampage___DAMAGE / 10)
    else
        call SetUnitVertexColor(caster, 255, 255, 255, 255)
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function bloodRampage___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SetUnitVertexColor(caster, 255, 100, 100, 255)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("unit"), caster)

    call TimerStart(t, bloodRampage___PERIODIC, true, function bloodRampage___periodic)

endfunction

//===========================================================================
function bloodRampage___conditions takes nothing returns boolean
    return GetSpellAbilityId() == bloodRampage___SPELL_ID
endfunction

function bloodRampage___init takes nothing returns nothing
    call addCastTrigger(function bloodRampage___actions , function bloodRampage___conditions)
endfunction
