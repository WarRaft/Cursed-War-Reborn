constant real BOOKWORM_XP_BUFF = 0.4
constant integer ZOMBIE_APOCALYPSIS_SPAWN_TIME = 5
constant string TIMELORD_ID = "timelord"
constant string COMMANDER_ID = "commander"
constant string PROLETARIAN_DICTATURE_ID = "proletariandictature"
string array TitleTalents[4]

function talentsData_init takes nothing returns nothing
    set TitleTalents[0] = "Атака:"
    set TitleTalents[1] = "Защита:"
    set TitleTalents[2] = "Ресурсы:"
    set TitleTalents[3] = "Герои:"

    set TalentsId[0] = TIMELORD_ID
    set TalentsChoosePath[0] = "BTNFarSight.blp"
    set TalentsTitle[0] = "Повелитель Времени"
    set TalentsDesc[0] = "|c00FFFFFFДанный талант уменьшает время производства абсолютно всех воинов на " + R2SW(TIMELORD_TIME, 1, 2) + " секунды|r"
    set TalentsState[0] = TALENT_ACTIVE_STATE

    set TalentsId[1] = HOLODOMOR_ID
    set TalentsChoosePath[1] = "BTNMonsterLure.blp"
    set TalentsTitle[1] = "Голодомор"
    set TalentsDesc[1] = "|c00FFFFFFПонижает лимит воинов до " + I2S(HOLODOMOR_LIMIT) + ", лимит элитных воинов до " + I2S(HOLODOMOR_ELITE_LIMIT) + ", однако, повышает скорость ваших воинов на 25%, а при убийстве врагов они будут полностью восстанавливать здоровье. Повышение лимита от Ротации также будет ослаблено до 2 ед.|r"
    set TalentsState[1] = TALENT_ACTIVE_STATE

    set TalentsId[2] = ELITARY_ID
    set TalentsChoosePath[2] = "BTNDarkSummoning.blp"
    set TalentsTitle[2] = "Элитарий"
    set TalentsDesc[2] = "|c00FFFFFFВам сразу открывается доступ к элитным юнитам, а их лимит увеличивается до " + I2S(ELITARY_LIMIT) + " ед.Цена на элиту снижается на " + I2S(R2I(100 - ELITARY_PRICE_COEF * 100)) + "%.|r"
    set TalentsState[2] = TALENT_ACTIVE_STATE

    set TalentsId[3] = DALARAN_TOWERS_ID
    set TalentsChoosePath[3] = "BTNDalaranGuardTower.blp"
    set TalentsTitle[3] = "Даларанские башни"
    set TalentsDesc[3] = "|c00FFFFFFЗаменяет ваши башни на даларанские. При захвате здания, вокруг него будут появляться 4 мини-башни.|r"
    set TalentsState[3] = TALENT_ACTIVE_STATE

    set TalentsId[4] = SUICIDE_SQUAD_ID
    set TalentsChoosePath[4] = "BTNGoblinSapper.blp"
    set TalentsTitle[4] = "Отряд самоубийц"
    set TalentsDesc[4] = "|c00FFFFFFПри смерти ваши воины будут взрываться, не оставляя трупа и нанося всем противникам поблизости " + I2S(SUICIDE_SQUAD_DAMAGE) + " ед. урона.|r"
    set TalentsState[4] = TALENT_ACTIVE_STATE

    set TalentsId[5] = PROLETARIAN_ID
    set TalentsChoosePath[5] = "BTNPeasant.blp"
    set TalentsTitle[5] = "Пролетарий"
    set TalentsDesc[5] = "|c00FFFFFFПозволяет тренировать в главном здании рабочих, способных чинить и возводить башни.|r"
    set TalentsState[5] = TALENT_ACTIVE_STATE

    set TalentsId[6] = DISGUSTING_SIXES_ID
    set TalentsChoosePath[6] = "BTNBandit.blp"
    set TalentsTitle[6] = "Омерзительные шестерки"
    set TalentsDesc[6] = "|c00FFFFFFВы получаете доступ к усиленным наемникам, обычные же наемники становятся сильнее, а ваш лимит пищи повышается на " + I2S(DISGUSTING_SIXES_FOOD) + " ед, но при этом вы больше не можете производить армию.|r|n|nШавка +15"
    set TalentsState[6] = TALENT_ACTIVE_STATE

    set TalentsId[7] = FUNGI_FROM_YUGGOTH_ID
    set TalentsChoosePath[7] = "BTNSludgeCreature.blp"
    set TalentsTitle[7] = "Грибы с Юггота"
    set TalentsDesc[7] = "|c00FFFFFFВы теряете героя, но теперь при смерти вашего воина превращает случайного воина поблизости в монстра.|r|n|nНад ленгом, где скалистые вершины..."
    set TalentsState[7] = TALENT_ACTIVE_STATE

    set TalentsId[8] = ZOMBIE_APOCALYPSIS_ID
    set TalentsChoosePath[8] = "BTNZombie.blp"
    set TalentsTitle[8] = "Зомби Апокалипсис"
    set TalentsDesc[8] = "|c00FFFFFFЗаменяет вашего героя и всю вашу армию на более сильных зомби, способных заражать других, понижает время производства воинов на " + I2S(ZOMBIE_APOCALYPSIS_SPAWN_TIME) + " сек.|r|n|nА где блины..."
    set TalentsState[8] = TALENT_ACTIVE_STATE

    set TalentsId[9] = COMMANDER_ID
    set TalentsChoosePath[9] = "BTNHoldPosition.blp"
    set TalentsTitle[9] = "Полководец"
    set TalentsDesc[9] = "|c00FFFFFFПовышает здоровье всех ваших воинов и зданий на " + I2S(R2I(COMMANDER_COEF * 100.)) + "%.|r"
    set TalentsState[9] = TALENT_ACTIVE_STATE

    set TalentsId[10] = PROLETARIAN_DICTATURE_ID
    set TalentsChoosePath[10] = "BTNCommand.blp"
    set TalentsTitle[10] = "Диктатура пролетариата"
    set TalentsDesc[10] = "|c00FFFFFFВы теряете героя, но ваши юниты начинают выходить на " + R2SW(PROLETARIAN_DICTATURE_TIME, 1, 2) + " сек. раньше, а также прокачивают все базовые улучшения на 1 уровень.|r"
    set TalentsState[10] = TALENT_ON_UPDATE_STATE

    set TalentsId[11] = EMPTY_ID
    set TalentsChoosePath[11] = "BTNSelectHeroOn.blp"
    set TalentsTitle[11] = "Неизвестно"
    set TalentsDesc[11] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[11] = EMPTY_ID

    //==========================================================

    set TalentsId[12] = TEAMPLAY_ID
    set TalentsChoosePath[12] = "BTNSpiritLink.blp"
    set TalentsTitle[12] = "Тимплей"
    set TalentsDesc[12] = "|c00FFFFFFКогда вы убиваете врага, все союзные герои на карте получают 100% опыта вместо 30% в ограниченной области.|r"
    set TalentsState[12] = TALENT_ON_UPDATE_STATE

    set TalentsId[13] = GOLDENHORDE_ID
    set TalentsChoosePath[13] = "BTNGrunt.blp"
    set TalentsTitle[13] = "Золотая орда"
    set TalentsDesc[13] = "|c00FFFFFFКаждые " + I2S(R2I(GOLDEN_HORDE_PERIODIC)) + " секунд вы получаете " + I2S(GOLDEN_HORDE_GOLD) + " золота за каждого живого воина.|r"
    set TalentsState[13] = TALENT_ACTIVE_STATE

    set TalentsId[14] = CAPITALIST_ID
    set TalentsChoosePath[14] = "BTNChestOfGold.blp"
    set TalentsTitle[14] = "Капиталист"
    set TalentsDesc[14] = "|c00FFFFFFВ начале игры вы получаете " + I2S(CAPITALIST_GOLD_START) + " ед. золота и " + I2S(CAPITALIST_GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(CAPITALIST_GOLD_END) + " ед. золота на 30 минуте игры.|r"
    set TalentsState[14] = TALENT_ACTIVE_STATE

    set TalentsId[15] = MINER_ID
    set TalentsChoosePath[15] = "BTNGoldMine.blp"
    set TalentsTitle[15] = "Майнер"
    set TalentsDesc[15] = "|c00FFFFFFПовышает добычу золота с рудников и доход главного здания в " + I2S(MINER_COEF) + " раза, каждую 2 добычу золота.|r"
    set TalentsState[15] = TALENT_ON_UPDATE_STATE

    set TalentsId[16] = EMPTY_ID
    set TalentsChoosePath[16] = "BTNSelectHeroOn.blp"
    set TalentsTitle[16] = "Неизвестно"
    set TalentsDesc[16] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[16] = EMPTY_ID

    set TalentsId[17] = EMPTY_ID
    set TalentsChoosePath[17] = "BTNSelectHeroOn.blp"
    set TalentsTitle[17] = "Неизвестно"
    set TalentsDesc[17] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[17] = EMPTY_ID

    set TalentsId[18] = EMPTY_ID
    set TalentsChoosePath[18] = "BTNSelectHeroOn.blp"
    set TalentsTitle[18] = "Неизвестно"
    set TalentsDesc[18] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[18] = EMPTY_ID

    set TalentsId[19] = EMPTY_ID
    set TalentsChoosePath[19] = "BTNSelectHeroOn.blp"
    set TalentsTitle[19] = "Неизвестно"
    set TalentsDesc[19] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[19] = EMPTY_ID

    set TalentsId[20] = EMPTY_ID
    set TalentsChoosePath[20] = "BTNSelectHeroOn.blp"
    set TalentsTitle[20] = "Неизвестно"
    set TalentsDesc[20] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[20] = EMPTY_ID

    set TalentsId[21] = EMPTY_ID
    set TalentsChoosePath[21] = "BTNSelectHeroOn.blp"
    set TalentsTitle[21] = "Неизвестно"
    set TalentsDesc[21] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[21] = EMPTY_ID

    set TalentsId[22] = EMPTY_ID
    set TalentsChoosePath[22] = "BTNSelectHeroOn.blp"
    set TalentsTitle[22] = "Неизвестно"
    set TalentsDesc[22] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[22] = EMPTY_ID

    set TalentsId[23] = EMPTY_ID
    set TalentsChoosePath[23] = "BTNSelectHeroOn.blp"
    set TalentsTitle[23] = "Неизвестно"
    set TalentsDesc[23] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[23] = EMPTY_ID

    //============================================

    set TalentsId[24] = SOLOHERO_ID
    set TalentsChoosePath[24] = "BTNReincarnation.blp"
    set TalentsTitle[24] = "Один в поле воин"
    set TalentsDesc[24] = "|c00FFFFFFВы теряете возможность производить армию. Взамен ваш герой становится значительно сильнее, а награда за убийство возрастает на 50%. Начальный уровень героя: " + I2S(SOLOHERO_LVL) + "|r"
    set TalentsState[24] = TALENT_ACTIVE_STATE

    set TalentsId[25] = BOOKWORM_ID
    set TalentsChoosePath[25] = "BTNTomeOfRetraining.blp"
    set TalentsTitle[25] = "Книжный червь"
    set TalentsDesc[25] = "|c00FFFFFFПовышает опыт, получаемый героем за убийство, на " + I2S(R2I(BOOKWORM_XP_BUFF * 100.)) + "%.|r"
    set TalentsState[25] = TALENT_ACTIVE_STATE

    set TalentsId[26] = LICH_KING_ID
    set TalentsChoosePath[26] = "BTNLichKing.blp"
    set TalentsTitle[26] = "Король Лич"
    set TalentsDesc[26] = "|c00FFFFFFВаш герой заменяется на более сильного Короля Лича.|r"
    set TalentsState[26] = TALENT_ACTIVE_STATE

    set TalentsId[27] = MEGUMIN_ID
    set TalentsChoosePath[27] = "BTNMegumin.blp"
    set TalentsTitle[27] = "Девочка-курседочка"
    set TalentsDesc[27] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Мегумин.|r"
    set TalentsState[27] = TALENT_ACTIVE_STATE

    set TalentsId[28] = AQUA_ID
    set TalentsChoosePath[28] = "BTNAqua.blp"
    set TalentsTitle[28] = "Бесполезногиня"
    set TalentsDesc[28] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Акву.|r"
    set TalentsState[28] = TALENT_ACTIVE_STATE

    set TalentsId[29] = PANDORA_BOX_ID
    set TalentsChoosePath[29] = "BTNMagicVault.blp"
    set TalentsTitle[29] = "Ящик Пандоры"
    set TalentsDesc[29] = "|c00FFFFFFВаш герой дополнительно получает случайный, но очень мощный предмет.|r"
    set TalentsState[29] = TALENT_ACTIVE_STATE

    set TalentsId[30] = EMPTY_ID
    set TalentsChoosePath[30] = "BTNSelectHeroOn.blp"
    set TalentsTitle[30] = "Неизвестно"
    set TalentsDesc[30] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[30] = EMPTY_ID

    set TalentsId[31] = EMPTY_ID
    set TalentsChoosePath[31] = "BTNSelectHeroOn.blp"
    set TalentsTitle[31] = "Неизвестно"
    set TalentsDesc[31] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[31] = EMPTY_ID

    set TalentsId[32] = EMPTY_ID
    set TalentsChoosePath[32] = "BTNSelectHeroOn.blp"
    set TalentsTitle[32] = "Неизвестно"
    set TalentsDesc[32] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[32] = EMPTY_ID

    set TalentsId[33] = EMPTY_ID
    set TalentsChoosePath[33] = "BTNSelectHeroOn.blp"
    set TalentsTitle[33] = "Неизвестно"
    set TalentsDesc[33] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[33] = EMPTY_ID

    set TalentsId[34] = EMPTY_ID
    set TalentsChoosePath[34] = "BTNSelectHeroOn.blp"
    set TalentsTitle[34] = "Неизвестно"
    set TalentsDesc[34] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[34] = EMPTY_ID

    set TalentsId[35] = EMPTY_ID
    set TalentsChoosePath[35] = "BTNSelectHeroOn.blp"
    set TalentsTitle[35] = "Неизвестно"
    set TalentsDesc[35] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set TalentsState[35] = EMPTY_ID

    set TalentsId[36] = RANDOM_TALENT_ID
    set TalentsChoosePath[36] = "BTNSelectHeroOn.blp"
    set TalentsTitle[36] = "Случайный талант"
    set TalentsDesc[36] = "|c00FFFFFFВы получаете случайный талант и бонус в виде " + I2S(RANDOM_TALENT_GOLD) + " ед. начального золота.|r"
    set TalentsState[36] = TALENT_ACTIVE_STATE

endfunction
