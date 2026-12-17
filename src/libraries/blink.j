constant integer blink__SPELL_ID = 'A00R'
constant real blink__RANGE = 1000.
constant real blink__COOLDOWN = 60.
constant string blink__EFFECT_START_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl"
constant string blink__EFFECT_TARGET_PATH = "Abilities\\Spells\\NightElf\\Blink\\BlinkTarget.mdl"

function blink__actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()
    local real unitX = GetUnitX(GetTriggerUnit())
    local real unitY = GetUnitY(GetTriggerUnit())
    local real dist = distanceBetweenPoints(x , y , unitX , unitY)
    local real angle = Angle(unitX , unitY , x , y)

    if dist > blink__RANGE then
        set x = polarX(unitX , blink__RANGE , angle)
        set y = polarY(unitY , blink__RANGE , angle)
    endif

    call SetUnitPosition(GetTriggerUnit(), x, y)

    call instantEffect(blink__EFFECT_START_PATH , unitX , unitY , 1.)
    call instantEffect(blink__EFFECT_TARGET_PATH , x , y , 1.)
    call StartUnitAbilityCooldown(GetTriggerUnit() , blink__SPELL_ID , blink__COOLDOWN)
endfunction

function blink__conditions takes nothing returns boolean
    return GetSpellAbilityId() == blink__SPELL_ID
endfunction

function blink__init takes nothing returns nothing
    call addCastTrigger(function blink__actions , function blink__conditions)
endfunction
