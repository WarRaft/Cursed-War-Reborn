constant real BOOKWORM_XP_BUFF = 0.4
constant integer ZOMBIE_APOCALYPSIS_SPAWN_TIME = 5
constant string TIMELORD_ID = "timelord"
constant string COMMANDER_ID = "commander"
constant string PROLETARIAN_DICTATURE_ID = "proletariandictature"
string array s__TitleTalents

function talentsData__init takes nothing returns nothing
    set s__TitleTalents[0] = "Атака:"
    set s__TitleTalents[1] = "Защита:"
    set s__TitleTalents[2] = "Ресурсы:"
    set s__TitleTalents[3] = "Герои:"

    set s__TalentsId[0] = TIMELORD_ID
    set s__TalentsChoosePath[0] = "BTNFarSight.blp"
    set s__TalentsTitle[0] = "Повелитель Времени"
    set s__TalentsDesc[0] = "|c00FFFFFFДанный талант уменьшает время производства абсолютно всех воинов на " + R2SW(TIMELORD_TIME, 1, 2) + " секунды|r"
    set s__TalentsState[0] = TALENT_ACTIVE_STATE

    set s__TalentsId[1] = HOLODOMOR_ID
    set s__TalentsChoosePath[1] = "BTNMonsterLure.blp"
    set s__TalentsTitle[1] = "Голодомор"
    set s__TalentsDesc[1] = "|c00FFFFFFПонижает лимит воинов до " + I2S(HOLODOMOR_LIMIT) + ", лимит элитных воинов до " + I2S(HOLODOMOR_ELITE_LIMIT) + ", однако, повышает скорость ваших воинов на 25%, а при убийстве врагов они будут полностью восстанавливать здоровье. Повышение лимита от Ротации также будет ослаблено до 2 ед.|r"
    set s__TalentsState[1] = TALENT_ACTIVE_STATE

    set s__TalentsId[2] = ELITARY_ID
    set s__TalentsChoosePath[2] = "BTNDarkSummoning.blp"
    set s__TalentsTitle[2] = "Элитарий"
    set s__TalentsDesc[2] = "|c00FFFFFFВам сразу открывается доступ к элитным юнитам, а их лимит увеличивается до " + I2S(ELITARY_LIMIT) + " ед.Цена на элиту снижается на " + I2S(R2I(100 - ELITARY_PRICE_COEF * 100)) + "%.|r"
    set s__TalentsState[2] = TALENT_ACTIVE_STATE

    set s__TalentsId[3] = DALARAN_TOWERS_ID
    set s__TalentsChoosePath[3] = "BTNDalaranGuardTower.blp"
    set s__TalentsTitle[3] = "Даларанские башни"
    set s__TalentsDesc[3] = "|c00FFFFFFЗаменяет ваши башни на даларанские. При захвате здания, вокруг него будут появляться 4 мини-башни.|r"
    set s__TalentsState[3] = TALENT_ACTIVE_STATE

    set s__TalentsId[4] = SUICIDE_SQUAD_ID
    set s__TalentsChoosePath[4] = "BTNGoblinSapper.blp"
    set s__TalentsTitle[4] = "Отряд самоубийц"
    set s__TalentsDesc[4] = "|c00FFFFFFПри смерти ваши воины будут взрываться, не оставляя трупа и нанося всем противникам поблизости " + I2S(SUICIDE_SQUAD_DAMAGE) + " ед. урона.|r"
    set s__TalentsState[4] = TALENT_ACTIVE_STATE

    set s__TalentsId[5] = PROLETARIAN_ID
    set s__TalentsChoosePath[5] = "BTNPeasant.blp"
    set s__TalentsTitle[5] = "Пролетарий"
    set s__TalentsDesc[5] = "|c00FFFFFFПозволяет тренировать в главном здании рабочих, способных чинить и возводить башни.|r"
    set s__TalentsState[5] = TALENT_ACTIVE_STATE

    set s__TalentsId[6] = DISGUSTING_SIXES_ID
    set s__TalentsChoosePath[6] = "BTNBandit.blp"
    set s__TalentsTitle[6] = "Омерзительные шестерки"
    set s__TalentsDesc[6] = "|c00FFFFFFВы получаете доступ к усиленным наемникам, обычные же наемники становятся сильнее, а ваш лимит пищи повышается на " + I2S(DISGUSTING_SIXES_FOOD) + " ед, но при этом вы больше не можете производить армию.|r|n|nШавка +15"
    set s__TalentsState[6] = TALENT_ACTIVE_STATE

    set s__TalentsId[7] = FUNGI_FROM_YUGGOTH_ID
    set s__TalentsChoosePath[7] = "BTNSludgeCreature.blp"
    set s__TalentsTitle[7] = "Грибы с Юггота"
    set s__TalentsDesc[7] = "|c00FFFFFFВы теряете героя, но теперь при смерти вашего воина превращает случайного воина поблизости в монстра.|r|n|nНад ленгом, где скалистые вершины..."
    set s__TalentsState[7] = TALENT_ACTIVE_STATE

    set s__TalentsId[8] = ZOMBIE_APOCALYPSIS_ID
    set s__TalentsChoosePath[8] = "BTNZombie.blp"
    set s__TalentsTitle[8] = "Зомби Апокалипсис"
    set s__TalentsDesc[8] = "|c00FFFFFFЗаменяет вашего героя и всю вашу армию на более сильных зомби, способных заражать других, понижает время производства воинов на " + I2S(ZOMBIE_APOCALYPSIS_SPAWN_TIME) + " сек.|r|n|nА где блины..."
    set s__TalentsState[8] = TALENT_ACTIVE_STATE

    set s__TalentsId[9] = COMMANDER_ID
    set s__TalentsChoosePath[9] = "BTNHoldPosition.blp"
    set s__TalentsTitle[9] = "Полководец"
    set s__TalentsDesc[9] = "|c00FFFFFFПовышает здоровье всех ваших воинов и зданий на " + I2S(R2I(COMMANDER_COEF * 100.)) + "%.|r"
    set s__TalentsState[9] = TALENT_ACTIVE_STATE

    set s__TalentsId[10] = PROLETARIAN_DICTATURE_ID
    set s__TalentsChoosePath[10] = "BTNCommand.blp"
    set s__TalentsTitle[10] = "Диктатура пролетариата"
    set s__TalentsDesc[10] = "|c00FFFFFFВы теряете героя, но ваши юниты начинают выходить на " + R2SW(PROLETARIAN_DICTATURE_TIME, 1, 2) + " сек. раньше, а также прокачивают все базовые улучшения на 1 уровень.|r"
    set s__TalentsState[10] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[11] = EMPTY_ID
    set s__TalentsChoosePath[11] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[11] = "Неизвестно"
    set s__TalentsDesc[11] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[11] = EMPTY_ID

    //==========================================================

    set s__TalentsId[12] = TEAMPLAY_ID
    set s__TalentsChoosePath[12] = "BTNSpiritLink.blp"
    set s__TalentsTitle[12] = "Тимплей"
    set s__TalentsDesc[12] = "|c00FFFFFFКогда вы убиваете врага, все союзные герои на карте получают 100% опыта вместо 30% в ограниченной области.|r"
    set s__TalentsState[12] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[13] = GOLDENHORDE_ID
    set s__TalentsChoosePath[13] = "BTNGrunt.blp"
    set s__TalentsTitle[13] = "Золотая орда"
    set s__TalentsDesc[13] = "|c00FFFFFFКаждые " + I2S(R2I(GOLDEN_HORDE_PERIODIC)) + " секунд вы получаете " + I2S(GOLDEN_HORDE_GOLD) + " золота за каждого живого воина.|r"
    set s__TalentsState[13] = TALENT_ACTIVE_STATE

    set s__TalentsId[14] = CAPITALIST_ID
    set s__TalentsChoosePath[14] = "BTNChestOfGold.blp"
    set s__TalentsTitle[14] = "Капиталист"
    set s__TalentsDesc[14] = "|c00FFFFFFВ начале игры вы получаете " + I2S(CAPITALIST_GOLD_START) + " ед. золота и " + I2S(CAPITALIST_GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(CAPITALIST_GOLD_END) + " ед. золота на 30 минуте игры.|r"
    set s__TalentsState[14] = TALENT_ACTIVE_STATE

    set s__TalentsId[15] = MINER_ID
    set s__TalentsChoosePath[15] = "BTNGoldMine.blp"
    set s__TalentsTitle[15] = "Майнер"
    set s__TalentsDesc[15] = "|c00FFFFFFПовышает добычу золота с рудников и доход главного здания в " + I2S(MINER_COEF) + " раза, каждую 2 добычу золота.|r"
    set s__TalentsState[15] = TALENT_ON_UPDATE_STATE

    set s__TalentsId[16] = EMPTY_ID
    set s__TalentsChoosePath[16] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[16] = "Неизвестно"
    set s__TalentsDesc[16] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[16] = EMPTY_ID

    set s__TalentsId[17] = EMPTY_ID
    set s__TalentsChoosePath[17] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[17] = "Неизвестно"
    set s__TalentsDesc[17] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[17] = EMPTY_ID

    set s__TalentsId[18] = EMPTY_ID
    set s__TalentsChoosePath[18] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[18] = "Неизвестно"
    set s__TalentsDesc[18] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[18] = EMPTY_ID

    set s__TalentsId[19] = EMPTY_ID
    set s__TalentsChoosePath[19] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[19] = "Неизвестно"
    set s__TalentsDesc[19] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[19] = EMPTY_ID

    set s__TalentsId[20] = EMPTY_ID
    set s__TalentsChoosePath[20] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[20] = "Неизвестно"
    set s__TalentsDesc[20] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[20] = EMPTY_ID

    set s__TalentsId[21] = EMPTY_ID
    set s__TalentsChoosePath[21] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[21] = "Неизвестно"
    set s__TalentsDesc[21] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[21] = EMPTY_ID

    set s__TalentsId[22] = EMPTY_ID
    set s__TalentsChoosePath[22] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[22] = "Неизвестно"
    set s__TalentsDesc[22] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[22] = EMPTY_ID

    set s__TalentsId[23] = EMPTY_ID
    set s__TalentsChoosePath[23] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[23] = "Неизвестно"
    set s__TalentsDesc[23] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[23] = EMPTY_ID

    //============================================

    set s__TalentsId[24] = SOLOHERO_ID
    set s__TalentsChoosePath[24] = "BTNReincarnation.blp"
    set s__TalentsTitle[24] = "Один в поле воин"
    set s__TalentsDesc[24] = "|c00FFFFFFВы теряете возможность производить армию. Взамен ваш герой становится значительно сильнее, а награда за убийство возрастает на 50%. Начальный уровень героя: " + I2S(SOLOHERO_LVL) + "|r"
    set s__TalentsState[24] = TALENT_ACTIVE_STATE

    set s__TalentsId[25] = BOOKWORM_ID
    set s__TalentsChoosePath[25] = "BTNTomeOfRetraining.blp"
    set s__TalentsTitle[25] = "Книжный червь"
    set s__TalentsDesc[25] = "|c00FFFFFFПовышает опыт, получаемый героем за убийство, на " + I2S(R2I(BOOKWORM_XP_BUFF * 100.)) + "%.|r"
    set s__TalentsState[25] = TALENT_ACTIVE_STATE

    set s__TalentsId[26] = LICH_KING_ID
    set s__TalentsChoosePath[26] = "BTNLichKing.blp"
    set s__TalentsTitle[26] = "Король Лич"
    set s__TalentsDesc[26] = "|c00FFFFFFВаш герой заменяется на более сильного Короля Лича.|r"
    set s__TalentsState[26] = TALENT_ACTIVE_STATE

    set s__TalentsId[27] = MEGUMIN_ID
    set s__TalentsChoosePath[27] = "BTNMegumin.blp"
    set s__TalentsTitle[27] = "Девочка-курседочка"
    set s__TalentsDesc[27] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Мегумин.|r"
    set s__TalentsState[27] = TALENT_ACTIVE_STATE

    set s__TalentsId[28] = AQUA_ID
    set s__TalentsChoosePath[28] = "BTNAqua.blp"
    set s__TalentsTitle[28] = "Бесполезногиня"
    set s__TalentsDesc[28] = "|c00FFFFFFВаша армия полностью убирается, и ваш герой заменяется на более сильную Акву.|r"
    set s__TalentsState[28] = TALENT_ACTIVE_STATE

    set s__TalentsId[29] = PANDORA_BOX_ID
    set s__TalentsChoosePath[29] = "BTNMagicVault.blp"
    set s__TalentsTitle[29] = "Ящик Пандоры"
    set s__TalentsDesc[29] = "|c00FFFFFFВаш герой дополнительно получает случайный, но очень мощный предмет.|r"
    set s__TalentsState[29] = TALENT_ACTIVE_STATE

    set s__TalentsId[30] = EMPTY_ID
    set s__TalentsChoosePath[30] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[30] = "Неизвестно"
    set s__TalentsDesc[30] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[30] = EMPTY_ID

    set s__TalentsId[31] = EMPTY_ID
    set s__TalentsChoosePath[31] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[31] = "Неизвестно"
    set s__TalentsDesc[31] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[31] = EMPTY_ID

    set s__TalentsId[32] = EMPTY_ID
    set s__TalentsChoosePath[32] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[32] = "Неизвестно"
    set s__TalentsDesc[32] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[32] = EMPTY_ID

    set s__TalentsId[33] = EMPTY_ID
    set s__TalentsChoosePath[33] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[33] = "Неизвестно"
    set s__TalentsDesc[33] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[33] = EMPTY_ID

    set s__TalentsId[34] = EMPTY_ID
    set s__TalentsChoosePath[34] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[34] = "Неизвестно"
    set s__TalentsDesc[34] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[34] = EMPTY_ID

    set s__TalentsId[35] = EMPTY_ID
    set s__TalentsChoosePath[35] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[35] = "Неизвестно"
    set s__TalentsDesc[35] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"
    set s__TalentsState[35] = EMPTY_ID

    set s__TalentsId[36] = RANDOM_TALENT_ID
    set s__TalentsChoosePath[36] = "BTNSelectHeroOn.blp"
    set s__TalentsTitle[36] = "Случайный талант"
    set s__TalentsDesc[36] = "|c00FFFFFFВы получаете случайный талант и бонус в виде " + I2S(RANDOM_TALENT_GOLD) + " ед. начального золота.|r"
    set s__TalentsState[36] = TALENT_ACTIVE_STATE

endfunction
