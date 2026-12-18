constant integer lichKingCrown_ITEM_ID = 'I00Q'
constant integer lichKingCrown_SPELL_ID = 'A02V'
constant integer lichKingCrown_SUMMON_ID = 'n00I'
constant real lichKingCrown_SPAWN_PERIODIC = 0.3
constant real lichKingCrown_SUMMON_TIME = 45.
constant integer lichKingCrown_MAX_STRENGTH = 25
constant string lichKingCrown_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"

function lichKingCrown_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    local real x = getRandomXInRange(GetUnitX(spell.caster) , 400.)
    local real y = getRandomXInRange(GetUnitY(spell.caster) , 400.)

    set spell.dummy = summonUnit(GetOwningPlayer(spell.caster) , lichKingCrown_SUMMON_ID , x , y , 270. , lichKingCrown_SUMMON_TIME)
    call SetUnitAnimation(spell.dummy, "birth")
    call instantEffect(lichKingCrown_EFFECT_PATH , x , y , 1.)
    set spell.dummy = null

    set ps = 0
    set spell = 0
endfunction

function lichKingCrown_spellActions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "LichKingCrown"
    set spell.caster = GetTriggerUnit()
    set spell.isExpired = true
    set spell.time = GetItemCharges(GetHeroItemById(spell.caster , lichKingCrown_ITEM_ID)) * lichKingCrown_SPAWN_PERIODIC + lichKingCrown_SPAWN_PERIODIC
    set spell.periodic = lichKingCrown_SPAWN_PERIODIC
    set spell.onLoopMethod = "lichKingCrown_onLoop"

    call SetHeroStr(spell.caster, GetHeroStr(spell.caster, false) - GetItemCharges(GetHeroItemById(spell.caster , lichKingCrown_ITEM_ID)), true)
    call SetItemCharges(GetHeroItemById(spell.caster , lichKingCrown_ITEM_ID), 0)

    call periodicSpell.newWithStruct(spell)

    set spell = 0
endfunction

function lichKingCrown_actions takes nothing returns nothing
    local unit caster = GetKillingUnit()

    local integer power = GetItemCharges(GetHeroItemById(caster , lichKingCrown_ITEM_ID))

    if power < lichKingCrown_MAX_STRENGTH then
        call SetHeroStr(caster, GetHeroStr(caster, false) + 1, true)
        call SetItemCharges(GetHeroItemById(caster , lichKingCrown_ITEM_ID), power + 1)
    endif

endfunction

function lichKingCrown_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetKillingUnit(), lichKingCrown_ITEM_ID) and not isUnitAlly(GetKillingUnit() , GetTriggerUnit())
endfunction

function lichKingCrown_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == lichKingCrown_SPELL_ID
endfunction

function lichKingCrown_init takes nothing returns nothing
    call addDeathTrigger(function lichKingCrown_actions , function lichKingCrown_conditions)
    call addCastTrigger(function lichKingCrown_spellActions , function lichKingCrown_spellConditions)
endfunction
