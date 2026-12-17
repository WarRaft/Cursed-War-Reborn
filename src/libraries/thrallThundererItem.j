constant integer thrallThundererItem___ITEM_ID = 'I004'
constant real thrallThundererItem___MANA_COEF = 0.3
constant real thrallThundererItem___NEED_MANA = 80.
constant real thrallThundererItem___DAMAGE_COEF = 0.3
constant string thrallThundererItem___BURN_EFFECT_PATH = "Abilities\\Spells\\Human\\Feedback\\SpellBreakerAttack.mdl"
constant string thrallThundererItem___LIGHTNING_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
constant string thrallThundererItem___STOMP_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl"

function thrallThundererItem___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real mana = GetEventDamage() * thrallThundererItem___MANA_COEF

    local integer spell = s__periodicSpell_fromUnit(caster , "thrallThunderer | Spell")

    if GetUnitState(target, UNIT_STATE_MANA) < mana then
        set mana = GetUnitState(target, UNIT_STATE_MANA)
    endif

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "ThrallThunderer"
        set s__Spell_mana[spell] = mana
        call s__Spell_toUnit(spell, caster , "thrallThunderer | Spell")
    else
        set s__Spell_mana[spell] = s__Spell_mana[spell] + mana
    endif

    call addUnitMana(caster , mana)
    call addUnitMana(target , - mana)

    if s__Spell_mana[spell] >= thrallThundererItem___NEED_MANA then
        call instantEffect(thrallThundererItem___LIGHTNING_PATH , GetUnitX(target) , GetUnitY(target) , 1.)
        call instantEffect(thrallThundererItem___STOMP_PATH , GetUnitX(target) , GetUnitY(target) , 1.)
        call dealSpellDamage(caster , target , GetUnitState(caster, UNIT_STATE_MANA) * thrallThundererItem___DAMAGE_COEF)
        set s__Spell_mana[spell] = s__Spell_mana[spell] - thrallThundererItem___NEED_MANA
    endif

    call instantEffectTarget(thrallThundererItem___BURN_EFFECT_PATH , target , "origin" , 1.)

    set spell = 0
endfunction

function thrallThundererItem___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), thrallThundererItem___ITEM_ID) and GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_MANA) > 0
endfunction

function thrallThundererItem___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function thrallThundererItem___actions , function thrallThundererItem___conditions)
endfunction
