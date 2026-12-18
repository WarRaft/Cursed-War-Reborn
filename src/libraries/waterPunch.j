constant integer waterPunch_SPELL_ID = 'A05C'
constant integer waterPunch_BASE_DAMAGE = 20
constant integer waterPunch_DAMAGE_PER_LEVEL = 20
constant integer waterPunch_BASE_HEAL = 20
constant integer waterPunch_HEAL_PER_LEVEL = 20
constant real waterPunch_SPEED = 30.
constant real waterPunch_DAMAGE_UNDEAD_COEF = 2
constant real waterPunch_PERIODIC = 0.03
constant real waterPunch_DISTANCE = 600.
constant real waterPunch_RANGE = 200.
constant string waterPunch_EFFECT_PATH = "Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveMissile.mdl"

function waterPunch_spellAllyFilter takes nothing returns boolean
    return allyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function waterPunch_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if spell.distance > 0 then
        set spell.x = polarX(spell.x , spell.speed , spell.angle)
        set spell.y = polarY(spell.y , spell.speed , spell.angle)
        set spell.distance = spell.distance - spell.speed
        call SetEffectX(spell.missle , spell.x)
        call SetEffectY(spell.missle , spell.y)

        set lj_unit = spell.caster
        set lj_group = spell.g
        set filter = Filter(function blizzard_spellFilter)
        call GroupEnumUnitsInRange(g, spell.x, spell.y, waterPunch_RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            if not IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                call dealSpellDamage(spell.caster , dummy , spell.damage)
            else
                call dealSpellDamage(spell.caster , dummy , spell.damage * waterPunch_DAMAGE_UNDEAD_COEF)
            endif
            call GroupAddUnit(spell.g, dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

        set filter = Filter(function waterPunch_spellAllyFilter)
        call GroupEnumUnitsInRange(g, spell.x, spell.y, waterPunch_RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call healUnit(spell.caster , dummy , spell.heal , false , false , true)

            call GroupAddUnit(spell.g, dummy)
            call GroupRemoveUnit(g, dummy)
        endloop

    else
        call spell.destroy()
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set ps = 0
    set spell = 0
endfunction

function waterPunch_actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, waterPunch_SPELL_ID)
    local Spell spell = Spell.make()

    set spell.caster = c
    set spell.g = CreateGroup()
    set spell.damage = waterPunch_BASE_DAMAGE + waterPunch_DAMAGE_PER_LEVEL * level
    set spell.heal = waterPunch_BASE_HEAL + waterPunch_HEAL_PER_LEVEL * level
    set spell.x = GetUnitX(c)
    set spell.y = GetUnitY(c)
    set spell.speed = waterPunch_SPEED
    set spell.angle = Angle(spell.x , spell.y , GetSpellTargetX() , GetSpellTargetY())
    set spell.time = 1.
    set spell.isExpired = false
    set spell.periodic = waterPunch_PERIODIC
    set spell.distance = waterPunch_DISTANCE
    set spell.missle = AddSpecialEffect(waterPunch_EFFECT_PATH, spell.x, spell.y)
    set spell.onLoopMethod = "waterPunch_onLoop"

    call SetEffectScale(spell.missle , 1.35)
    call SetEffectYaw(spell.missle , spell.angle)

    call periodicSpell.newWithStruct(spell)

endfunction

//===========================================================================
function waterPunch_conditions takes nothing returns boolean
    return GetSpellAbilityId() == waterPunch_SPELL_ID
endfunction

function waterPunch_init takes nothing returns nothing
    call addCastTrigger(function waterPunch_actions , function waterPunch_conditions)
endfunction
