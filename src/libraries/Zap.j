constant integer Zap_SPELL_ID = 'A00D'
constant real Zap_STUN_TIME_PER_LEVEL = 0.5
constant real Zap_DAMAGE_PER_LEVEL = 30.
constant real Zap_BUILD_DAMAGE_COEF = 0.5
constant real Zap_RANGE = 350.
constant string Zap_EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"

function Zap_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, Zap_SPELL_ID)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real damage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), Zap_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Zap_EFFECT_PATH , dummy , "origin" , 1.)
        set damage = Zap_DAMAGE_PER_LEVEL * level

        if IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
            set damage = damage * Zap_BUILD_DAMAGE_COEF
        else
            call stunUnit(dummy , Zap_STUN_TIME_PER_LEVEL * level)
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

function Zap_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Zap_SPELL_ID
endfunction

function Zap_init takes nothing returns nothing
    call addCastTrigger(function Zap_actions , function Zap_conditions)
endfunction
