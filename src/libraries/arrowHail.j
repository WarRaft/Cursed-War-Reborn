constant integer arrowHail_SPELL_ID = 'A01D'
constant integer arrowHail_DARK_ARROW_ABILITY_ID = 'A01G'
constant integer arrowHail_DEFAULT_ARROWS_COUNT = 4
constant integer arrowHail_ARROWS_PER_LEVEL = 2
constant real arrowHail_BUILD_DAMAGE_COEF = 0.25
constant real arrowHail_DEFAULT_DAMAGE = 15.
constant real arrowHail_DAMAGE_PER_LEVEL = 5.
constant real arrowHail_RANGE = 125.
constant real arrowHail_DAMAGE_RANGE = 125.
constant real arrowHail_SPEED = 35.
constant string arrowHail_DEFAULT_EFFECT_PATH = "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl"
constant string arrowHail_DEFAULT_ARROW_PATH = "Abilities\\Weapons\\Arrow\\ArrowMissile.mdl"
constant string arrowHail_DARK_EFFECT_PATH = "Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl"
constant string arrowHail_DARK_ARROW_PATH = "Abilities\\Spells\\Other\\BlackArrow\\BlackArrowMissile.mdl"
integer arrowHail_counter = 0

function parabolaZ takes real h, real d, real x returns real
    return 4 * h / d * ( d - x ) * ( x / d )

endfunction

function arrowHail_onDamage takes nothing returns nothing
    local periodicSpell ps = lj_int
    local real damage = ps.spellStruct.damage

    if IsUnitType(GetEnumUnit(), UNIT_TYPE_STRUCTURE) then
        set damage = damage * arrowHail_BUILD_DAMAGE_COEF
    endif

    call dealSpellDamage(ps.spellStruct.caster , GetEnumUnit() , damage)
    set arrowHail_counter = arrowHail_counter + 1
    set ps = 0
endfunction

function arrowHail_onEnd takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local User user = User.get(getOwnerId(ps.spellStruct.caster))
    local boolexpr filter

    set lj_unit = ps.spellStruct.caster
    set filter = Filter(function enemyFilter)

    set lj_int = ps
    set arrowHail_counter = 0
    call doActionInRange(function arrowHail_onDamage , ps.spellStruct.x , ps.spellStruct.y , arrowHail_DAMAGE_RANGE , filter)
    //call dealSpellDamageAround(ps.spellStruct.caster, ps.spellStruct.damage, false, "", ps.spellStruct.x, ps.spellStruct.y, DAMAGE_RANGE, filter)
    call instantEffect(ps.spellStruct.effectPath , ps.spellStruct.x , ps.spellStruct.y , 0.6)

    if ps.spellStruct.level > 0 and arrowHail_counter == 0 then
        set bj_lastCreatedUnit = createDarkSkeleton(user.playerObj , ps.spellStruct.level - 1 , ps.spellStruct.x , ps.spellStruct.y)
        if user.hasSoloHero() then
            call UnitAddAbility(bj_lastCreatedUnit, 'AZ00')
        endif
    endif

    call DestroyBoolExpr(filter)

    set ps = 0
endfunction

function arrowHail_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local real z = parabolaZ(ps.spellStruct.maxDistance / 4 , ps.spellStruct.maxDistance , distanceBetweenPoints(ps.spellStruct.startX , ps.spellStruct.startY , ps.spellStruct.x , ps.spellStruct.y))

    set ps.spellStruct.x = polarX(ps.spellStruct.x , arrowHail_SPEED , ps.spellStruct.angle + ps.spellStruct.chance)
    set ps.spellStruct.y = polarY(ps.spellStruct.y , arrowHail_SPEED , ps.spellStruct.angle + ps.spellStruct.chance)

    set ps.spellStruct.distance = ps.spellStruct.distance - arrowHail_SPEED

    if ps.spellStruct.distance < ps.spellStruct.maxDistance / 2 and not ps.spellStruct.isPercent then
        set ps.spellStruct.chance = - ps.spellStruct.chance
        set ps.spellStruct.isPercent = true
    endif

    call SetEffectZ(ps.spellStruct.missle , z)
    call SetEffectX(ps.spellStruct.missle , ps.spellStruct.x)
    call SetEffectY(ps.spellStruct.missle , ps.spellStruct.y)
    call SetEffectYaw(ps.spellStruct.missle , ps.spellStruct.angle + ps.spellStruct.chance)
    //call SetEffectPitch(ps.spellStruct.missle, z)

    if ps.spellStruct.distance < 50. then
        call ps.destroy()
    endif

    set ps = 0
endfunction

function arrowHail_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, arrowHail_SPELL_ID)
    local integer count = arrowHail_DEFAULT_ARROWS_COUNT + arrowHail_ARROWS_PER_LEVEL * level
    local real damage = arrowHail_DEFAULT_DAMAGE + arrowHail_DAMAGE_PER_LEVEL * level
    local string arrowPath = arrowHail_DEFAULT_ARROW_PATH
    local Spell spell = 0

    loop
        exitwhen count == 0
        set spell = Spell.make()

        set spell.name = "ArrowHail"
        set spell.effectPath = arrowHail_DEFAULT_EFFECT_PATH
        set spell.caster = caster
        set spell.level = GetUnitAbilityLevel(spell.caster, arrowHail_DARK_ARROW_ABILITY_ID)
        if spell.level > 0 then
            set arrowPath = arrowHail_DARK_ARROW_PATH
            set spell.effectPath = arrowHail_DARK_EFFECT_PATH
        endif

        set spell.missle = AddSpecialEffect(arrowPath, GetUnitX(caster), GetUnitY(caster))
        set spell.damage = damage
        set spell.x = GetUnitX(caster)
        set spell.y = GetUnitY(caster)
        set spell.startX = GetUnitX(caster)
        set spell.startY = GetUnitY(caster)
        set spell.targetX = getRandomXInRange(GetSpellTargetX() , arrowHail_RANGE)
        set spell.targetY = getRandomXInRange(GetSpellTargetY() , arrowHail_RANGE)
        set spell.chance = GetRandomInt(- 45, 45)
        set spell.isPercent = false
        set spell.angle = Angle(spell.x , spell.y , spell.targetX , spell.targetY)
        set spell.distance = distanceBetweenPoints(spell.startX , spell.startY , spell.targetX , spell.targetY)
        set spell.maxDistance = spell.distance

        set spell.onLoopMethod = "arrowHail_onLoop"
        set spell.onEndMethod = "arrowHail_onEnd"
        set spell.isExpired = false
        set spell.time = 1.
        set spell.periodic = 0.04
        call periodicSpell.newWithStruct(spell)

        set count = count - 1
    endloop

    set spell = 0
endfunction

function arrowHail_conditions takes nothing returns boolean
    return GetSpellAbilityId() == arrowHail_SPELL_ID
endfunction

function arrowHail_init takes nothing returns nothing
    call addCastTrigger(function arrowHail_actions , function arrowHail_conditions)
endfunction
