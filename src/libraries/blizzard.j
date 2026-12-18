constant integer blizzard_SPELL_ID = 'A02U'
constant integer blizzard_BASE_STUN_TIME = 1
constant integer blizzard_BASE_DAMAGE = 25
constant integer blizzard_STUN_TIME_PER_LEVEL = 1
constant integer blizzard_DAMAGE_PER_LEVEL = 25
constant real blizzard_SPEED = 20.
constant real blizzard_PERIODIC = 0.03
constant real blizzard_HERO_COEF = 0.25
constant real blizzard_DISTANCE = 650.
constant real blizzard_RANGE = 200.
constant string blizzard_EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl"
constant string FREEZE_EFFECT_PATH = "Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathTargetArt.mdl"

function freezeUnit takes unit target, real time returns nothing
    call stunUnitEx("STUN_SPELL" , FREEZE_EFFECT_PATH , "origin" , target , time)
endfunction

function blizzard_spellFilter takes nothing returns boolean
    return enemyLifeFilter() and not IsUnitInGroup(GetFilterUnit(), lj_group)
endfunction

function blizzard_onLoop takes nothing returns nothing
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
        call GroupEnumUnitsInRange(g, spell.x, spell.y, blizzard_RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            call dealSpellDamage(spell.caster , dummy , spell.damage)
            if not IsUnitType(dummy, UNIT_TYPE_HERO) then
                call freezeUnit(dummy , spell.stunTime)
            else
                call freezeUnit(dummy , spell.stunTime * blizzard_HERO_COEF)
            endif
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

function blizzard_actions takes nothing returns nothing
    local unit c = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(c, blizzard_SPELL_ID)
    local Spell spell = Spell.make()

    set spell.caster = c
    set spell.g = CreateGroup()
    set spell.damage = blizzard_BASE_DAMAGE + blizzard_DAMAGE_PER_LEVEL * level
    set spell.stunTime = blizzard_BASE_STUN_TIME + blizzard_STUN_TIME_PER_LEVEL * level
    set spell.x = GetUnitX(c)
    set spell.y = GetUnitY(c)
    set spell.speed = blizzard_SPEED
    set spell.angle = Angle(spell.x , spell.y , GetSpellTargetX() , GetSpellTargetY())
    set spell.time = 1.
    set spell.isExpired = false
    set spell.periodic = blizzard_PERIODIC
    set spell.distance = blizzard_DISTANCE
    set spell.missle = AddSpecialEffect(blizzard_EFFECT_PATH, spell.x, spell.y)
    set spell.onLoopMethod = "blizzard_onLoop"

    call SetEffectScale(spell.missle , 2.)
    call SetEffectYaw(spell.missle , spell.angle)

    call periodicSpell.newWithStruct(spell)

endfunction

//===========================================================================
function blizzard_conditions takes nothing returns boolean
    return GetSpellAbilityId() == blizzard_SPELL_ID
endfunction

function blizzard_init takes nothing returns nothing
    call addCastTrigger(function blizzard_actions , function blizzard_conditions)
endfunction
