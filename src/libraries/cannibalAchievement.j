string cannibalAchievement_TITLE = "Людоед"
string cannibalAchievement_REWARD = "Награда: Смерть юнита приносит 1 ед. золота."
string cannibalAchievement_ICON = "ReplaceableTextures\\CommandButtons\\BTNCannibalize.blp"
string cannibalAchievement_TASK = "Потерять 200 юнитов (0/200)."
quest cannibalAchievement_QUEST = null
questitem cannibalAchievement_TASK_ITEM = null

function cannibalAchievement_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local integer killUser = 0

    set s__Stats_unitsDead[s__User_stats[user]] = s__Stats_unitsDead[s__User_stats[user]] + 1

    if GetKillingUnit() != null then
        set killUser = sc__User_get(getOwnerId(GetKillingUnit()))
        set s__Stats_unitsKilled[s__User_stats[killUser]] = s__Stats_unitsKilled[s__User_stats[killUser]] + 1
    endif

    if s__Stats_unitsDead[s__User_stats[user]] == 200 then
        if s__User_isLocalPlayer(user) then
            call QuestSetCompleted(cannibalAchievement_QUEST, true)
            call QuestItemSetCompleted(cannibalAchievement_TASK_ITEM, true)
        endif
    elseif s__Stats_unitsDead[s__User_stats[user]] > 200 then
        call AdjustPlayerStateBJ(1, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 1 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(cannibalAchievement_TASK_ITEM, "Потерять 200 юнитов (" + I2S(s__Stats_unitsDead[s__User_stats[user]]) + "/200)")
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
