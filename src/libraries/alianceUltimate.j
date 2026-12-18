constant integer alianceUltimate_SPELL_ID = 'A00W'
constant real alianceUltimate_RANGE = 1000.
constant integer alianceUltimate_DAMAGE_BUFF = 800
constant real alianceUltimate_DAMAGE_BUFF_TIME = 10.
constant string alianceUltimate_EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
constant string alianceUltimate_REVIVE_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"

function onUnitTimedBonusDamageEnd takes nothing returns nothing
    local periodicSpell spell = periodicSpell.structFromTimer(bj_timer)
    call AddUnitBonusDamage(spell.spellStruct.target , R2I(- spell.spellStruct.damage))
endfunction

function unitAddTimedBonusDamage takes unit target, integer damage, real time returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.target = target
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.isExpired = true
    set spellStruct.damage = damage
    set spellStruct.onEndMethod = "onUnitTimedBonusDamageEnd"

    call AddUnitBonusDamage(target , damage)

    call periodicSpell.newWithStruct(spellStruct)
endfunction

function alianceUltimate_onResurrect takes nothing returns nothing
    call reviveUnit(GetEnumUnit() , alianceUltimate_REVIVE_PATH)
endfunction

function alianceUltimate_onBuff takes nothing returns nothing
    call instantEffectTarget(alianceUltimate_EFFECT_PATH , GetEnumUnit() , "origin" , 1.)
    call unitAddTimedBonusDamage(GetEnumUnit() , alianceUltimate_DAMAGE_BUFF , alianceUltimate_DAMAGE_BUFF_TIME)
endfunction

function alianceUltimate_actions takes nothing returns nothing
    local User user = User.get(getOwnerId(GetTriggerUnit()))
    local boolexpr filter

    set user.isUltimateUsed = true
    call UnitRemoveAbility(GetTriggerUnit(), alianceUltimate_SPELL_ID)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyAliveFilter)
    call doActionInRange(function alianceUltimate_onBuff , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate_RANGE , filter)

    call DestroyBoolExpr(filter)

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyDeadOrganicNoHeroFilter)
    call doActionInRange(function alianceUltimate_onResurrect , GetUnitX(lj_unit) , GetUnitY(lj_unit) , alianceUltimate_RANGE , filter)

    call DestroyBoolExpr(filter)

endfunction

function alianceUltimate_conditions takes nothing returns boolean
    return GetSpellAbilityId() == alianceUltimate_SPELL_ID
endfunction

function alianceUltimate_init takes nothing returns nothing
    call addCastTrigger(function alianceUltimate_actions , function alianceUltimate_conditions)
endfunction
