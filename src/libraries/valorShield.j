constant real valorShield_DEFENSE_COEF = 0.5
constant string valorShield_ON_ORDER_ID = "defend"
constant string valorShield_OFF_ORDER_ID = "undefend"
constant integer valorShield_GRADE_LEVEL = 2
constant integer valorShield_SPELL_ID = 'A00M'
constant string valorShield_EFFECT_PATH = "Alliance\\Effect\\EmberShield.mdx"
constant string valorShield_EFFECT_ATTACH = "hand,right"

function unitHasFullHealth takes unit target returns boolean
    return GetUnitState(target, UNIT_STATE_LIFE) >= GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function onMagicDamageEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, StringHash("libDamage"), StringHash("magicDamageTrigger" + I2S(libDamage_MAGIC_DAMAGE_TRIGGERS_COUNT)), t)
    set libDamage_MAGIC_DAMAGE_TRIGGERS_COUNT = libDamage_MAGIC_DAMAGE_TRIGGERS_COUNT + 1
endfunction

function addOnMagicDamageTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call onMagicDamageEvent(t)
endfunction

function valorShield_onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local Spell spell = periodicSpell.fromUnit(target, VALOR_SHIELD_ID)

    local boolean wait = unitHasFullHealth(target)

    call healUnit(spell.caster , spell.caster , damage * valorShield_DEFENSE_COEF , false , wait , false)
endfunction

function valorShield_actions takes nothing returns nothing
    local boolean status = OrderId(valorShield_ON_ORDER_ID) == GetIssuedOrderId()
    local unit caster = GetOrderedUnit()
    local Spell spell = 0

    if status then
        set spell = Spell.make()
        set spell.caster = caster
        set spell.eff = AddSpecialEffectTarget(valorShield_EFFECT_PATH, caster, valorShield_EFFECT_ATTACH)
        call spell.toUnit(caster, VALOR_SHIELD_ID)
    else
        set spell = periodicSpell.fromUnit(caster, VALOR_SHIELD_ID)
        if spell > 0 then
            call spell.deleteStructWithUnit(caster, VALOR_SHIELD_ID)
            call spell.destroy()
        endif
    endif

    set spell = 0
endfunction

//===========================================================================
function valorShield_conditions takes nothing returns boolean
    local integer orderId = GetIssuedOrderId()
    local unit target = GetTriggerUnit()
    local player p = GetOwningPlayer(target)
    local integer gradeLevel = GetPlayerTechCount(p, libGrades_ALIANCE_RECRUTION_ID, true)
    local integer abilLevel = GetUnitAbilityLevel(target, valorShield_SPELL_ID)

    local boolean result = OrderId(valorShield_ON_ORDER_ID) == orderId or OrderId(valorShield_OFF_ORDER_ID) == orderId and gradeLevel >= valorShield_GRADE_LEVEL and abilLevel > 0

    return result
endfunction

function valorShield_onDamageConditions takes nothing returns boolean
    return Spell.isSavedWithUnit(GetTriggerUnit(), VALOR_SHIELD_ID)
endfunction

function valorShield_init takes nothing returns nothing
    call addOrderTrigger(function valorShield_actions , function valorShield_conditions)
    call addOnMagicDamageTrigger(function valorShield_onDamageActions , function valorShield_onDamageConditions)
endfunction
