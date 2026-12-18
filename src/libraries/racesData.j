function racesData_init takes nothing returns nothing

    set RaceId[0] = ALLIANCE_ID
    set RaceChoosePath[0] = "BTNHumanCaptureFlag.blp"
    set RaceTitle[0] = "Альянс"
    set RaceDesc[0] = "|c00FFFFFFЭто союз людей, гномов и эльфов крови, они объединились для того чтобы дать отпор нежити и оркам, которые тероризировали на протяжении некоторого времени.|r"

    set RaceId[1] = HORDE_ID
    set RaceChoosePath[1] = "BTNOrcBattleStandard.blp"
    set RaceTitle[1] = "Орда"
    set RaceDesc[1] = "|c00FFFFFFЭто раса из мира Дренор. Орда истребила дренеев и вторглась в мир Азерота, неся с собой разрушение и гибель.|r"

    set RaceId[2] = UNDEAD_ID
    set RaceChoosePath[2] = "BTNSkeletonWarrior.blp"
    set RaceTitle[2] = "Нежить"
    set RaceDesc[2] = "|c00FFFFFFРаса, созданная Пылающим Легионом для сокрушения Азерота, перед вторжением, нежить вышла из-под его контроля. Она подчиняется Королю-личу — Нер’зулу, с которым впоследствии слился Артас.|r"

    set RaceId[3] = NIGHTELF_ID
    set RaceChoosePath[3] = "BTNArcher.blp"
    set RaceTitle[3] = "Ночные эльфы"
    set RaceDesc[3] = "|c00FFFFFFДо сих пор доподлинно неизвестно, от кого именно произошли Ночные эльфы. Тролли считают, что племя, нашедшее Колодец Вечности, было племенем троллей — и действительно, между двумя расами есть заметное внешнее сходство.|r"

    set RaceId[4] = DEMON_ID
    set RaceChoosePath[4] = "BTNCloakOfFlames.blp"
    set RaceTitle[4] = "Пылающий легион"
    set RaceDesc[4] = "|c00FFFFFFБесчисленная армия демонов, инферналов и падших рас, целью которой является уничтожение всего во Вселенной и воцарение хаоса. Они трижды вторгались на территорию Азерота, и каждой раз отбить атаку удавалось все большей ценой.|r"

    set RaceId[5] = EMPTY_ID
    set RaceChoosePath[5] = "BTNMetamorphosis.blp"
    set RaceTitle[5] = "Иллидари"
    set RaceDesc[5] = "|c00FFFFFFЯвляются фракцией Иллидана Ярость Бури, представляющей его слуг и особой элитной фракцией о его армии, состоящей из охотников на демонов. Под руководством охотника в нее вошли силы сломленных, нага, шиварры, и различные фракции, которые объединились под властью Предателя.|r"

    set RaceId[6] = EMPTY_ID
    set RaceChoosePath[6] = "BTNBansheeRanger.blp"
    set RaceTitle[6] = "Отрекшиеся"
    set RaceDesc[6] = "|c00FFFFFFФракция нежити, освободившаяся от влияния Плети и взявшая под контроль значительную часть Лордерона, опустошённого во время Третьей войны рыцарем смерти Артасом и его войсками. |r"

    set RaceId[7] = EMPTY_ID
    set RaceChoosePath[7] = "BTNFacelessOne.blp"
    set RaceTitle[7] = "Безликие"
    set RaceDesc[7] = "|c00FFFFFFТаинственные монстры, которые в основном обитают в Азжол-Нерубе и Ледяной Короне в Нордсколе. За прошедшие годы выяснилось, что они обитают во многих других местах. Всегда были связаны с разложением Пустоты или Древними богами и их творениями. Они сформированы из самой энергии и мясистых масс Древних богов.|r"

    set RaceId[8] = EMPTY_ID
    set RaceChoosePath[8] = "BTNForestTroll.blp"
    set RaceTitle[8] = "Лесные Тролли"
    set RaceDesc[8] = "|c00FFFFFFВпервые они появились в лесу - по крайней мере, в лесу не доминируют эльфы или другие мирные гуманоиды. Лесные тролли обвиняют других в неуважении, - особенно высших эльфов, которых они считают виновниками уничтожения их древней Родины. Они были в союзе с Ордой во времена Второй войны, отказавшись от ордынцев после их поражения. У лесных троллей культура племён, по началу такой же примитивной как и у их двоюродных братьев – тёмных троллей. Хотя, как отмечают многие, у лесных троллей репутация грозных воинов|r"

    set RaceId[9] = EMPTY_ID
    set RaceChoosePath[9] = "BTNChaosGrunt.blp"
    set RaceTitle[9] = "Орда Скверны"
    set RaceDesc[9] = "|c00FFFFFFРанее орки скверны и демоны подчинялись напрямую Магтеридону, который восседал в Черном Храме. Демонов привёл с собой в Дренор сам Магтеридон через врата, что открыл когда-то Нер'Зул. Почти всех тех орков, кто выжил, демоны принудили выпить своей крови, а те, кто её выпил ранее с радостью пошли служить демонам|r"

    set RaceId[10] = EMPTY_ID
    set RaceChoosePath[10] = "BTNNagaMyrmidon.blp"
    set RaceTitle[10] = "Наги"
    set RaceDesc[10] = "|c00FFFFFFЗмееподобный народ, обитающий в океанах и на побережьях Азерота. Мастера колдовства, умелые ремесленники, многочисленные и жестокие воины, наги, ведомые своей бессмертной королевой Азшарой, создали на дне океана великую Империю Назжатар и известны как одна из самых влиятельных независимых сил в Азероте. Несмотря на внешний вид, наги имеют общую родословную с современными ночными и кровавыми эльфами. Наги - Высокорожденные, составлявшие двор королевы Азшары ещё до Войны Древних, и их потомки, изменённые губительным влиянием Древних богов.|r"

    set RaceId[11] = EMPTY_ID
    set RaceChoosePath[11] = "BTNBandit.blp"
    set RaceTitle[11] = "Братство Справедливости"
    set RaceDesc[11] = "|c00FFFFFFСборище отморозков со всех восточных королевств. Им не составит труда ограбить королевский караван и победить в бою любого воина|r"

    set RaceId[12] = EMPTY_ID
    set RaceChoosePath[12] = "BTNSatyr.blp"
    set RaceTitle[12] = "Сатиры"
    set RaceDesc[12] = "|c00FFFFFFСатиры некогда были Высокорожденными ночными эльфами, приближенными королевы Азшары. В результате союза с Пылающим Легионом во времена Войны древних некоторые из этих эльфов превратились в козлоподобных существ первым из которых стал Ксавий.|r"

    set RaceId[13] = EMPTY_ID
    set RaceChoosePath[13] = "BTNSelectHeroOn.blp"
    set RaceTitle[13] = "Неизвестно"
    set RaceDesc[13] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[14] = EMPTY_ID
    set RaceChoosePath[14] = "BTNSelectHeroOn.blp"
    set RaceTitle[14] = "Неизвестно"
    set RaceDesc[14] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[15] = EMPTY_ID
    set RaceChoosePath[15] = "BTNSelectHeroOn.blp"
    set RaceTitle[15] = "Неизвестно"
    set RaceDesc[15] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[16] = EMPTY_ID
    set RaceChoosePath[16] = "BTNSelectHeroOn.blp"
    set RaceTitle[16] = "Неизвестно"
    set RaceDesc[16] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[17] = EMPTY_ID
    set RaceChoosePath[17] = "BTNSelectHeroOn.blp"
    set RaceTitle[17] = "Неизвестно"
    set RaceDesc[17] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[18] = EMPTY_ID
    set RaceChoosePath[18] = "BTNSelectHeroOn.blp"
    set RaceTitle[18] = "Неизвестно"
    set RaceDesc[18] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[19] = EMPTY_ID
    set RaceChoosePath[19] = "BTNSelectHeroOn.blp"
    set RaceTitle[19] = "Неизвестно"
    set RaceDesc[19] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[20] = EMPTY_ID
    set RaceChoosePath[20] = "BTNSelectHeroOn.blp"
    set RaceTitle[20] = "Неизвестно"
    set RaceDesc[20] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[21] = EMPTY_ID
    set RaceChoosePath[21] = "BTNSelectHeroOn.blp"
    set RaceTitle[21] = "Неизвестно"
    set RaceDesc[21] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[22] = EMPTY_ID
    set RaceChoosePath[22] = "BTNSelectHeroOn.blp"
    set RaceTitle[22] = "Неизвестно"
    set RaceDesc[22] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[23] = EMPTY_ID
    set RaceChoosePath[23] = "BTNSelectHeroOn.blp"
    set RaceTitle[23] = "Неизвестно"
    set RaceDesc[23] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[24] = EMPTY_ID
    set RaceChoosePath[24] = "BTNSelectHeroOn.blp"
    set RaceTitle[24] = "Неизвестно"
    set RaceDesc[24] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[25] = EMPTY_ID
    set RaceChoosePath[25] = "BTNSelectHeroOn.blp"
    set RaceTitle[25] = "Неизвестно"
    set RaceDesc[25] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[26] = EMPTY_ID
    set RaceChoosePath[26] = "BTNSelectHeroOn.blp"
    set RaceTitle[26] = "Неизвестно"
    set RaceDesc[26] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[27] = EMPTY_ID
    set RaceChoosePath[27] = "BTNSelectHeroOn.blp"
    set RaceTitle[27] = "Неизвестно"
    set RaceDesc[27] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[28] = EMPTY_ID
    set RaceChoosePath[28] = "BTNSelectHeroOn.blp"
    set RaceTitle[28] = "Неизвестно"
    set RaceDesc[28] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[29] = EMPTY_ID
    set RaceChoosePath[29] = "BTNSelectHeroOn.blp"
    set RaceTitle[29] = "Неизвестно"
    set RaceDesc[29] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[30] = EMPTY_ID
    set RaceChoosePath[30] = "BTNSelectHeroOn.blp"
    set RaceTitle[30] = "Неизвестно"
    set RaceDesc[30] = "|c00FFFFFFБудет доступно в следующих обновлениях...|r"

    set RaceId[31] = RANDOM_RACE_ID
    set RaceChoosePath[31] = "BTNSelectHeroOn.blp"
    set RaceTitle[31] = "Случайная раса"
    set RaceDesc[31] = "|c00FFFFFFВы получаете случайную расу и бонус в виде " + I2S(RANDOM_RACE_GOLD) + " ед. начального золота.|r"
endfunction
