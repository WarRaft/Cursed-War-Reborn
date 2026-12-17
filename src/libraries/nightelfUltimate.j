constant integer nightelfUltimate___SPELL_ID = 'A027'
constant real nightelfUltimate___RANGE = 1000.
constant real nightelfUltimate___DAMAGE = 2000.
constant real nightelfUltimate___EFFECT_TIME = 5.
constant string nightelfUltimate___DAMAGE_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallTarget.mdl"
constant string nightelfUltimate___EFFECT_PATH = "Abilities\\Spells\\NightElf\\Starfall\\StarfallCaster.mdl"

function nightelfUltimate___actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local unit u = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter = null
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)
    local unit dummy = null

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(u, nightelfUltimate___SPELL_ID)
    call timedEffectTarget(nightelfUltimate___EFFECT_PATH , u , "origin" , nightelfUltimate___EFFECT_TIME , 1.)

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, x, y, nightelfUltimate___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        endif
        call dealSpellDamage(u , dummy , nightelfUltimate___DAMAGE)
        call timedEffectTarget(nightelfUltimate___DAMAGE_PATH , dummy , "origin" , nightelfUltimate___EFFECT_TIME , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function nightelfUltimate___conditions takes nothing returns boolean
    return GetSpellAbilityId() == nightelfUltimate___SPELL_ID
endfunction

function nightelfUltimate___init takes nothing returns nothing
    call addCastTrigger(function nightelfUltimate___actions , function nightelfUltimate___conditions)
endfunction
