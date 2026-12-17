constant integer godHummer__ITEM_ID = 'I003'
constant real godHummer__HEAL_COEF = 1.5
constant real godHummer__DAMAGE_COEF = .5
constant real godHummer__DAMAGE_RANGE = 150.
constant real godHummer__UNDEAD_DAMAGE_COEF = 1.25

function godHummer__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local boolexpr filter

    if isUnitAlly(caster , target) then
        call BlzSetEventDamage(0.)
        call healUnit(caster , target , damage * godHummer__HEAL_COEF , false , false , true)
    else
        set filter = Filter(function enemyLifeFilter)
        if IsUnitType(target, UNIT_TYPE_UNDEAD) then
            call dealSpellDamage(caster , target , damage * godHummer__UNDEAD_DAMAGE_COEF - damage)
        endif
        call dealSpellDamageAround(caster , damage * godHummer__DAMAGE_COEF , false , "" , GetUnitX(target) , GetUnitY(target) , godHummer__DAMAGE_RANGE , filter)
    endif

    call DestroyBoolExpr(filter)

endfunction

function godHummer__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), godHummer__ITEM_ID)
endfunction

function godHummer__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHummer__actions , function godHummer__conditions)
endfunction
