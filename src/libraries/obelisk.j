function s__obelisk_onCast takes integer this_, integer data returns nothing
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local integer spell = s__Spell_make()
    local integer ps = 0

    set s__Spell_eff[spell] = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]))
    call SetEffectScale(s__Spell_eff[spell] , s__obelisk_EFFECT_SCALE[this_])

    set s__Spell_name[spell] = s__obelisk_HASH_ID[this_]
    set s__Spell_dummy[spell] = CreateUnit(s__User_playerObj[s__spellData_user[data]], s__obelisk_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_damage[spell] = damage
    set s__Spell_range[spell] = s__obelisk_RANGE[this_]
    set s__Spell_summonId[spell] = s__obelisk_UNIT_SUMMON_ID[this_]
    set s__Spell_time[spell] = s__obelisk_DEFAULT_TIME[this_]
    set s__Spell_periodic[spell] = s__obelisk_PERIODIC[this_]
    set s__Spell_isExpired[spell] = true
    set s__Spell_tt[spell] = createCaptureTextTag(s__User_playerObj[s__spellData_user[data]] , s__Spell_time[spell] , sc__Vector2_getX(s__spellData_pointPos[data]) , sc__Vector2_getY(s__spellData_pointPos[data]))
    set s__Spell_onLoopMethod[spell] = "s__obelisk_onPeriodicActions"
    set s__Spell_onEndMethod[spell] = "s__obelisk_onEndActions"

    call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    call setTimedInvul(s__Spell_dummy[spell] , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(s__Spell_dummy[spell], "alternate")

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, s__spellData_caster[data] , s__obelisk_HASH_ID[this_])
endfunction

function s__obelisk_onEndActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call KillUnit(s__Spell_dummy[spell])
    call ShowUnit(s__Spell_dummy[spell], false)
    call ShowEffect(s__Spell_eff[spell] , false)
endfunction

real s__obelisk_UNIT_SUMMON_TIME = 15.
real s__obelisk_TIME_PER_UNIT = 1.
real s__obelisk_TIME_PER_HERO = 5.
string s__obelisk_DAMAGE_EFFECT_PATH = "Abilities\\Spells\\Other\\BreathOfFire\\BreathOfFireDamage.mdl"

function s__obelisk_onPeriodicActions takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if UnitAlive(s__Spell_dummy[spell]) then
        call summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , s__Spell_summonId[spell] , getRandomXInRange(GetUnitX(s__Spell_dummy[spell]) , s__Spell_range[spell]) , getRandomXInRange(GetUnitY(s__Spell_dummy[spell]) , s__Spell_range[spell]) , 270. , s__obelisk_UNIT_SUMMON_TIME)

        set lj_unit = s__Spell_caster[spell]
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(s__Spell_dummy[spell]), GetUnitY(s__Spell_dummy[spell]), s__Spell_range[spell], filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call timedEffectTarget(s__obelisk_DAMAGE_EFFECT_PATH , dummy , "origin" , 1. , 1.)
            call dealSpellDamage(s__Spell_caster[spell] , dummy , s__Spell_damage[spell])
            if not UnitAlive(dummy) then
                if IsUnitType(dummy, UNIT_TYPE_HERO) then
                    set s__Spell_time[spell] = s__Spell_time[spell] + s__obelisk_TIME_PER_HERO
                else
                    set s__Spell_time[spell] = s__Spell_time[spell] + s__obelisk_TIME_PER_UNIT
                endif
            endif

            call GroupRemoveUnit(g, dummy)
        endloop

        call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    else
        call s__periodicSpell_destroy(ps)
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

//Generated allocator of obelisk
function s__obelisk__allocate takes nothing returns integer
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
    set si__customSpell_type[this_] = 30

    set s__obelisk_BASE_DAMAGE[this_] = 10
    set s__obelisk_DAMAGE_PER_LEVEL[this_] = 5
    set s__obelisk_RANGE[this_] = 750.
    set s__obelisk_DEFAULT_TIME[this_] = 20.
    set s__obelisk_PERIODIC[this_] = 1.
    set s__obelisk_EFFECT_PATH[this_] = "Abilities\\Spells\\Other\\Andt\\Andt.mdl"
    set s__obelisk_EFFECT_SCALE[this_] = 1.25
    set s__obelisk_HASH_ID[this_] = "Obelisk"
    set s__obelisk_SUMMON_ID[this_] = 'uZ00'
    set s__obelisk_UNIT_SUMMON_ID[this_] = 'n00Y'
    set s__obelisk_INVUL_TIME[this_] = 10.
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__obelisk_make takes integer abilityId returns integer
    local integer obj = s__obelisk__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__obelisk_onInit takes nothing returns nothing
    call s__obelisk_make('AZ10')
endfunction

function sa__obelisk_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , s__spellData_level[data])
    local integer spell = s__Spell_make()
    local integer ps = 0
    set s__Spell_eff[spell] = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]))
    call SetEffectScale(s__Spell_eff[spell] , s__obelisk_EFFECT_SCALE[this_])
    set s__Spell_name[spell] = s__obelisk_HASH_ID[this_]
    set s__Spell_dummy[spell] = CreateUnit(s__User_playerObj[s__spellData_user[data]], s__obelisk_SUMMON_ID[this_], sc__Vector2_getX(s__spellData_pointPos[data]), sc__Vector2_getY(s__spellData_pointPos[data]), 270.)
    set s__Spell_caster[spell] = s__spellData_caster[data]
    set s__Spell_damage[spell] = damage
    set s__Spell_range[spell] = s__obelisk_RANGE[this_]
    set s__Spell_summonId[spell] = s__obelisk_UNIT_SUMMON_ID[this_]
    set s__Spell_time[spell] = s__obelisk_DEFAULT_TIME[this_]
    set s__Spell_periodic[spell] = s__obelisk_PERIODIC[this_]
    set s__Spell_isExpired[spell] = true
    set s__Spell_tt[spell] = createCaptureTextTag(s__User_playerObj[s__spellData_user[data]] , s__Spell_time[spell] , sc__Vector2_getX(s__spellData_pointPos[data]) , sc__Vector2_getY(s__spellData_pointPos[data]))
    set s__Spell_onLoopMethod[spell] = "s__obelisk_onPeriodicActions"
    set s__Spell_onEndMethod[spell] = "s__obelisk_onEndActions"
    call SetTextTagText(s__Spell_tt[spell], I2S(R2I(s__Spell_time[spell])), 0.03)
    call setTimedInvul(s__Spell_dummy[spell] , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(s__Spell_dummy[spell], "alternate")
    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, s__spellData_caster[data] , s__obelisk_HASH_ID[this_])
    return true
endfunction

//Generated method caller for obelisk.onCast
function sc__obelisk_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[30])
endfunction
