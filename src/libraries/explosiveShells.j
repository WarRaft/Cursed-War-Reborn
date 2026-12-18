constant integer explosiveShells_GRADE_LEVEL = 4
constant integer explosiveShells_SPELL_ID = 'A00H'
constant string explosiveShells_EFFECT_PATH = "Talent\\Effect\\FireNova.mdx"
constant real explosiveShells_CHANCE = 0.2
constant real explosiveShells_DAMAGE = 30.
constant real explosiveShells_RANGE = 300.

function explosiveShells_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetAttacker()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call timedEffectTarget(explosiveShells_EFFECT_PATH , target , "origin" , 10. , 0.35)

    call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), explosiveShells_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , explosiveShells_DAMAGE)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function explosiveShells_conditions takes nothing returns boolean
    return unitHasAbility(GetAttacker() , explosiveShells_SPELL_ID) and towerHasAbility(GetAttacker() , explosiveShells_GRADE_LEVEL) and Chance(explosiveShells_CHANCE) and not isUnitAlly(GetAttacker() , GetTriggerUnit())
endfunction

function explosiveShells_init takes nothing returns nothing
    call addAttackTrigger(function explosiveShells_actions , function explosiveShells_conditions)
endfunction
