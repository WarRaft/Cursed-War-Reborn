constant real SUICIDE_SQUAD_RANGE = 175.

function enemyBuildingFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = UnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f) and IsUnitType(f, UNIT_TYPE_STRUCTURE)
    return result
endfunction

function suicidesquad__onDeathSuicideSquad takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local boolexpr filter = null
    local real x = GetUnitX(c)
    local real y = GetUnitY(c)

    set lj_unit = c
    set filter = Filter(function enemyLifeFilter)

    call instantEffect(SUICIDE_SQUAD_EFFECT_PATH , x , y , 2.5)
    call dealSpellDamageAround(c , SUICIDE_SQUAD_DAMAGE , false , "" , x , y , SUICIDE_SQUAD_RANGE , filter)
    call ShowUnit(c, false)
    call DestroyBoolExpr(filter)

    set lj_unit = c
    set filter = Filter(function enemyBuildingFilter)
    call dealSpellDamageAround(c , SUICIDE_SQUAD_DAMAGE / 2 , false , "" , x , y , SUICIDE_SQUAD_RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function suicidesquad__onDeathSuicideSquadConditions takes nothing returns boolean
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    return s__User_hasSuicideSquad(user) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO)
endfunction

function suicidesquad__init takes nothing returns nothing
    call addDeathTrigger(function suicidesquad__onDeathSuicideSquad , function suicidesquad__onDeathSuicideSquadConditions)
endfunction
