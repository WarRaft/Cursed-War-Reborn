constant real valorShield___DEFENSE_COEF = 0.5
constant string valorShield___ON_ORDER_ID = "defend"
constant string valorShield___OFF_ORDER_ID = "undefend"
constant integer valorShield___GRADE_LEVEL = 2
constant integer valorShield___SPELL_ID = 'A00M'
constant string valorShield___EFFECT_PATH = "Alliance\\Effect\\EmberShield.mdx"
constant string valorShield___EFFECT_ATTACH = "hand,right"

function unitHasFullHealth takes unit target returns boolean
    return GetUnitState(target, UNIT_STATE_LIFE) >= GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function onMagicDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("magicDamageTrigger" + I2S(libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT = libDamage__MAGIC_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function addOnMagicDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onMagicDamageEvent(t)
endfunction

function valorShield___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local integer spell = s__periodicSpell_fromUnit(target , VALOR_SHIELD_ID)

    local boolean wait = unitHasFullHealth(target)

    call healUnit(s__Spell_caster[spell] , s__Spell_caster[spell] , damage * valorShield___DEFENSE_COEF , false , wait , false)
endfunction

function valorShield___actions takes nothing returns nothing
    local boolean status = OrderId(valorShield___ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()
    local integer spell = 0

    if status then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_eff[spell] = AddSpecialEffectTarget(valorShield___EFFECT_PATH, caster, valorShield___EFFECT_ATTACH)
        call s__Spell_toUnit(spell, caster , VALOR_SHIELD_ID)
    else
        set spell = s__periodicSpell_fromUnit(caster , VALOR_SHIELD_ID)
        if spell > 0 then
            call s__Spell_deleteStructWithUnit(spell, caster , VALOR_SHIELD_ID)
            call s__Spell_destroy(spell)
        endif
    endif

    set spell = 0
endfunction

//===========================================================================
function valorShield___conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades___ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, valorShield___SPELL_ID)

    local boolean result = OrderId(valorShield___ON_ORDER_ID) == orderId or OrderId(valorShield___OFF_ORDER_ID) == orderId and gradeLevel >= valorShield___GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function valorShield___onDamageConditions takes nothing returns boolean
    return s__Spell_isSavedWithUnit(GetTriggerUnit() , VALOR_SHIELD_ID)
endfunction

function valorShield___init takes nothing returns nothing
    call addOrderTrigger(function valorShield___actions , function valorShield___conditions)
    call addOnMagicDamageTrigger(function valorShield___onDamageActions , function valorShield___onDamageConditions)
endfunction
