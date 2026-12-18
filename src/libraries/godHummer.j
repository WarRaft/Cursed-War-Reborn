constant integer godHummer_ITEM_ID = 'I003'
constant real godHummer_HEAL_COEF = 1.5
constant real godHummer_DAMAGE_COEF = .5
constant real godHummer_DAMAGE_RANGE = 150.
constant real godHummer_UNDEAD_DAMAGE_COEF = 1.25

function godHummer_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local boolexpr filter

    if isUnitAlly(caster , target) then
        call BlzSetEventDamage(0.)
        call healUnit(caster , target , damage * godHummer_HEAL_COEF , false , false , true)
    else
        set filter = Filter(function enemyLifeFilter)
        if IsUnitType(target, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , target , damage * godHummer_UNDEAD_DAMAGE_COEF - damage)
        endif
        call dealSpellDamageAround(caster , damage * godHummer_DAMAGE_COEF , false , "" , GetUnitX(target) , GetUnitY(target) , godHummer_DAMAGE_RANGE , filter)
    endif

    call DestroyBoolExpr(filter)

endfunction

function godHummer_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), godHummer_ITEM_ID)
endfunction

function godHummer_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHummer_actions , function godHummer_conditions)
endfunction
