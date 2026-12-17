integer onTalentPickedSignal = 0
integer onTalentHoveredSignal = 0
integer onRacePickedSignal = 0
integer onRaceHoveredSignal = 0

function signalsList__init takes nothing returns nothing
    set heroDeathSignal = sc__Signal_make("heroDeath")
    set unitDeathSignal = sc__Signal_make("unitDeath")
    set castleDamaged = sc__Signal_make("castleDamaged")
    set castleReceiveDamageAtLowHP = sc__Signal_make("castleReceiveDamageAtLowHP")
    set onTalentPickedSignal = sc__Signal_make("onTalentPicked")
    set onTalentHoveredSignal = sc__Signal_make("onTalentHovered")

    set onRacePickedSignal = sc__Signal_make("onRacePicked")
    set onRaceHoveredSignal = sc__Signal_make("onRaceHovered")
endfunction
