constant integer bloodRampage_SPELL_ID = 'A046'
constant real bloodRampage_DAMAGE = 6
constant real bloodRampage_PERIODIC = 0.1

function bloodRampage_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("unit"))


    if UnitHasBuffBJ(caster, LORD_BLOOD_RAMPAGE_BUFF_ID) then
        call dealSpellDamage(caster , caster , bloodRampage_DAMAGE / 10)
    else
        call SetUnitVertexColor(caster, 255, 255, 255, 255)
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function bloodRampage_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local timer t = CreateTimer()

    call SetUnitVertexColor(caster, 255, 100, 100, 255)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("unit"), caster)

    call TimerStart(t, bloodRampage_PERIODIC, true, function bloodRampage_periodic)

endfunction

//===========================================================================
function bloodRampage_conditions takes nothing returns boolean
    return GetSpellAbilityId() == bloodRampage_SPELL_ID
endfunction

function bloodRampage_init takes nothing returns nothing
    call addCastTrigger(function bloodRampage_actions , function bloodRampage_conditions)
endfunction
