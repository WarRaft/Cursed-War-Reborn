constant integer arrowHail___SPELL_ID = 'A01D'
constant integer arrowHail___DARK_ARROW_ABILITY_ID = 'A01G'
constant integer arrowHail___DEFAULT_ARROWS_COUNT = 4
constant integer arrowHail___ARROWS_PER_LEVEL = 2
constant real arrowHail___BUILD_DAMAGE_COEF = 0.25
constant real arrowHail___DEFAULT_DAMAGE = 15.
constant real arrowHail___DAMAGE_PER_LEVEL = 5.
constant real arrowHail___RANGE = 125.
constant real arrowHail___DAMAGE_RANGE = 125.
constant real arrowHail___SPEED = 35.
constant string arrowHail___DEFAULT_EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
constant string arrowHail___DEFAULT_ARROW_PATH = "Abilities\\Weapons\\Arrow\\ArrowMissile.mdl"
constant string arrowHail___DARK_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string arrowHail___DARK_ARROW_PATH = "Abilities\\Spells\\Other\\BlackArrow\\BlackArrowMissile.mdl"
integer arrowHail___counter = 0

function parabolaZ takes real h, real d, real x returns real
    return 4 * h / d * ( d - x ) * ( x / d )

endfunction

function arrowHail___onDamage takes nothing returns nothing
    local integer ps = lj_int
    local real damage = s__Spell_damage[s__periodicSpell_spellStruct[ps]]

    if IsUnitType(GetEnumUnit(), UNIT_TYPE_STRUCTURE) then
        set damage = damage * arrowHail___BUILD_DAMAGE_COEF
    endif

    call dealSpellDamage(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , GetEnumUnit() , damage)
    set arrowHail___counter = arrowHail___counter + 1
    set ps = 0
endfunction

function arrowHail_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
    local boolexpr filter

    set lj_unit = s__Spell_caster[s__periodicSpell_spellStruct[ps]]
    set filter = Filter(function enemyFilter)

    set lj_int = ps
    set arrowHail___counter = 0
    call doActionInRange(function arrowHail___onDamage , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]] , arrowHail___DAMAGE_RANGE , filter)
    //call dealSpellDamageAround(ps.spellStruct.caster, ps.spellStruct.damage, false, "", ps.spellStruct.x, ps.spellStruct.y, DAMAGE_RANGE, filter)
    call instantEffect(s__Spell_effectPath[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]] , 0.6)

    if s__Spell_level[s__periodicSpell_spellStruct[ps]] > 0 and arrowHail___counter == 0 then
        set bj_lastCreatedUnit = createDarkSkeleton(s__User_playerObj[user] , s__Spell_level[s__periodicSpell_spellStruct[ps]] - 1 , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]])
        if s__User_hasSoloHero(user) then
            call UnitAddAbility(bj_lastCreatedUnit, 'AZ00')
        endif
    endif

    call DestroyBoolExpr(filter)

    set ps = 0
endfunction

function arrowHail_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local real z = parabolaZ(s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] / 4 , s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] , distanceBetweenPoints(s__Spell_startX[s__periodicSpell_spellStruct[ps]] , s__Spell_startY[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]]))

    set s__Spell_x[s__periodicSpell_spellStruct[ps]] = polarX(s__Spell_x[s__periodicSpell_spellStruct[ps]] , arrowHail___SPEED , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])
    set s__Spell_y[s__periodicSpell_spellStruct[ps]] = polarY(s__Spell_y[s__periodicSpell_spellStruct[ps]] , arrowHail___SPEED , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])

    set s__Spell_distance[s__periodicSpell_spellStruct[ps]] = s__Spell_distance[s__periodicSpell_spellStruct[ps]] - arrowHail___SPEED

    if s__Spell_distance[s__periodicSpell_spellStruct[ps]] < s__Spell_maxDistance[s__periodicSpell_spellStruct[ps]] / 2 and not s__Spell_isPercent[s__periodicSpell_spellStruct[ps]] then
        set s__Spell_chance[s__periodicSpell_spellStruct[ps]] = - s__Spell_chance[s__periodicSpell_spellStruct[ps]]
        set s__Spell_isPercent[s__periodicSpell_spellStruct[ps]] = true
    endif

    call SetEffectZ(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , z)
    call SetEffectX(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_x[s__periodicSpell_spellStruct[ps]])
    call SetEffectY(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_y[s__periodicSpell_spellStruct[ps]])
    call SetEffectYaw(s__Spell_missle[s__periodicSpell_spellStruct[ps]] , s__Spell_angle[s__periodicSpell_spellStruct[ps]] + s__Spell_chance[s__periodicSpell_spellStruct[ps]])
    //call SetEffectPitch(ps.spellStruct.missle, z)

    if s__Spell_distance[s__periodicSpell_spellStruct[ps]] < 50. then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function arrowHail___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, arrowHail___SPELL_ID)
    local integer count = arrowHail___DEFAULT_ARROWS_COUNT + arrowHail___ARROWS_PER_LEVEL * level
    local real damage = arrowHail___DEFAULT_DAMAGE + arrowHail___DAMAGE_PER_LEVEL * level
    local string arrowPath = arrowHail___DEFAULT_ARROW_PATH
    local integer spell = 0

    loop
        exitwhen count == 0
        set spell = s__Spell_make()

        set s__Spell_name[spell] = "ArrowHail"
        set s__Spell_effectPath[spell] = arrowHail___DEFAULT_EFFECT_PATH
        set s__Spell_caster[spell] = caster
        set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], arrowHail___DARK_ARROW_ABILITY_ID)
        if s__Spell_level[spell] > 0 then
            set arrowPath = arrowHail___DARK_ARROW_PATH
            set s__Spell_effectPath[spell] = arrowHail___DARK_EFFECT_PATH
        endif

        set s__Spell_missle[spell] = AddSpecialEffect(arrowPath, GetUnitX(caster), GetUnitY(caster))
        set s__Spell_damage[spell] = damage
        set s__Spell_x[spell] = GetUnitX(caster)
        set s__Spell_y[spell] = GetUnitY(caster)
        set s__Spell_startX[spell] = GetUnitX(caster)
        set s__Spell_startY[spell] = GetUnitY(caster)
        set s__Spell_targetX[spell] = getRandomXInRange(GetSpellTargetX() , arrowHail___RANGE)
        set s__Spell_targetY[spell] = getRandomXInRange(GetSpellTargetY() , arrowHail___RANGE)
        set s__Spell_chance[spell] = GetRandomInt(- 45, 45)
        set s__Spell_isPercent[spell] = false
        set s__Spell_angle[spell] = Angle(s__Spell_x[spell] , s__Spell_y[spell] , s__Spell_targetX[spell] , s__Spell_targetY[spell])
        set s__Spell_distance[spell] = distanceBetweenPoints(s__Spell_startX[spell] , s__Spell_startY[spell] , s__Spell_targetX[spell] , s__Spell_targetY[spell])
        set s__Spell_maxDistance[spell] = s__Spell_distance[spell]

        set s__Spell_onLoopMethod[spell] = "arrowHail_onLoop"
        set s__Spell_onEndMethod[spell] = "arrowHail_onEnd"
        set s__Spell_isExpired[spell] = false
        set s__Spell_time[spell] = 1.
        set s__Spell_periodic[spell] = 0.04
        call s__periodicSpell_newWithStruct(spell)

        set count = count - 1
    endloop

    set spell = 0
endfunction

function arrowHail___conditions takes nothing returns boolean
    return GetSpellAbilityId() == arrowHail___SPELL_ID
endfunction

function arrowHail___init takes nothing returns nothing
    call addCastTrigger(function arrowHail___actions , function arrowHail___conditions)
endfunction
