// Нативки, которые раньше давал MemHack (чтение и запись памяти game.dll 1.26a).
// Мемхак из карты вырезан: движок должен реализовать их сам.
// Сигнатуры — те же, что были у функций MemHack, чтобы код карты не менялся.
// Фрейм везде — integer (раньше это был адрес CFrame в памяти).

// ============================== Юниты: статы ==============================

// Максимальное здоровье юнита.
native SetUnitMaxLife takes unit u, real newhp returns nothing
// Прибавить к максимальному здоровью (value может быть отрицательным).
native AddUnitMaxLife takes unit u, real value returns nothing
// Максимальная мана юнита.
native SetUnitMaxMana takes unit u, real newmp returns nothing
// Прибавить к максимальной мане.
native AddUnitMaxMana takes unit u, real value returns nothing
// Броня юнита.
native SetUnitArmour takes unit u, real armour returns nothing
// Прибавить к броне.
native AddUnitArmour takes unit u, real value returns nothing
// Прибавить к базовому урону атаки (поле 0xA0 структуры атаки).
native AddUnitBaseDamage takes unit u, integer bonus returns nothing
// Прибавить к бонусному (зелёному) урону атаки (поле 0xAC структуры атаки).
native AddUnitBonusDamage takes unit u, integer i returns nothing
// Прибавить к регенерации здоровья (в секунду).
native AddUnitLifeRegen takes unit u, real regen returns nothing
// Прибавить к регенерации маны (в секунду).
native AddUnitManaRegen takes unit u, real regen returns nothing
// Текущая регенерация здоровья виджета (в секунду).
native GetWidgetLifeRegen takes widget u returns real
// Поле структуры атаки юнита по смещению. Карта использует только 0xA0 — базовый урон.
native GetUnitAttackOffsetValue takes unit u, integer pOff returns integer
// Записать поле структуры атаки юнита по смещению. Карта использует только 0xA0 — базовый урон.
native SetUnitAttackOffsetValue takes unit u, integer offset, integer val returns nothing
// Модель юнита из его типа (поле umdl), путь.
native GetUnitBaseModel takes unit u returns string
// Сменить модель юнита; flag = true — сохранить цвет команды и анимацию.
native SetUnitModel takes unit u, string model, boolean flag returns nothing
// Немота (запрет заклинаний) включить/выключить.
native UnitApplySilence takes unit u, boolean flag returns nothing
// Запретить юниту атаковать.
native UnitDisableAttack takes unit u returns nothing
// Снова разрешить юниту атаковать.
native UnitEnableAttack takes unit u returns nothing
// Оглушить (add = true) или снять оглушение (add = false).
native UnitSetStunFlag takes unit u, boolean add returns nothing

// ============================== Юниты: способности ==============================

// Способность юнита сейчас на перезарядке.
native IsUnitAbilityOnCooldown takes unit u, integer aid returns boolean
// Запустить перезарядку способности на cd секунд.
native StartUnitAbilityCooldown takes unit u, integer aid, real cd returns nothing
// Время перезарядки способности: mode "+" — прибавить, "-" — отнять, иначе — задать.
native SetUnitAbilityCooldown takes unit u, integer aid, real seconds, string mode returns nothing
// Показать или скрыть кнопку способности.
native ShowUnitAbility takes unit u, integer aid, boolean flag returns nothing
// Стоимость маны способности из её типа на уровне level.
native GetAbilityBaseManaCostById takes integer aid, integer level returns integer
// Сразу применить способность на себя (без приказа и анимации каста).
native CastAbilityTargetSelf takes integer aid, unit source, integer lvl returns nothing
// Выдать способность, сразу применить по цели; remove = true — убрать её после.
native CastAbilityTargetWidget takes integer aid, unit source, widget target, integer lvl, boolean remove returns nothing
// Выдать способность, сразу применить по точке; remove = true — убрать её после.
native CastAbilityTargetGround takes integer aid, unit source, integer lvl, real targX, real targY, boolean remove returns nothing

// ============================== Эффекты ==============================

native SetEffectX takes effect e, real x returns nothing
native SetEffectY takes effect e, real y returns nothing
native SetEffectZ takes effect e, real z returns nothing
// Поворот эффекта по горизонтали, в радианах.
native GetEffectYaw takes effect e returns real
native SetEffectYaw takes effect e, real angle returns nothing
native SetEffectScale takes effect e, real scale returns nothing
// Цвет эффекта (0..255).
native SetEffectColourEx takes effect e, integer red, integer green, integer blue, integer alpha returns nothing
// Цвет и прозрачность эффекта (0..255).
native SetEffectVertexColour takes effect e, integer red, integer green, integer blue, integer alpha returns nothing
// Показать или скрыть эффект.
native ShowEffect takes effect e, boolean flag returns nothing

// ============================== Фреймы ==============================

// Корневой фрейм игрового интерфейса (родитель для фреймов карты).
native GetGameUI takes nothing returns integer
// Загрузить .toc со списком .fdf.
native LoadTOCFile takes string filename returns integer
// Создать фрейм из шаблона .fdf по имени (baseframe) под parent; priority — его номер (context).
native CreateCFrameByTagNameEx takes string baseframe, integer parent, integer unk1, integer createContext, integer priority returns integer
// Поставить точку point фрейма (0 — левый верхний угол) в абсолютные координаты экрана (0..0.8, 0..0.6).
native SetFrameAbsolutePoint takes integer pFrame, integer point, real x, real y returns integer
native SetFrameText takes integer pFrame, string text returns integer
native SetCLayoutFrameSize takes integer pFrame, real width, real height returns integer
native SetCLayoutFrameWidth takes integer pFrame, real width returns integer
// Текстура фона (backdrop); flag — режим из CBackdropFrame::SetTexture, карта всегда даёт false.
native SetCBackDropFrameTexture takes integer pFrame, string texturepath, boolean flag returns integer
// Прозрачность фрейма (0..255).
native SetCLayerAlpha takes integer pFrame, integer alpha returns integer
native ShowCLayer takes integer pFrame returns integer
native HideCLayer takes integer pFrame returns integer
// Фрейм под курсором мыши (локально у игрока), 0 — нет.
native FindCLayerUnderCursor takes nothing returns integer
// Нажата ли клавиша (локально); код клавиши — Windows VK (0x01 — левая кнопка мыши).
native IsKeyPressed takes integer vk_key_code returns boolean

// ============================== Система и файлы ==============================

// Извлечь файл из карты (MPQ) на диск, в папку игры.
native ExportFileFromMPQ takes string source, string dest returns boolean
// ShellExecute из WinAPI: command ("open"), path (программа), args.
native ShellExecute takes string command, string path, string args returns nothing
// Прочитать ключ из .ini (GetPrivateProfileString): файл, секция, ключ, значение по умолчанию.
native ReadStringFromFile takes string sfile, string ssection, string skey, string sdefval returns string

// ============================== Событие урона (имена из Reforged) ==============================

// Урон от атаки (не от заклинания).
native BlzGetEventIsAttack takes nothing returns boolean
// Тип атаки урона.
native BlzGetEventAttackType takes nothing returns attacktype
// Заменить урон события.
native BlzSetEventDamage takes real damage returns nothing
