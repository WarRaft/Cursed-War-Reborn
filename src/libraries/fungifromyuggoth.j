function fungifromyuggoth_init takes nothing returns nothing
    call addDeathTrigger(function fungifromyuggoth_onDeathFungiFromYuggoth , function fungifromyuggoth_onDeathFungiFromYuggothConditions)
endfunction

constant real FUNGI_FROM_YUGGOTH_RANGE = 600.
constant real FUNGI_FROM_YUGGOTH_TIME = 1.5
constant string FUNGI_FROM_YUGGOTH_EFFECT_PATH = "Abilities\\Spells\\Items\\TomeOfRetraining\\TomeOfRetrainingCaster.mdl"

function onEndFungiFromYuggoth takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local real x = GetUnitX(spell.target)
    local real y = GetUnitY(spell.target)

    call KillUnit(spell.target)
    call ShowUnit(spell.target, false)
    call summonUnit(Player(spell.ownerId) , spell.unitId , x , y , 270. , 99999)
endfunction

function fungiFromYuggothFilter takes nothing returns boolean
    return unitFilter() and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID and not isUnitElite(GetUnitTypeId(GetFilterUnit()))
endfunction

function fungifromyuggoth_onDeathFungiFromYuggoth takes nothing returns nothing
    local Spell spell = Spell.make()
    local boolexpr filter = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function fungiFromYuggothFilter)

    set spell.caster = lj_unit
    set spell.target = pickRandomUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , FUNGI_FROM_YUGGOTH_RANGE , filter)

    if IsUnitType(spell.caster, UNIT_TYPE_STRUCTURE) or IsUnitType(spell.caster, UNIT_TYPE_HERO) then
        set spell.unitId = FUNGI_FROM_YUGGOTH_BUILD_ID
    else
        set spell.unitId = FUNGI_FROM_YUGGOTH_UNIT_ID
    endif

    set spell.ownerId = getOwnerId(spell.caster)
    set spell.eff = AddSpecialEffectTarget(FUNGI_FROM_YUGGOTH_EFFECT_PATH, spell.target, "origin")
    set spell.time = FUNGI_FROM_YUGGOTH_TIME
    set spell.periodic = FUNGI_FROM_YUGGOTH_TIME
    set spell.isExpired = true
    set spell.onEndMethod = "onEndFungiFromYuggoth"

    call PauseUnit(spell.target, true)
    call SetUnitInvulnerable(spell.target, true)

    call periodicSpell.newWithStruct(spell)

    call DestroyBoolExpr(filter)

endfunction

function fungifromyuggoth_onDeathFungiFromYuggothConditions takes nothing returns boolean
    local User user = User.get(getOwnerId(GetTriggerUnit()))
    return user.hasFungiFromYuggoth() and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID
endfunction

function fungifromyuggoth_start takes nothing returns nothing
    local User user = User.get(currentUserId)
    call user.disableHero()
endfunction
