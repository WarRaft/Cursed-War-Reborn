integer onTalentPickedSignal = 0
integer onTalentHoveredSignal = 0
integer onRacePickedSignal = 0
integer onRaceHoveredSignal = 0

function signalsList_init takes nothing returns nothing
    set heroDeathSignal = Signal.make("heroDeath")
    set unitDeathSignal = Signal.make("unitDeath")
    set castleDamaged = Signal.make("castleDamaged")
    set castleReceiveDamageAtLowHP = Signal.make("castleReceiveDamageAtLowHP")
    set onTalentPickedSignal = Signal.make("onTalentPicked")
    set onTalentHoveredSignal = Signal.make("onTalentHovered")

    set onRacePickedSignal = Signal.make("onRacePicked")
    set onRaceHoveredSignal = Signal.make("onRaceHovered")
endfunction
