constant integer blizzard___SPELL_ID = 'A02U'
constant integer blizzard___BASE_STUN_TIME = 1
constant integer blizzard___BASE_DAMAGE = 25
constant integer blizzard___STUN_TIME_PER_LEVEL = 1
constant integer blizzard___DAMAGE_PER_LEVEL = 25
constant real blizzard___SPEED = 20.
constant real blizzard___PERIODIC = 0.03
constant real blizzard___HERO_COEF = 0.25
constant real blizzard___DISTANCE = 650.
constant real blizzard___RANGE = 200.
constant string blizzard___EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl"
constant string FREEZE_EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathTargetArt.mdl"

function freezeUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , FREEZE_EFFECT_PATH , "origin" , target , time)
endfunction

function blizzard___spellFilter takes nothing returns boolean
    return enemyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function blizzard_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if s__Spell_distance[spell] > 0 then
        set s__Spell_x[spell] = polarX(s__Spell_x[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_y[spell] = polarY(s__Spell_y[spell] , s__Spell_speed[spell] , s__Spell_angle[spell])
        set s__Spell_distance[spell] = s__Spell_distance[spell] - s__Spell_speed[spell]
        call SetEffectX(s__Spell_missle[spell] , s__Spell_x[spell])
        call SetEffectY(s__Spell_missle[spell] , s__Spell_y[spell])

        set lj_unit = s__Spell_caster[spell]
        set lj_group = s__Spell_g[spell]
        set filter = Filter(function blizzard___spellFilter)
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], blizzard___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            if not IsUnitType(dummy, UNIT_TYPE_HERO) then
                call freezeUnit(dummy , s__Spell_stunTime[spell])
            else
                call freezeUnit(dummy , s__Spell_stunTime[spell] * blizzard___HERO_COEF)
            endif
            call GroupAddUnit(s__Spell_g[spell], dummy)
            call GroupRemoveUnit(g, dummy)
        endloop
    else
        call s__Spell_destroy(spell)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set ps = 0
    set spell = 0
endfunction

function blizzard___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, blizzard___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = c
    set s__Spell_g[spell] = CreateGroup()
    set s__Spell_damage[spell] = blizzard___BASE_DAMAGE + blizzard___DAMAGE_PER_LEVEL * level
    set s__Spell_stunTime[spell] = blizzard___BASE_STUN_TIME + blizzard___STUN_TIME_PER_LEVEL * level
    set s__Spell_x[spell] = GetUnitX(c)
    set s__Spell_y[spell] = GetUnitY(c)
    set s__Spell_speed[spell] = blizzard___SPEED
    set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , GetSpellTargetX() , GetSpellTargetY())
    set s__Spell_time[spell] = 1.
    set s__Spell_isExpired[spell] = false
    set s__Spell_periodic[spell] = blizzard___PERIODIC
    set s__Spell_distance[spell] = blizzard___DISTANCE
    set s__Spell_missle[spell] = AddSpecialEffect(blizzard___EFFECT_PATH, s__Spell_x[spell], s__Spell_y[spell])
    set s__Spell_onLoopMethod[spell] = "blizzard_onLoop"

    call SetEffectScale(s__Spell_missle[spell] , 2.)
    call SetEffectYaw(s__Spell_missle[spell] , s__Spell_angle[spell])

    call s__periodicSpell_newWithStruct(spell)

endfunction

//===========================================================================
function blizzard___conditions takes nothing returns boolean
    return GetSpellAbilityId() == blizzard___SPELL_ID
endfunction

function blizzard___init takes nothing returns nothing
    call addCastTrigger(function blizzard___actions , function blizzard___conditions)
endfunction
