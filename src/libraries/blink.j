constant integer blink_SPELL_ID = 'A00R'
constant real blink_RANGE = 1000.
constant real blink_COOLDOWN = 60.
constant string blink_EFFECT_START_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl"
constant string blink_EFFECT_TARGET_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkTarget.mdl"

function blink_actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local real unitX = GetUnitX(GetTriggerUnit())
    local real unitY = GetUnitY(GetTriggerUnit())
    local real dist = distanceBetweenPoints(x , y , unitX , unitY)
    local real angle = Angle(unitX , unitY , x , y)

    if dist > blink_RANGE then
        set x = polarX(unitX , blink_RANGE , angle)
        set y = polarY(unitY , blink_RANGE , angle)
    endif

    call SetUnitPosition(GetTriggerUnit(), x, y)

    call instantEffect(blink_EFFECT_START_PATH , unitX , unitY , 1.)
    call instantEffect(blink_EFFECT_TARGET_PATH , x , y , 1.)
    call StartUnitAbilityCooldown(GetTriggerUnit() , blink_SPELL_ID , blink_COOLDOWN)
endfunction

function blink_conditions takes nothing returns boolean
    return GetSpellAbilityId() == blink_SPELL_ID
endfunction

function blink_init takes nothing returns nothing
    call addCastTrigger(function blink_actions , function blink_conditions)
endfunction
