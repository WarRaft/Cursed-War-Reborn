function s__manaExp_onCast takes integer this_, integer data returns nothing
    local real damage = s__manaExp_BASE_DAMAGE[this_] + s__manaExp_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]

    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    call timedEffectTarget(s__manaExp_EFFECT_PATH[this_] , s__spellData_caster[data] , "overhead" , 1. , 1.)

    set lj_unit = s__spellData_caster[data]
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__manaExp_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(s__spellData_caster[data] , dummy , damage)
        call instantEffectTarget(s__manaExp_TARGET_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//Generated allocator of manaExp
function s__manaExp__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 31

    set s__manaExp_BASE_DAMAGE[this_] = 25
    set s__manaExp_DAMAGE_PER_LEVEL[this_] = 75
    set s__manaExp_RANGE[this_] = 400.
    set s__manaExp_EFFECT_PATH[this_] = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"
    set s__manaExp_TARGET_EFFECT_PATH[this_] = "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl"
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__manaExp_make takes integer abilityId returns integer
    local integer obj = s__manaExp__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__manaExp_onInit takes nothing returns nothing
    call s__manaExp_make('AZ01')
endfunction

function sa__manaExp_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local real damage = s__manaExp_BASE_DAMAGE[this_] + s__manaExp_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy
    call timedEffectTarget(s__manaExp_EFFECT_PATH[this_] , s__spellData_caster[data] , "overhead" , 1. , 1.)
    set lj_unit = s__spellData_caster[data]
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, sc__Vector2_getX(s__spellData_targetPos[data]), sc__Vector2_getY(s__spellData_targetPos[data]), s__manaExp_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call dealSpellDamage(s__spellData_caster[data] , dummy , damage)
        call instantEffectTarget(s__manaExp_TARGET_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    return true
endfunction

//Generated method caller for manaExp.onCast
function sc__manaExp_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[31])
endfunction
