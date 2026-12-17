constant integer vampAura__SPELL_ID = 'A04H'
constant string vampAura__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"
constant real vampAura__DRAIN_HP_BASE = .05
constant real vampAura__DRAIN_HP_PER_LEVEL = .1
constant real vampAura__SOLOHERO_BUFF = 1.75

function vampAuraOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), 'A04H')
    local boolean result = level > lj_int and isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getVampAuraBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function vampAuraOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getVampAuraBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, 'B00J') == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getVampAuraBuffOwner(target), 'A04H')
endfunction

function hasVampAuraBuff takes unit target returns boolean
    return getVampAuraBuffLevel(target) > 0
endfunction

function vampAura__onDamageActions takes nothing returns nothing
    local unit c = GetEventDamageSource()
    local unit buf = getVampAuraBuffOwner(c)
    local integer level = getVampAuraBuffLevel(c)
    local integer user = sc__User_get(getOwnerId(buf))
    local real heal = GetEventDamage() * ( vampAura__DRAIN_HP_BASE + vampAura__DRAIN_HP_PER_LEVEL * level )


    call instantEffectTarget(vampAura__EFFECT_PATH , c , "origin" , 1.)
    if s__User_hasSoloHero(user) then
        if GetUnitAbilityLevel(c, vampAura__SPELL_ID) > 0 then
            call healUnit(c , c , heal * vampAura__SOLOHERO_BUFF , false , false , true)
        else
            call healUnit(c , c , heal , false , false , true)
        endif
    else
        call healUnit(c , c , heal , false , false , true)
    endif


endfunction

function vampAura__onDamageConditions takes nothing returns boolean
    return hasVampAuraBuff(GetEventDamageSource()) or GetUnitAbilityLevel(GetEventDamageSource(), vampAura__SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetEventDamageSource(), UNIT_TYPE_MECHANICAL)
endfunction

function vampAura__conditions takes nothing returns boolean
    return GetLearnedSkill() == vampAura__SPELL_ID
endfunction

function vampAura__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function vampAura__onDamageActions , function vampAura__onDamageConditions)
endfunction
