constant integer garrison__GRADE_LEVEL = 3
constant integer garrison__SPELL_ID = 'A04K'
constant integer garrison__FIRST_UNIT_ID = 'h005'
constant integer garrison__SECOND_UNIT_ID = 'h00B'
constant real garrison__FIRST_COUNT = 3.
constant real garrison__SECOND_COUNT = 1.
constant real garrison__NEED_DAMAGE = 400.
constant integer garrison__GARRISON_KEY = 28

function garrison__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real ddamage = GetEventDamage()
    local real damage = LoadReal(hash, GetHandleId(caster), garrison__GARRISON_KEY) + ddamage
    local integer user = sc__User_get(getOwnerId(caster))
    local integer i = 0

    if damage >= garrison__NEED_DAMAGE then

        loop
            exitwhen i >= garrison__FIRST_COUNT

            call CreateUnit(s__User_playerObj[user], garrison__FIRST_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        set i = 0

        loop
            exitwhen i >= garrison__SECOND_COUNT

            call CreateUnit(s__User_playerObj[user], garrison__SECOND_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        call SaveReal(hash, GetHandleId(caster), garrison__GARRISON_KEY, damage - garrison__NEED_DAMAGE)
    else
        call SaveReal(hash, GetHandleId(caster), garrison__GARRISON_KEY, damage)
    endif

endfunction

function garrison__conditions takes nothing returns boolean
    return unitHasAbility(GetTriggerUnit() , garrison__SPELL_ID) and towerHasAbility(GetTriggerUnit() , garrison__GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function garrison__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function garrison__actions , function garrison__conditions)
endfunction
