constant integer inferno_SPELL_ID = 'A036'
constant real inferno_PERIODIC = 0.03
constant real inferno_BASE_DAMAGE = 0.1
constant real inferno_DAMAGE_PER_ITERATION = 0.01
constant real inferno_DAMAGE_PER_LEVEL = 0.1
constant real inferno_TIME = 10.
constant string inferno_EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilMissile.mdl"
constant string inferno_EFFECT_END_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"

function inferno_onEnd takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    call instantEffectTarget(inferno_EFFECT_END_PATH , spell.target , "origin" , 1.)

    set ps = 0
    set spell = 0
endfunction

function inferno_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    call dealSpellDamage(spell.caster , spell.target , spell.damage)
    set spell.damage = spell.damage + inferno_DAMAGE_PER_ITERATION

    if not UnitAlive(spell.target) then
        call ps.destroy()
    endif

    set ps = 0
    set spell = 0
endfunction

function inferno_spellActions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "Inferno"
    set spell.caster = GetTriggerUnit()
    set spell.target = GetSpellTargetUnit()
    set spell.eff = AddSpecialEffectTarget(inferno_EFFECT_PATH, spell.target, "overhead")
    set spell.isExpired = true
    set spell.damage = inferno_BASE_DAMAGE + GetHeroLevel(spell.caster) * inferno_DAMAGE_PER_LEVEL
    set spell.time = inferno_TIME
    set spell.periodic = inferno_PERIODIC
    set spell.isDispersible = true
    set spell.onLoopMethod = "inferno_onLoop"
    set spell.onEndMethod = "inferno_onEnd"

    call periodicSpell.newWithStruct(spell)

    set spell = 0
endfunction

function inferno_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == inferno_SPELL_ID
endfunction

function inferno_init takes nothing returns nothing
    call addCastTrigger(function inferno_spellActions , function inferno_spellConditions)
endfunction
