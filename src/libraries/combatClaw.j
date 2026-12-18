constant integer combatClaw_ITEM_ID = 'I00Y'
constant real combatClaw_DAMAGE_UP = 3

function combatClaw_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage
    local real count = 0
    local integer i = 1

    loop
        exitwhen i > 6
        if GetItemTypeId(UnitItemInSlotBJ(caster, i)) == combatClaw_ITEM_ID then
            set count = count + 1
        endif
        set i = i + 1
    endloop

    set damage = count * combatClaw_DAMAGE_UP

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function combatClaw_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), combatClaw_ITEM_ID) and IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function combatClaw_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function combatClaw_actions , function combatClaw_conditions)
endfunction
