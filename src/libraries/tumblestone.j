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
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local User user = User.get(getOwnerId(spell.caster))
    local boolexpr filter = null
    local unit dummy = null
    local group g = null
    local integer summonId = tumblestone_SUMMON_ID

    local integer deadSpawnedCount = 0
    local integer skeletonSpawnCount = 0
    local integer deadSpawnedLimit = tumblestone_BASE_DEAD_SPAWN_LIMIT + tumblestone_DEAD_SPAWN_LIMIT_PER_LEVEL * spell.level
    local integer skeletonSpawnLimit = tumblestone_SKELETON_SPAWN_LIMIT_PER_LEVEL * spell.level

    if user.hasSoloHero() then
        set summonId = tumblestone_BUFFED_SUMMON_ID
    endif

    if not UnitAlive(spell.dummy) then
        call ps.destroy()
        return
    endif

    set g = CreateGroup()
    set filter = Filter(function anyDeadOrganicNoHeroFilter)
    call GroupEnumUnitsInRange(g, spell.x, spell.y, tumblestone_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        set deadSpawnedCount = deadSpawnedCount + 1

        set lj_unit = summonUnit(user.playerObj , summonId , GetUnitX(dummy) , GetUnitY(dummy) , 270. , tumblestone_SUMMON_TIME)

        call SetUnitAnimation(lj_unit, "birth")
        call instantEffect(tumblestone_SUMMON_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , 1.)
        call instantEffectTarget(tumblestone_EFFECT_PATH , spell.dummy , "origin" , 1.)

        call ShowUnit(dummy, false)
        call GroupRemoveUnit(g, dummy)
        if deadSpawnedCount >= deadSpawnedLimit then
            call GroupClear(g)
        endif
    endloop

    if deadSpawnedCount == 0 then
        loop
            exitwhen skeletonSpawnCount == skeletonSpawnLimit

            set lj_unit = summonUnit(user.playerObj , summonId , getRandomXInRange(spell.x , tumblestone_RANGE) , getRandomXInRange(spell.y , tumblestone_RANGE) , 270. , tumblestone_SUMMON_TIME)
            call SetUnitAnimation(lj_unit, "birth")
            call instantEffect(tumblestone_SUMMON_EFFECT_PATH , GetUnitX(lj_unit) , GetUnitY(lj_unit) , 1.)
            call instantEffectTarget(tumblestone_EFFECT_PATH , spell.dummy , "origin" , 1.)

            set skeletonSpawnCount = skeletonSpawnCount + 1
        endloop
    endif

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)
endfunction

function tumblestone_actions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "Tumblestone"
    set spell.caster = GetTriggerUnit()
    set spell.level = GetUnitAbilityLevel(spell.caster, tumblestone_SPELL_ID)
    set spell.x = GetSpellTargetX()
    set spell.y = GetSpellTargetY()
    set spell.dummy = summonUnit(GetOwningPlayer(spell.caster) , tumblestone_BUILD_ID , spell.x , spell.y , 270. , tumblestone_TIME)
    set spell.periodic = tumblestone_PERIODIC
    set spell.time = tumblestone_TIME
    set spell.isExpired = true
    set spell.onLoopMethod = "tumblestone_onLoop"
    call SetUnitAnimation(spell.dummy, "stand,work")

    call periodicSpell.newWithStruct(spell)
endfunction

function tumblestone_conditions takes nothing returns boolean
    return GetSpellAbilityId() == tumblestone_SPELL_ID
endfunction

function tumblestone_init takes nothing returns nothing
    call addCastTrigger(function tumblestone_actions , function tumblestone_conditions)
endfunction
