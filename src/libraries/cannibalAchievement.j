string cannibalAchievement___TITLE = "Людоед"
string cannibalAchievement___REWARD = "Награда: Смерть юнита приносит 1 ед. золота."
string cannibalAchievement___ICON = "ReplaceableTextures\\CommandButtons\\BTNCannibalize.blp"
string cannibalAchievement___TASK = "Потерять 200 юнитов (0/200)."
quest cannibalAchievement___QUEST = null
questitem cannibalAchievement___TASK_ITEM = null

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
            call QuestSetCompleted(cannibalAchievement___QUEST, true)
            call QuestItemSetCompleted(cannibalAchievement___TASK_ITEM, true)
        endif
    elseif s__Stats_unitsDead[s__User_stats[user]] > 200 then
        call AdjustPlayerStateBJ(1, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 1 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(cannibalAchievement___TASK_ITEM, "Потерять 200 юнитов (" + I2S(s__Stats_unitsDead[s__User_stats[user]]) + "/200)")
    endif
endfunction

function cannibalAchievement___init takes nothing returns nothing
    if unitDeathSignal != 0 then
        set cannibalAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, cannibalAchievement___TITLE, cannibalAchievement___REWARD, cannibalAchievement___ICON)
    else
        set cannibalAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "ANus", cannibalAchievement___REWARD, cannibalAchievement___ICON)
    endif
    set cannibalAchievement___TASK_ITEM = CreateQuestItemBJ(cannibalAchievement___QUEST, cannibalAchievement___TASK)

    call s__Signal_connect(unitDeathSignal, "cannibalAchievement_actions")
endfunction
