function addUnitHealth takes unit target, real health returns nothing
    call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + health)
endfunction

function addUnitMana takes unit target, real mana returns nothing
    call SetUnitState(target, UNIT_STATE_MANA, GetUnitState(target, UNIT_STATE_MANA) + mana)
endfunction

function allyAliveFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = UnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit
    return result
endfunction

function allyAliveOrganicFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and isUnitAlly(lj_casterUnit , f) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function allyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not UnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction

function allyLifeFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and isUnitAlly(lj_unit , f) and f != lj_unit
    return result
endfunction

function allyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and isUnitAlly(lj_casterUnit , f)
    return result
endfunction

function allySummonFilter takes nothing returns boolean
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and UnitAlive(GetFilterUnit()) and isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function allyUnitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function anyDeadOrganicNoHeroFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and not UnitAlive(f) and f != lj_unit and not IsUnitType(f, UNIT_TYPE_HERO) and not IsUnitType(f, UNIT_TYPE_SUMMONED)
    return result
endfunction

function enemyAliveOrganicFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and not isUnitAlly(lj_casterUnit , f) and not IsUnitType(f, UNIT_TYPE_MECHANICAL)
    return result
endfunction 

function enemyFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = UnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f)
    return result
endfunction

function enemyJustUnitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function enemyLifeFilter takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f) and not isUnitAlly(lj_unit , f) and f != lj_unit and not isUnitInvul(f)
    return result
endfunction

function getEliteUnitPrice takes integer unitId returns integer
    return LoadInteger(hash, unitId, StringHash("ElitePrice"))
endfunction

function getUnitHealth takes unit target returns real
    return GetUnitState(target, UNIT_STATE_LIFE)
endfunction

function getUnitHealthPercent takes unit target returns real
    return GetUnitState(target, UNIT_STATE_LIFE) / GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function getUnitMana takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MANA)
endfunction

function getUnitManaPercent takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MANA) / GetUnitState(target, UNIT_STATE_MAX_MANA)
endfunction

function getUnitMaxHealth takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MAX_LIFE)
endfunction

function getUnitMaxMana takes unit target returns real
    return GetUnitState(target, UNIT_STATE_MAX_MANA)
endfunction

function healUnitAround takes unit caster, real value, boolean isPercent, string effectPath, real x, real y, real range, boolexpr filter returns nothing
    local group g = CreateGroup()
    local unit dummy

    call GroupEnumUnitsInRange(g, x, y, range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call healUnit(caster , dummy , value , isPercent , false , true)
        call instantEffectTarget(effectPath , dummy , "origin" , 1.)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function onHexEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , GetUnitY(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , 1.)
    call UnitApplySilence(s__Spell_target[s__periodicSpell_spellStruct[spell]] , false)
    call UnitDisableAttack(s__Spell_target[s__periodicSpell_spellStruct[spell]])
    call SetUnitModel(s__Spell_target[s__periodicSpell_spellStruct[spell]] , GetUnitBaseModel(s__Spell_target[s__periodicSpell_spellStruct[spell]]) , true)
endfunction

function hexUnit takes unit target, real time returns nothing
    local integer spellStruct = s__Spell_make()

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(target) , GetUnitY(target) , 1.)
    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "onHexEnd"

    call SetUnitModel(target , "units\\critters\\Frog\\Frog.mdl" , true)
    call UnitApplySilence(target , true)
    call UnitEnableAttack(target)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function isUnitAlive takes unit target returns boolean
    return UnitAlive(target)
endfunction

function isUnitAlly takes unit caster, unit target returns boolean
    return isAlly(GetOwningPlayer(caster) , GetOwningPlayer(target))
endfunction

function isUnitBuilding takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_STRUCTURE)
endfunction

function isUnitElite takes integer unitId returns boolean
    return LoadInteger(hash, unitId, StringHash("ElitePrice")) > 0
endfunction

function isUnitHero takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_HERO)
endfunction

function isUnitInvul takes unit caster returns boolean
    return GetUnitAbilityLevel(caster, 'Avul') > 0
endfunction

function isUnitJustUnit takes unit target returns boolean
    return not IsUnitType(target, UNIT_TYPE_SUMMONED) and not IsUnitType(target, UNIT_TYPE_STRUCTURE) and not IsUnitType(target, UNIT_TYPE_HERO)
endfunction

function isUnitMechanical takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_MECHANICAL)
endfunction

function isUnitSummon takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_SUMMONED)
endfunction

function isUnitUndead takes unit target returns boolean
    return IsUnitType(target, UNIT_TYPE_UNDEAD)
endfunction

function reviveUnit takes unit target, string effectPath returns unit
    set bj_lastCreatedUnit = CreateUnit(GetOwningPlayer(target), GetUnitTypeId(target), GetUnitX(target), GetUnitY(target), GetUnitFacing(target))
    call timedEffect(effectPath , GetUnitX(bj_lastCreatedUnit) , GetUnitY(bj_lastCreatedUnit) , 5. , 1.)
    call ShowUnit(target, false)
    return bj_lastCreatedUnit
endfunction

string s__electroShield_EFFECT_PATH = "Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl"

function anyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f)
    return result
endfunction

// import "heroes/farseer/electroBarrier.vj"
function s__electroShield_onLoopActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[spell]))
    local boolexpr filter = null

    if s__User_hasSoloHero(user) then
        set lj_unit = s__Spell_caster[spell]
        set filter = Filter(function enemyLifeFilter)
    else
        set filter = Filter(function anyLifeFilterWithCaster)
    endif

    if s__Spell_target[spell] != null and not UnitAlive(s__Spell_target[spell]) then
        set s__Spell_vector[spell] = s__Vector2_makeFromPoint(sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]))
        set s__Spell_target[spell] = null
        call DestroyEffect(s__Spell_eff[spell])
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif

    call dealSpellDamageAround(s__Spell_caster[spell] , s__Spell_damage[spell] , false , s__electroShield_EFFECT_PATH , sc__Vector2_getX(s__Spell_vector[spell]) , sc__Vector2_getY(s__Spell_vector[spell]) , s__Spell_range[spell] , filter)

    call DestroyBoolExpr(filter)

endfunction

function onTimedInvulEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call SetUnitInvulnerable(s__Spell_target[s__periodicSpell_spellStruct[spell]], false)
endfunction

function setTimedInvul takes unit target, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_eff[spellStruct] = AddSpecialEffectTarget("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl", target, "origin")
    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_onEndMethod[spellStruct] = "onTimedInvulEnd"

    call SetUnitInvulnerable(target, true)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function setUnitHealth takes unit target, real health returns nothing
    call SetUnitState(target, UNIT_STATE_LIFE, health)
endfunction

function setUnitMana takes unit target, real mana returns nothing
    call SetUnitState(target, UNIT_STATE_MANA, mana)
endfunction

function unitFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitInvul(GetFilterUnit())
endfunction

function unitHasAbility takes unit u, integer id returns boolean
    return GetUnitAbilityLevel(u, id) > 0
endfunction

//Generated allocator of electroShield
function s__electroShield__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 29

    set s__electroShield_BASE_DAMAGE[this_] = 0.15
    set s__electroShield_DAMAGE_PER_LEVEL[this_] = 0.15
    set s__electroShield_RANGE[this_] = 150.
    set s__electroShield_TIME[this_] = 40.
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__electroShield_make takes integer abilityId returns integer
    local integer obj = s__electroShield__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__electroShield_onInit takes nothing returns nothing
    call s__electroShield_make('A00P')
endfunction

function sa__electroShield_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local integer spell = s__Spell_make()
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_target[spell] = s__spellData_target[data]
    set s__Spell_damage[spell] = s__electroShield_BASE_DAMAGE[this_] + s__electroShield_DAMAGE_PER_LEVEL[this_] * s__spellData_level[data]
    set s__Spell_range[spell] = s__electroShield_RANGE[this_]
    set s__Spell_isDispersible[spell] = true
    set s__Spell_time[spell] = s__electroShield_TIME[this_]
    set s__Spell_periodic[spell] = .03
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "s__electroShield_onLoopActions"
    if s__Spell_target[spell] != null then
        if IsUnitType(s__Spell_target[spell], UNIT_TYPE_HERO) then
            set s__Spell_time[spell] = s__Spell_time[spell] * 0.5
        endif
        set s__Spell_vector[spell] = s__spellData_targetPos[data]
        set s__Spell_eff[spell] = AddSpecialEffectTarget(s__electroShield_GENERATOR_EFF_PATH, s__Spell_target[spell], "origin")
    else
        set s__Spell_vector[spell] = s__spellData_pointPos[data]
        set s__Spell_eff[spell] = AddSpecialEffect(s__electroShield_GENERATOR_EFF_PATH, sc__Vector2_getX(s__Spell_vector[spell]), sc__Vector2_getY(s__Spell_vector[spell]))
    endif
    call s__periodicSpell_newWithStruct(spell)
    return true
endfunction

//Generated method caller for electroShield.onCast
function sc__electroShield_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[29])
endfunction
