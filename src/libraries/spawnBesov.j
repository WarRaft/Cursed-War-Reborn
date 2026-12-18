constant integer spawnBesov_BUFF_ID = 'B00E'
constant integer spawnBesov_BES_UNIT_ID = 'n00Y'
constant integer spawnBesov_SPAWN_BESOV_KEY = 27
constant real spawnBesov_UP_DAMAGE_COEF = .2
constant real spawnBesov_LIFE_DURATION = 45.
constant real spawnBesov_CHANCE = .25
constant string spawnBesov_EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"

function spawnBesov_deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov_SPAWN_BESOV_KEY)

    local integer killerId = spawnBesov_BES_UNIT_ID

    call FlushChildHashtable(hash, GetHandleId(target))
    call ShowUnit(target, false)
    call instantEffect(spawnBesov_EFFECT_PATH , x , y , 1.)
    set lj_unit = summonUnit(s__User_playerObj[user] , killerId , x , y , 270. , spawnBesov_LIFE_DURATION)
    call SetUnitMaxLife(target , 1 + currentdamage)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

function spawnBesov_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage() * spawnBesov_UP_DAMAGE_COEF
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov_SPAWN_BESOV_KEY)

    if GetUnitAbilityLevel(target, spawnBesov_BUFF_ID) > 0 then
        call SaveReal(hash, GetHandleId(target), spawnBesov_SPAWN_BESOV_KEY, currentdamage + damage)
    else
        call SaveReal(hash, GetHandleId(target), spawnBesov_SPAWN_BESOV_KEY, 0)
    endif

endfunction

//============================================
function spawnBesov_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov_BUFF_ID) > 0 // and getWarlock(getOwner(GetEventDamageSource())) > 1
endfunction

function spawnBesov_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov_BUFF_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_WARLOCK_GRADE_ID, true) > 1 and isUnitJustUnit(GetTriggerUnit()) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and Chance(spawnBesov_CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function spawnBesov_init takes nothing returns nothing
    call addOnAnyDamageTrigger(function spawnBesov_deathActions , function spawnBesov_deathConditions)
    call addOnPhysicDamageTrigger(function spawnBesov_actions , function spawnBesov_conditions)
endfunction
