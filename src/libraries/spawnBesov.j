constant integer spawnBesov__BUFF_ID = 'B00E'
constant integer spawnBesov__BES_UNIT_ID = 'n00Y'
constant integer spawnBesov__SPAWN_BESOV_KEY = 27
constant real spawnBesov__UP_DAMAGE_COEF = .2
constant real spawnBesov__LIFE_DURATION = 45.
constant real spawnBesov__CHANCE = .25
constant string spawnBesov__EFFECT_PATH = "Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl"

function spawnBesov__deathActions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY)

    local integer killerId = spawnBesov__BES_UNIT_ID

    call FlushChildHashtable(hash, GetHandleId(target))
    call ShowUnit(target, false)
    call instantEffect(spawnBesov__EFFECT_PATH , x , y , 1.)
    set lj_unit = summonUnit(s__User_playerObj[user] , killerId , x , y , 270. , spawnBesov__LIFE_DURATION)
    call SetUnitMaxLife(target , 1 + currentdamage)
    call SetUnitAnimation(lj_unit, "birth")

endfunction

function spawnBesov__actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage() * spawnBesov__UP_DAMAGE_COEF
    local real currentdamage = LoadReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY)

    if GetUnitAbilityLevel(target, spawnBesov__BUFF_ID) > 0 then
        call SaveReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY, currentdamage + damage)
    else
        call SaveReal(hash, GetHandleId(target), spawnBesov__SPAWN_BESOV_KEY, 0)
    endif

endfunction

//============================================
function spawnBesov__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov__BUFF_ID) > 0 // and getWarlock(getOwner(GetEventDamageSource())) > 1
endfunction

function spawnBesov__deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), spawnBesov__BUFF_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___WARLOCK_GRADE_ID, true) > 1 and isUnitJustUnit(GetTriggerUnit()) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and Chance(spawnBesov__CHANCE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_SUMMONED)
endfunction

function spawnBesov__init takes nothing returns nothing
    call addOnAnyDamageTrigger(function spawnBesov__deathActions , function spawnBesov__deathConditions)
    call addOnPhysicDamageTrigger(function spawnBesov__actions , function spawnBesov__conditions)
endfunction
