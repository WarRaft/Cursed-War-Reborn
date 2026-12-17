constant integer waterPunch___SPELL_ID = 'A05C'
constant integer waterPunch___BASE_DAMAGE = 20
constant integer waterPunch___DAMAGE_PER_LEVEL = 20
constant integer waterPunch___BASE_HEAL = 20
constant integer waterPunch___HEAL_PER_LEVEL = 20
constant real waterPunch___SPEED = 30.
constant real waterPunch___DAMAGE_UNDEAD_COEF = 2
constant real waterPunch___PERIODIC = 0.03
constant real waterPunch___DISTANCE = 600.
constant real waterPunch___RANGE = 200.
constant string waterPunch___EFFECT_PATH = "Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveMissile.mdl"

function waterPunch___spellAllyFilter takes nothing returns boolean
    return allyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function waterPunch_onLoop takes nothing returns nothing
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
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], waterPunch___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            else
                call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell] * waterPunch___DAMAGE_UNDEAD_COEF)
            endif
            call GroupAddUnit(s__Spell_g[spell], dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

        set filter = Filter(function waterPunch___spellAllyFilter)
        call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], waterPunch___RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call healUnit(s__Spell_caster[spell] , dummy , s__Spell_heal[spell] , false , false , true)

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

function waterPunch___actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, waterPunch___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = c
    set s__Spell_g[spell] = CreateGroup()
    set s__Spell_damage[spell] = waterPunch___BASE_DAMAGE + waterPunch___DAMAGE_PER_LEVEL * level
    set s__Spell_heal[spell] = waterPunch___BASE_HEAL + waterPunch___HEAL_PER_LEVEL * level
    set s__Spell_x[spell] = GetUnitX(c)
    set s__Spell_y[spell] = GetUnitY(c)
    set s__Spell_speed[spell] = waterPunch___SPEED
    set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , GetSpellTargetX() , GetSpellTargetY())
    set s__Spell_time[spell] = 1.
    set s__Spell_isExpired[spell] = false
    set s__Spell_periodic[spell] = waterPunch___PERIODIC
    set s__Spell_distance[spell] = waterPunch___DISTANCE
    set s__Spell_missle[spell] = AddSpecialEffect(waterPunch___EFFECT_PATH, s__Spell_x[spell], s__Spell_y[spell])
    set s__Spell_onLoopMethod[spell] = "waterPunch_onLoop"

    call SetEffectScale(s__Spell_missle[spell] , 1.35)
    call SetEffectYaw(s__Spell_missle[spell] , s__Spell_angle[spell])

    call s__periodicSpell_newWithStruct(spell)

endfunction

//===========================================================================
function waterPunch___conditions takes nothing returns boolean
    return GetSpellAbilityId() == waterPunch___SPELL_ID
endfunction

function waterPunch___init takes nothing returns nothing
    call addCastTrigger(function waterPunch___actions , function waterPunch___conditions)
endfunction
