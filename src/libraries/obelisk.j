function s__obelisk_onCast takes integer this_, spellData data returns nothing
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , data.level)
    local Spell spell = Spell.make()
    local periodicSpell ps = 0

    set spell.eff = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], data.pointPos.getX(), data.pointPos.getY())
    call SetEffectScale(spell.eff , s__obelisk_EFFECT_SCALE[this_])

    set spell.name = s__obelisk_HASH_ID[this_]
    set spell.dummy = CreateUnit(data.user.playerObj, s__obelisk_SUMMON_ID[this_], data.pointPos.getX(), data.pointPos.getY(), 270.)
    set spell.caster = data.caster
    set spell.damage = damage
    set spell.range = s__obelisk_RANGE[this_]
    set spell.summonId = s__obelisk_UNIT_SUMMON_ID[this_]
    set spell.time = s__obelisk_DEFAULT_TIME[this_]
    set spell.periodic = s__obelisk_PERIODIC[this_]
    set spell.isExpired = true
    set spell.tt = createCaptureTextTag(data.user.playerObj , spell.time , data.pointPos.getX() , data.pointPos.getY())
    set spell.onLoopMethod = "s__obelisk_onPeriodicActions"
    set spell.onEndMethod = "s__obelisk_onEndActions"

    call SetTextTagText(spell.tt, I2S(R2I(spell.time)), 0.03)
    call setTimedInvul(spell.dummy , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(spell.dummy, "alternate")

    set ps = periodicSpell.newWithStruct(spell)
    call ps.toUnit(data.caster, s__obelisk_HASH_ID[this_])
endfunction

function s__obelisk_onEndActions takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    call KillUnit(spell.dummy)
    call ShowUnit(spell.dummy, false)
    call ShowEffect(spell.eff , false)
endfunction

real s__obelisk_UNIT_SUMMON_TIME = 15.
real s__obelisk_TIME_PER_UNIT = 1.
real s__obelisk_TIME_PER_HERO = 5.
string s__obelisk_DAMAGE_EFFECT_PATH = "Abilities\\Spells\\Other\\BreathOfFire\\BreathOfFireDamage.mdl"

function s__obelisk_onPeriodicActions takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy = null

    if UnitAlive(spell.dummy) then
        call summonUnit(GetOwningPlayer(spell.caster) , spell.summonId , getRandomXInRange(GetUnitX(spell.dummy) , spell.range) , getRandomXInRange(GetUnitY(spell.dummy) , spell.range) , 270. , s__obelisk_UNIT_SUMMON_TIME)

        set lj_unit = spell.caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, GetUnitX(spell.dummy), GetUnitY(spell.dummy), spell.range, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            call timedEffectTarget(s__obelisk_DAMAGE_EFFECT_PATH , dummy , "origin" , 1. , 1.)
            call dealSpellDamage(spell.caster , dummy , spell.damage)
            if not UnitAlive(dummy) then
                if IsUnitType(dummy, UNIT_TYPE_HERO) then
                    set spell.time = spell.time + s__obelisk_TIME_PER_HERO
                else
                    set spell.time = spell.time + s__obelisk_TIME_PER_UNIT
                endif
            endif

            call GroupRemoveUnit(g, dummy)
        endloop

        call SetTextTagText(spell.tt, I2S(R2I(spell.time)), 0.03)
    else
        call ps.destroy()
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
    local spellData data = f__arg_integer1
    local real damage = s__holyBolt_getValue(this_, s__obelisk_BASE_DAMAGE[this_] , s__obelisk_DAMAGE_PER_LEVEL[this_] , data.level)
    local Spell spell = Spell.make()
    local periodicSpell ps = 0
    set spell.eff = AddSpecialEffect(s__obelisk_EFFECT_PATH[this_], data.pointPos.getX(), data.pointPos.getY())
    call SetEffectScale(spell.eff , s__obelisk_EFFECT_SCALE[this_])
    set spell.name = s__obelisk_HASH_ID[this_]
    set spell.dummy = CreateUnit(data.user.playerObj, s__obelisk_SUMMON_ID[this_], data.pointPos.getX(), data.pointPos.getY(), 270.)
    set spell.caster = data.caster
    set spell.damage = damage
    set spell.range = s__obelisk_RANGE[this_]
    set spell.summonId = s__obelisk_UNIT_SUMMON_ID[this_]
    set spell.time = s__obelisk_DEFAULT_TIME[this_]
    set spell.periodic = s__obelisk_PERIODIC[this_]
    set spell.isExpired = true
    set spell.tt = createCaptureTextTag(data.user.playerObj , spell.time , data.pointPos.getX() , data.pointPos.getY())
    set spell.onLoopMethod = "s__obelisk_onPeriodicActions"
    set spell.onEndMethod = "s__obelisk_onEndActions"
    call SetTextTagText(spell.tt, I2S(R2I(spell.time)), 0.03)
    call setTimedInvul(spell.dummy , s__obelisk_INVUL_TIME[this_])
    call SetUnitAnimation(spell.dummy, "alternate")
    set ps = periodicSpell.newWithStruct(spell)
    call ps.toUnit(data.caster, s__obelisk_HASH_ID[this_])
    return true
endfunction

//Generated method caller for obelisk.onCast
function sc__obelisk_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[30])
endfunction
