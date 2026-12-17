function fungifromyuggoth__init takes nothing returns nothing
    call addDeathTrigger(function fungifromyuggoth_onDeathFungiFromYuggoth , function fungifromyuggoth_onDeathFungiFromYuggothConditions)
endfunction

constant real FUNGI_FROM_YUGGOTH_RANGE = 600.
constant real FUNGI_FROM_YUGGOTH_TIME = 1.5
constant string FUNGI_FROM_YUGGOTH_EFFECT_PATH = "Abilities\\Spells\\Items\\TomeOfRetraining\\TomeOfRetrainingCaster.mdl"

function onEndFungiFromYuggoth takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local real x = GetUnitX(s__Spell_target[spell])
    local real y = GetUnitY(s__Spell_target[spell])

    call KillUnit(s__Spell_target[spell])
    call ShowUnit(s__Spell_target[spell], false)
    call summonUnit(Player(s__Spell_ownerId[spell]) , s__Spell_unitId[spell] , x , y , 270. , 99999)
endfunction

function fungiFromYuggothFilter takes nothing returns boolean
    return unitFilter() and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetFilterUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID and not isUnitElite(GetUnitTypeId(GetFilterUnit()))
endfunction

function fungifromyuggoth_onDeathFungiFromYuggoth takes nothing returns nothing
    local integer spell = s__Spell_make()
    local boolexpr filter = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function fungiFromYuggothFilter)

    set s__Spell_caster[spell] = lj_unit
    set s__Spell_target[spell] = pickRandomUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , FUNGI_FROM_YUGGOTH_RANGE , filter)

    if IsUnitType(s__Spell_caster[spell], UNIT_TYPE_STRUCTURE) or IsUnitType(s__Spell_caster[spell], UNIT_TYPE_HERO) then
        set s__Spell_unitId[spell] = FUNGI_FROM_YUGGOTH_BUILD_ID
    else
        set s__Spell_unitId[spell] = FUNGI_FROM_YUGGOTH_UNIT_ID
    endif

    set s__Spell_ownerId[spell] = getOwnerId(s__Spell_caster[spell])
    set s__Spell_eff[spell] = AddSpecialEffectTarget(FUNGI_FROM_YUGGOTH_EFFECT_PATH, s__Spell_target[spell], "origin")
    set s__Spell_time[spell] = FUNGI_FROM_YUGGOTH_TIME
    set s__Spell_periodic[spell] = FUNGI_FROM_YUGGOTH_TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onEndMethod[spell] = "onEndFungiFromYuggoth"

    call PauseUnit(s__Spell_target[spell], true)
    call SetUnitInvulnerable(s__Spell_target[spell], true)

    call s__periodicSpell_newWithStruct(spell)

    call DestroyBoolExpr(filter)

endfunction

function fungifromyuggoth_onDeathFungiFromYuggothConditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return s__User_hasFungiFromYuggoth(user) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_UNIT_ID and GetUnitTypeId(GetTriggerUnit()) != FUNGI_FROM_YUGGOTH_BUILD_ID
endfunction

function fungifromyuggoth_start takes nothing returns nothing
    local integer user = sc__User_get(currentUserId)
    call s__User_disableHero(user)
endfunction
