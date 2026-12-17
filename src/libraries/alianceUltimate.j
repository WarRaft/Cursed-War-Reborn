constant integer alianceUltimate__SPELL_ID = 'A00W'
constant real alianceUltimate__RANGE = 1000.
constant integer alianceUltimate__DAMAGE_BUFF = 800
constant real alianceUltimate__DAMAGE_BUFF_TIME = 10.
constant string alianceUltimate__EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
constant string alianceUltimate__REVIVE_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"

function onUnitTimedBonusDamageEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call AddUnitBonusDamage(s__Spell_target[s__periodicSpell_spellStruct[spell]] , R2I(- s__Spell_damage[s__periodicSpell_spellStruct[spell]]))
endfunction

function unitAddTimedBonusDamage takes unit target, integer damage, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_damage[spellStruct] = damage
    set s__Spell_onEndMethod[spellStruct] = "onUnitTimedBonusDamageEnd"

    call AddUnitBonusDamage(target , damage)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function alianceUltimate_onResurrect takes nothing returns nothing
    call reviveUnit(GetEnumUnit() , alianceUltimate__REVIVE_PATH)
endfunction

function alianceUltimate_onBuff takes nothing returns nothing
    call instantEffectTarget(alianceUltimate__EFFECT_PATH , GetEnumUnit() , "origin" , 1.)
    call unitAddTimedBonusDamage(GetEnumUnit() , alianceUltimate__DAMAGE_BUFF , alianceUltimate__DAMAGE_BUFF_TIME)
endfunction

function alianceUltimate__actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local boolexpr filter

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), alianceUltimate__SPELL_ID)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyAliveFilter)
    call doActionInRange(function alianceUltimate_onBuff , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate__RANGE , filter)

    call DestroyBoolExpr(filter)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyDeadOrganicNoHeroFilter)
    call doActionInRange(function alianceUltimate_onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate__RANGE , filter)

    call DestroyBoolExpr(filter)

endfunction

function alianceUltimate__conditions takes nothing returns boolean
    return GetSpellAbilityId() == alianceUltimate__SPELL_ID
endfunction

function alianceUltimate__init takes nothing returns nothing
    call addCastTrigger(function alianceUltimate__actions , function alianceUltimate__conditions)
endfunction
