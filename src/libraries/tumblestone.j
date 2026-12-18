constant integer tumblestone_SPELL_ID = 'A03E'
constant integer tumblestone_SUMMON_ID = 'u004'
constant integer tumblestone_BUFFED_SUMMON_ID = 'n00K'
constant integer tumblestone_BUILD_ID = 'u00A'
constant real tumblestone_TIME = 20.
constant real tumblestone_SUMMON_TIME = 45.
constant real tumblestone_RANGE = 750.
constant real tumblestone_PERIODIC = 2.
constant integer tumblestone_BASE_DEAD_SPAWN_LIMIT = 3
constant integer tumblestone_DEAD_SPAWN_LIMIT_PER_LEVEL = 1
constant integer tumblestone_SKELETON_SPAWN_LIMIT_PER_LEVEL = 1
constant string tumblestone_SUMMON_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string tumblestone_EFFECT_PATH = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"

function tumblestone_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[spell]))
    local boolexpr filter = null
    local unit dummy = null
    local group g = null
    local integer summonId = tumblestone_SUMMON_ID

    local integer deadSpawnedCount = 0
    local integer skeletonSpawnCount = 0
    local integer deadSpawnedLimit = tumblestone_BASE_DEAD_SPAWN_LIMIT + tumblestone_DEAD_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]
    local integer skeletonSpawnLimit = tumblestone_SKELETON_SPAWN_LIMIT_PER_LEVEL * s__Spell_level[spell]

    if s__User_hasSoloHero(user) then
        set summonId = tumblestone_BUFFED_SUMMON_ID
    endif

    if not UnitAlive(s__Spell_dummy[spell]) then
        call s__periodicSpell_destroy(ps)
        return
    endif

    set g = CreateGroup()
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call GroupEnumUnitsInRange(g, s__Spell_x[spell], s__Spell_y[spell], tumblestone_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set deadSpawnedCount = deadSpawnedCount + 1

        set lj_unit = summonUnit(s__User_playerObj[user] , summonId , GetUnitX(dummy) , GetUnitY(dummy) , 270. , tumblestone_SUMMON_TIME)

        call SetUnitAnimation(lj_unit, "birth")
        call instantEffect(tumblestone_SUMMON_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 1.)
        call instantEffectTarget(tumblestone_EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

        call ShowUnit(dummy, false)
        call GroupRemoveUnit(g, dummy)
        if deadSpawnedCount >= deadSpawnedLimit then
            call GroupClear(g)
        endif
    endloop

    if deadSpawnedCount == 0 then
        loop
            exitwhen skeletonSpawnCount == skeletonSpawnLimit

            set lj_unit = summonUnit(s__User_playerObj[user] , summonId , getRandomXInRange(s__Spell_x[spell] , tumblestone_RANGE) , getRandomXInRange(s__Spell_y[spell] , tumblestone_RANGE) , 270. , tumblestone_SUMMON_TIME)
            call SetUnitAnimation(lj_unit, "birth")
            call instantEffect(tumblestone_SUMMON_EFFECT_PATH , GetUnitX(lj_unit) , GetUnitY(lj_unit) , 1.)
            call instantEffectTarget(tumblestone_EFFECT_PATH , s__Spell_dummy[spell] , "origin" , 1.)

            set skeletonSpawnCount = skeletonSpawnCount + 1
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
endfunction

function tumblestone_actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Tumblestone"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], tumblestone_SPELL_ID)
    set s__Spell_x[spell] = GetSpellTargetX()
    set s__Spell_y[spell] = GetSpellTargetY()
    set s__Spell_dummy[spell] = summonUnit(GetOwningPlayer(s__Spell_caster[spell]) , tumblestone_BUILD_ID , s__Spell_x[spell] , s__Spell_y[spell] , 270. , tumblestone_TIME)
    set s__Spell_periodic[spell] = tumblestone_PERIODIC
    set s__Spell_time[spell] = tumblestone_TIME
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "tumblestone_onLoop"
    call SetUnitAnimation(s__Spell_dummy[spell], "stand,work")

    call s__periodicSpell_newWithStruct(spell)
endfunction

function tumblestone_conditions takes nothing returns boolean
    return GetSpellAbilityId() == tumblestone_SPELL_ID
endfunction

function tumblestone_init takes nothing returns nothing
    call addCastTrigger(function tumblestone_actions , function tumblestone_conditions)
endfunction
