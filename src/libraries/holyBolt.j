function s__holyBolt_get takes integer id returns integer
    return LoadInteger(hash, StringHash("customSpell" + "|" + I2S(id)), StringHash("customSpellObj"))
endfunction

function s__holyBolt_getRangeValue takes integer this_, real value, real rangeCoef returns real
    return value * ( 1. - rangeCoef )
endfunction

function s__holyBolt_getValue takes integer this_, real baseDamage, real valuePerLevel, integer level returns real
    return valuePerLevel * level + baseDamage
endfunction

function s__holyBolt_onCast takes integer this_, spellData data returns nothing
    local group g = CreateGroup()

    local real heal = s__holyBolt_getValue(this_, s__holyBolt_BASE_HEAL[this_] , s__holyBolt_HEAL_PER_LEVEL[this_] , data.level)
    local real damage = s__holyBolt_getValue(this_, s__holyBolt_BASE_DAMAGE[this_] , s__holyBolt_DAMAGE_PER_LEVEL[this_] , data.level)
    local real rangeHeal = s__holyBolt_getRangeValue(this_, heal , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local real rangeDamage = s__holyBolt_getRangeValue(this_, damage , s__holyBolt_RANGE_EFFECT_COEF[this_])

    local boolexpr filter
    local real value = 0.
    local unit dummy

    if data.user.hasSoloHero() then
        set heal = heal * s__holyBolt_SOLOHERO_COEF[this_]
        set damage = damage * s__holyBolt_SOLOHERO_COEF[this_]
        set rangeHeal = heal
        set rangeDamage = damage
    endif

    set lj_casterUnit = data.caster
    set lj_unit = data.target
    call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , data.target , "origin" , 1.)

    if data.isTargetAlly then
        set filter = Filter(function allyAliveOrganicFilterWithCaster)
        call healUnit(data.caster , data.target , heal , false , false , true)
    else
        set filter = Filter(function enemyAliveOrganicFilterWithCaster)
        call dealSpellDamage(data.caster , data.target , damage)
    endif

    call GroupEnumUnitsInRange(g, data.targetPos.getX(), data.targetPos.getY(), s__holyBolt_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        if data.isTargetAlly then
            set value = rangeHeal
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value / s__holyBolt_UNDEAD_COEF[this_]
            endif
            call healUnit(data.caster , dummy , value , false , false , true)
        else
            set value = rangeDamage
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value * s__holyBolt_UNDEAD_COEF[this_]
            endif
            call dealSpellDamage(data.caster , dummy , value)
        endif
        call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , dummy , "origin" , 1.)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//Generated method caller for holyBolt.onCast
function sc__holyBolt_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[28])
endfunction

//Generated allocator of holyBolt
function s__holyBolt__allocate takes nothing returns integer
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
    set si__customSpell_type[this_] = 28

    set s__holyBolt_BASE_HEAL[this_] = 80
    set s__holyBolt_BASE_DAMAGE[this_] = 50
    set s__holyBolt_HEAL_PER_LEVEL[this_] = 40
    set s__holyBolt_DAMAGE_PER_LEVEL[this_] = 20
    set s__holyBolt_RANGE_EFFECT_COEF[this_] = 0.3
    set s__holyBolt_RANGE[this_] = 300.
    set s__holyBolt_UNDEAD_COEF[this_] = 1.1
    set s__holyBolt_EFFECT_PATH[this_] = "Alliance\\Effect\\Holy Light.mdx"
    set s__holyBolt_SOLOHERO_COEF[this_] = 1.25
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__holyBolt_make takes integer abilityId returns integer
    local integer obj = s__holyBolt__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__holyBolt_onInit takes nothing returns nothing
    call s__holyBolt_make('A004')
endfunction

function sa__holyBolt_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local spellData data = f__arg_integer1
    local group g = CreateGroup()
    local real heal = s__holyBolt_getValue(this_, s__holyBolt_BASE_HEAL[this_] , s__holyBolt_HEAL_PER_LEVEL[this_] , data.level)
    local real damage = s__holyBolt_getValue(this_, s__holyBolt_BASE_DAMAGE[this_] , s__holyBolt_DAMAGE_PER_LEVEL[this_] , data.level)
    local real rangeHeal = s__holyBolt_getRangeValue(this_, heal , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local real rangeDamage = s__holyBolt_getRangeValue(this_, damage , s__holyBolt_RANGE_EFFECT_COEF[this_])
    local boolexpr filter
    local real value = 0.
    local unit dummy
    if data.user.hasSoloHero() then
        set heal = heal * s__holyBolt_SOLOHERO_COEF[this_]
        set damage = damage * s__holyBolt_SOLOHERO_COEF[this_]
        set rangeHeal = heal
        set rangeDamage = damage
    endif
    set lj_casterUnit = data.caster
    set lj_unit = data.target
    call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , data.target , "origin" , 1.)
    if data.isTargetAlly then
        set filter = Filter(function allyAliveOrganicFilterWithCaster)
        call healUnit(data.caster , data.target , heal , false , false , true)
    else
        set filter = Filter(function enemyAliveOrganicFilterWithCaster)
        call dealSpellDamage(data.caster , data.target , damage)
    endif
    call GroupEnumUnitsInRange(g, data.targetPos.getX(), data.targetPos.getY(), s__holyBolt_RANGE[this_], filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if data.isTargetAlly then
            set value = rangeHeal
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value / s__holyBolt_UNDEAD_COEF[this_]
            endif
            call healUnit(data.caster , dummy , value , false , false , true)
        else
            set value = rangeDamage
            if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                set value = value * s__holyBolt_UNDEAD_COEF[this_]
            endif
            call dealSpellDamage(data.caster , dummy , value)
        endif
        call instantEffectTarget(s__holyBolt_EFFECT_PATH[this_] , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop
    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    return true
endfunction
