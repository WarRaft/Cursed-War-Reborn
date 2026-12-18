string cannibalAchievement_TITLE = "Людоед"
string cannibalAchievement_REWARD = "Награда: Смерть юнита приносит 1 ед. золота."
string cannibalAchievement_ICON = "ReplaceableTextures\\CommandButtons\\BTNCannibalize.blp"
string cannibalAchievement_TASK = "Потерять 200 юнитов (0/200)."
quest cannibalAchievement_QUEST = null
questitem cannibalAchievement_TASK_ITEM = null

function cannibalAchievement_actions takes nothing returns nothing
    local User user = User.get(getOwnerId(GetTriggerUnit()))
    local User killUser = 0

    set user.stats.unitsDead = user.stats.unitsDead + 1

    if GetKillingUnit() != null then
        set killUser = User.get(getOwnerId(GetKillingUnit()))
        set killUser.stats.unitsKilled = killUser.stats.unitsKilled + 1
    endif

    if user.stats.unitsDead == 200 then
        if user.isLocalPlayer() then
            call QuestSetCompleted(cannibalAchievement_QUEST, true)
            call QuestItemSetCompleted(cannibalAchievement_TASK_ITEM, true)
        endif
    elseif user.stats.unitsDead > 200 then
        call AdjustPlayerStateBJ(1, user.playerObj, PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(user.playerObj , 1 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if user.isLocalPlayer() then
        call QuestItemSetDescription(cannibalAchievement_TASK_ITEM, "Потерять 200 юнитов (" + I2S(user.stats.unitsDead) + "/200)")
    endif
endfunction

function cannibalAchievement_init takes nothing returns nothing
    if unitDeathSignal != 0 then
        set cannibalAchievement_QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, cannibalAchievement_TITLE, cannibalAchievement_REWARD, cannibalAchievement_ICON)
    else
        set cannibalAchievement_QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "ANus", cannibalAchievement_REWARD, cannibalAchievement_ICON)
    endif
    set cannibalAchievement_TASK_ITEM = CreateQuestItemBJ(cannibalAchievement_QUEST, cannibalAchievement_TASK)

    call s__Signal_connect(unitDeathSignal, "cannibalAchievement_actions")
endfunction
