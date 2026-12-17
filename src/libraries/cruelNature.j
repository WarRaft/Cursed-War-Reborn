constant integer cruelNature__SPELL_ID = 'AZ12'
constant real cruelNature__RANGE = 900
constant integer cruelNature__GRADE_LEVEL = 4
constant real cruelNature__DAMAGE = 2000.
constant string cruelNature__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
constant string cruelNature__NAME = "cruelNature"

function cruelNature__onDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetKillingUnit() , cruelNature__NAME)

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = GetKillingUnit()
        set s__Spell_count[spell] = 0
        call s__Spell_toUnit(spell, s__Spell_caster[spell] , cruelNature__NAME)
    endif

    set s__Spell_count[spell] = s__Spell_count[spell] + 1
endfunction

function cruelNature__onTowerDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , cruelNature__NAME)
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    if spell > 0 and s__Spell_count[spell] > 0 then
        set lj_unit = caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), cruelNature__RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null or s__Spell_count[spell] <= 0

            call dealSpellDamage(caster , dummy , cruelNature__DAMAGE)
            call timedEffect(cruelNature__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 2. , 1.)

            set s__Spell_count[spell] = s__Spell_count[spell] - 1
            call GroupRemoveUnit(g, dummy)
        endloop
    endif

    call s__Spell_deleteStructWithUnit(spell, caster , cruelNature__NAME)
    call s__Spell_destroy(spell)

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cruelNature__onDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), cruelNature__SPELL_ID) > 0 and UnitAlive(GetKillingUnit())
endfunction

function cruelNature__onTowerDeathConds takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), cruelNature__SPELL_ID) > 0 and towerHasAbility(GetTriggerUnit() , cruelNature__GRADE_LEVEL)
endfunction

function cruelNature__init takes nothing returns nothing
    call addDeathTrigger(function cruelNature__onDeathActions , function cruelNature__onDeathConds)
    call addDeathTrigger(function cruelNature__onTowerDeathActions , function cruelNature__onTowerDeathConds)
endfunction 
