constant integer garrison_GRADE_LEVEL = 3
constant integer garrison_SPELL_ID = 'A04K'
constant integer garrison_FIRST_UNIT_ID = 'h005'
constant integer garrison_SECOND_UNIT_ID = 'h00B'
constant real garrison_FIRST_COUNT = 3.
constant real garrison_SECOND_COUNT = 1.
constant real garrison_NEED_DAMAGE = 400.
constant integer garrison_GARRISON_KEY = 28

function garrison_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local real ddamage = GetEventDamage()
    local real damage = LoadReal(hash, GetHandleId(caster), garrison_GARRISON_KEY) + ddamage
    local integer user = sc__User_get(getOwnerId(caster))
    local integer i = 0

    if damage >= garrison_NEED_DAMAGE then

        loop
            exitwhen i >= garrison_FIRST_COUNT

            call CreateUnit(s__User_playerObj[user], garrison_FIRST_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        set i = 0

        loop
            exitwhen i >= garrison_SECOND_COUNT

            call CreateUnit(s__User_playerObj[user], garrison_SECOND_UNIT_ID, x, y, 270)

            set i = i + 1
        endloop

        call SaveReal(hash, GetHandleId(caster), garrison_GARRISON_KEY, damage - garrison_NEED_DAMAGE)
    else
        call SaveReal(hash, GetHandleId(caster), garrison_GARRISON_KEY, damage)
    endif

endfunction

function garrison_conditions takes nothing returns boolean
    return unitHasAbility(GetTriggerUnit() , garrison_SPELL_ID) and towerHasAbility(GetTriggerUnit() , garrison_GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function garrison_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function garrison_actions , function garrison_conditions)
endfunction
