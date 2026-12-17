constant integer combatClaw__ITEM_ID = 'I00Y'
constant real combatClaw__DAMAGE_UP = 3

function combatClaw__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage
    local real count = 0
    local integer i = 1

    loop
        exitwhen i > 6
        if GetItemTypeId(UnitItemInSlotBJ(caster, i)) == combatClaw__ITEM_ID then
            set count = count + 1
        endif
        set i = i + 1
    endloop

    set damage = count * combatClaw__DAMAGE_UP

    call UnitDamageTarget(caster, target, damage, true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, null)

endfunction

function combatClaw__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), combatClaw__ITEM_ID) and IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function combatClaw__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function combatClaw__actions , function combatClaw__conditions)
endfunction
