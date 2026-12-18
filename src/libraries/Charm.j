constant integer Charm_SUMMON_ID = 'u004'
constant real Charm_TIME = 20.
constant integer Charm_SPELL_ID = 'A01F'
constant real Charm_TIME_PER_LEVEL = 3.
constant real Charm_ELITE_UNIT_TIME_COEF = 3.
constant real Charm_RANGE = 250.
constant string Charm_EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"
constant string Charm_BUFF_EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"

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
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    if UnitAlive(ps.spellStruct.target) then
        call instantEffectTarget(Charm_EFFECT_PATH , ps.spellStruct.target , "origin" , 1.)
    endif

    call SetUnitOwner(ps.spellStruct.target, ps.spellStruct.owner, true)
    call SetUnitState(ps.spellStruct.target, UNIT_STATE_MANA, ps.spellStruct.mana)
    call ps.clearUnit(ps.spellStruct.target, "Charm | Spell")

    set ps = 0
endfunction

function Charm_spellFilter takes nothing returns boolean
    return enemyOrganicNoHeroFilter() and periodicSpell.fromUnit(GetFilterUnit(), "Charm | Spell") == 0
endfunction

function Charm_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, Charm_SPELL_ID)
    local User user = User.get(getOwnerId(caster))
    local group g = CreateGroup()
    local periodicSpell ps = 0
    local Spell spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function Charm_spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Charm_EFFECT_PATH , dummy , "origin" , 1.)

        if isUnitHasGodShield(dummy) then
            call destroyGodShield(dummy)
        else
            set spell = Spell.make()

            set spell.name = "Charm"
            set spell.caster = caster
            set spell.target = dummy
            set spell.owner = GetOwningPlayer(dummy)
            set spell.eff = AddSpecialEffectTarget(Charm_BUFF_EFFECT_PATH, dummy, "overhead")

            set spell.mana = GetUnitState(dummy, UNIT_STATE_MANA)
            if not isUnitElite(GetUnitTypeId(dummy)) then
                set spell.time = Charm_TIME_PER_LEVEL * level
            else
                set spell.time = Charm_TIME_PER_LEVEL * level / Charm_ELITE_UNIT_TIME_COEF
            endif
            set spell.periodic = spell.time
            set spell.isExpired = true
            set spell.isDispersible = true
            set spell.onEndMethod = "Charm_onEnd"

            call SetUnitOwner(dummy, user.playerObj, true)

            set ps = periodicSpell.newWithStruct(spell)
            call ps.toUnit(dummy, "Charm | Spell")
        endif

        call GroupRemoveUnit(g, dummy)
    endloop

    if user.hasSoloHero() then
        call DestroyBoolExpr(filter)
        set lj_unit = caster
        set filter = Filter(function enemyDeadOrganicNoHeroFilter)

        call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Charm_RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            set bj_lastCreatedUnit = summonUnit(user.playerObj , Charm_SUMMON_ID , GetUnitX(dummy) , GetUnitY(dummy) , 270. , Charm_TIME)
            call instantEffectTarget(Charm_EFFECT_PATH , bj_lastCreatedUnit , "origin" , 1.)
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

function Charm_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Charm_SPELL_ID
endfunction

function Charm_init takes nothing returns nothing
    call addCastTrigger(function Charm_actions , function Charm_conditions)
endfunction
