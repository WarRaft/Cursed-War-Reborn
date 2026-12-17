constant integer Zap___SPELL_ID = 'A00D'
constant real Zap___STUN_TIME_PER_LEVEL = 0.5
constant real Zap___DAMAGE_PER_LEVEL = 30.
constant real Zap___BUILD_DAMAGE_COEF = 0.5
constant real Zap___RANGE = 350.
constant string Zap___EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function Zap___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, Zap___SPELL_ID)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real damage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Zap___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Zap___EFFECT_PATH , dummy , "origin" , 1.)
        set damage = Zap___DAMAGE_PER_LEVEL * level

        if IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set damage = damage * Zap___BUILD_DAMAGE_COEF
        else
            call stunUnit(dummy , Zap___STUN_TIME_PER_LEVEL * level)
        endif

        if s__User_hasSoloHero(user) and IsUnitType(dummy, UNIT_TYPE_SUMMONED) then
            set damage = 9999.
        endif

        call dealSpellDamage(caster , dummy , damage)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function Zap___conditions takes nothing returns boolean
    return GetSpellAbilityId() == Zap___SPELL_ID
endfunction

function Zap___init takes nothing returns nothing
    call addCastTrigger(function Zap___actions , function Zap___conditions)
endfunction
