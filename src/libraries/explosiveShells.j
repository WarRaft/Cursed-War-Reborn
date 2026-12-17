constant integer explosiveShells___GRADE_LEVEL = 4
constant integer explosiveShells___SPELL_ID = 'A00H'
constant string explosiveShells___EFFECT_PATH = "Talent\\Effect\\FireNova.mdx"
constant real explosiveShells___CHANCE = 0.2
constant real explosiveShells___DAMAGE = 30.
constant real explosiveShells___RANGE = 300.

function explosiveShells___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetAttacker()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call timedEffectTarget(explosiveShells___EFFECT_PATH , target , "origin" , 10. , 0.35)

    call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), explosiveShells___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(caster , dummy , explosiveShells___DAMAGE)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function explosiveShells___conditions takes nothing returns boolean
    return unitHasAbility(GetAttacker() , explosiveShells___SPELL_ID) and towerHasAbility(GetAttacker() , explosiveShells___GRADE_LEVEL) and Chance(explosiveShells___CHANCE) and not isUnitAlly(GetAttacker() , GetTriggerUnit())
endfunction

function explosiveShells___init takes nothing returns nothing
    call addAttackTrigger(function explosiveShells___actions , function explosiveShells___conditions)
endfunction
