constant integer nightelfUltimate_SPELL_ID = 'A027'
constant real nightelfUltimate_RANGE = 1000.
constant real nightelfUltimate_DAMAGE = 2000.
constant real nightelfUltimate_EFFECT_TIME = 5.
constant string nightelfUltimate_DAMAGE_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"
constant string nightelfUltimate_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallCaster.mdl"

function nightelfUltimate_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit u = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter = null
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)
    local unit dummy = null

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(u, nightelfUltimate_SPELL_ID)
    call timedEffectTarget(nightelfUltimate_EFFECT_PATH , u , "origin" , nightelfUltimate_EFFECT_TIME , 1.)

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, nightelfUltimate_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        endif
        call dealSpellDamage(u , dummy , nightelfUltimate_DAMAGE)
        call timedEffectTarget(nightelfUltimate_DAMAGE_PATH , dummy , "origin" , nightelfUltimate_EFFECT_TIME , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function nightelfUltimate_conditions takes nothing returns boolean
    return GetSpellAbilityId() == nightelfUltimate_SPELL_ID
endfunction

function nightelfUltimate_init takes nothing returns nothing
    call addCastTrigger(function nightelfUltimate_actions , function nightelfUltimate_conditions)
endfunction
