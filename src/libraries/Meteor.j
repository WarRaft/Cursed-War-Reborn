constant integer Meteor__SPELL_ID = 'A03K'
constant real Meteor__STUN_TIME = 1.5
constant real Meteor__DAMAGE = 60.
constant real Meteor__RANGE = 200.
constant string Meteor__EFFECT_PATH = "Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl"
constant string Meteor__METEOR_PATH = "Units\\Demon\\Infernal\\InfernalBirth.mdl"
constant integer Meteor__UNIT_DEMON = 24
constant integer Meteor__X_DEMON = 25
constant integer Meteor__Y_DEMON = 26

function Meteor__damage takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), Meteor__UNIT_DEMON)
    local real sx = LoadReal(hash, GetHandleId(t), Meteor__X_DEMON)
    local real sy = LoadReal(hash, GetHandleId(t), Meteor__Y_DEMON)
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    local real ddamage = 0.

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)

    call GroupEnumUnitsInRange(g, sx, sy, Meteor__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(Meteor__EFFECT_PATH , dummy , "origin" , 1.)
        set ddamage = Meteor__DAMAGE

        if IsUnitType(dummy, UNIT_TYPE_HERO) then
            call stunUnit(dummy , Meteor__STUN_TIME / 2)
        else
            call stunUnit(dummy , Meteor__STUN_TIME)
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

function Meteor__actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local real sx = GetSpellTargetX()
    local real sy = GetSpellTargetY()
    local timer t = CreateTimer()

    call timedEffect(Meteor__METEOR_PATH , sx , sy , 1. , 1.)
    call SaveUnitHandle(hash, GetHandleId(t), Meteor__UNIT_DEMON, caster)
    call SaveReal(hash, GetHandleId(t), Meteor__X_DEMON, sx)
    call SaveReal(hash, GetHandleId(t), Meteor__Y_DEMON, sy)
    call TimerStart(t, 0.95, false, function Meteor__damage)
endfunction

function Meteor__conditions takes nothing returns boolean
    return GetSpellAbilityId() == Meteor__SPELL_ID
endfunction

function Meteor__init takes nothing returns nothing
    call addCastTrigger(function Meteor__actions , function Meteor__conditions)
endfunction
