constant integer tumblestone__SPELL_ID = 'A03E'
constant integer tumblestone__SUMMON_ID = 'u004'
constant integer tumblestone__BUFFED_SUMMON_ID = 'n00K'
constant integer tumblestone__BUILD_ID = 'u00A'
constant real tumblestone__TIME = 20.
constant real tumblestone__SUMMON_TIME = 45.
constant real tumblestone__RANGE = 750.
constant real tumblestone__PERIODIC = 2.
constant integer tumblestone__BASE_DEAD_SPAWN_LIMIT = 3
constant integer tumblestone__DEAD_SPAWN_LIMIT_PER_LEVEL = 1
constant integer tumblestone__SKELETON_SPAWN_LIMIT_PER_LEVEL = 1
constant string tumblestone__SUMMON_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string tumblestone__EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function tumblestone_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[spell]))
    local boolexpr filter = null
    local unit dummy = null
    local group g = null
    local integer summonId = tumblestone__SUMMON_ID

    local integer deadSpawnedCount = 0
    local integer skeletonSpawnCount = 0
    local integer deadSpawnedLimit = tumblestone__BASE_DEAD_SPAWN_LIMIT + tumblestone__DEAD_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]
    local integer skeletonSpawnLimit = tumblestone__SKELETON_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]

    if s__User_hasSoloHero(user) then
        set summonId = tumblestone__BUFFED_SUMMON_ID
    endif

    if not UnitAlive(s__Spell_dummy[spell]) then
        call s__periodicSpell_destroy(ps)
        return
    endif

    set g = CreateGroup()
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], tumblestone__RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set deadSpawnedCount = deadSpawnedCount + 1

        set lj_unit = summonUnit(s__User_playerObj[user] , summonId , GetUnitX(dummy) , GetUnitY(dummy) , 270. , tumblestone__SUMMON_TIME)

        call SetUnitAnimation(lj_unit, "birth")
        call instantEffect(tumblestone__SUMMON_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 1.)
        call instantEffectTarget(tumblestone__EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

        call ShowUnit(dummy, false)
        call GroupRemoveUnit(g, dummy)
        if deadSpawnedCount >= deadSpawnedLimit then
            call GroupClear(g)
        endif
    endloop

    if deadSpawnedCount == 0 then
        loop
            exitwhen skeletonSpawnCount == skeletonSpawnLimit

            set lj_unit = summonUnit(s__User_playerObj[user] , summonId , getRandomXInRange(s__Spell_x[spell] , tumblestone__RANGE) , getRandomXInRange(s__Spell_y[spell] , tumblestone__RANGE) , 270. , tumblestone__SUMMON_TIME)
            call SetUnitAnimation(lj_unit, "birth")
            call instantEffect(tumblestone__SUMMON_EFFECT_PATH , GetUnitX(lj_unit) , GetUnitY(lj_unit) , 1.)
            call instantEffectTarget(tumblestone__EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

            set skeletonSpawnCount = skeletonSpawnCount + 1
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
endfunction

function tumblestone__actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Tumblestone"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], tumblestone__SPELL_ID)
    set s__Spell_x[spell] = GetSpellTargetX()
    set s__Spell_y[spell] = GetSpellTargetY()
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , tumblestone__BUILD_ID , s__Spell_x[spell] , s__Spell_y[spell] , 270. , tumblestone__TIME)
    set s__Spell_periodic[spell] = tumblestone__PERIODIC
    set s__Spell_time[spell] = tumblestone__TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "tumblestone_onLoop"
    call SetUnitAnimation(s__Spell_dummy[spell], "stand,work")

    call s__periodicSpell_newWithStruct(spell)
endfunction

function tumblestone__conditions takes nothing returns boolean
    return GetSpellAbilityId() == tumblestone__SPELL_ID
endfunction

function tumblestone__init takes nothing returns nothing
    call addCastTrigger(function tumblestone__actions , function tumblestone__conditions)
endfunction
