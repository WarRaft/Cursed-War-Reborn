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
    local periodicSpell spell = periodicSpell.structFromTimer(bj_timer)

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(spell.spellStruct.target) , GetUnitY(spell.spellStruct.target) , 1.)
    call UnitApplySilence(spell.spellStruct.target , false)
    call UnitDisableAttack(spell.spellStruct.target)
    call SetUnitModel(spell.spellStruct.target , GetUnitBaseModel(spell.spellStruct.target) , true)
endfunction

function hexUnit takes unit target, real time returns nothing
    local Spell spellStruct = Spell.make()

    call instantEffect("Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl" , GetUnitX(target) , GetUnitY(target) , 1.)
    set spellStruct.target = target
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.isExpired = true
    set spellStruct.onEndMethod = "onHexEnd"

    call SetUnitModel(target , "units\\critters\\Frog\\Frog.mdl" , true)
    call UnitApplySilence(target , true)
    call UnitEnableAttack(target)

    call periodicSpell.newWithStruct(spellStruct)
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

function anyLifeFilterWithCaster takes nothing returns boolean
    local unit f = GetFilterUnit()
    local boolean result = not IsUnitType(f, UNIT_TYPE_STRUCTURE) and UnitAlive(f)
    return result
endfunction

function onTimedInvulEnd takes nothing returns nothing
    local periodicSpell spell = periodicSpell.structFromTimer(bj_timer)
    call SetUnitInvulnerable(spell.spellStruct.target, false)
endfunction

function setTimedInvul takes unit target, real time returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.eff = AddSpecialEffectTarget("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl", target, "origin")
    set spellStruct.target = target
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.isExpired = true
    set spellStruct.onEndMethod = "onTimedInvulEnd"

    call SetUnitInvulnerable(target, true)

    call periodicSpell.newWithStruct(spellStruct)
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
