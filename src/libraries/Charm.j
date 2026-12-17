constant integer Charm___SUMMON_ID = 'u004'
constant real Charm___TIME = 20.
constant integer Charm___SPELL_ID = 'A01F'
constant real Charm___TIME_PER_LEVEL = 3.
constant real Charm___ELITE_UNIT_TIME_COEF = 3.
constant real Charm___RANGE = 250.
constant string Charm___EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"
constant string Charm___BUFF_EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"

function enemyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not UnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED)
    return result
endfunction

function enemyOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function Charm_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if UnitAlive(s__Spell_target[s__periodicSpell_spellStruct[ps]]) then
        call instantEffectTarget(Charm___EFFECT_PATH , s__Spell_target[s__periodicSpell_spellStruct[ps]] , "origin" , 1.)
    endif

    call SetUnitOwner(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_owner[s__periodicSpell_spellStruct[ps]], true)
    call SetUnitState(s__Spell_target[s__periodicSpell_spellStruct[ps]], UNIT_STATE_MANA, s__Spell_mana[s__periodicSpell_spellStruct[ps]])
    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , "Charm | Spell")

    set ps = 0
endfunction

function Charm___spellFilter takes nothing returns boolean
    return enemyOrganicNoHeroFilter() and s__periodicSpell_fromUnit(GetFilterUnit() , "Charm | Spell") == 0
endfunction

function Charm___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, Charm___SPELL_ID)
    local integer user = sc__User_get(getOwnerId(caster))
    local group g = CreateGroup()
    local integer ps = 0
    local integer spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function Charm___spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Charm___EFFECT_PATH , dummy , "origin" , 1.)

        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        else
            set spell = s__Spell_make()

            set s__Spell_name[spell] = "Charm"
            set s__Spell_caster[spell] = caster
            set s__Spell_target[spell] = dummy
            set s__Spell_owner[spell] = GetOwningPlayer(dummy)
            set s__Spell_eff[spell] = AddSpecialEffectTarget(Charm___BUFF_EFFECT_PATH, dummy, "overhead")

            set s__Spell_mana[spell] = GetUnitState(dummy, UNIT_STATE_MANA)
            if not isUnitElite(GetUnitTypeId(dummy)) then
                set s__Spell_time[spell] = Charm___TIME_PER_LEVEL * level
            else
                set s__Spell_time[spell] = Charm___TIME_PER_LEVEL * level / Charm___ELITE_UNIT_TIME_COEF
            endif
            set s__Spell_periodic[spell] = s__Spell_time[spell]
            set s__Spell_isExpired[spell] = true
            set s__Spell_isDispersible[spell] = true
            set s__Spell_onEndMethod[spell] = "Charm_onEnd"

            call SetUnitOwner(dummy, s__User_playerObj[user], true)

            set ps = s__periodicSpell_newWithStruct(spell)
            call s__periodicSpell_toUnit(ps, dummy , "Charm | Spell")
        endif

        call GroupRemoveUnit(g, dummy)
    endloop

    if s__User_hasSoloHero(user) then
        call DestroyBoolExpr(filter)
        set lj_unit = caster
        set filter = Filter(function enemyDeadOrganicNoHeroFilter)

        call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            set bj_lastCreatedUnit = summonUnit(s__User_playerObj[user] , Charm___SUMMON_ID , GetUnitX(dummy) , GetUnitY(dummy) , 270. , Charm___TIME)
            call instantEffectTarget(Charm___EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
            call SetUnitAnimation(bj_lastCreatedUnit, "birth")
            call SetUnitVertexColor(bj_lastCreatedUnit, 255, 255, 255, 150)

            call GroupRemoveUnit(g, dummy)
            call ShowUnit(dummy, false)
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set spell = 0
endfunction

function Charm___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Charm___SPELL_ID
endfunction

function Charm___init takes nothing returns nothing
    call addCastTrigger(function Charm___actions , function Charm___conditions)
endfunction
