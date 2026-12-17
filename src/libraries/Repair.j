constant integer Repair___SPELL_ID = 'A058'
constant real Repair___TIME = 25.
constant real Repair___PERIODIC = 1
constant real Repair___HEAL_PER_SECOND = 15.
constant string Repair___EFFECT_PATH = "units\\human\\Peasant\\Peasant.mdx"

function timedEffectReturn takes string path, real x, real y, real time, real scale returns effect
    local integer spellStruct = s__Spell_make()

    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_eff[spellStruct] = AddSpecialEffect(path, x, y)
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "libEffect_onEnd"
    call SetEffectScale(s__Spell_eff[spellStruct] , scale)

    call s__periodicSpell_newWithStruct(spellStruct)

    return s__Spell_eff[spellStruct]
endfunction

function Repair___time takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local real r = LoadReal(hash, GetHandleId(t), StringHash("r"))
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("u"))
    local effect e
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)


    if r > 0 then
        call healUnit(u , u , Repair___HEAL_PER_SECOND * Repair___PERIODIC , false , false , true)

        set x = GetUnitX(u) - 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e1"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u)
        set y = GetUnitY(u) - 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e2"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u)
        set y = GetUnitY(u) + 100
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e3"))
        // call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)

        set x = GetUnitX(u) + 100
        set y = GetUnitY(u)
        set e = LoadEffectHandle(hash, GetHandleId(t), StringHash("e4"))
        //call SetEffectAnimationByIndex( e, 6)
        call SetEffectX(e , x)
        call SetEffectY(e , y)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

    set r = r - Repair___PERIODIC
    call SaveReal(hash, GetHandleId(t), StringHash("r"), r)
endfunction

function Repair___repairActions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    local timer t = CreateTimer()
    local real r = 25
    local real x = GetUnitX(u)
    local real y = GetUnitY(u)
    local effect e
    local location loc1
    local location loc2

    call SaveReal(hash, GetHandleId(t), StringHash("r"), r)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("u"), u)

    set x = GetUnitX(u) - 100
    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e1"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u)
    set y = GetUnitY(u) - 100

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e2"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u)
    set y = GetUnitY(u) + 100

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e3"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    set x = GetUnitX(u) + 100
    set y = GetUnitY(u)

    call RemoveLocation(loc1)
    call RemoveLocation(loc2)

    set loc2 = GetUnitLoc(u)
    set loc1 = Location(x, y)

    set e = timedEffectReturn(Repair___EFFECT_PATH , x , y , Repair___TIME , 0.9)
    call SetEffectYaw(e , AngleBetweenPoints(loc1, loc2))
    //call SetEffectAnimationByIndex( e, 6)
    call SaveEffectHandle(hash, GetHandleId(t), StringHash("e4"), e)
    call SetEffectVertexColour(e , 20 , 20 , 20 , 140)

    call TimerStart(t, Repair___PERIODIC, true, function Repair___time)
endfunction

function Repair___repairConditions takes nothing returns boolean
    return GetSpellAbilityId() == Repair___SPELL_ID
endfunction

function Repair___init takes nothing returns nothing
    call addCastTrigger(function Repair___repairActions , function Repair___repairConditions)
endfunction
