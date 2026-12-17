constant integer spiritFire___SPELL_ID = 'A00S'
constant integer spiritFire___CAST_SPELL_ID = 'A003'
constant real spiritFire___CHANCE = 0.1
constant real spiritFire___RANGE = 500.

function spiritFire___spellFilter takes nothing returns boolean
    return allyLifeFilter() and GetUnitAbilityLevel(GetFilterUnit(), 'Binf') == 0
endfunction

function spiritFire___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), spiritFire___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HEALER_INITIATION_ID, true) > 1 and Chance(spiritFire___CHANCE)
endfunction

function spiritFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function spiritFire_actions , function spiritFire___conditions)
endfunction

function spiritFire_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function spiritFire___spellFilter)
    set dummy = pickRandomUnitInRange(GetUnitX(caster) , GetUnitY(caster) , spiritFire___RANGE , filter)
    if dummy != null then
        call CastAbilityTargetWidget(spiritFire___CAST_SPELL_ID , caster , dummy , 1 , true)
    endif

    call DestroyBoolExpr(filter)

endfunction
