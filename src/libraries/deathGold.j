constant integer deathGold___GRADE_LEVEL = 4
constant integer deathGold___SPELL_ID = 'A04S'
constant integer deathGold___DRAIN_UNIT_GOLD = 2
constant integer deathGold___DRAIN_HERO_GOLD = 10
constant real deathGold___RANGE_BASE = 500.
constant string deathGold___EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function deathGold___actions takes nothing returns nothing
    local unit dummy
    local unit caster = GetTriggerUnit()
    local effect eff
    local group g = CreateGroup()
    local boolexpr filter

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), deathGold___RANGE_BASE, filter)

    loop
        set dummy = FirstOfGroup(g)

        if not IsUnitType(dummy, UNIT_TYPE_HERO) then
            if isPlayerHasGold(getOwnerId(dummy) , deathGold___DRAIN_UNIT_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold___DRAIN_UNIT_GOLD)
                call AdjustPlayerStateBJ(deathGold___DRAIN_UNIT_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold___EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold___DRAIN_UNIT_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        else
            if isPlayerHasGold(getOwnerId(dummy) , deathGold___DRAIN_HERO_GOLD) then
                call playerAddGold(GetOwningPlayer(dummy) , - deathGold___DRAIN_HERO_GOLD)
                call AdjustPlayerStateBJ(deathGold___DRAIN_HERO_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
                set eff = AddSpecialEffectTarget(deathGold___EFFECT_PATH, dummy, "origin")
                call DestroyEffect(eff)
                call createGoldTextTag(GetOwningPlayer(caster) , deathGold___DRAIN_HERO_GOLD , GetUnitX(dummy) , GetUnitY(dummy))
            endif
        endif


        exitwhen dummy == null
        call GroupRemoveUnit(g, dummy)
    endloop


    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

//============================================
function deathGold___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), deathGold___SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , deathGold___GRADE_LEVEL)
endfunction

function deathGold___init takes nothing returns nothing
    call addDeathTrigger(function deathGold___actions , function deathGold___conditions)
endfunction
