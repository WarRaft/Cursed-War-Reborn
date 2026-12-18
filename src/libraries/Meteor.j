constant integer Meteor_SPELL_ID = 'A03K'
constant real Meteor_STUN_TIME = 1.5
constant real Meteor_DAMAGE = 60.
constant real Meteor_RANGE = 200.
constant string Meteor_EFFECT_PATH = "Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl"
constant string Meteor_METEOR_PATH = "Units\\Demon\\Infernal\\InfernalBirth.mdl"
constant integer Meteor_UNIT_DEMON = 24
constant integer Meteor_X_DEMON = 25
constant integer Meteor_Y_DEMON = 26

function Meteor_damage takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Meteor_UNIT_DEMON)
    local real sx = LoadReal(hash, GetHandleId(t), Meteor_X_DEMON)
    local real sy = LoadReal(hash, GetHandleId(t), Meteor_Y_DEMON)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real ddamage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call GroupEnumUnitsInRange(g, sx, sy, Meteor_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Meteor_EFFECT_PATH , dummy , "origin" , 1.)
        set ddamage = Meteor_DAMAGE

        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Meteor_STUN_TIME / 2)
        else
            call stunUnit(dummy , Meteor_STUN_TIME)
        endif


        call dealSpellDamage(caster , dummy , ddamage)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)

endfunction

function Meteor_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real sx = GetSpellTargetX()
    local real sy = GetSpellTargetY()
    local timer t = CreateTimer()

    call timedEffect(Meteor_METEOR_PATH , sx , sy , 1. , 1.)
    call SaveUnitHandle(hash, GetHandleId(t), Meteor_UNIT_DEMON, caster)
    call SaveReal(hash, GetHandleId(t), Meteor_X_DEMON, sx)
    call SaveReal(hash, GetHandleId(t), Meteor_Y_DEMON, sy)
    call TimerStart(t, 0.95, false, function Meteor_damage)
endfunction

function Meteor_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Meteor_SPELL_ID
endfunction

function Meteor_init takes nothing returns nothing
    call addCastTrigger(function Meteor_actions , function Meteor_conditions)
endfunction
