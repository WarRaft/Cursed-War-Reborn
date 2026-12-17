real f__result_real
string f__arg_string1
integer f__arg_integer1
integer f__arg_integer2
real f__arg_real1
real f__arg_real2
unit f__arg_unit1
boolean f__arg_boolean1
integer f__arg_this
boolean f__result_boolean
string f__result_string
integer f__result_integer

function sa___prototype205_getUnitMaxHealth takes nothing returns boolean
    set f__result_real = GetUnitState(f__arg_unit1, UNIT_STATE_MAX_LIFE)
    return true
endfunction

function jasshelper__initstructs35777247 takes nothing returns nothing
    set st__periodicSpell_destroy = CreateTrigger()
    call TriggerAddCondition(st__periodicSpell_destroy, Condition( function sa__periodicSpell_destroy))
    set st__Signal_make = CreateTrigger()
    call TriggerAddCondition(st__Signal_make, Condition( function sa__Signal_make))
    set st__uiElement_isHovered[35] = null
    set st__uiElement_isHovered[37] = null
    set st__uiElement_isHovered[39] = null
    set st__uiElement_isHovered[42] = null
    set st__uiElement_isHovered[43] = null
    set st__uiElement_isHovered[45] = null
    set st__uiElement_onHover[35] = null
    set st__uiElement_onHover[37] = null
    set st__uiElement_onHover[39] = null
    set st__uiElement_onHover[42] = null
    set st__uiElement_onHover[43] = null
    set st__uiElement_onHover[45] = null
    set st__uiElement_onUnhover[35] = null
    set st__uiElement_onUnhover[37] = null
    set st__uiElement_onUnhover[39] = null
    set st__uiElement_onUnhover[42] = null
    set st__uiElement_onUnhover[43] = null
    set st__uiElement_onUnhover[44] = null
    set st__uiElement_onUnhover[45] = null
    set st__uiElement_onClick[35] = null
    set st__uiElement_onClick[37] = null
    set st__uiElement_onClick[39] = null
    set st__uiElement_onClick[42] = null
    set st__uiElement_onClick[43] = null
    set st__uiElement_onClick[44] = null
    set st__uiElement_onClick[45] = null
    set st__uiElement_hide[35] = null
    set st__uiElement_hide[44] = null
    set st__uiElement_show[35] = null
    set st__uiElement_onUIInit[36] = null
    set st__uiElement_onUIInit[41] = null
    set st__uiElement_onUIInit[42] = null
    set st__uiElement_onUIInit[43] = null
    set st__uiElement_onPeriodic[35] = null
    set st__uiElement_onPeriodic[36] = null
    set st__uiElement_onPeriodic[37] = null
    set st__uiElement_onPeriodic[39] = null
    set st__uiElement_onPeriodic[41] = null
    set st__uiElement_onPeriodic[42] = null
    set st__customSpell_onEndCast[28] = null
    set st__customSpell_onEndCast[29] = null
    set st__customSpell_onEndCast[30] = null
    set st__customSpell_onEndCast[31] = null
    set st__customSpell_onEndCast[32] = null
    set st__customSpell_onEndCast[34] = null
    set st__customSpell_conditions[28] = null
    set st__customSpell_conditions[29] = null
    set st__customSpell_conditions[30] = null
    set st__customSpell_conditions[31] = null
    set st__customSpell_conditions[32] = null
    set st__customSpell_conditions[34] = null
    set st__customSpell_periodicConditions[28] = null
    set st__customSpell_periodicConditions[29] = null
    set st__customSpell_periodicConditions[30] = null
    set st__customSpell_periodicConditions[31] = null
    set st__customSpell_periodicConditions[34] = null
    set st__customSpell_onPeriodic[28] = null
    set st__customSpell_onPeriodic[29] = null
    set st__customSpell_onPeriodic[30] = null
    set st__customSpell_onPeriodic[31] = null
    set st__customSpell_onPeriodic[34] = null
    set st__customSpell_deathConditions[28] = null
    set st__customSpell_deathConditions[29] = null
    set st__customSpell_deathConditions[30] = null
    set st__customSpell_deathConditions[31] = null
    set st__customSpell_deathConditions[32] = null
    set st__customSpell_onDeath[28] = null
    set st__customSpell_onDeath[29] = null
    set st__customSpell_onDeath[30] = null
    set st__customSpell_onDeath[31] = null
    set st__customSpell_onDeath[32] = null
    set st__User_get = CreateTrigger()
    call TriggerAddCondition(st__User_get, Condition( function sa__User_get))
    set st__User_isUnitPlayerBase = CreateTrigger()
    call TriggerAddCondition(st__User_isUnitPlayerBase, Condition( function sa__User_isUnitPlayerBase))
    set st__User_decreaseSpawnTime = CreateTrigger()
    call TriggerAddCondition(st__User_decreaseSpawnTime, Condition( function sa__User_decreaseSpawnTime))
    set st__User_getUnitSpawnTime = CreateTrigger()
    call TriggerAddCondition(st__User_getUnitSpawnTime, Condition( function sa__User_getUnitSpawnTime))
    set st__User_canBuildUnits = CreateTrigger()
    call TriggerAddCondition(st__User_canBuildUnits, Condition( function sa__User_canBuildUnits))
    set st__User_canBuildEliteUnit = CreateTrigger()
    call TriggerAddCondition(st__User_canBuildEliteUnit, Condition( function sa__User_canBuildEliteUnit))
    set st__User_isTalentPicked = CreateTrigger()
    call TriggerAddCondition(st__User_isTalentPicked, Condition( function sa__User_isTalentPicked))
    set st__User_hasHolodomor = CreateTrigger()
    call TriggerAddCondition(st__User_hasHolodomor, Condition( function sa__User_hasHolodomor))
    set st__User_hasElitary = CreateTrigger()
    call TriggerAddCondition(st__User_hasElitary, Condition( function sa__User_hasElitary))
    set st__User_hasDoubleIncomeFromTownHall = CreateTrigger()
    call TriggerAddCondition(st__User_hasDoubleIncomeFromTownHall, Condition( function sa__User_hasDoubleIncomeFromTownHall))
    set st__circleEffect_fromTimer = CreateTrigger()
    call TriggerAddCondition(st__circleEffect_fromTimer, Condition( function sa__circleEffect_fromTimer))
    set st__Vector2_makeFromPoint = CreateTrigger()
    call TriggerAddCondition(st__Vector2_makeFromPoint, Condition( function sa__Vector2_makeFromPoint))
    set st__Vector2_getX = CreateTrigger()
    call TriggerAddCondition(st__Vector2_getX, Condition( function sa__Vector2_getX))
    set st__Vector2_getY = CreateTrigger()
    call TriggerAddCondition(st__Vector2_getY, Condition( function sa__Vector2_getY))
    set st__Vector2_destroy = CreateTrigger()
    call TriggerAddCondition(st__Vector2_destroy, Condition( function sa__Vector2_destroy))
    set st__Spell_make = CreateTrigger()
    call TriggerAddCondition(st__Spell_make, Condition( function sa__Spell_make))
    set st__Spell_destroy = CreateTrigger()
    call TriggerAddCondition(st__Spell_destroy, Condition( function sa__Spell_destroy))
    set st__WaitForPlayersUI_clearUserPick = CreateTrigger()
    call TriggerAddCondition(st__WaitForPlayersUI_clearUserPick, Condition( function sa__WaitForPlayersUI_clearUserPick))
    set st__uiElement_onPeriodic[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[45], Condition( function sa__WaitForPlayersUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[45], function sa__WaitForPlayersUI_onPeriodic)
    set st__uiElement_onUIInit[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[45], Condition( function sa__WaitForPlayersUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[45], function sa__WaitForPlayersUI_onUIInit)
    set st__uiElement_show[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[45], Condition( function sa__WaitForPlayersUI_show))
    call TriggerAddAction(st__uiElement_show[45], function sa__WaitForPlayersUI_show)
    set st__uiElement_hide[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[45], Condition( function sa__WaitForPlayersUI_hide))
    call TriggerAddAction(st__uiElement_hide[45], function sa__WaitForPlayersUI_hide)
    set st__WaitForPlayersUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__WaitForPlayersUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_onDestroy[45] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[45], Condition( function sa__WaitForPlayersUI__disposeArrays))
    set st__customSpell_onCast[28] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[28], Condition( function sa__holyBolt_onCast))
    call TriggerAddAction(st__customSpell_onCast[28], function sa__holyBolt_onCast)
    set st__customSpell_onDestroy[28] = null
    set st__customSpell_onCast[29] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[29], Condition( function sa__electroShield_onCast))
    call TriggerAddAction(st__customSpell_onCast[29], function sa__electroShield_onCast)
    set st__customSpell_onDestroy[29] = null
    set st__customSpell_onCast[30] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[30], Condition( function sa__obelisk_onCast))
    call TriggerAddAction(st__customSpell_onCast[30], function sa__obelisk_onCast)
    set st__customSpell_onDestroy[30] = null
    set st__customSpell_onCast[31] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[31], Condition( function sa__manaExp_onCast))
    call TriggerAddAction(st__customSpell_onCast[31], function sa__manaExp_onCast)
    set st__customSpell_onDestroy[31] = null
    set st__customSpell_onCast[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[32], Condition( function sa__wonderfulStream_onCast))
    call TriggerAddAction(st__customSpell_onCast[32], function sa__wonderfulStream_onCast)
    set st__customSpell_onPeriodic[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onPeriodic[32], Condition( function sa__wonderfulStream_onPeriodic))
    call TriggerAddAction(st__customSpell_onPeriodic[32], function sa__wonderfulStream_onPeriodic)
    set st__wonderfulStream_setSpellStatus = CreateTrigger()
    call TriggerAddCondition(st__wonderfulStream_setSpellStatus, Condition( function sa__wonderfulStream_setSpellStatus))
    set st__customSpell_periodicConditions[32] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_periodicConditions[32], Condition( function sa__wonderfulStream_periodicConditions))
    call TriggerAddAction(st__customSpell_periodicConditions[32], function sa__wonderfulStream_periodicConditions)
    set st__customSpell_onDestroy[32] = null
    set st__Talent_onPick[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_onPick[33], Condition( function sa__capitalist_onPick))
    call TriggerAddAction(st__Talent_onPick[33], function sa__capitalist_onPick)
    set st__Talent_onGameInit[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_onGameInit[33], Condition( function sa__capitalist_onGameInit))
    call TriggerAddAction(st__Talent_onGameInit[33], function sa__capitalist_onGameInit)
    set st__Talent_isArmy[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isArmy[33], Condition( function sa__capitalist_isArmy))
    call TriggerAddAction(st__Talent_isArmy[33], function sa__capitalist_isArmy)
    set st__Talent_isResource[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isResource[33], Condition( function sa__capitalist_isResource))
    call TriggerAddAction(st__Talent_isResource[33], function sa__capitalist_isResource)
    set st__Talent_isHero[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_isHero[33], Condition( function sa__capitalist_isHero))
    call TriggerAddAction(st__Talent_isHero[33], function sa__capitalist_isHero)
    set st__Talent_is[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_is[33], Condition( function sa__capitalist_is))
    call TriggerAddAction(st__Talent_is[33], function sa__capitalist_is)
    set st__Talent_getIcon[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_getIcon[33], Condition( function sa__capitalist_getIcon))
    call TriggerAddAction(st__Talent_getIcon[33], function sa__capitalist_getIcon)
    set st__Talent_pick[33] = CreateTrigger()
    call TriggerAddCondition(st__Talent_pick[33], Condition( function sa__capitalist_pick))
    call TriggerAddAction(st__Talent_pick[33], function sa__capitalist_pick)
    set st__Talent_onDestroy[33] = null
    set st__customSpell_onCast[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onCast[34], Condition( function sa__monolith_onCast))
    call TriggerAddAction(st__customSpell_onCast[34], function sa__monolith_onCast)
    set st__customSpell_deathConditions[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_deathConditions[34], Condition( function sa__monolith_deathConditions))
    call TriggerAddAction(st__customSpell_deathConditions[34], function sa__monolith_deathConditions)
    set st__customSpell_onDeath[34] = CreateTrigger()
    call TriggerAddCondition(st__customSpell_onDeath[34], Condition( function sa__monolith_onDeath))
    call TriggerAddAction(st__customSpell_onDeath[34], function sa__monolith_onDeath)
    set st__customSpell_onDestroy[34] = null
    set st__uiElement_onUIInit[35] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[35], Condition( function sa__QRCodeUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[35], function sa__QRCodeUI_onUIInit)
    set st__uiElement_onDestroy[35] = null
    set st__TalentButtonUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__TalentButtonUI_createFrame, Condition( function sa__TalentButtonUI_createFrame))
    set st__uiElement_onClick[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onClick[36], Condition( function sa__TalentButtonUI_onClick))
    call TriggerAddAction(st__uiElement_onClick[36], function sa__TalentButtonUI_onClick)
    set st__uiElement_onHover[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[36], Condition( function sa__TalentButtonUI_onHover))
    call TriggerAddAction(st__uiElement_onHover[36], function sa__TalentButtonUI_onHover)
    set st__uiElement_onUnhover[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUnhover[36], Condition( function sa__TalentButtonUI_onUnhover))
    call TriggerAddAction(st__uiElement_onUnhover[36], function sa__TalentButtonUI_onUnhover)
    set st__uiElement_isHovered[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[36], Condition( function sa__TalentButtonUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[36], function sa__TalentButtonUI_isHovered)
    set st__uiElement_show[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[36], Condition( function sa__TalentButtonUI_show))
    call TriggerAddAction(st__uiElement_show[36], function sa__TalentButtonUI_show)
    set st__uiElement_hide[36] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[36], Condition( function sa__TalentButtonUI_hide))
    call TriggerAddAction(st__uiElement_hide[36], function sa__TalentButtonUI_hide)
    set st__TalentButtonUI_make = CreateTrigger()
    call TriggerAddCondition(st__TalentButtonUI_make, Condition( function sa__TalentButtonUI_make))
    set st__uiElement_onDestroy[36] = null
    set st__uiElement_onUIInit[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[37], Condition( function sa__TalentsUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[37], function sa__TalentsUI_onUIInit)
    set st__TalentsUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__TalentsUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__TalentsUI_updateInfo = CreateTrigger()
    call TriggerAddCondition(st__TalentsUI_updateInfo, Condition( function sa__TalentsUI_updateInfo))
    set st__uiElement_show[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[37], Condition( function sa__TalentsUI_show))
    call TriggerAddAction(st__uiElement_show[37], function sa__TalentsUI_show)
    set st__uiElement_hide[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[37], Condition( function sa__TalentsUI_hide))
    call TriggerAddAction(st__uiElement_hide[37], function sa__TalentsUI_hide)
    set st__uiElement_onDestroy[37] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[37], Condition( function sa__TalentsUI__disposeArrays))
    set st__uiElement_onUIInit[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[39], Condition( function sa__RacesUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[39], function sa__RacesUI_onUIInit)
    set st__RacesUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__RacesUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_hide[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[39], Condition( function sa__RacesUI_hide))
    call TriggerAddAction(st__uiElement_hide[39], function sa__RacesUI_hide)
    set st__uiElement_show[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[39], Condition( function sa__RacesUI_show))
    call TriggerAddAction(st__uiElement_show[39], function sa__RacesUI_show)
    set st__uiElement_onDestroy[39] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onDestroy[39], Condition( function sa__RacesUI__disposeArrays))
    set st__uiElement_onClick[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onClick[41], Condition( function sa__RaceButtonUI_onClick))
    call TriggerAddAction(st__uiElement_onClick[41], function sa__RaceButtonUI_onClick)
    set st__uiElement_onHover[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[41], Condition( function sa__RaceButtonUI_onHover))
    call TriggerAddAction(st__uiElement_onHover[41], function sa__RaceButtonUI_onHover)
    set st__uiElement_onUnhover[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUnhover[41], Condition( function sa__RaceButtonUI_onUnhover))
    call TriggerAddAction(st__uiElement_onUnhover[41], function sa__RaceButtonUI_onUnhover)
    set st__uiElement_isHovered[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[41], Condition( function sa__RaceButtonUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[41], function sa__RaceButtonUI_isHovered)
    set st__uiElement_show[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[41], Condition( function sa__RaceButtonUI_show))
    call TriggerAddAction(st__uiElement_show[41], function sa__RaceButtonUI_show)
    set st__uiElement_hide[41] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[41], Condition( function sa__RaceButtonUI_hide))
    call TriggerAddAction(st__uiElement_hide[41], function sa__RaceButtonUI_hide)
    set st__RaceButtonUI_make = CreateTrigger()
    call TriggerAddCondition(st__RaceButtonUI_make, Condition( function sa__RaceButtonUI_make))
    set st__uiElement_onDestroy[41] = null
    set st__PickTimerUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_createFrame, Condition( function sa__PickTimerUI_createFrame))
    set st__uiElement_show[42] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[42], Condition( function sa__PickTimerUI_show))
    call TriggerAddAction(st__uiElement_show[42], function sa__PickTimerUI_show)
    set st__uiElement_hide[42] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[42], Condition( function sa__PickTimerUI_hide))
    call TriggerAddAction(st__uiElement_hide[42], function sa__PickTimerUI_hide)
    set st__PickTimerUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__PickTimerUI_make = CreateTrigger()
    call TriggerAddCondition(st__PickTimerUI_make, Condition( function sa__PickTimerUI_make))
    set st__uiElement_onDestroy[42] = null
    set st__uiElement_onPeriodic[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[43], Condition( function sa__TimerUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[43], function sa__TimerUI_onPeriodic)
    set st__TimerUI_createFrame = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_createFrame, Condition( function sa__TimerUI_createFrame))
    set st__TimerUI_stop = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_stop, Condition( function sa__TimerUI_stop))
    set st__uiElement_show[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[43], Condition( function sa__TimerUI_show))
    call TriggerAddAction(st__uiElement_show[43], function sa__TimerUI_show)
    set st__uiElement_hide[43] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_hide[43], Condition( function sa__TimerUI_hide))
    call TriggerAddAction(st__uiElement_hide[43], function sa__TimerUI_hide)
    set st__TimerUI_make = CreateTrigger()
    call TriggerAddCondition(st__TimerUI_make, Condition( function sa__TimerUI_make))
    set st__uiElement_onDestroy[43] = null
    set st__uiElement_onPeriodic[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onPeriodic[44], Condition( function sa__StatsUI_onPeriodic))
    call TriggerAddAction(st__uiElement_onPeriodic[44], function sa__StatsUI_onPeriodic)
    set st__uiElement_onUIInit[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onUIInit[44], Condition( function sa__StatsUI_onUIInit))
    call TriggerAddAction(st__uiElement_onUIInit[44], function sa__StatsUI_onUIInit)
    set st__uiElement_onHover[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_onHover[44], Condition( function sa__wonderfulStream_onCast))
    call TriggerAddAction(st__uiElement_onHover[44], function sa__wonderfulStream_onCast)
    set st__uiElement_show[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_show[44], Condition( function sa__StatsUI_show))
    call TriggerAddAction(st__uiElement_show[44], function sa__StatsUI_show)
    set st__uiElement_isHovered[44] = CreateTrigger()
    call TriggerAddCondition(st__uiElement_isHovered[44], Condition( function sa__StatsUI_isHovered))
    call TriggerAddAction(st__uiElement_isHovered[44], function sa__StatsUI_isHovered)
    set st__StatsUI_getByStrId = CreateTrigger()
    call TriggerAddCondition(st__StatsUI_getByStrId, Condition( function sa__WaitForPlayersUI_getByStrId))
    set st__uiElement_onDestroy[44] = null
    set st___prototype205[1] = CreateTrigger()
    call TriggerAddAction(st___prototype205[1], function sa___prototype205_getUnitMaxHealth)
    call TriggerAddCondition(st___prototype205[1], Condition(function sa___prototype205_getUnitMaxHealth))

    call ExecuteFunc("s__holyBolt_onInit")
    call ExecuteFunc("s__electroShield_onInit")
    call ExecuteFunc("s__obelisk_onInit")
    call ExecuteFunc("s__manaExp_onInit")
    call ExecuteFunc("s__wonderfulStream_onInit")
    call ExecuteFunc("s__capitalist_onInit")
    call ExecuteFunc("s__monolith_onInit")
    call ExecuteFunc("s__QRCodeUI_onInit")
    call ExecuteFunc("s__TalentsUI_onInit")
    call ExecuteFunc("s__RacesUI_onInit")
    call ExecuteFunc("s__StatsUI_onInit")
    call ExecuteFunc("s__WaitForPlayersUI_onInit")
endfunction

function sc___prototype205_evaluate takes integer i, unit a1 returns real
    set f__arg_unit1 = a1

    call TriggerEvaluate(st___prototype205[i])
    return f__result_real
endfunction

function sc___prototype205_execute takes integer i, unit a1 returns nothing
    set f__arg_unit1 = a1

    call TriggerExecute(st___prototype205[i])
endfunction
