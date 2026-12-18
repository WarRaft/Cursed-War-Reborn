string dalbaebAchievement_TITLE = "Долбоеб"
string dalbaebAchievement_REWARD = "Награда: Смерть героя приносит 25 ед. золота."
string dalbaebAchievement_ICON = "ReplaceableTextures\\CommandButtons\\BTNSpiritLink.blp"
string dalbaebAchievement_TASK = "Погибнуть героем 10 раз (0/10)."
quest dalbaebAchievement_QUEST = null
questitem dalbaebAchievement_TASK_ITEM = null

function dalbaebAchievement_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local integer killUser = 0

    set s__Stats_heroDeaths[s__User_stats[user]] = s__Stats_heroDeaths[s__User_stats[user]] + 1
    if GetKillingUnit() != null then
        set killUser = sc__User_get(getOwnerId(GetKillingUnit()))
        set s__Stats_heroKills[s__User_stats[killUser]] = s__Stats_heroKills[s__User_stats[killUser]] + 1
    endif

    if s__Stats_heroDeaths[s__User_stats[user]] == 10 then
        if s__User_isLocalPlayer(user) then
            call QuestSetCompleted(dalbaebAchievement_QUEST, true)
            call QuestItemSetCompleted(dalbaebAchievement_TASK_ITEM, true)
        endif
    elseif s__Stats_heroDeaths[s__User_stats[user]] > 10 then
        call AdjustPlayerStateBJ(25, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 25 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(dalbaebAchievement_TASK_ITEM, "Погибнуть героем 10 раз (" + I2S(s__Stats_heroDeaths[s__User_stats[user]]) + "/10)")
    endif
endfunction

function dalbaebAchievement_init takes nothing returns nothing
    set dalbaebAchievement_QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, dalbaebAchievement_TITLE, dalbaebAchievement_REWARD, dalbaebAchievement_ICON)
    set dalbaebAchievement_TASK_ITEM = CreateQuestItemBJ(dalbaebAchievement_QUEST, dalbaebAchievement_TASK)

    call s__Signal_connect(heroDeathSignal, "dalbaebAchievement_actions")
endfunction
