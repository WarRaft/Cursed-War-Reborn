constant integer spiritFire_SPELL_ID = 'A00S'
constant integer spiritFire_CAST_SPELL_ID = 'A003'
constant real spiritFire_CHANCE = 0.1
constant real spiritFire_RANGE = 500.

function spiritFire_spellFilter takes nothing returns boolean
    return allyLifeFilter() and GetUnitAbilityLevel(GetFilterUnit(), 'Binf') == 0
endfunction

function spiritFire_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), spiritFire_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_HEALER_INITIATION_ID, true) > 1 and Chance(spiritFire_CHANCE)
endfunction

function spiritFire_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function spiritFire_actions , function spiritFire_conditions)
endfunction

function spiritFire_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function spiritFire_spellFilter)
    set dummy = pickRandomUnitInRange(GetUnitX(caster) , GetUnitY(caster) , spiritFire_RANGE , filter)
    if dummy != null then
        call CastAbilityTargetWidget(spiritFire_CAST_SPELL_ID , caster , dummy , 1 , true)
    endif

    call DestroyBoolExpr(filter)

endfunction
