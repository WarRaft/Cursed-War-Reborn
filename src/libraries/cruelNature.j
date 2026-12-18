constant integer cruelNature_SPELL_ID = 'AZ12'
constant real cruelNature_RANGE = 900
constant integer cruelNature_GRADE_LEVEL = 4
constant real cruelNature_DAMAGE = 2000.
constant string cruelNature_EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
constant string cruelNature_NAME = "cruelNature"

function cruelNature_onDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetKillingUnit() , cruelNature_NAME)

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = GetKillingUnit()
        set s__Spell_count[spell] = 0
        call s__Spell_toUnit(spell, s__Spell_caster[spell] , cruelNature_NAME)
    endif

    set s__Spell_count[spell] = s__Spell_count[spell] + 1
endfunction

function cruelNature_onTowerDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , cruelNature_NAME)
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    if spell > 0 and s__Spell_count[spell] > 0 then
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), cruelNature_RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null or s__Spell_count[spell] <= 0

            call dealSpellDamage(caster , dummy , cruelNature_DAMAGE)
            call timedEffect(cruelNature_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 2. , 1.)

            set s__Spell_count[spell] = s__Spell_count[spell] - 1
            call GroupRemoveUnit(g, dummy)
        endloop
    endif

    call s__Spell_deleteStructWithUnit(spell, caster , cruelNature_NAME)
    call s__Spell_destroy(spell)

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cruelNature_onDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), cruelNature_SPELL_ID) > 0 and UnitAlive(GetKillingUnit())
endfunction

function cruelNature_onTowerDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cruelNature_SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , cruelNature_GRADE_LEVEL)
endfunction

function cruelNature_init takes nothing returns nothing
    call addDeathTrigger(function cruelNature_onDeathActions , function cruelNature_onDeathConds)
    call addDeathTrigger(function cruelNature_onTowerDeathActions , function cruelNature_onTowerDeathConds)
endfunction 
