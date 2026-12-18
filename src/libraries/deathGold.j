constant integer deathGold_GRADE_LEVEL = 4
constant integer deathGold_SPELL_ID = 'A04S'
constant integer deathGold_DRAIN_UNIT_GOLD = 2
constant integer deathGold_DRAIN_HERO_GOLD = 10
constant real deathGold_RANGE_BASE = 500.
constant string deathGold_EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function deathGold_actions takes nothing returns nothing
    local unit dummy
    local unit caster = GetTriggerUnit()
    local effect eff
    local group g = CreateGroup()
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathGold_RANGE_BASE, filter)

    loop
        set dummy = FirstOfGroup(g)

        if not IsUnitType(dummy, UNIT_TYPE_HERO) then
            if isPlayerHasGold(getOwnerId(dummy) , deathGold_DRAIN_UNIT_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold_DRAIN_UNIT_GOLD)
                call AdjustPlayerStateBJ(deathGold_DRAIN_UNIT_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold_EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold_DRAIN_UNIT_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        else
            if isPlayerHasGold(getOwnerId(dummy) , deathGold_DRAIN_HERO_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold_DRAIN_HERO_GOLD)
                call AdjustPlayerStateBJ(deathGold_DRAIN_HERO_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold_EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold_DRAIN_HERO_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        endif


        exitwhen dummy == null
        call GroupRemoveUnit(g, dummy)
    endloop


    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

//============================================
function deathGold_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), deathGold_SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , deathGold_GRADE_LEVEL)
endfunction

function deathGold_init takes nothing returns nothing
    call addDeathTrigger(function deathGold_actions , function deathGold_conditions)
endfunction
