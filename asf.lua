-- asf.lua
-- Auto Smart Farm — вкладка в стиле Jungle Bot

local VERSION = "1.9.1.7"

local translations = {
    en = {
        asf_v5_role = "Farm area",
        asf_v5_any = "All camps",
        asf_v5_carry = "1 • Safe lane",
        asf_v5_mid = "2 • Mid",
        asf_v5_off = "3 • Offlane",
        asf_v5_custom = "Custom camps",
    asf_v5_custom_tip = "Custom camps: click your camps on the map in a match. Green = selected.",
    asf_edit_camps = "Select camps on map",
        asf_v5_quiet = "Ignore unless threatened",
        asf_v5_busy = "Skip occupied waves",
        asf_v5_meld = "Meld + attack on neutrals",
        asf_v5_later = "Later",
        asf_v5_ok = "Got it",
        asf_v5_next = "Next",
        asf_v5_prev = "Back",
        asf_v5_ready = "Ready to reload",
        asf_v5_whats = "What’s new",
        asf_leg = "Maximum distance to next camp",
        asf_report = "Ideas and bug reports on Telegram",
        asf_group_main = "Main settings",
        asf_safe = "Stay on allied side", asf_map = "Show territory map", asf_double = "Try stacking two nearby camps",
        asf_lane_radius = "Maximum distance to wave", asf_lane_interval = "Recheck waves (seconds)",
        asf_defend_nearby = "Prioritize waves at nearby allied towers",
        asf_mana_reserve = "Mana reserve after abilities and items", asf_tango = "Buy Tango at the home shop",
        asf_disperser = "Use Disperser on yourself while moving",
        asf_patterns = "Farm Pattern", asf_route = "Farm route", asf_travel = "Combat and movement",
        asf_route_mode = "Priority", asf_nearest = "Closest", asf_gold = "Gold per minute", asf_xp = "XP per minute",
        asf_route_radius_full = "Search radius", asf_route_depth = "Maximum route points",
        asf_ancients = "Include ancient creeps", asf_waves = "Include lane waves",
        asf_unknown = "Scout unchecked camps", asf_route_draw = "Show numbered route",
        asf_keep_range = "Keep attack distance", asf_manta_split = "Send Manta to another camp",
        asf_mjollnir = "Cast Mjollnir on hero", asf_blink = "Blink between farm points",
        asf_blink_tip = "Use blink items and movement abilities (Blink, Waveform, etc.) to move between farm points.\nMovement abilities are not cast on creeps in camps",
        asf_group_spots = "Spots settings",
        asf_group_farm = "Farm settings",
        asf_group_inv = "Inventory settings",
        asf_group_lanes = "Lanes settings",
        asf_enable = "Enable",
        asf_enable_tip = "Turns the script on",
        asf_auto_enable = "Auto enable",
        asf_auto_enable_tip = "Enable automatically when game starts",
        asf_toggle_key = "Toggle key",
        asf_toggle_key_tip = "Key to toggle script on/off",
        asf_lock_camera = "Lock camera on hero",
        asf_lock_camera_tip = "Keep camera focused on your hero",
        asf_enemy_units = "Enemy reaction",
        asf_enemy_units_tip = "What to do with enemy units",
        asf_enemy_behavior = "Enemy response",
        asf_enemy_react_radius = "Enemy detection distance",
        asf_enemy_kill = "Disable then retreat",
        asf_enemy_ignore = "Retreat immediately",
        asf_flee_radius = "React to enemy in radius",
        asf_flee_radius_tip = "Retreat until the nearest enemy is outside the safe distance",
        asf_tango_hp = "Buy Tango at or below this HP",
        asf_use_items = "Use items",
        asf_use_items_tip = "Use items during farming",
        asf_use_abilities = "Use abilities",
        asf_use_abilities_tip = "Use abilities during farming",
        asf_ability_pick = "Abilities to use while farming",
        asf_ability_pick_tip = "Choose which of your hero's abilities the script may use while farming creeps.\nThe list follows the current hero. Ultimates are disabled by default.\nMovement abilities are used for travel between farm points, not on creeps in camps.",
        asf_learn_skills = "Learn skills",
        asf_learn_skills_tip = "Auto-learn skills",
        asf_destroy_trees = "Destroy trees",
        asf_destroy_trees_tip = "Destroy trees blocking camps",
        asf_auto_stack = "Auto-stack",
        asf_auto_stack_tip = "Auto-stack neutral camps",
        asf_min_level = "Min level for camp",
        asf_min_level_tip = "Minimum hero level to farm ancient camp",
        asf_collect_lotuses = "Collect Lotuses",
        asf_collect_lotuses_tip = "Collect lotuses",
        asf_buy_use = "Buy & Use",
        asf_buy_use_tip = "Buy and use consumables",
        asf_buy_builds = "Buy by Builds Helper",
        asf_buy_builds_tip = "Buy items from builds helper",
        asf_buy_quickbuy = "Buy from quickbuy",
        asf_buy_quickbuy_tip = "Buy items from quickbuy",
        asf_use_tp = "Use teleport",
        asf_use_tp_tip = "Use teleport to heal or defend",
        asf_defend_lanes = "Defend lanes",
        asf_defend_lanes_tip = "Defend lanes when needed",
        asf_free_lane = "Free lane at start",
        asf_free_lane_tip = "Go to free lane at start",
        asf_lane_mode = "Lane mode",
        asf_lane_mode_tip = "Last hit: attack lane creeps only for last hits and denies.\nPush lane: also attack creeps to push the wave",
        asf_lane_last_hit = "Last hit & deny",
        asf_lane_push = "Push lane (hit creeps)",
        asf_orb = "Auto Orb for last hits",
        asf_orb_tip = "Use attack-modifier abilities (Frost Arrows, Poison Attack, Burning Spear, etc.) to secure last hits and harass.\nAllowed abilities are chosen in the farm ability list.",
        asf_harass = "Harass enemy heroes",
        asf_harass_tip = "Attack the enemy hero in lane when no last hit is available and it is safe",
        asf_hit_and_run = "Hit and run",
        asf_hit_and_run_tip = "Step back after each attack to avoid creep damage",
        asf_danger_hp = "Immediate retreat HP",
        asf_danger_hp_tip = "Retreat immediately from nearby enemies at this HP or lower",
        asf_group_update = "Auto Update",
        asf_upd_auto = "Auto-update",
        asf_upd_auto_tip = "Check GitHub for a new version every 5 minutes and install it automatically.\nReloading scripts waits until you are out of a match.",
        asf_upd_status = "Auto-update status",
        asf_upd_status_tip = "Current version and update state",
        asf_upd_notes = "What's new",
        asf_upd_check = "Check for updates",
        asf_upd_check_tip = "Check GitHub for a newer version of Auto Smart Farm",
        asf_upd_btn_install = "Update",
        asf_upd_btn_reload = "Reload scripts",
        asf_upd_st_idle = "Version %s (checks GitHub every hour)",
        asf_upd_st_idle_off = "Version %s (auto-update off)",
        asf_upd_st_checking = "Checking for updates...",
        asf_upd_st_latest = "Latest version %s",
        asf_upd_st_available = "Version %s is available",
        asf_upd_st_downloading = "Downloading %s...",
        asf_upd_st_done = "Updated to %s, reload scripts",
        asf_upd_st_reloading = "Updated to %s, reloading scripts...",
        asf_upd_err_net = "GitHub did not answer. Check connection / VPN and try again",
        asf_upd_err_file = "Downloaded file is invalid, try again later",
        asf_upd_err_write = "Cannot write script file, update manually",
        asf_upd_err_path = "Script file not found, update manually",
        asf_upd_err_unset = "Update repository is not configured",
        asf_upd_banner_title = "New version %s is available",
        asf_upd_banner_sub = "Auto Smart Farm • you have %s",
        asf_upd_banner_downloading = "Downloading %s...",
        asf_upd_banner_updated = "Updated to %s — reload scripts to apply",
        asf_upd_banner_whats_new = "Updated to %s — what's new",
        asf_upd_banner_footer = "Script settings → Auto Update",
        asf_upd_banner_no_notes = "Changelog is not available yet",
    },
    ru = {
        asf_v5_role = "Область фарма",
        asf_v5_any = "Все кемпы",
        asf_v5_carry = "1 • Лёгкая линия",
        asf_v5_mid = "2 • Центр",
        asf_v5_off = "3 • Сложная линия",
        asf_v5_custom = "Свои кемпы",
    asf_v5_custom_tip = "В матче нажимайте на свои лагеря на карте. Зелёные выбраны.",
    asf_edit_camps = "Выбрать кемпы на карте",
        asf_v5_quiet = "Игнорировать без угрозы",
        asf_v5_busy = "Пропускать занятые волны",
        asf_v5_meld = "Meld + атака по нейтралам",
        asf_v5_later = "Позже",
        asf_v5_ok = "Понятно",
        asf_v5_next = "Далее",
        asf_v5_prev = "Назад",
        asf_v5_ready = "Готово к перезагрузке",
        asf_v5_whats = "Что нового",
        asf_leg = "Макс. расстояние до следующего кемпа",
        asf_report = "Идеи и ошибки в Telegram",
        asf_group_main = "Основные настройки",
        asf_safe = "Фармить только на своей стороне", asf_map = "Показывать карту территории", asf_double = "Пробовать стак двух соседних кемпов",
        asf_lane_radius = "Максимальная дистанция до волны", asf_lane_interval = "Проверять волны каждые (сек.)",
        asf_defend_nearby = "В приоритете волны у ближайших союзных вышек",
        asf_mana_reserve = "Остаток маны после навыков и предметов", asf_tango = "Покупать Tango у своего магазина",
        asf_disperser = "Применять Disperser на себя в движении",
        asf_patterns = "Паттерн фарма", asf_route = "Маршрут фарма", asf_travel = "Бой и перемещение",
        asf_route_mode = "Приоритет", asf_nearest = "Ближайшие", asf_gold = "Золото в минуту", asf_xp = "Опыт в минуту",
        asf_route_radius_full = "Радиус поиска по своей половине карты", asf_route_depth = "Максимум точек маршрута",
        asf_ancients = "Учитывать древних крипов", asf_waves = "Учитывать волны на линиях",
        asf_unknown = "Проверять неизвестные кемпы", asf_route_draw = "Показывать маршрут с номерами",
        asf_keep_range = "Держать дистанцию атаки", asf_manta_split = "Отправлять Манту на другой кемп",
        asf_mjollnir = "Применять Мьёлнир на себя", asf_blink = "Использовать блинк для маршрута",
        asf_blink_tip = "Использовать предметы-блинки и способности-перемещения (Blink, Waveform и т.п.) для перехода между точками фарма.\nСпособности-перемещения не применяются по крипам в кемпах",
        asf_group_spots = "Настройки спотов",
        asf_group_farm = "Настройки фарма",
        asf_group_inv = "Настройки инвентаря",
        asf_group_lanes = "Настройки линий",
        asf_enable = "Включить",
        asf_enable_tip = "Включает скрипт",
        asf_auto_enable = "Автоматическое включение",
        asf_auto_enable_tip = "Автоматически включать при старте игры",
        asf_toggle_key = "Клавиша включения",
        asf_toggle_key_tip = "Клавиша для включения/выключения скрипта",
        asf_lock_camera = "Зафиксировать камеру на герое",
        asf_lock_camera_tip = "Камера следует за героем",
        asf_enemy_units = "Реакция на врага",
        asf_enemy_units_tip = "Что делать с вражескими юнитами",
        asf_enemy_behavior = "Реакция героя",
        asf_enemy_react_radius = "Радиус обнаружения врага",
        asf_enemy_kill = "Задержать и отойти",
        asf_enemy_ignore = "Сразу отойти",
        asf_flee_radius = "Реагировать на врага в радиусе",
        asf_flee_radius_tip = "Отходить, пока ближайший враг не окажется за безопасной дистанцией",
        asf_tango_hp = "Покупать Tango при таком HP или ниже",
        asf_use_items = "Использовать предметы",
        asf_use_items_tip = "Использовать предметы во время фарма",
        asf_use_abilities = "Использовать способности",
        asf_use_abilities_tip = "Использовать способности во время фарма",
        asf_ability_pick = "Способности для фарма",
        asf_ability_pick_tip = "Выберите, какие способности героя скрипт может применять при фарме крипов.\nСписок обновляется для текущего героя. Ультимейты по умолчанию отключены.\nСпособности-перемещения используются для перехода между точками фарма, а не по крипам в кемпах.",
        asf_learn_skills = "Изучать навыки",
        asf_learn_skills_tip = "Автоматически изучать навыки",
        asf_destroy_trees = "Уничтожать деревья",
        asf_destroy_trees_tip = "Уничтожать деревья, мешающие кемпам",
        asf_auto_stack = "Авто-стак",
        asf_auto_stack_tip = "Автоматически стакать нейтральные кемпы",
        asf_min_level = "Минимальный уровень для лагеря",
        asf_min_level_tip = "Минимальный уровень героя для фарма древних",
        asf_collect_lotuses = "Собрать Лотосы",
        asf_collect_lotuses_tip = "Собирать лотосы",
        asf_buy_use = "Buy & Use",
        asf_buy_use_tip = "Покупать и использовать расходники",
        asf_buy_builds = "Buy by Builds Helper",
        asf_buy_builds_tip = "Покупать предметы по сборкам",
        asf_buy_quickbuy = "Купить предметы из быстрого",
        asf_buy_quickbuy_tip = "Покупать предметы из быстрой покупки",
        asf_use_tp = "Использование телепорта",
        asf_use_tp_tip = "Использовать телепорт для лечения или защиты",
        asf_defend_lanes = "Defend Lanes",
        asf_defend_lanes_tip = "Защищать линии при необходимости",
        asf_free_lane = "Free Lane at Start",
        asf_free_lane_tip = "Идти на свободную линию в начале",
        asf_lane_mode = "Режим линии",
        asf_lane_mode_tip = "Last hit: атаковать крипов на линии только для добивания и деная.\nPush lane: бить крипов, чтобы пушить волну",
        asf_lane_last_hit = "Добивание (last hit / deny)",
        asf_lane_push = "Пушить линию (бить крипов)",
        asf_orb = "Auto Orb для добивания",
        asf_orb_tip = "Использовать способности-модификаторы атаки (Frost Arrows, Poison Attack, Burning Spear и т.п.) для добивания и хараса.\nРазрешённые способности выбираются в списке способностей для фарма.",
        asf_harass = "Харасить вражеских героев",
        asf_harass_tip = "Атаковать вражеского героя на линии, когда нет добивания и это безопасно",
        asf_hit_and_run = "Ударил — отступил (hit and run)",
        asf_hit_and_run_tip = "Отходить после каждой атаки, чтобы не получать урон от крипов",
        asf_danger_hp = "HP для немедленного отступления",
        asf_danger_hp_tip = "Немедленно отступать от врагов рядом при таком HP или ниже",
        asf_group_update = "Автообновление",
        asf_upd_auto = "Автообновление",
        asf_upd_auto_tip = "Проверять GitHub на новую версию каждые 5 минут и устанавливать её автоматически.\nПерезагрузка скриптов произойдёт только вне матча.",
        asf_upd_status = "Состояние автообновления",
        asf_upd_status_tip = "Текущая версия и состояние обновления",
        asf_upd_notes = "Что нового",
        asf_upd_check = "Проверить обновления",
        asf_upd_check_tip = "Проверить на GitHub новую версию Auto Smart Farm",
        asf_upd_btn_install = "Обновить",
        asf_upd_btn_reload = "Перезагрузить скрипты",
        asf_upd_st_idle = "Версия %s (проверка GitHub раз в час)",
        asf_upd_st_idle_off = "Версия %s (автообновление выключено)",
        asf_upd_st_checking = "Проверяю обновления...",
        asf_upd_st_latest = "Последняя версия %s",
        asf_upd_st_available = "Доступна версия %s",
        asf_upd_st_downloading = "Скачиваю %s...",
        asf_upd_st_done = "Обновлено до %s, перезагрузите скрипты",
        asf_upd_st_reloading = "Обновлено до %s, перезагружаю скрипты...",
        asf_upd_err_net = "GitHub не ответил. Проверьте сеть / VPN и попробуйте снова",
        asf_upd_err_file = "Скачанный файл повреждён, попробуйте позже",
        asf_upd_err_write = "Не удалось записать файл скрипта, обновите вручную",
        asf_upd_err_path = "Файл скрипта не найден, обновите вручную",
        asf_upd_err_unset = "Репозиторий обновлений не настроен",
        asf_upd_banner_title = "Вышло обновление %s",
        asf_upd_banner_sub = "Auto Smart Farm • у вас %s",
        asf_upd_banner_downloading = "Скачиваю обновление %s...",
        asf_upd_banner_updated = "Обновлено до %s — перезагрузите скрипты",
        asf_upd_banner_whats_new = "Обновлено до %s — что нового",
        asf_upd_banner_footer = "Настройки скрипта → Автообновление",
        asf_upd_banner_no_notes = "Список изменений пока недоступен",
    },
}

-- The shared localizer may load after ASF. Keep menu keys stable on both paths.
local localization
if qLocalization and type(qLocalization.new) == "function" then
    localization = qLocalization.new(translations)
else
    local ok, lang = pcall(function()
        local setting = Menu.Find("SettingsHidden", "", "", "", "Main", "Language")
        return setting:List()[setting:Get() + 1]:lower()
    end)
    local dict = ok and (lang:find("ru") or lang:find("рус")) and translations.ru or translations.en
    local function tr(k) return dict[k] or translations.en[k] or k end
    local controls = {Switch=true, Slider=true, Bind=true, Combo=true, MultiSelect=true, Label=true, Button=true}
    local function wrap(obj)
        return setmetatable({}, { __index = function(proxy, method)
            local fn = obj[method]
            if type(fn) ~= "function" then return fn end
            if method ~= "Create" and method ~= "ToolTip" and not controls[method] then
                local forward = function(_, ...) return fn(obj, ...) end
                rawset(proxy, method, forward)
                return forward
            end
            return function(_, key, ...)
                if method == "ToolTip" then return fn(obj, tr(key), ...) end
                local result = fn(obj, key, ...)
                if method == "Create" then
                    if result.ForceLocalization and dict[key] then result:ForceLocalization(tr(key)) end
                    return wrap(result)
                end
                if type(key) == "string" and dict[key] and result and result.ForceLocalization then
                    result:ForceLocalization(tr(key))
                    if method == "Combo" and result.Update then
                        local labels = {}
                        for i, label in ipairs((...)) do labels[i] = tr(label) end
                        result:Update(labels)
                    end
                    return wrap(result)
                end
                return result
            end
        end })
    end
    localization = { Get = tr, WrapLibrary = function(menu)
        return { Create = function(...) return wrap(menu.Create(...)) end }
    end }
end
local UI = localization.WrapLibrary(Menu)
local ui = {}
local pin_camps = false

do
    local tab = UI.Create("Scripts", "Scripts", "Auto Push & Farm")
    tab:Icon("\u{f1bb}")
    local page = tab:Create("Auto Farm")

    local g_main  = page:Create("asf_group_main",  Enum.GroupSide.Left)
    local g_spots = page:Create("asf_group_spots", Enum.GroupSide.Left)
    local g_farm  = page:Create("asf_group_farm",  Enum.GroupSide.Right)
    local g_inv   = page:Create("asf_group_inv",   Enum.GroupSide.Right)
    local g_lanes = page:Create("asf_group_lanes", Enum.GroupSide.Right)

    ui.enable = g_main:Switch("asf_enable", false, "\u{f011}")
    ui.enable:ToolTip("asf_enable_tip")
    ui.auto_enable = g_main:Switch("asf_auto_enable", false, "\u{f023}")
    ui.auto_enable:ToolTip("asf_auto_enable_tip")
    ui.toggle_key = g_main:Bind("asf_toggle_key", Enum.ButtonCode.KEY_NONE, "\u{f11c}")
    ui.toggle_key:ToolTip("asf_toggle_key_tip")
    ui.lock_camera = g_main:Switch("asf_lock_camera", false, "\u{f03e}")
    ui.lock_camera:ToolTip("asf_lock_camera_tip")
    ui.enemy_units = g_main:Combo("asf_enemy_behavior", { "asf_enemy_kill", "asf_enemy_ignore", "asf_v5_quiet" }, 1)
    ui.enemy_units:ToolTip("asf_enemy_units_tip")
    ui.flee_radius = g_main:Slider("asf_enemy_react_radius", 0, 3000, 1600, "%d")
    ui.flee_radius:Icon("\u{f071}")
    ui.flee_radius:ToolTip("asf_flee_radius_tip")

    ui.auto_stack = g_spots:Switch("asf_auto_stack", true, "\u{f1b2}")
    ui.auto_stack:ToolTip("asf_auto_stack_tip")
    ui.double_stack = g_spots:Switch("asf_double", true)
    ui.min_level = g_spots:Slider("asf_min_level", 1, 20, 3, "%d")
    ui.min_level:Icon("\u{f0e7}")
    ui.min_level:ToolTip("asf_min_level_tip")
    ui.collect_lotuses = g_spots:Switch("asf_collect_lotuses", true, "\u{f043}")
    ui.collect_lotuses:ToolTip("asf_collect_lotuses_tip")


    ui.use_items = g_farm:Switch("asf_use_items", true, "\u{f0c9}")
    ui.use_items:ToolTip("asf_use_items_tip")
    ui.use_abilities = g_farm:Switch("asf_use_abilities", true, "\u{f0e7}")
    ui.use_abilities:ToolTip("asf_use_abilities_tip")
    ui.ability_picker = g_farm:MultiSelect("asf_ability_pick", {}, true)
    ui.ability_picker:Icon("\u{f0e7}")
    ui.ability_picker:ToolTip("asf_ability_pick_tip")
    ui.mana_reserve = g_farm:Slider("asf_mana_reserve", 0, 100, 25, "%d%%")
    ui.learn_skills = g_farm:Switch("asf_learn_skills", true, "\u{f19d}")
    ui.learn_skills:ToolTip("asf_learn_skills_tip")
    ui.destroy_trees = g_farm:Switch("asf_destroy_trees", true, "\u{f1b8}")
    ui.destroy_trees:ToolTip("asf_destroy_trees_tip")

    ui.buy_tango = g_inv:Switch("asf_tango", true, "\u{f06c}")
    ui.tango_hp = g_inv:Slider("asf_tango_hp", 10, 90, 45, "%d%%")
    ui.tango_hp:ToolTip("asf_tango_hp")
    ui.buy_quickbuy = g_inv:Switch("asf_buy_quickbuy", true, "\u{f0c9}")
    ui.buy_quickbuy:ToolTip("asf_buy_quickbuy_tip")
    ui.use_tp = g_inv:Switch("asf_use_tp", true, "\u{f0c9}")
    ui.use_tp:ToolTip("asf_use_tp_tip")

    ui.busy = g_lanes:Switch("asf_v5_busy", true)
    ui.waves = g_lanes:Switch("asf_waves", true)
    ui.defend_nearby = g_lanes:Switch("asf_defend_nearby", true)
    ui.lane_radius = g_lanes:Slider("asf_lane_radius", 500, 4000, 2200, "%d")
    ui.lane_interval = g_lanes:Slider("asf_lane_interval", 1, 10, 3, "%d")
    ui.safe = g_lanes:Switch("asf_safe", true)
    ui.territory_map = g_lanes:Switch("asf_map", true)
    ui.lane_mode = g_lanes:Combo("asf_lane_mode", { "asf_lane_last_hit", "asf_lane_push" }, 0)
    ui.lane_mode:ToolTip("asf_lane_mode_tip")
    ui.orb = g_lanes:Switch("asf_orb", true)
    ui.orb:ToolTip("asf_orb_tip")
    ui.harass = g_lanes:Switch("asf_harass", true)
    ui.harass:ToolTip("asf_harass_tip")
    ui.hit_and_run = g_lanes:Switch("asf_hit_and_run", true)
    ui.hit_and_run:ToolTip("asf_hit_and_run_tip")
    ui.danger_hp = g_lanes:Slider("asf_danger_hp", 10, 90, 55, "%d%%")
    ui.danger_hp:ToolTip("asf_danger_hp_tip")

    local patterns = tab:Create("Farm Pattern")
    local route = patterns:Create("asf_route", Enum.GroupSide.Left)
    local travel = patterns:Create("asf_travel", Enum.GroupSide.Right)
    ui.role = route:Combo("asf_v5_role", {"asf_v5_any", "asf_v5_carry", "asf_v5_mid", "asf_v5_off", "asf_v5_custom"}, 0)
    ui.role:ToolTip("asf_v5_custom_tip")
ui.edit_camps = route:Button("asf_edit_camps", function()
    ui.role:Set(4)
    pin_camps = true
end)
    ui.meld = travel:Switch("asf_v5_meld", true)
    ui.route_mode = route:Combo("asf_route_mode", { "asf_nearest", "asf_gold", "asf_xp" }, 0)
    ui.route_radius = route:Slider("asf_route_radius_full", 1000, 14000, 12000, "%d")
    ui.leg = route:Slider("asf_leg", 1500, 6000, 3600, "%d")
    ui.route_depth = route:Slider("asf_route_depth", 1, 5, 3, "%d")
    ui.ancients = route:Switch("asf_ancients", true)
    ui.unknown = route:Switch("asf_unknown", true)
    ui.route_draw = route:Switch("asf_route_draw", true)
    ui.keep_range = travel:Switch("asf_keep_range", true)
    ui.manta_split = travel:Switch("asf_manta_split", true)
    ui.mjollnir = travel:Switch("asf_mjollnir", true)
    ui.blink = travel:Switch("asf_blink", true)
    ui.blink:ToolTip("asf_blink_tip")
    ui.disperser = travel:Switch("asf_disperser", true)

    local g_upd = page:Create("asf_group_update", Enum.GroupSide.Left)
    ui.upd_auto = g_upd:Switch("asf_upd_auto", true, "\u{f021}")
    ui.upd_auto:ToolTip("asf_upd_auto_tip")
    ui.upd_status = g_upd:Label("asf_upd_status", "\u{f05a}")
    ui.upd_status:ToolTip("asf_upd_status_tip")
    ui.upd_button = g_upd:Button("asf_upd_check", function() end)
    ui.upd_button:Icon("\u{f019}")
    ui.upd_button:ToolTip("asf_upd_check_tip")
    ui.upd_notes = g_upd:Button("asf_upd_notes", function() end)
    ui.report = g_upd:Label("asf_report", "\u{f188}")
    ui.report:ToolTip("asf_report")
    ui.report:ForceLocalization("TG @autosmartfarmbot | v" .. VERSION)
end

-- ============================================================
--  ЛОГИКА АВТОФАРМА
-- ============================================================

local ASF = {}
local TICK = 0.15
local SCOUT_RADIUS = 350
local CAMP_RADIUS = 850
local STACK_DISTANCE = 1050
local current, stack, last_stack_minute
local last_tick, last_game_time, last_order, last_status
local next_cast = 0
local returning = false
local visited = {}
local active_hero
local route, cleared, blocked_until = {}, {}, {}
local manta_pending, manta_units, manta_camp, manta_origin
local manta_at, plan_at, route_settings = 0, 0, nil
local wave_scan, wave_at = {}, -math.huge
local last_approach, attack_at, next_range_move = nil, -math.huge, -math.huge
local travel_watch
local match = {}
local allied_point
local last_error_at = -math.huge

local function log(message)
    local line = "[Auto Smart Farm " .. VERSION .. "] " .. message
    if Log and Log.Write then Log.Write(line) else print(line) end
end

local function status(code, message)
    if last_status == code then return end
    last_status = code
    log(message)
end

local function distance(a, b)
    local dx, dy = a.x - b.x, a.y - b.y
    return math.sqrt(dx * dx + dy * dy)
end

local function reset()
    current, stack, last_stack_minute = nil, nil, nil
    last_tick, last_order, last_status = nil, nil, nil
    visited, returning, next_cast = {}, false, 0
    route, cleared, blocked_until, wave_scan = {}, {}, {}, {}
    wave_at = -math.huge
    manta_pending, manta_units, manta_camp, manta_origin = nil, nil, nil, nil
    manta_at, plan_at, route_settings = 0, 0, nil
    last_approach, attack_at, next_range_move = nil, -math.huge, -math.huge
    travel_watch, last_error_at = nil, -math.huge
    match = {}
end

local function issue(now, kind, target, callback, force)
    if not force and last_order and last_order.kind == kind and last_order.target == target
        and now - last_order.at < (kind == "attack" and 1.4 or 0.65) then
        return
    end
    callback()
    last_order = { kind = kind, target = target, at = now }
    return true
end

local function move(hero, point, key, now)
    if allied_point(hero, point) then
        return issue(now, "move", key, function() NPC.MoveTo(hero, point, false, false) end)
    end
end

local function attack(hero, player, creep, now, force)
    if issue(now, "attack", creep, function() Player.AttackTarget(player, hero, creep) end, force) then
        attack_at = now
    end
end

local function side_score(hero, point)
    local team = Entity.GetTeamNum(hero)
    return (team == 2 and point.x + point.y <= -120) or (team == 3 and point.x + point.y >= 120)
end

allied_point = function(hero, point)
    if not point then return false end
    if not ui.safe:Get() then return true end
    local team = Entity.GetTeamNum(hero)
    return (team == 2 or team == 3) and side_score(hero, point)
end

function ASF.campSelected(hero, c)
    local mode = ui.role:Get()
    if mode == 0 then return true end
    if mode == 4 then
        local key = string.format("spot_%d_%d", math.floor(c.point.x), math.floor(c.point.y))
        match.selected = match.selected or {}
        if match.selected[key] == nil then
            local ok, value = pcall(function() return Config.ReadString("AutoSmartFarm",key,"0") end)
            match.selected[key] = ok and tostring(value) == "1"
        end
        return match.selected[key], key
    end
    local offset = (c.point.x - c.point.y) * (Entity.GetTeamNum(hero)==2 and 1 or -1)
    return (mode==1 and offset>1800) or (mode==2 and math.abs(offset)<=3600) or (mode==3 and offset < -1800)
end

function ASF.waveBusy(hero,p)
    if not ui.busy:Get() then return false end
    for _,other in pairs(NPCs.InRadius(p,720,Entity.GetTeamNum(hero),Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_ENEMY) or {}) do
        if other~=hero and Entity.IsAlive(other) and (not Entity.IsDormant or not Entity.IsDormant(other))
            and (NPC.GetUnitName and NPC.GetUnitName(other) or ""):find("^npc_dota_hero_")
            and (not NPC.IsIllusion or not NPC.IsIllusion(other)) then
            if Entity.GetTeamNum(other)~=Entity.GetTeamNum(hero) then return true end
            local victim=NPC.GetAttackTarget and NPC.GetAttackTarget(other)
            if victim and enemy_lane_creep(victim,Entity.GetTeamNum(hero)) then return true end
        end
    end
    return false
end

local function camp_list()
    local list = {}
    local spots = LIB_HEROES_DATA and LIB_HEROES_DATA.jungle_spots
    if type(spots) == "table" then
        for index, spot in pairs(spots) do
            local point = spot.pos
            local box = spot.box
            if not point and box and box.min and box.max then
                local a, b = box.min, box.max
                point = Vector((a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2)
            end
            if point then
                local radius = CAMP_RADIUS
                if box and box.min and box.max then
                    radius = math.max(radius, math.max(box.max.x - box.min.x, box.max.y - box.min.y) / 2 + 150)
                end
                list[#list + 1] = { key = "spot:" .. tostring(spot.index or index), point = point,
                    box = box, radius = spot.radius or radius, kind = spot.kind, ancient = spot.ancient == true, team = spot.team }
            end
        end
    end
    if #list == 0 and Camps and Camps.GetAll then
        for index, entity in pairs(Camps.GetAll() or {}) do
            local box
            if Camp and Camp.GetCampBox then
                local ok, value = pcall(Camp.GetCampBox, entity)
                if ok then box = value end
            end
            local point = box and box.min and box.max
                and Vector((box.min.x + box.max.x) / 2, (box.min.y + box.max.y) / 2, (box.min.z + box.max.z) / 2)
                or Entity.GetAbsOrigin(entity)
            if point then
                local radius = CAMP_RADIUS
                if box and box.min and box.max then
                    radius = math.max(radius, math.max(box.max.x - box.min.x, box.max.y - box.min.y) / 2 + 150)
                end
                list[#list + 1] = { key = "camp:" .. tostring(index), point = point, box = box, radius = radius,
                    kind = Camp and Camp.GetType and Camp.GetType(entity) }
            end
        end
    end
    return list
end

local function is_lane_creep(unit)
    if not Entity.IsAlive(unit) then return false end
    if Entity.IsDormant and Entity.IsDormant(unit) then return false end
    if NPC.IsLaneCreep and NPC.IsLaneCreep(unit) then return true end
    local name = NPC.GetUnitName and NPC.GetUnitName(unit) or ""
    return name:find("^npc_dota_creep_goodguys_") ~= nil
        or name:find("^npc_dota_creep_badguys_") ~= nil
        or name == "npc_dota_goodguys_siege" or name == "npc_dota_badguys_siege"
end

local function enemy_lane_creep(unit, team)
    return is_lane_creep(unit) and Entity.GetTeamNum(unit) ~= team
end

local function nearby_tower_wave(hero, origin, now)
    if not (ui.waves:Get() and ui.defend_nearby:Get() and Towers and Towers.GetAll) then return end
    local team, radius = Entity.GetTeamNum(hero), ui.lane_radius:Get()
    local best, best_priority, best_distance
    for _, tower in pairs(Towers.GetAll() or {}) do
        if Entity.IsAlive(tower) and Entity.GetTeamNum(tower) == team then
            local tower_pos = Entity.GetAbsOrigin(tower)
            if tower_pos and distance(origin, tower_pos) <= radius then
                for _, unit in pairs(NPCs.InRadius(tower_pos, 750, team, Enum.TeamType.TEAM_ENEMY) or {}) do
                    if enemy_lane_creep(unit, team)
                        and (not Entity.IsDormant or not Entity.IsDormant(unit)) then
                        local point = Entity.GetAbsOrigin(unit)
                        local key = "defend:" .. tostring(tower)
                        if allied_point(hero, point) and not ASF.waveBusy(hero,point) and now >= (blocked_until[key] or 0) then
                            local d = distance(origin, point)
                            local attack_target
                            if NPC.GetAttackTarget then
                                local ok, target = pcall(NPC.GetAttackTarget, unit)
                                if ok then attack_target = target end
                            end
                            local priority = attack_target == tower and 1 or 0
                            if d <= radius and (not best or priority > best_priority
                                or (priority == best_priority and d < best_distance)) then
                                best = { key = key, wave = true, tower = tower, anchor = unit, point = point, radius = 625 }
                                best_priority, best_distance = priority, d
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

local function find_creep(hero, hero_pos, camp, level)
    local team = Entity.GetTeamNum(hero)
    local filter = Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_ENEMY
    if camp.wave and camp.anchor and Entity.IsAlive(camp.anchor)
        and (not Entity.IsDormant or not Entity.IsDormant(camp.anchor)) then
        camp.point = Entity.GetAbsOrigin(camp.anchor) or camp.point
    end
    local units
    if camp.wave then
        units = NPCs.InRadius(camp.point, camp.radius, team, Enum.TeamType.TEAM_ENEMY)
    else
        units = NPCs.InRadius(camp.point, camp.radius or CAMP_RADIUS, team, filter, true, true)
    end
    local closest, best_dist, has_ancient = nil, math.huge, false
    local members = {}
    camp.members = camp.members or {}
    for _, unit in pairs(units or {}) do
        local lane = enemy_lane_creep(unit, team)
        local eligible = (camp.wave and lane)
            or (not camp.wave and not lane and (not NPC.IsNeutral or NPC.IsNeutral(unit)))
        if eligible and Entity.IsAlive(unit) and (camp.wave or NPC.IsCreep(unit))
            and (not Entity.IsDormant or not Entity.IsDormant(unit))
            and (camp.wave or not NPC.IsVisible or NPC.IsVisible(unit))
            and (not NPC.IsWaitingToSpawn or not NPC.IsWaitingToSpawn(unit)) then
            local point = Entity.GetAbsOrigin(unit)
            local box = camp.box
            if allied_point(hero, point) and (camp.members[unit] or not box or not box.min or not box.max
                or (point.x >= box.min.x - 100 and point.x <= box.max.x + 100
                    and point.y >= box.min.y - 100 and point.y <= box.max.y + 100)) then
                if NPC.IsAncient and NPC.IsAncient(unit)
                    and (not ui.ancients:Get() or level < ui.min_level:Get()) then
                    has_ancient = true
                else
                    members[#members + 1] = unit
                    camp.members[unit] = true
                    local d = distance(hero_pos, point)
                    if d < best_dist then closest, best_dist = unit, d end
                end
            end
        end
    end
    return closest, best_dist, has_ancient, members
end

local estimates = {
    [0] = { 56, 90, 1500 }, [1] = { 82, 129, 2200 },
    [2] = { 103, 159, 3000 }, [3] = { 158, 314, 5500 },
}
local function get_number(get, fallback, ...)
    if type(get) == "function" then
        local ok, result = pcall(get, ...)
        if ok and type(result) == "number" and result == result and result < math.huge then return result end
    end
    return fallback
end

-- ============================================================
--  Автообновление (GitHub)
-- ============================================================
-- What to upload to the GitHub repository:
--   <UPDATE_BRANCH>: asf.lua       — this script (version inside VERSION)
--   <UPDATE_BRANCH>: version.txt   — plain text with the latest version, e.g. 1.9.1.1
--   <UPDATE_BRANCH>: changelog.txt — release notes for the latest version
-- Leave UPDATE_REPO empty ("") to keep the updater inert (no network requests).

local UPDATE_REPO = "yozihack/auto-smart-farm" -- "user/repo" on GitHub
local UPDATE_BRANCH = "main"
local UPDATE_FILE = "asf.lua"
local UPDATE_VERSION_FILE = "version.txt"
local UPDATE_CHANGELOG_FILE = "changelog.txt"
local UPDATE_CONFIG = "AutoSmartFarm"
local UPDATE_BANNER_SECONDS = math.huge

-- Embedded fallback notes in case changelog.txt is missing in the repository.
local LOCAL_CHANGELOG = {
    ["1.9.1.7"] = {
        "Invoker больше не спамит Quas, Wex, Exort и Invoke вместо атаки по крипам.",
    },
    ["1.9.1.6"] = {
        "В Farm Pattern появилась кнопка «Выбрать кемпы на карте».",
        "Выбор работает даже при выключенном фарме и скрытой карте территории.",
        "Увеличены точки и область клика. Добавлен счётчик выбранных кемпов.",
        "Баннер обновления больше не блокирует выбор кемпов вне своих кнопок.",
    },
    ["1.9.1.5"] = {
        "Крупная карточка обновления с кнопками и страницами. Автопроверка каждые 5 минут.",
        "Паттерн фарма: выбор роли или своих кемпов на карте.",
        "Режим «Игнорировать без угрозы» и пропуск занятых волн.",
        "Уточнены добивания и возврат после стака. Герой реже бросает начатый кемп.",
        "Templar Assassin: отдельный переключатель Meld с атакой по цели.",
    },
    ["1.9.1.4"] = {
        "Волны проверяются и во время фарма леса. После линии возможен возврат к кемпу.",
        "Новый лимит до кемпа — 3600. Поиск волн — до 4000.",
        "Повторная проверка кемпов после стака и пропадания крипов.",
        "Отключён авто-Meld, сглажена камера, добавлен запуск без qLocalizer.",
        "Обновлены перезагрузка и плашка. Добавлена кнопка «Что нового».",
    },
    ["1.9.1.2"] = { "Блок «Автообновление» перенесён в левую колонку под «Настройки спотов»." },
    ["1.9.1.1"] = {
        "В разделе обновлений теперь видны @autosmartfarmbot и версия скрипта.",
        "В Telegram можно предложить идею или сообщить об ошибке со скриншотом.",
    },
    ["1.9.1.0"] = {
        "Автообновление с GitHub (4-компонентные версии) и баннер сверху экрана с ченджлогом",
        "Режим линии: «Добивание (last hit / deny)» / «Пушить линию (бить крипов)»",
        "Auto Orb: способности-модификаторы атаки (Frost Arrows, Poison Attack, Burning Spear, Searing Arrows, Glaives of Wisdom и др.) для добивания и хараса",
        "Харас вражеских героев на линии, когда нет добивания и это безопасно (без дайва под вышку, с учётом HP и hit-and-run)",
        "Список способностей поддерживает AUTOCAST/орб-способности",
    },
}
local UPDATE_MIRRORS = {
    { format = "https://raw.githubusercontent.com/%s/%s/%s", raw = true },
    { format = "https://gcore.jsdelivr.net/gh/%s@%s/%s" },
    { format = "https://fastly.jsdelivr.net/gh/%s@%s/%s" },
    { format = "https://cdn.jsdelivr.net/gh/%s@%s/%s" },
}
local UPDATE_NET_TIMEOUT = 12
local UPDATE_CHECK_EVERY = 300
local UPDATE_START_DELAY = 2
local UPDATE_RETRY_AFTER = 120
local UPDATE_MIN_BYTES = 20000

local UPDATE_SOURCE_PATH
if type(debug) == "table" and type(debug.getinfo) == "function" then
    local ok, info = pcall(debug.getinfo, 1, "S")
    if ok and type(info) == "table" and type(info.source) == "string" then
        UPDATE_SOURCE_PATH = info.source:match("^@%s*(.+%.lua)%s*$")
    end
end

local updater = {
    repo = UPDATE_REPO, branch = UPDATE_BRANCH, file = UPDATE_FILE, version_file = UPDATE_VERSION_FILE,
    changelog_file = UPDATE_CHANGELOG_FILE,
    state = "idle", err = nil, latest = nil,
    checking = false, downloading = false, gen = 0,
    deadline = nil, finish_check = nil, finish_download = nil,
    reload_at = nil, next_check = 0, started = false,
    status_text = nil, button_text = nil, last_auto = nil, path = nil,
    changelog = nil, changelog_ver = nil, changelog_fetching = false, changelog_wait_ver = nil,
    banner_ver = nil, banner_until = 0, banner_is_current = false,
    notified_ver = nil, banner_drawn_ver = nil,
}

local function upd_text(key)
    local ok, value = pcall(function() return localization.Get(key) end)
    if ok and type(value) == "string" and value ~= "" then return value end
    return key
end

local function upd_fmt(key, value)
    local text = upd_text(key)
    if value ~= nil then
        local ok, formatted = pcall(string.format, text, value)
        if ok then return formatted end
    end
    return text
end

local function upd_parse_ver(value)
    local text = tostring(value or "")
    local a, b, c, d = text:match("^%s*v?(%d+)%.(%d+)%.(%d+)%.(%d+)%s*$")
    if not a then
        a, b, c = text:match("^%s*v?(%d+)%.(%d+)%.(%d+)%s*$")
        d = a and "0" or nil
    end
    if not a then
        a, b = text:match("^%s*v?(%d+)%.(%d+)%s*$")
        c, d = a and "0" or nil, a and "0" or nil
    end
    if not a or not b or not c or not d then return nil end
    return { tonumber(a), tonumber(b), tonumber(c), tonumber(d) }
end

local function upd_ver_cmp(va, vb)
    if not va or not vb then return nil end
    for i = 1, 4 do
        local x, y = va[i] or 0, vb[i] or 0
        if x ~= y then return x < y and -1 or 1 end
    end
    return 0
end

local function upd_save(key, value)
    if Config and type(Config.WriteString) == "function" then
        pcall(Config.WriteString, UPDATE_CONFIG, key, tostring(value))
    end
end

local function upd_load(key, default)
    if Config and type(Config.ReadString) == "function" then
        local ok, value = pcall(Config.ReadString, UPDATE_CONFIG, key, default)
        if ok and value ~= nil then return value end
    end
    return default
end

local function upd_auto_on()
    return ui.upd_auto ~= nil and ui.upd_auto:Get() == true
end

local function upd_render()
    local auto = upd_auto_on()
    local st, err, latest = updater.state, updater.err, updater.latest
    local cur_v, lat_v = upd_parse_ver(VERSION), upd_parse_ver(latest)
    local has_newer = lat_v ~= nil and cur_v ~= nil and upd_ver_cmp(lat_v, cur_v) > 0
    local text, btn
    if st == "checking" then
        text = upd_text("asf_upd_st_checking")
    elseif st == "downloading" then
        text = upd_fmt("asf_upd_st_downloading", latest or "?")
    elseif st == "available" then
        text = upd_fmt("asf_upd_st_available", latest or "?")
        btn = upd_text("asf_upd_btn_install")
    elseif st == "done" then
        text = upd_fmt("asf_upd_st_done", latest or "?")
        btn = upd_text("asf_upd_btn_reload")
    elseif st == "reloading" then
        text = upd_fmt("asf_upd_st_reloading", latest or "?")
        btn = upd_text("asf_upd_btn_reload")
    elseif st == "latest" then
        text = upd_fmt("asf_upd_st_latest", VERSION)
        btn = upd_text("asf_upd_check")
    elseif st == "error" then
        text = upd_text("asf_upd_err_" .. tostring(err or "net"))
        btn = (has_newer and updater.repo ~= "") and upd_text("asf_upd_btn_install") or upd_text("asf_upd_check")
    else
        if not auto then
            text = upd_fmt("asf_upd_st_idle_off", VERSION)
        elseif updater.repo == "" then
            text = upd_text("asf_upd_err_unset")
        else
            text = upd_fmt("asf_upd_st_idle", VERSION)
        end
        btn = (has_newer and updater.repo ~= "") and upd_text("asf_upd_btn_install") or upd_text("asf_upd_check")
    end
    if ui.upd_status and text and text ~= updater.status_text then
        updater.status_text = text
        pcall(function() ui.upd_status:ForceLocalization(text) end)
    end
    if ui.upd_button and btn and btn ~= updater.button_text then
        updater.button_text = btn
        pcall(function() ui.upd_button:ForceLocalization(btn) end)
    end
end

local function upd_url(mirror, ref, path)
    local url = string.format(mirror.format, updater.repo, ref, path)
    if mirror.raw and os and type(os.time) == "function" then
        url = url .. "?t=" .. tostring(math.floor(os.time()))
    end
    return url
end

local function upd_headers()
    return { ["User-Agent"] = "Umbrella-AutoSmartFarm", ["Cache-Control"] = "no-cache" }
end

local function upd_request(url, tag, callback)
    local ok, sent = pcall(HTTP.Request, "GET", url,
        { timeout = UPDATE_NET_TIMEOUT, headers = upd_headers() }, callback, tag)
    return ok and sent ~= false
end

local function upd_clean_changelog(text)
    if type(text) ~= "string" then return nil end
    if text:sub(1, 3) == "\239\187\191" then text = text:sub(4) end
    if text:find("^%s*<") then return nil end
    if #text > 16000 then text = text:sub(1, 16000) end
    return text
end

local function upd_header_version(line)
    local raw = line
    local header = false
    if raw:match("^#") or raw:match("^%*%*") then
        header = true
        raw = raw:gsub("^#+%s*", ""):gsub("^%*+%s*", ""):gsub("%*+%s*$", "")
    end
    raw = raw:gsub("^[Vv]ersion%s+", ""):gsub("^[Uu]pdate%s+", ""):gsub("^[Vv]%s*", "")
    local ver = raw:match("^(%d+%.%d+%.%d+%.%d+)%s*$")
        or raw:match("^(%d+%.%d+%.%d+)%s*$")
        or raw:match("^(%d+%.%d+)%s*$")
    if ver then return ver end
    ver = raw:match("^(%d+%.%d+%.%d+%.%d+)[%s%-:]+")
        or raw:match("^(%d+%.%d+%.%d+)[%s%-:]+")
        or raw:match("^(%d+%.%d+)[%s%-:]+")
    if ver then return ver end
    if header then
        ver = raw:match("(%d+%.%d+%.%d+%.%d+)")
            or raw:match("(%d+%.%d+%.%d+)")
            or raw:match("(%d+%.%d+)")
        if ver then return ver end
    end
    return nil
end

-- Supports plain lists and sections like "## v1.9.1.1" / "v1.9.1.1" / "**1.9.1.1**".
local function upd_parse_changelog(text, want)
    local sections, current = {}, nil
    if type(text) ~= "string" then return {} end
    for line in (text .. "\n"):gmatch("([^\r\n]*)\r?\n") do
        local trimmed = line:gsub("^%s+", ""):gsub("%s+$", "")
        if trimmed ~= "" then
            local ver = upd_header_version(trimmed)
            if ver then
                current = { version = ver, lines = {} }
                sections[#sections + 1] = current
            else
                if not current then
                    current = { version = nil, lines = {} }
                    sections[#sections + 1] = current
                end
                -- Lines such as "Коммит: ..." / "Commit: ..." are hints for the
                -- repository commit message and must not appear as banner notes.
                if not trimmed:match("^[Кк]оммит%s*:") and not trimmed:match("^[Cc]ommit%s*:") then
                    local item = trimmed:gsub("^[%*%-]+%s*", "")
                    item = item:gsub("^#+%s*", "")
                    if item ~= "" then current.lines[#current.lines + 1] = item end
                end
            end
        end
    end
    local wanted = upd_parse_ver(want)
    if wanted then
        for _, sec in ipairs(sections) do
            local sv = sec.version and upd_parse_ver(sec.version)
            if sv and upd_ver_cmp(sv, wanted) == 0 and #sec.lines > 0 then
                return sec.lines
            end
        end
    end
    if #sections > 0 and #sections[1].lines > 0 then return sections[1].lines end
    return {}
end

local function upd_banner_text(title, notes, max_notes)
    local parts = { tostring(title) }
    for i, note in ipairs(notes or {}) do
        if i > (max_notes or 4) then break end
        parts[#parts + 1] = "• " .. tostring(note)
    end
    return table.concat(parts, "\n")
end

local function upd_notify(text, duration)
    if not (Render and type(Render.CenteredNotification) == "function") then return end
    if text and text ~= "" then pcall(Render.CenteredNotification, text, duration or 8) end
end

local function upd_notify_available(version)
    if not version or updater.notified_ver == version then return end
    local notes = (updater.changelog_ver == version and updater.changelog)
        or LOCAL_CHANGELOG[version] or {}
    updater.notified_ver = version
    upd_notify(upd_banner_text(upd_fmt("asf_upd_banner_title", version), notes, 4), 10)
end

local function upd_fetch_changelog(version)
    if not version or not (HTTP and type(HTTP.Request) == "function") then return end
    if updater.changelog_fetching and updater.changelog_wait_ver == version then return end
    updater.changelog_fetching = true
    updater.changelog_wait_ver = version
    local index, done = 0, false
    local function clear_wait()
        if updater.changelog_wait_ver == version then
            updater.changelog_fetching = false
            updater.changelog_wait_ver = nil
        end
    end
    local function finish()
        if done then return end
        done = true
        clear_wait()
        if updater.banner_ver == version and (not updater.changelog or updater.changelog_ver ~= version) then
            updater.changelog = LOCAL_CHANGELOG[version]
            updater.changelog_ver = updater.changelog and version or nil
        end
        if updater.banner_ver == version then upd_notify_available(version) end
    end
    local function step()
        if done then return end
        index = index + 1
        local mirror = UPDATE_MIRRORS[index]
        if not mirror then finish() return end
        local cur, settled = index, false
        local function on_response(res)
            if settled or done then return end
            settled = true
            local code = tonumber(res and res.code) or 0
            local body = code == 200 and type(res and res.response) == "string" and res.response or nil
            local clean = body and upd_clean_changelog(body)
            if clean and clean ~= "" then
                done = true
                clear_wait()
                if updater.banner_ver == version then
                    local lines = upd_parse_changelog(clean, version)
                    if #lines > 0 then
                        updater.changelog, updater.changelog_ver = lines, version
                    end
                    upd_save("upd_changelog_ver", version)
                    upd_save("upd_changelog", clean)
                    -- Fresh notes from GitHub deserve their own toast even if a
                    -- fallback/local notification was already shown for this version.
                    if updater.notified_ver == version then updater.notified_ver = nil end
                    upd_notify_available(version)
                end
                return
            end
            step()
        end
        local url = upd_url(mirror, updater.branch, updater.changelog_file)
        if not upd_request(url, "asf_upd_log_" .. tostring(version) .. "_" .. cur, on_response) and not settled then
            settled = true
            step()
        end
    end
    step()
end

local function upd_show_banner(version)
    local lv, cv = upd_parse_ver(version), upd_parse_ver(VERSION)
    if not lv or not cv or upd_ver_cmp(lv, cv) <= 0 then return end
    if updater.banner_ver ~= version then updater.page, updater.later = 1, nil end
    updater.banner_ver = version
    updater.banner_is_current = false
    updater.banner_until = os.clock() + UPDATE_BANNER_SECONDS
    if updater.changelog_ver ~= version then
        local cached_ver = tostring(upd_load("upd_changelog_ver", "") or "")
        local cached = tostring(upd_load("upd_changelog", "") or "")
        if cached ~= "" and cached_ver == version then
            local lines = upd_parse_changelog(cached, version)
            if #lines > 0 then updater.changelog, updater.changelog_ver = lines, version end
        end
    end
    if (not updater.changelog or updater.changelog_ver ~= version) and LOCAL_CHANGELOG[version] then
        updater.changelog, updater.changelog_ver = LOCAL_CHANGELOG[version], version
    end
    local notes = (updater.changelog_ver == version and updater.changelog) or LOCAL_CHANGELOG[version]
    if notes and #notes > 0 then upd_notify_available(version) end
    upd_fetch_changelog(version)
    if not (HTTP and type(HTTP.Request) == "function") then upd_notify_available(version) end
end

local function upd_body_valid(body, want)
    if type(body) ~= "string" or #body < UPDATE_MIN_BYTES then return false end
    local text = body
    if text:sub(1, 3) == "\239\187\191" then text = text:sub(4) end
    if text:find("^%s*<") then return false end
    local found = text:match('VERSION%s*=%s*"([^"]+)"')
    local fv, wv = upd_parse_ver(found), upd_parse_ver(want)
    if not fv or not wv or upd_ver_cmp(fv, wv) ~= 0 then return false end
    if not text:find("return ASF%s*$") then return false end
    if type(load) == "function" then
        local chunk = load(body, "asf_update_check", "t")
        if not chunk then return false end
    end
    return true
end

local function upd_path_ok(path)
    if type(path) ~= "string" or path == "" then return false end
    if path:find("..", 1, true) then return false end
    for i = 1, #path do
        local byte = path:byte(i)
        if not byte or byte < 32 or byte > 126 then return false end
    end
    return true
end

local function upd_read_file(path)
    if not upd_path_ok(path) or not (io and type(io.open) == "function") then return nil end
    local ok, file = pcall(io.open, path, "rb")
    if not ok or not file then return nil end
    local ok_read, data = pcall(function() return file:read("*a") end)
    pcall(function() file:close() end)
    if ok_read and type(data) == "string" then return data end
    return nil
end

local function upd_write_file(path, content)
    if not upd_path_ok(path) or type(content) ~= "string" or not (io and type(io.open) == "function") then
        return false
    end
    local orig = upd_read_file(path)
    local bak, tmp = path .. ".backup", path .. ".tmp"
    local bak_ok = false
    if orig and #orig > 0 and upd_path_ok(bak) then
        local ok, fb = pcall(io.open, bak, "wb")
        if ok and fb then
            local written = fb:write(orig)
            fb:flush()
            fb:close()
            if written and upd_read_file(bak) == orig then bak_ok = true end
        end
    end
    if orig and #orig > 0 and not bak_ok then return false end
    local can_remove = os and type(os.remove) == "function"
    local can_rename = os and type(os.rename) == "function"
    if upd_path_ok(tmp) then
        local ok, ft = pcall(io.open, tmp, "wb")
        if ok and ft then
            local written = ft:write(content)
            ft:flush()
            ft:close()
            if written and upd_read_file(tmp) == content then
                if can_rename then
                    local ok_ren = os.rename(tmp, path)
                    if not ok_ren and (not orig or #orig == 0 or bak_ok) then
                        if can_remove then os.remove(path) end
                        ok_ren = os.rename(tmp, path)
                    end
                    if ok_ren and upd_read_file(path) == content then return true end
                end
            end
            if can_remove then pcall(os.remove, tmp) end
        end
    end
    local ok, fw = pcall(io.open, path, "wb")
    if ok and fw then
        local written = fw:write(content)
        fw:flush()
        fw:close()
        if written and upd_read_file(path) == content then return true end
    end
    if orig and #orig > 0 and upd_read_file(path) ~= orig then
        if bak_ok and can_rename then pcall(os.rename, bak, path) end
        if upd_read_file(path) ~= orig then
            local ok_r, fr = pcall(io.open, path, "wb")
            if ok_r and fr then
                fr:write(orig)
                fr:flush()
                fr:close()
            end
        end
    end
    return false
end

local function upd_file_path()
    if updater.path and updater.path ~= false then return updater.path end
    local candidates = {}
    if type(UPDATE_SOURCE_PATH) == "string" and upd_path_ok(UPDATE_SOURCE_PATH) then
        candidates[#candidates + 1] = UPDATE_SOURCE_PATH
    end
    local cheat_dir = ""
    if Engine and type(Engine.GetCheatDirectory) == "function" then
        local ok, value = pcall(Engine.GetCheatDirectory)
        if ok and type(value) == "string" then cheat_dir = value:gsub("[\\/]+$", "") end
    end
    if cheat_dir ~= "" and upd_path_ok(cheat_dir) then
        for _, sep in ipairs({ "\\", "/" }) do
            candidates[#candidates + 1] = cheat_dir .. sep .. "scripts" .. sep .. updater.file
        end
    end
    candidates[#candidates + 1] = "scripts/" .. updater.file
    candidates[#candidates + 1] = updater.file
    updater.path = false
    for _, path in ipairs(candidates) do
        if upd_path_ok(path) and upd_read_file(path) ~= nil then
            updater.path = path
            return path
        end
    end
    return nil
end

local upd_check, upd_install

local function upd_finish_download(gen, key)
    updater.downloading = false
    updater.deadline = nil
    updater.finish_download = nil
    if gen ~= updater.gen then return end
    updater.state, updater.err = "error", key
    upd_render()
end

function upd_install()
    local want = updater.latest
    local wv, cv = upd_parse_ver(want), upd_parse_ver(VERSION)
    if not wv or not cv or upd_ver_cmp(wv, cv) <= 0 then return end
    if updater.checking or updater.downloading then return end
    if updater.repo == "" or not (HTTP and type(HTTP.Request) == "function") then
        updater.state, updater.err = "error", "net"
        upd_render()
        return
    end
    local path = upd_file_path()
    if not path then
        updater.state, updater.err = "error", "path"
        upd_render()
        return
    end
    updater.gen = updater.gen + 1
    local gen = updater.gen
    updater.downloading = true
    updater.state, updater.err = "downloading", nil
    upd_render()
    local index, done = 0, false

    local function step()
        if gen ~= updater.gen or done then return end
        index = index + 1
        local mirror = UPDATE_MIRRORS[index]
        if not mirror then
            done = true
            upd_finish_download(gen, "file")
            return
        end
        local cur, settled = index, false
        local function on_response(res)
            if settled or done or gen ~= updater.gen then return end
            settled = true
            local code = tonumber(res and res.code) or 0
            local body = code == 200 and type(res and res.response) == "string" and res.response or nil
            if not body or not upd_body_valid(body, want) then
                step()
                return
            end
            done = true
            updater.downloading = false
            updater.deadline = nil
            updater.finish_download = nil
            if not upd_write_file(path, body) then
                updater.state, updater.err = "error", "write"
                upd_render()
                return
            end
            upd_save("upd_latest", want)
            upd_save("upd_show_whats_new", want)
            log("Обновление установлено: " .. tostring(VERSION) .. " -> " .. tostring(want) .. " (" .. tostring(path) .. ")")
            updater.state, updater.err = "done", nil
            if updater.banner_ver == want and updater.later ~= want then
                updater.banner_until = os.clock() + UPDATE_BANNER_SECONDS
            end
            local done_notes = (updater.changelog_ver == want and updater.changelog)
                or LOCAL_CHANGELOG[want] or {}
            upd_notify(upd_banner_text(upd_fmt("asf_upd_banner_updated", want), done_notes, 4), 10)
            if updater.later == want then
                updater.reload_at = nil
            elseif upd_auto_on() and Engine and type(Engine.IsInGame) == "function" and Engine.IsInGame() then
                updater.reload_at = os.time() + 12
                updater.state = "done"
            elseif upd_auto_on() then
                updater.reload_at = os.time() + 12
                updater.state = "reloading"
            end
            upd_render()
        end
        local url = upd_url(mirror, updater.branch, updater.file)
        if not upd_request(url, "asf_upd_dl_" .. gen .. "_" .. cur, on_response) and not settled then
            settled = true
            step()
        end
    end

    updater.finish_download = function() if not done then done = true; upd_finish_download(gen, "net") end end
    updater.deadline = os.clock() + UPDATE_NET_TIMEOUT * #UPDATE_MIRRORS + 5
    step()
end

function upd_check(manual)
    if updater.checking or updater.downloading then return end
    if updater.repo == "" then
        updater.state, updater.err = "error", "unset"
        upd_render()
        return
    end
    if not (HTTP and type(HTTP.Request) == "function") then
        updater.state, updater.err = "error", "net"
        upd_render()
        return
    end
    updater.gen = updater.gen + 1
    local gen = updater.gen
    updater.checking = true
    updater.state, updater.err = "checking", nil
    upd_render()
    local best, index, finished = nil, 0, false

    local function finish()
        if finished then return end
        finished = true
        updater.checking = false
        updater.deadline = nil
        updater.finish_check = nil
        if gen ~= updater.gen then return end
        if not best then
            updater.state, updater.err = "error", "net"
            upd_render()
            if not manual then updater.next_check = os.time() + UPDATE_RETRY_AFTER end
            return
        end
        upd_save("upd_checked", os.time())
        upd_save("upd_latest", best)
        updater.latest = best
        local bv, cv = upd_parse_ver(best), upd_parse_ver(VERSION)
        if bv and cv and upd_ver_cmp(bv, cv) > 0 then
            updater.state = "available"
            if manual or updater.later ~= best then upd_show_banner(best) end
            upd_render()
            if upd_auto_on() and updater.later ~= best then upd_install() end
        else
            updater.state = "latest"
            if manual then updater.show_notes() end
            upd_render()
        end
    end

    local function step()
        if finished or gen ~= updater.gen then return end
        index = index + 1
        local mirror = UPDATE_MIRRORS[index]
        if not mirror then finish() return end
        local cur, settled = index, false
        local function on_response(res)
            if settled or finished or gen ~= updater.gen then return end
            settled = true
            local code = tonumber(res and res.code) or 0
            local body = code == 200 and type(res and res.response) == "string" and res.response or nil
            if body then
                if body:sub(1, 3) == "\239\187\191" then body = body:sub(4) end
                local version = body:match("^%s*v?(%d+%.%d+%.%d+%.%d+)%s*$")
                    or body:match("^%s*v?(%d+%.%d+%.%d+)%s*$")
                    or body:match("^%s*v?(%d+%.%d+)%s*$")
                local parsed = version and upd_parse_ver(version)
                if parsed and mirror.raw and upd_ver_cmp(parsed, upd_parse_ver(VERSION)) >= 0 then best = version; finish(); return end
                if parsed and (not best or upd_ver_cmp(parsed, upd_parse_ver(best)) > 0) then best = version end
            end
            step()
        end
        local url = upd_url(mirror, updater.branch, updater.version_file)
        if not upd_request(url, "asf_upd_ver_" .. gen .. "_" .. cur, on_response) and not settled then
            settled = true
            step()
        end
    end

    updater.finish_check = finish
    updater.deadline = os.clock() + UPDATE_NET_TIMEOUT * #UPDATE_MIRRORS + 5
    step()
end

function updater.show_notes()
    local latest = upd_parse_ver(updater.latest)
    if latest and upd_ver_cmp(latest, upd_parse_ver(VERSION)) > 0 then
        upd_show_banner(updater.latest)
        return
    end
    updater.page = 1
    updater.banner_ver, updater.banner_is_current = VERSION, true
    updater.banner_until = os.clock() + UPDATE_BANNER_SECONDS
    updater.changelog, updater.changelog_ver = LOCAL_CHANGELOG[VERSION] or {}, VERSION
end

local function upd_click()
    if updater.checking or updater.downloading then return end
    if updater.state == "done" or updater.state == "reloading" then
        if updater.reload_timeout then return end
        updater.later = nil
        updater.reload_at = os.time()
        updater.state = "reloading"
        upd_render()
        return
    end
    local lv, cv = upd_parse_ver(updater.latest), upd_parse_ver(VERSION)
    if updater.repo ~= "" and lv and cv and upd_ver_cmp(lv, cv) > 0 then
        upd_install()
    else
        upd_check(true)
    end
end

function updater.dismiss()
    updater.later = updater.banner_ver
    updater.banner_until, updater.buttons, updater.reload_at = 0, {}, nil
    if updater.state == "reloading" then updater.state = "done"; upd_render() end
end

local function upd_tick()
    local now_clk = os.clock()
    local auto = upd_auto_on()
    if updater.last_auto ~= auto then
        updater.last_auto = auto
        if not auto and updater.reload_at then
            updater.reload_at = nil
            if updater.state == "reloading" then updater.state = "done" end
        end
        upd_render()
    end
    if updater.deadline and now_clk > updater.deadline then
        updater.deadline = nil
        local finish = updater.finish_check or updater.finish_download
        updater.finish_check, updater.finish_download = nil, nil
        if finish then pcall(finish) end
    end
    if updater.reload_timeout then
        if os.time() < updater.reload_timeout then return end
        updater.reload_timeout = nil
        updater.state = "done"
        log("Перезагрузка не подтверждена. Перезагрузите скрипты через меню Umbrella.")
        upd_render()
        return
    end
    if updater.reload_at and os.time() >= updater.reload_at then
        local in_game = Engine and type(Engine.IsInGame) == "function" and Engine.IsInGame()
        if in_game then
            if updater.state == "reloading" then
                updater.state = "done"
                upd_render()
            end
            return
        end
        updater.reload_at = nil
        updater.state = "reloading"
        upd_render()
        if Engine and type(Engine.ReloadScriptSystem) == "function" then
            updater.reload_timeout = os.time() + 5
            local ok, result = pcall(Engine.ReloadScriptSystem)
            if not ok or result == false then
                updater.reload_timeout = nil
                updater.state = "done"
                upd_render()
            end
        else
            updater.state = "done"
            upd_render()
        end
        return
    end
    local now = os.time()
    if not updater.whats_new_checked then
        updater.whats_new_checked = true
        local mark = tostring(upd_load("upd_show_whats_new", "") or "")
        if upd_load("seen_notes", "") ~= VERSION then mark = VERSION end
        if mark ~= "" then
            upd_save("upd_show_whats_new", "")
            local mv, cv2 = upd_parse_ver(mark), upd_parse_ver(VERSION)
            if mv and cv2 and upd_ver_cmp(mv, cv2) == 0 then
                updater.latest = VERSION
                updater.banner_ver = VERSION
                updater.banner_is_current = true
                updater.banner_until = os.clock() + UPDATE_BANNER_SECONDS
                updater.state = "latest"
                local notes = LOCAL_CHANGELOG[VERSION]
                if not notes then
                    local cached_ver = tostring(upd_load("upd_changelog_ver", "") or "")
                    local cached = tostring(upd_load("upd_changelog", "") or "")
                    if cached ~= "" and cached_ver == VERSION then
                        local lines = upd_parse_changelog(cached, VERSION)
                        if #lines > 0 then notes = lines end
                    end
                end
                if notes then updater.changelog, updater.changelog_ver = notes, VERSION end
                if updater.notified_ver ~= VERSION then
                    updater.notified_ver = VERSION
                    upd_notify(upd_banner_text(upd_fmt("asf_upd_banner_whats_new", VERSION), notes, 4), 10)
                end
                upd_render()
            end
        end
    end
    if not auto or updater.state == "done" or updater.state == "reloading" then return end
    if not updater.started then
        updater.started = true
        updater.next_check = now + UPDATE_START_DELAY
        local cached = tostring(upd_load("upd_latest", "") or "")
        local cv, cur = upd_parse_ver(cached), upd_parse_ver(VERSION)
        if updater.repo ~= "" and cv and cur and upd_ver_cmp(cv, cur) > 0 then
            updater.latest = cached
            updater.state = "available"
            upd_show_banner(cached)
            upd_render()
        end
        return
    end
    if now < (updater.next_check or 0) then return end
    updater.next_check = now + UPDATE_CHECK_EVERY
    if updater.repo == "" then return end
    if updater.checking or updater.downloading or updater.state == "done"
        or updater.state == "reloading" or updater.reload_at then return end
    upd_check(false)
end

if ui.upd_notes and ui.upd_notes.SetCallback then
    ui.upd_notes:SetCallback(function()
        if updater.banner_ver and os.clock() < (updater.banner_until or 0) then
            updater.dismiss()
        else
            updater.show_notes()
        end
    end)
end
if ui.upd_button and ui.upd_button.SetCallback then
    ui.upd_button:SetCallback(upd_click)
end
upd_render()

local function camp_limit()
    return math.min(ui.route_radius:Get(), ui.leg:Get())
end

local function plan_route(hero, origin, level, minute, now, waves_only)
    local speed = math.max(100, get_number(NPC.GetMoveSpeed, 300, hero))
    local damage = get_number(NPC.GetTrueDamage, 65, hero)
    local maximum = get_number(NPC.GetTrueMaximumDamage, damage, hero)
    local dps = math.max(30, (damage + maximum) / 2 * get_number(NPC.GetAttacksPerSecond, 0.8, hero))
    local mode, radius = ui.route_mode:Get(), camp_limit()
    local candidates, camps = {}, waves_only and {} or camp_list()
    local function add(camp, gold, xp, hp, confirmed)
        local d = distance(origin, camp.point)
        if not allied_point(hero, camp.point) or d > (camp.wave and ui.lane_radius:Get() or radius) or now < (blocked_until[camp.key] or 0) or (manta_camp and camp.key == manta_camp.key) then return end
        local clear = math.max(1, hp / dps + 1)
        local confidence = confirmed and 1 or 0.60
        local reward = (mode == 2 and xp or gold) * confidence
        camp.reward, camp.duration = reward, clear
        local team = Entity.GetTeamNum(hero)
        local easy_lane_jungle = (team == 2 and camp.point.y < -1000)
            or (team == 3 and camp.point.y > 1000)
        camp.rank = mode == 0 and -d
            or reward / (clear + d / speed) * (easy_lane_jungle and 1.12 or 1)
        candidates[#candidates + 1] = camp
    end
    for _, camp in ipairs(camps) do
        local owned_spot = not camp.team or camp.team == Entity.GetTeamNum(hero)
        if owned_spot and ASF.campSelected(hero,camp) and distance(origin, camp.point) <= radius and (not manta_camp or camp.key ~= manta_camp.key)
            and (not (camp.ancient or camp.kind == 3) or (ui.ancients:Get() and level >= ui.min_level:Get())) then
            local creep, _, ancient, units = find_creep(hero, origin, camp, level)
            local visible = FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(camp.point)
            local respawn_due = not visible and visited[camp.key] ~= minute and cleared[camp.key] ~= nil and minute > cleared[camp.key]
            if creep or respawn_due
                or (not ancient and not visible and ui.unknown:Get() and visited[camp.key] ~= minute) then
                local e = estimates[camp.kind] or (camp.ancient and estimates[3]) or estimates[1]
                local gold, xp, hp = 0, 0, 0
                for _, unit in ipairs(units) do
                    local low = get_number(NPC.GetGoldBountyMin, 0, unit)
                    local high = get_number(NPC.GetGoldBountyMax, low, unit)
                    gold = gold + (low + high) / 2
                    xp = xp + get_number(NPC.GetBountyXP, 0, unit)
                    hp = hp + Entity.GetHealth(unit)
                end
                add(camp, gold > 0 and gold or e[1], xp > 0 and xp or e[2], hp > 0 and hp or e[3], creep ~= nil)
            end
        end
    end
    if ui.waves:Get() then
        if now >= wave_at then
            wave_at, wave_scan = now + 0.65, {}
            local team = Entity.GetTeamNum(hero)
            for _, unit in pairs(NPCs.InRadius(origin, ui.lane_radius:Get(), team, Enum.TeamType.TEAM_ENEMY) or {}) do
                if enemy_lane_creep(unit, team) and (not Entity.IsDormant or not Entity.IsDormant(unit)) then
                    local p = Entity.GetAbsOrigin(unit)
                    if allied_point(hero, p) then
                        local wave
                        for _, w in ipairs(wave_scan) do
                            if distance(w.point, p) < 550 then wave = w; break end
                        end
                        if not wave then
                            local key = Entity.GetIndex and Entity.GetIndex(unit) or unit
                            wave = { wave = true, anchor = unit, point = p, radius = 625, key = "wave:" .. tostring(key),
                                gold = 0, xp = 0, hp = 0 }
                            wave_scan[#wave_scan + 1] = wave
                        end
                        wave.gold = wave.gold + (get_number(NPC.GetGoldBountyMin, 35, unit)
                            + get_number(NPC.GetGoldBountyMax, 45, unit)) / 2
                        wave.xp = wave.xp + get_number(NPC.GetBountyXP, 55, unit)
                        wave.hp = wave.hp + Entity.GetHealth(unit)
                    end
                end
            end
        end
        for _, wave in ipairs(wave_scan) do
            if Entity.IsAlive(wave.anchor) and (not Entity.IsDormant or not Entity.IsDormant(wave.anchor)) then
                wave.point = Entity.GetAbsOrigin(wave.anchor) or wave.point
                if not ASF.waveBusy(hero,wave.point) then add(wave, wave.gold, wave.xp, wave.hp, true) end
            end
        end
    end
    local function sort_rank(a, b)
        if a.rank == b.rank then return a.key < b.key end
        return a.rank > b.rank
    end
    table.sort(candidates, sort_rank)
    -- Give a nearby wave first refusal when the previous point is complete.
    local lead, lead_dist
    for i, camp in ipairs(candidates) do
        if camp.wave then
            local d = distance(origin, camp.point)
            if not lead_dist or d < lead_dist then lead, lead_dist = i, d end
        end
    end
    local first = lead and table.remove(candidates, lead)
    if waves_only then return {first} end
    if first then origin = first.point end
    -- Keep reward scoring local even when a distant camp is stacked.
    local closest = math.huge
    for _, c in ipairs(candidates) do
        if not c.wave then closest = math.min(closest, distance(origin, c.point)) end
    end
    for i = #candidates, 1, -1 do
        local c = candidates[i]
        if c.wave or distance(origin, c.point) > math.min(radius, closest + 1200) then
            table.remove(candidates, i)
        end
    end
    local depth = ui.route_depth:Get() - (first and 1 or 0)
    local function prepend(result)
        if first then table.insert(result, 1, first) end
        return result
    end
    if mode == 0 then
        local result, from = {}, origin
        while #result < depth and #candidates > 0 do
            local best, cost
            for i, camp in ipairs(candidates) do
                local d = distance(from, camp.point)
                if d <= radius and (not cost or d < cost) then best, cost = i, d end
            end
            if not best then break end
            local camp = table.remove(candidates, best)
            result[#result + 1], from = camp, camp.point
        end
        return prepend(result)
    end

    -- Compare short sequences by expected reward and total travel/clear time.
    while #candidates > 8 do table.remove(candidates) end
    local best, best_score, chain, used = {}, 0, {}, {}
    local function search(from, duration, reward)
        if #chain > 0 then
            local score = reward * 60 / math.max(20, duration)
            if score > best_score then
                best_score, best = score, {}
                for i, camp in ipairs(chain) do best[i] = camp end
            end
        end
        if #chain >= depth then return end
        for _, camp in ipairs(candidates) do
            if not used[camp.key] and distance(from, camp.point) <= radius then
                local total = duration + distance(from, camp.point) / speed + camp.duration
                if total <= 60 or #chain == 0 then
                    used[camp.key], chain[#chain + 1] = true, camp
                    search(camp.point, total, reward + camp.reward)
                    used[camp.key], chain[#chain] = nil, nil
                end
            end
        end
    end
    search(origin, 0, 0)
    return prepend(best)
end

local abilities = {
    luna_lunar_orbit = { "self", 520 }, luna_lucent_beam = { "target", 700 },
    bristleback_quill_spray = { "self", 700 }, necrolyte_death_pulse = { "self", 450 },
    doom_bringer_scorched_earth = { "self", 450 }, earthshaker_enchant_totem = { "self", 350 },
    queenofpain_scream_of_pain = { "self", 600 }, mirana_starfall = { "self", 600 },
    tidehunter_anchor_smash = { "self", 325 }, phantom_assassin_stifling_dagger = { "target", 600 },
    ogre_magi_ignite = { "target", 600 }, medusa_mystic_snake = { "target", 650 },
    alchemist_acid_spray = { "position", 625 }, axe_berserkers_call = { "self", 300 },
    centaur_double_edge = { "target", 175 }, juggernaut_blade_fury = { "self", 260 },
    lina_dragon_slave = { "position", 650 }, storm_spirit_static_remnant = { "self", 260 },
    leshrac_split_earth = { "position", 600 }, sven_storm_bolt = { "target", 600 },
    slardar_slithereen_crush = { "self", 315 }, sandking_sand_storm = { "self", 410 },
    ember_spirit_flame_guard = { "self", 370 }, ember_spirit_sleight_of_fist = { "position", 600 },
    puck_illusory_orb = { "position", 650 }, puck_waning_rift = { "self", 350 },
    gyrocopter_flak_cannon = { "self", 475 }, razor_plasma_field = { "self", 650 },
    phantom_assassin_phantom_strike = { "target", 700 }, templar_assassin_refraction = { "self", 365 },
    muerta_dead_shot = { "target", 600 }, terrorblade_metamorphosis = { "self", 450 },
    nevermore_shadowraze1 = { "self", 290 }, nevermore_shadowraze2 = { "self", 450 },
}
local items = {
    { "item_hand_of_midas", "target", nil, true },
    { "item_manta", "self", 500 },
    { "item_shivas_guard", "self", 550 },
}

-- ============================================================
--  Выбор способностей для фарма
-- ============================================================

-- Attack-modifier ("orb") abilities that can secure last hits and harass.
local orb_names = {
    drow_ranger_frost_arrows = true, viper_poison_attack = true, huskar_burning_spear = true,
    silencer_glaives_of_wisdom = true, obsidian_destroyer_arcane_orb = true,
    clinkz_searing_arrows = true, enchantress_impetus = true, jakiro_liquid_fire = true,
    jakiro_liquid_ice = true,
}

local ABILITY_PICK_CONFIG = "AutoSmartFarm"
local ABILITY_PICK_PREFIX = "abilities_"
local ability_picker = {
    -- Repeated orb casts consume the farm tick before the attack order.
    excluded = {
        invoker_quas = true, invoker_wex = true, invoker_exort = true, invoker_invoke = true,
        templar_assassin_meld = true, -- handled separately
    },
    hero = nil, key = nil, sig = nil, items = {}, enabled = {},
    label_to_name = {}, memory = {}, updating = false, error_logged = false,
}
local next_ability_pick_sync = 0

local function ability_pick_flag(value, flag)
    return type(value) == "number" and type(flag) == "number" and (value & flag) ~= 0
end

local function ability_pick_ultimate(spell)
    if not (Ability and Ability.IsUltimate) then return false end
    local ok, value = pcall(Ability.IsUltimate, spell)
    return ok and value == true
end

local function ability_pick_choosable(spell, name)
    if name == "" or ability_picker.excluded[name] then return false end
    if Ability.IsHidden then
        local ok, hidden = pcall(Ability.IsHidden, spell)
        if ok and hidden then return false end
    end
    if Ability.IsAttributes then
        local ok, attributes = pcall(Ability.IsAttributes, spell)
        if ok and attributes then return false end
    end
    if abilities[name] or orb_names[name] then return true end
    local behavior = Enum and Enum.AbilityBehavior
    if not (behavior and Ability.GetBehavior) then return false end
    local flags = get_number(Ability.GetBehavior, 0, spell)
    if ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_PASSIVE)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_HIDDEN)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_TOGGLE) then
        return false
    end
    return ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_POINT)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_UNIT_TARGET)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_NO_TARGET)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_AUTOCAST)
end

local function ability_pick_load(key)
    local memory = ability_picker.memory[key]
    if memory then return memory end
    if not (Config and Config.ReadString) then return nil end
    local ok, value = pcall(Config.ReadString, ABILITY_PICK_CONFIG, ABILITY_PICK_PREFIX .. key, "")
    if not ok or type(value) ~= "string" or value:sub(1, 2) ~= "1:" then return nil end
    local enabled = {}
    for name in value:sub(3):gmatch("[^,]+") do enabled[name] = true end
    ability_picker.memory[key] = enabled
    return enabled
end

local function ability_pick_save(key, enabled)
    ability_picker.memory[key] = enabled
    if not (Config and Config.WriteString) then return end
    local names = {}
    for _, info in ipairs(ability_picker.items) do
        if enabled[info.name] then names[#names + 1] = info.name end
    end
    table.sort(names)
    pcall(Config.WriteString, ABILITY_PICK_CONFIG, ABILITY_PICK_PREFIX .. key,
        "1:" .. table.concat(names, ","))
end

local function ability_pick_changed()
    local st = ability_picker
    if st.updating or not st.key then return end
    local enabled = {}
    for _, info in ipairs(st.items) do
        local ok, value = pcall(function() return ui.ability_picker:Get(info.label) end)
        if ok and value then enabled[info.name] = true end
    end
    st.enabled = enabled
    ability_pick_save(st.key, enabled)
end

local function ability_pick_pretty(name, unit_name)
    local text = tostring(name)
    if type(unit_name) == "string" and unit_name:sub(1, 14) == "npc_dota_hero_" then
        local prefix = unit_name:sub(15) .. "_"
        if text:sub(1, #prefix) == prefix then text = text:sub(#prefix + 1) end
    end
    text = text:gsub("_", " ")
    return (text:gsub("(%a)([%w']*)", function(a, b) return a:upper() .. b end))
end

local function ability_pick_sync()
    if not (ui.ability_picker and NPC and NPC.GetAbilityByIndex and Ability and Ability.GetName
        and Heroes and Heroes.GetLocal) then return end
    local hero = Heroes.GetLocal()
    if not hero then return end
    local unit_name = NPC.GetUnitName and NPC.GetUnitName(hero) or nil
    if type(unit_name) ~= "string" or unit_name == "" then return end

    local st = ability_picker
    local list, names, seen = {}, {}, {}
    local function add(spell, forced_name)
        local name = forced_name or ""
        if name == "" then
            local ok, value = pcall(Ability.GetName, spell)
            if ok and type(value) == "string" then name = value end
        end
        if name == "" or seen[name] or not ability_pick_choosable(spell, name) then return end
        seen[name] = true
        list[#list + 1] = { name = name, spell = spell }
        names[#names + 1] = name
    end
    for index = 0, 5 do
        local ok, spell = pcall(NPC.GetAbilityByIndex, hero, index)
        if ok and spell then add(spell) end
    end
    if NPC.GetAbility then
        local extra = {}
        for name in pairs(abilities) do
            if not seen[name] then extra[#extra + 1] = name end
        end
        table.sort(extra)
        for _, name in ipairs(extra) do
            local ok, spell = pcall(NPC.GetAbility, hero, name, true)
            if ok and spell and not seen[name] then add(spell, name) end
        end
    end

    local sig = unit_name .. "|" .. table.concat(names, ",")
    if st.key == unit_name and st.sig == sig then return end

    local enabled = {}
    local saved = st.key == unit_name and st.enabled or ability_pick_load(unit_name)
    if saved then
        for _, info in ipairs(list) do enabled[info.name] = saved[info.name] == true end
    else
        for _, info in ipairs(list) do
            enabled[info.name] = abilities[info.name] ~= nil or not ability_pick_ultimate(info.spell)
        end
    end

    local rows, labels, selected = {}, {}, {}
    st.label_to_name = {}
    for i, info in ipairs(list) do
        local label = ""
        if GameLocalizer and GameLocalizer.FindAbility then
            local ok, value = pcall(GameLocalizer.FindAbility, info.name)
            if ok and type(value) == "string" then label = value end
        end
        if label == "" or label:sub(1, 1) == "#" then label = ability_pick_pretty(info.name, unit_name) end
        local base, suffix = label, 2
        while labels[label] do
            label = base .. " (" .. tostring(suffix) .. ")"
            suffix = suffix + 1
        end
        labels[label] = true
        info.label = label
        st.label_to_name[label] = info.name
        local on = enabled[info.name] == true
        rows[i] = { label, "panorama/images/spellicons/" .. info.name .. "_png.vtex_c", on }
        if on then selected[#selected + 1] = label end
    end

    st.items, st.enabled, st.key, st.sig = list, enabled, unit_name, sig
    st.updating = true
    local ok, err = pcall(function()
        ui.ability_picker:Update(rows, true, true)
        if ui.ability_picker.Set then ui.ability_picker:Set(selected) end
    end)
    st.updating = false
    if not ok then
        st.sig = nil
        log("Список способностей: " .. tostring(err))
    end
end

local function ability_enabled(name)
    if ability_picker.excluded[name] then return false end
    local st = ability_picker
    if not st.key then return true end
    return st.enabled[name] == true
end

if ui.ability_picker and ui.ability_picker.SetCallback then
    ui.ability_picker:SetCallback(ability_pick_changed)
end

local function ready(hero, spell, mana)
    if not spell or not Ability.IsCastable(spell, mana) then return false end
    local cost = math.max(0, get_number(Ability.GetManaCost, 0, spell))
    if cost == 0 then return true end
    local max_mana = get_number(NPC.GetMaxMana, 0, hero)
    return mana - cost >= max_mana * ui.mana_reserve:Get() / 100
end

local function travel_items(hero, now)
    if not ui.use_items:Get() or not (NPC.GetItem and NPC.GetMana and Ability
        and Ability.IsCastable and Ability.CastTarget) or now < (match.travel_item_at or 0) then return end
    match.travel_item_at = now + 0.35
    local mana = NPC.GetMana(hero)
    for _, item in ipairs({ { "item_mjollnir", ui.mjollnir, "modifier_item_mjollnir_static" },
                            { "item_disperser", ui.disperser, "modifier_item_disperser_movespeed_buff" } }) do
        if item[2]:Get() and (not NPC.HasModifier or not NPC.HasModifier(hero, item[3])) then
            local handle = NPC.GetItem(hero, item[1], true)
            if ready(hero, handle, mana) then
                Ability.CastTarget(handle, hero, false, false, true, "asf_travel_item")
                last_order = nil
                return true
            end
        end
    end
end

local function owned_illusions(hero, point, radius)
    local result = {}
    if not (NPC.IsIllusion and NPC.GetUnitName) then return result end
    local team, name = Entity.GetTeamNum(hero), NPC.GetUnitName(hero)
    local id = Hero and Hero.GetPlayerID and get_number(Hero.GetPlayerID, -1, hero) or -1
    local filter = Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_FRIEND
    if not filter then return result end
    for _, unit in pairs(NPCs.InRadius(point, radius, team, filter, true, true) or {}) do
        local owner = Hero and Hero.GetPlayerID and get_number(Hero.GetPlayerID, -2, unit) or -2
        if unit ~= hero and Entity.IsAlive(unit) and Entity.GetTeamNum(unit) == team and NPC.IsIllusion(unit)
            and NPC.GetUnitName(unit) == name and (id < 0 or owner == id) then
            local key = get_number(Entity.GetIndex, nil, unit) or unit
            result[key] = unit
        end
    end
    return result
end

local function manta_tick(hero, player, level, minute, now)
    if not ui.manta_split:Get() then
        manta_pending, manta_units, manta_camp, manta_origin = nil, nil, nil, nil
        return
    end
    if manta_pending then
        if now <= manta_pending.until_time then
            for id, unit in pairs(owned_illusions(hero, manta_pending.point, 600)) do
                if not manta_pending.existing[id] then manta_units[id] = unit end
            end
        else
            manta_pending = nil
        end
    end
    if match.flee_active then return end
    if not manta_units or now < manta_at then return end
    manta_at = now + 0.65
    local first
    for id, unit in pairs(manta_units) do
        if Entity.IsAlive(unit) then first = first or unit else manta_units[id] = nil end
    end
    if not first then
        if not manta_pending then manta_units, manta_camp, manta_origin = nil, nil, nil end
        return
    end
    local pos = Entity.GetAbsOrigin(first)
    if not pos then return end

    -- The hero's clear event releases the illusions from their original camp.
    if manta_origin and not cleared[manta_origin.key] then
        local target = find_creep(hero, pos, manta_origin, level)
        if target then
            for _, unit in pairs(manta_units) do Player.AttackTarget(player, unit, target) end
            return
        end
        local visible = FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(manta_origin.point)
        if distance(pos, manta_origin.point) > SCOUT_RADIUS and not visible then return end
        visited[manta_origin.key], cleared[manta_origin.key] = minute, minute
    end
    local source = manta_origin or match.manta_last
    manta_origin = nil
    if not manta_camp and source then
        local best_cost = math.huge
        for _, camp in ipairs(camp_list()) do
            local d = distance(pos, camp.point)
            if camp.key ~= source.key and ASF.campSelected(hero,camp) and allied_point(hero, camp.point) and d <= 2300
                and (not match.manta_visited or not match.manta_visited[camp.key])
                and (not current or current.key ~= camp.key)
                and (not (camp.ancient or camp.kind == 3) or (ui.ancients:Get() and level >= ui.min_level:Get())) then
                local creep, _, ancient = find_creep(hero, pos, camp, level)
                local visible = FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(camp.point)
                if creep or (not visible and not ancient and ui.unknown:Get() and visited[camp.key] ~= minute) then
                    local cost = d + (creep and 0 or 600)
                    if cost < best_cost then manta_camp, best_cost = camp, cost end
                end
            end
        end
    end
    if not manta_camp then
        local target = current and find_creep(hero, pos, current, level)
        if target then for _, unit in pairs(manta_units) do Player.AttackTarget(player, unit, target) end end
        return
    end
    for i = #route, 1, -1 do
        if route[i].key == manta_camp.key then table.remove(route, i) end
    end
    local creep = find_creep(hero, pos, manta_camp, level)
    if creep then
        for _, unit in pairs(manta_units) do Player.AttackTarget(player, unit, creep) end
    elseif distance(pos, manta_camp.point) <= SCOUT_RADIUS or not allied_point(hero, manta_camp.point)
        or (FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(manta_camp.point)) then
        visited[manta_camp.key], cleared[manta_camp.key] = minute, minute
        match.manta_visited = match.manta_visited or {}
        match.manta_visited[manta_camp.key], match.manta_last = true, manta_camp
        manta_camp = nil
    else
        for _, unit in pairs(manta_units) do NPC.MoveTo(unit, manta_camp.point, false, false) end
    end
end

local blink_items = { "item_blink", "item_swift_blink", "item_arcane_blink", "item_overwhelming_blink" }
-- Point-target / no-target movement abilities usable for travel between farm points.
local blink_spells = {
    "antimage_blink", "queenofpain_blink", "morphling_waveform",
    "faceless_void_time_walk", "void_spirit_astral_step",
    "earth_spirit_rolling_boulder", "primal_beast_onslaught",
    "magnataur_skewer", "pangolier_swashbuckle", "mirana_leap",
    "phantom_lancer_doppelganger", "storm_spirit_ball_lightning",
    "weaver_shukuchi", "hoodwink_scurry",
}
-- Pure movement spells are never spent on creeps inside a camp.
local movement_abilities = {}
for _, name in ipairs(blink_spells) do movement_abilities[name] = true end
for _, name in ipairs({ "riki_blink_strike", "monkey_king_tree_dance",
    "spirit_breaker_charge_of_darkness", "tusk_snowball" }) do
    movement_abilities[name] = true
end

local function stand_point(origin, target, range, retreat)
    local dx, dy = origin.x - target.x, origin.y - target.y
    local length = math.sqrt(dx * dx + dy * dy)
    if length < 1 then dx, dy, length = 1, 0, 1 end
    for _, angle in ipairs({ 0, 0.42, -0.42, 0.85, -0.85, 1.4, -1.4 }) do
        local cos, sin = math.cos(angle), math.sin(angle)
        local p = Vector(target.x + (dx * cos - dy * sin) / length * range,
            target.y + (dx * sin + dy * cos) / length * range, retreat and origin.z or target.z)
        if allied_point(active_hero, p) and (not (GridNav and GridNav.IsTraversable) or GridNav.IsTraversable(p)) then return p end
    end
end

local function travel_stalled(hero_pos, key, now)
    if not travel_watch or travel_watch.key ~= key or distance(hero_pos, travel_watch.point) >= 72 then
        travel_watch = { key = key, point = hero_pos, at = now }
    end
    return now - travel_watch.at > 5
end

local function try_blink(hero, origin, dest, now)
    if not ui.blink:Get() or not (Ability and Ability.IsCastable and Ability.CastPosition and NPC.GetMana)
        or (NPC.IsRooted and NPC.IsRooted(hero)) then return false end
    local d = distance(origin, dest)
    if d < 660 then return false end
    local mana = NPC.GetMana(hero)
    local behavior = Enum and Enum.AbilityBehavior
    local function has(value, flag)
        return type(value) == "number" and type(flag) == "number" and (value & flag) ~= 0
    end
    local function cast(names, getter, item)
        for _, name in ipairs(names) do
            local handle = item and NPC.GetItem(hero, name, true)
                or (not item and ability_enabled(name) and getter(hero, name)) or nil
            if ready(hero, handle, mana) then
                local flags = (not item and behavior) and get_number(Ability.GetBehavior, 0, handle) or 0
                local point_cast = item or not behavior or has(flags, behavior.DOTA_ABILITY_BEHAVIOR_POINT)
                local no_target = not item and behavior and has(flags, behavior.DOTA_ABILITY_BEHAVIOR_NO_TARGET)
                if point_cast or no_target then
                    local max_range = get_number(Ability.GetLevelSpecialValueFor, 0, handle,
                        item and "blink_range" or "AbilityCastRange")
                    if max_range <= 0 then max_range = get_number(Ability.GetCastRange, 0, handle) end
                    if max_range <= 0 then
                        max_range = get_number(Ability.GetLevelSpecialValueFor, 0, handle, "blink_range")
                    end
                    if max_range <= 0 and item then max_range = 1200 end
                    local cast_ok = false
                    if point_cast and max_range > 0 then
                        local max_jump = math.min(d, max_range - 45)
                        for jump = max_jump, 500, -120 do
                            local f = jump / d
                            local p = Vector(origin.x + (dest.x - origin.x) * f,
                                origin.y + (dest.y - origin.y) * f, dest.z)
                            if allied_point(hero, p) and (not (GridNav and GridNav.IsTraversable)
                                or GridNav.IsTraversable(p)) then
                                Ability.CastPosition(handle, p)
                                cast_ok = true
                                break
                            end
                        end
                    elseif no_target and Ability.CastNoTarget then
                        Ability.CastNoTarget(handle)
                        cast_ok = true
                    end
                    if cast_ok then
                        next_cast = now + math.max(0.25, get_number(Ability.GetCastPoint, 0, handle) + 0.18)
                        last_order = nil
                        return true
                    end
                end
            end
        end
        return false
    end
    return (ui.use_items:Get() and NPC.GetItem and cast(blink_items, NPC.GetItem, true))
        or (ui.use_abilities:Get() and NPC.GetAbility and cast(blink_spells, NPC.GetAbility, false))
end

local function try_cast(hero, hero_pos, creep, creep_dist, camp, now)
    if not (Ability and Ability.IsCastable and NPC.GetMana) then return false end
    local mana = NPC.GetMana(hero)
    if ui.use_items:Get() and NPC.GetItem then
        if last_order and last_order.kind == "attack" and last_order.target == creep
            and NPC.IsAttacking and NPC.IsAttacking(hero) and Ability.CastNoTarget then
            local mom = NPC.GetItem(hero, "item_mask_of_madness", true)
            if ready(hero, mom, mana) and now >= (match.mom_at or 0) then
                match.mom_at = now + 1.5
                Ability.CastNoTarget(mom, false, false, true, "asf_mom")
                return true
            end
        end
        if ui.manta_split:Get() and camp and not camp.wave and creep_dist <= 500
            and not (manta_pending or manta_units) and Ability.CastNoTarget then
            local item = NPC.GetItem(hero, "item_manta", true)
            if ready(hero, item, mana) then
                local before = owned_illusions(hero, hero_pos, 700)
                Ability.CastNoTarget(item)
                manta_pending = { existing = before, point = hero_pos, until_time = now + 1.25 }
                match.manta_last, match.manta_visited = camp, { [camp.key] = true }
                cleared[camp.key] = nil
                manta_units, manta_origin, manta_at = {}, camp, now
                return true
            end
        end
    end
    local function cast_first(entries, get, is_item)
        if not is_item and ((NPC.IsSilenced and NPC.IsSilenced(hero))
            or (NPC.IsStunned and NPC.IsStunned(hero))) then return false end
        for _, entry in ipairs(entries) do
            local spell = (entry[1] ~= "item_manta" or not ui.manta_split:Get()) and get(hero, entry[1], true)
            if ready(hero, spell, mana)
                and (is_item or (ability_enabled(entry[1]) and not movement_abilities[entry[1]]
                    and get_number(Ability.GetLevel, 1, spell) > 0
                    and (not Ability.IsHidden or not Ability.IsHidden(spell))
                    and (not NPC.IsSilenced or not NPC.IsSilenced(hero))))
                and (not entry[4] or (NPC.IsAncient and not NPC.IsAncient(creep))) then
                local mode = entry[2]
                local range = entry[3] or get_number(Ability.GetCastRange, 0, spell)
                if range <= 0 and mode ~= "self" then range = 550 end
                if creep_dist <= range then
                    if mode == "self" and Ability.CastNoTarget then Ability.CastNoTarget(spell); return true end
                    if mode == "target" and Ability.CastTarget then Ability.CastTarget(spell, creep); return true end
                    if mode == "position" and Ability.CastPosition then
                        Ability.CastPosition(spell, Entity.GetAbsOrigin(creep))
                        return true
                    end
                end
            end
        end
        return false
    end
    if ui.use_abilities:Get() and NPC.GetAbility and cast_first(abilities, NPC.GetAbility, false) then return true end
    if ui.use_abilities:Get() and NPC.GetAbilityByIndex and Ability.GetBehavior and Ability.GetTargetTeam
        and Enum.AbilityBehavior and Enum.TargetTeam and not (NPC.IsSilenced and NPC.IsSilenced(hero))
        and not (NPC.IsStunned and NPC.IsStunned(hero)) then
        local behavior, target_team = Enum.AbilityBehavior, Enum.TargetTeam
        local function has(value, flag)
            return type(value) == "number" and type(flag) == "number" and (value & flag) ~= 0
        end
        for index = 0, 5 do
            local spell = NPC.GetAbilityByIndex(hero, index)
            if spell and get_number(Ability.GetLevel, 0, spell) > 0
                and (not Ability.IsHidden or not Ability.IsHidden(spell))
                and (not Ability.IsAttributes or not Ability.IsAttributes(spell)) then
                local name = Ability.GetName and Ability.GetName(spell) or ""
                if ability_enabled(name) and not movement_abilities[name] then
                    local manual = abilities[name]
                    local flags = get_number(Ability.GetBehavior, 0, spell)
                    local passive = behavior.DOTA_ABILITY_BEHAVIOR_PASSIVE
                    local hidden, toggle = behavior.DOTA_ABILITY_BEHAVIOR_HIDDEN, behavior.DOTA_ABILITY_BEHAVIOR_TOGGLE
                    local enemy = has(get_number(Ability.GetTargetTeam, 0, spell), target_team.DOTA_UNIT_TARGET_TEAM_ENEMY)
                    local friendly = has(get_number(Ability.GetTargetTeam, 0, spell), target_team.DOTA_UNIT_TARGET_TEAM_FRIENDLY)
                    local range = get_number(Ability.GetCastRange, 0, spell)
                    if range <= 0 then range = manual and manual[2] or 600 end
                    if not has(flags, passive) and not has(flags, hidden) and not has(flags, toggle)
                        and ready(hero, spell, mana) then
                        if name == "luna_lunar_orbit" and Ability.CastNoTarget and creep_dist <= (manual and manual[2] or 520) then
                            Ability.CastNoTarget(spell)
                            return true
                        elseif has(flags, behavior.DOTA_ABILITY_BEHAVIOR_POINT)
                            and creep_dist <= range and Ability.CastPosition then
                            Ability.CastPosition(spell, Entity.GetAbsOrigin(creep))
                            return true
                        elseif has(flags, behavior.DOTA_ABILITY_BEHAVIOR_UNIT_TARGET) then
                            if enemy and creep and Ability.CastTarget and creep_dist <= range then
                                Ability.CastTarget(spell, creep)
                                return true
                            elseif friendly and Ability.CastTarget and creep_dist <= range then
                                Ability.CastTarget(spell, hero)
                                return true
                            end
                        elseif has(flags, behavior.DOTA_ABILITY_BEHAVIOR_NO_TARGET)
                            and creep_dist <= range and Ability.CastNoTarget then
                            Ability.CastNoTarget(spell)
                            return true
                        end
                    end
                end
            end
        end
    end
    return ui.use_items:Get() and NPC.GetItem and cast_first(items, NPC.GetItem, true) or false
end

local function base_point(hero)
    local team = Entity.GetTeamNum(hero)
    if team == 2 then return Vector(-6911.23, -6389.58, 384.0) end
    if team == 3 then return Vector(6956.06, 6353.44, 392.0) end
end

-- ============================================================
--  Добивание (last hit / deny), hit-and-run и отступление
-- ============================================================

local function call_bool(fn, ...)
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, ...)
    return ok and result == true
end

local function has_modifier_state(unit, key)
    if not (NPC.HasState and Enum and Enum.ModifierState) then return false end
    local state = Enum.ModifierState[key]
    if not state then return false end
    return call_bool(NPC.HasState, unit, state)
end

local function unit_attackable(unit)
    if not Entity.IsAlive(unit) then return false end
    if Entity.IsDormant and Entity.IsDormant(unit) then return false end
    return not has_modifier_state(unit, "MODIFIER_STATE_INVULNERABLE")
        and not has_modifier_state(unit, "MODIFIER_STATE_ATTACK_IMMUNE")
end

local function hero_attack_range(hero)
    return math.max(75, get_number(NPC.GetAttackRange, 150, hero)
        + get_number(NPC.GetAttackRangeBonus, 0, hero))
end

local function unit_attack_windup(unit)
    local anim = get_number(NPC.GetAttackAnimPoint, nil, unit)
    local aps = math.max(0.2, get_number(NPC.GetAttackSpeed, 1, unit))
    local point = anim and anim > 0 and anim / aps or nil
    if not point or point <= 0 then point = get_number(NPC.GetAttackPoint, 0.4, unit) end
    return math.max(0.08, math.min(1.2, point or 0.4))
end

local function outgoing_latency()
    if not (NetChannel and NetChannel.GetAvgLatency and Enum and Enum.Flow
        and Enum.Flow.FLOW_OUTGOING) then return 0 end
    local ok, value = pcall(NetChannel.GetAvgLatency, Enum.Flow.FLOW_OUTGOING)
    if ok and type(value) == "number" and value == value and value > 0 then
        return math.min(0.25, math.max(0.02, value))
    end
    return 0
end

local function unit_attack_target(unit)
    if not Entity.IsAlive(unit) then return nil end
    local target
    if call_bool(NPC.IsTower, unit) and Tower and type(Tower.GetAttackTarget) == "function" then
        local ok, value = pcall(Tower.GetAttackTarget, unit)
        if ok then target = value end
    end
    if not target and type(NPC.GetAttackTarget) == "function" then
        local ok, value = pcall(NPC.GetAttackTarget, unit)
        if ok then target = value end
    end
    if not target and call_bool(NPC.IsAttacking, unit) and type(NPC.FindFacingNPC) == "function"
        and Enum and Enum.TeamType and Enum.TeamType.TEAM_ENEMY then
        local reach = get_number(NPC.GetAttackRange, 100, unit)
            + get_number(NPC.GetAttackRangeBonus, 0, unit) + 125
        local ok, value = pcall(NPC.FindFacingNPC, unit, nil, Enum.TeamType.TEAM_ENEMY, 42, reach)
        if ok then target = value end
    end
    return target
end

local function hero_attack_period(hero)
    local period = get_number(NPC.GetSecondsPerAttack, 0, hero, false)
    if period <= 0 then
        local aps = math.max(0.2, get_number(NPC.GetAttackSpeed, 1, hero))
        period = 1 / aps
    end
    return math.max(0.3, period)
end

local function item_enabled(item)
    if not (Item and Item.IsItemEnabled) then return true end
    local ok, result = pcall(Item.IsItemEnabled, item)
    return not ok or result ~= false
end

local function item_special(item, key)
    if not (item and Ability and Ability.GetLevelSpecialValueFor) then return 0 end
    local ok, value = pcall(Ability.GetLevelSpecialValueFor, item, key)
    if not ok then ok, value = pcall(Ability.GetLevelSpecialValueFor, item, key, 0) end
    if ok and type(value) == "number" and value > 0 then return value end
    return 0
end

local function item_in_main_slots(hero, item)
    if not (item and type(NPC.GetItemByIndex) == "function") then return true end
    for slot = 0, 5 do
        local ok, equipped = pcall(NPC.GetItemByIndex, hero, slot)
        if ok and equipped == item then return true end
    end
    return false
end

local function hero_creep_bonus(hero)
    if not NPC.GetItem then return 0 end
    local ranged = call_bool(NPC.IsRanged, hero)
    local bonus = 0
    local entries = {
        { "item_quelling_blade", ranged and "damage_bonus_ranged" or "damage_bonus", ranged and 4 or 8 },
        { "item_bfury", ranged and "quelling_bonus_ranged" or "quelling_bonus", ranged and 15 or 24 },
    }
    for _, entry in ipairs(entries) do
        local item = NPC.GetItem(hero, entry[1], true)
        if item and item_in_main_slots(hero, item) and item_enabled(item) then
            local value = item_special(item, entry[2])
            if value <= 0 then value = entry[3] end
            bonus = bonus + value
        end
    end
    return bonus
end

local function hero_hit_damage(hero, target)
    local mult = get_number(NPC.GetArmorDamageMultiplier, 1, target)
    if mult <= 0 then mult = 1 end
    local bonus = 0
    if is_lane_creep(target) and Entity.GetTeamNum(target) ~= Entity.GetTeamNum(hero) then
        bonus = hero_creep_bonus(hero)
    end
    local base_min = get_number(NPC.GetTrueDamage, 30, hero)
    local base_max = get_number(NPC.GetTrueMaximumDamage, base_min, hero)
    if base_max < base_min then base_max = base_min end
    return math.max(1, base_min + bonus) * mult, math.max(1, base_max + bonus) * mult
end

local function creep_deny_percent(unit)
    if NPC.GetModifierProperty and Enum and Enum.ModifierFunction then
        local prop = Enum.ModifierFunction.MODIFIER_PROPERTY_CREEP_DENY_PERCENT
        if prop then
            local ok, value = pcall(NPC.GetModifierProperty, unit, prop)
            if ok and type(value) == "number" and value > 0 then return value end
        end
    end
    return 50
end

-- Creeps have passive attack classes: creep_piercing increases their damage
-- against other creeps (and reduces it against heroes, which we do not predict here).
local function incoming_damage_scale(attacker)
    if call_bool(NPC.IsHero, attacker) or not (NPC.GetAbility and Ability and Ability.GetLevelSpecialValueFor) then
        return 1
    end
    local ok, piercing = pcall(NPC.GetAbility, attacker, "creep_piercing")
    if not (ok and piercing) then return 1 end
    local got, bonus = pcall(Ability.GetLevelSpecialValueFor, piercing, "creep_damage_bonus")
    if got and type(bonus) == "number" and bonus ~= 0 then return 1 + bonus / 100 end
    return 1
end

local function predict_incoming_damage(hero, target, duration)
    if not (NPCs and NPCs.InRadius) then return 0, 0 end
    local target_pos = Entity.GetAbsOrigin(target)
    if not target_pos then return 0, 0 end
    local target_team = Entity.GetTeamNum(target)
    local filter = Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_ENEMY
    local mult = get_number(NPC.GetArmorDamageMultiplier, 1, target)
    if mult <= 0 then mult = 1 end
    local total_min, total_max = 0, 0
    for _, unit in pairs(NPCs.InRadius(target_pos, 1000, target_team, filter, true, true) or {}) do
        if unit ~= target and unit ~= hero and Entity.IsAlive(unit)
            and Entity.GetTeamNum(unit) ~= target_team
            and (not Entity.IsDormant or not Entity.IsDormant(unit)) then
            local pos = Entity.GetAbsOrigin(unit)
            if pos and distance(pos, target_pos) <= 1050 and unit_attack_target(unit) == target
                and (is_lane_creep(unit) or call_bool(NPC.IsHero, unit)
                    or call_bool(NPC.IsTower, unit) or call_bool(NPC.IsCreep, unit)) then
                local windup = unit_attack_windup(unit)
                local reach = get_number(NPC.GetAttackRange, 100, unit)
                    + get_number(NPC.GetAttackRangeBonus, 0, unit)
                local gap = math.max(0, distance(pos, target_pos) - reach - 35)
                local approach = gap / math.max(100, get_number(NPC.GetMoveSpeed, 300, unit))
                local travel = 0
                if call_bool(NPC.IsRanged, unit) then
                    local speed = get_number(NPC.GetAttackProjectileSpeed, 0, unit)
                    if speed > 0 then travel = distance(pos, target_pos) / speed end
                end
                local remaining = call_bool(NPC.IsAttacking, unit) and windup * 0.55
                    or windup + 0.05 + approach
                if remaining + travel <= duration + 0.05 then
                    local base = get_number(NPC.GetTrueDamage, 0, unit)
                    local maximum = get_number(NPC.GetTrueMaximumDamage, base, unit)
                    if maximum < base then maximum = base end
                    if base > 0 then
                        local scale = mult * incoming_damage_scale(unit)
                        total_min = total_min + base * scale
                        total_max = total_max + maximum * scale
                    end
                end
            end
        end
    end
    return total_min, total_max
end

local function traversable(point)
    return not (GridNav and GridNav.IsTraversable) or GridNav.IsTraversable(point)
end

local function retreat_point(hero, origin, threats, distance_to_move)
    local ax, ay = 0, 0
    for _, p in ipairs(threats or {}) do
        local dx, dy = origin.x - p.x, origin.y - p.y
        local length = math.sqrt(dx * dx + dy * dy)
        if length > 1 then
            ax, ay = ax + dx / length, ay + dy / length
        end
    end
    if ax == 0 and ay == 0 then
        local base = base_point(hero)
        if base then ax, ay = base.x - origin.x, base.y - origin.y end
    end
    if ax == 0 and ay == 0 then ax = 1 end
    local angle = math.atan(ay, ax)
    local best, best_score
    for _, offset in ipairs({ 0, 0.45, -0.45, 0.9, -0.9, 1.35, -1.35, 1.85, -1.85, math.pi }) do
        local a = angle + offset
        local point = Vector(origin.x + math.cos(a) * distance_to_move,
            origin.y + math.sin(a) * distance_to_move, origin.z)
        if allied_point(hero, point) and traversable(point) then
            local nearest = math.huge
            for _, p in ipairs(threats or {}) do
                local d = distance(point, p)
                if d < nearest then nearest = d end
            end
            if not best or nearest > best_score then best, best_score = point, nearest end
        end
    end
    return best
end

-- ============================================================
--  Auto Orb: attack-modifier abilities for last hits and harass
-- ============================================================
local orb_bonus_keys = {
    drow_ranger_frost_arrows = { "frost_arrows_bonus_damage", "bonus_damage", "damage" },
    clinkz_searing_arrows = { "damage_bonus", "bonus_damage", "damage" },
    obsidian_destroyer_arcane_orb = { "damage", "bonus_damage" },
    silencer_glaives_of_wisdom = { "bonus_damage", "damage" },
    enchantress_impetus = { "bonus_damage", "damage" },
    huskar_burning_spear = { "damage", "health_damage" },
    viper_poison_attack = { "damage", "bonus_damage" },
    jakiro_liquid_fire = { "damage", "bonus_damage" },
    jakiro_liquid_ice = { "damage", "bonus_damage" },
}

local function orb_special(spell, key)
    if not (spell and Ability and Ability.GetLevelSpecialValueFor) then return 0 end
    local ok, value = pcall(Ability.GetLevelSpecialValueFor, spell, key)
    if not ok then ok, value = pcall(Ability.GetLevelSpecialValueFor, spell, key, 0) end
    if ok and type(value) == "number" and value > 0 then return value end
    return 0
end

local function orb_bonus_damage(hero, spell, name)
    local bonus = 0
    for _, key in ipairs(orb_bonus_keys[name] or {}) do
        local value = orb_special(spell, key)
        if value > 0 then bonus = value; break end
    end
    if name == "obsidian_destroyer_arcane_orb" and NPC.GetMana then
        local pct = orb_special(spell, "mana_pool_damage_pct")
        if pct > 0 then
            local mana_bonus = NPC.GetMana(hero) * pct / 100
            if mana_bonus > bonus then bonus = mana_bonus end
        end
    end
    return bonus
end

local function orb_ability_kind(spell, name)
    if orb_names[name] then return true end
    local behavior = Enum and Enum.AbilityBehavior
    if not (behavior and Ability and Ability.GetBehavior) then return false end
    local flags = get_number(Ability.GetBehavior, 0, spell)
    if not ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_AUTOCAST) then return false end
    if ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_PASSIVE)
        or ability_pick_flag(flags, behavior.DOTA_ABILITY_BEHAVIOR_TOGGLE) then return false end
    return true
end

local function find_lane_orb(hero)
    if not (ui.orb and ui.orb:Get() and NPC and NPC.GetAbilityByIndex and Ability
        and Ability.GetName and Ability.CastTarget) then return nil end
    if (NPC.IsSilenced and NPC.IsSilenced(hero)) or (NPC.IsStunned and NPC.IsStunned(hero)) then return nil end
    local mana = NPC.GetMana and NPC.GetMana(hero) or 0
    for slot = 0, 5 do
        local ok, spell = pcall(NPC.GetAbilityByIndex, hero, slot)
        if ok and spell and get_number(Ability.GetLevel, 0, spell) > 0
            and not (Ability.IsHidden and Ability.IsHidden(spell))
            and not (Ability.IsActivated and Ability.IsActivated(spell) == false)
            and Ability.IsCastable(spell, mana) then
            local name = Ability.GetName and Ability.GetName(spell) or ""
            if orb_ability_kind(spell, name) and ability_enabled(name) and ready(hero, spell, mana) then
                local cast_range = get_number(Ability.GetCastRange, 0, spell)
                if cast_range <= 0 then cast_range = hero_attack_range(hero) end
                return {
                    spell = spell, name = name, range = cast_range,
                    bonus = orb_bonus_damage(hero, spell, name),
                }
            end
        end
    end
    return nil
end

local function cast_orb_attack(orb, target)
    if not (orb and orb.spell and target and Ability and Ability.CastTarget) then return false end
    local ok, result = pcall(Ability.CastTarget, orb.spell, target)
    return ok and result ~= false
end

local function enemy_tower_covers(hero, point)
    if not (Towers and Entity and point) then return false end
    local team = Entity.GetTeamNum(hero)
    local list
    if type(Towers.InRadius) == "function" then
        local ok, value = pcall(Towers.InRadius, point, 1100, team, Enum.TeamType.TEAM_ENEMY)
        if ok then list = value end
    end
    if not list and type(Towers.GetAll) == "function" then
        local ok, value = pcall(Towers.GetAll)
        if ok then list = value end
    end
    for _, tower in pairs(list or {}) do
        if Entity.IsAlive(tower) and Entity.GetTeamNum(tower) ~= team then
            local tower_pos = Entity.GetAbsOrigin(tower)
            if tower_pos then
                local reach = get_number(NPC.GetAttackRange, 700, tower)
                    + get_number(NPC.GetAttackRangeBonus, 0, tower) + 75
                if distance(point, tower_pos) <= reach then return true end
            end
        end
    end
    return false
end

local function enemy_tower_targeting(hero, origin)
    if not (Towers and NPC) then return false, nil end
    local team = Entity.GetTeamNum(hero)
    local list
    if type(Towers.InRadius) == "function" then
        local ok, value = pcall(Towers.InRadius, origin, 1400, team, Enum.TeamType.TEAM_ENEMY)
        if ok then list = value end
    end
    if not list and type(Towers.GetAll) == "function" then
        local ok, value = pcall(Towers.GetAll)
        if ok then list = value end
    end
    for _, tower in pairs(list or {}) do
        if Entity.IsAlive(tower) and Entity.GetTeamNum(tower) ~= team then
            local tower_pos = Entity.GetAbsOrigin(tower)
            if tower_pos then
                local reach = get_number(NPC.GetAttackRange, 700, tower)
                    + get_number(NPC.GetAttackRangeBonus, 0, tower) + 90
                if distance(origin, tower_pos) <= reach and unit_attack_target(tower) == hero then
                    return true, tower_pos
                end
            end
        end
    end
    return false, nil
end

local function enemy_retreat_point(hero, origin, enemy, enemies, enemy_distance, safe_distance)
    local threats = {}
    for _, unit in ipairs(enemies or {}) do
        local point = Entity.GetAbsOrigin(unit)
        if point then threats[#threats + 1] = point end
    end
    if #threats == 0 and enemy then
        local point = Entity.GetAbsOrigin(enemy)
        if point then threats[1] = point end
    end
    local _, tower_pos = enemy_tower_targeting(hero, origin)
    if tower_pos then threats[#threats + 1] = tower_pos end
    local distance_to_move = math.min(1700, math.max(900, safe_distance - enemy_distance + 450))
    local point = retreat_point(hero, origin, threats, distance_to_move)
    if not point then
        local base = base_point(hero)
        if base and allied_point(hero, base) then point = base end
    end
    return point
end

local function lane_harass_enabled(hero, origin, hp_ratio, tower_danger)
    if ui.enemy_units:Get()==2 or not (ui.harass and ui.harass:Get()) then return false end
    if tower_danger then return false end
    local danger_hp = ui.danger_hp and ui.danger_hp:Get() / 100 or 0.55
    return hp_ratio >= math.max(0.55, danger_hp + 0.05)
end

local function lane_harass_radius(hero)
    return math.max(900, hero_attack_range(hero) + 300)
end

local function lane_find_enemy_hero(hero, origin, center, radius)
    local team = Entity.GetTeamNum(hero)
    local best, best_dist
    for _, unit in pairs(NPCs.InRadius(origin, radius, team, Enum.TeamType.TEAM_ENEMY) or {}) do
        local name = NPC.GetUnitName and NPC.GetUnitName(unit) or ""
        if (name:find("^npc_dota_hero_") or call_bool(NPC.IsHero, unit)) and unit_attackable(unit) then
            local pos = Entity.GetAbsOrigin(unit)
            if pos and allied_point(hero, pos) and distance(origin, pos) <= radius
                and (not center or distance(center, pos) <= 1200)
                and not enemy_tower_covers(hero, pos) then
                local d = distance(origin, pos)
                if not best_dist or d < best_dist then best, best_dist = unit, d end
            end
        end
    end
    return best, best_dist
end

-- Harass the enemy hero in lane instead of idling / mindlessly hitting creeps.
local function lane_harass_tick(hero, player, origin, center, hp_ratio, tower_danger, now)
    if not lane_harass_enabled(hero, origin, hp_ratio, tower_danger) then return false end
    local range = hero_attack_range(hero)
    local edge = math.max(75, range - math.min(55, range * 0.16))
    local enemy, enemy_dist = lane_find_enemy_hero(hero, origin, center, lane_harass_radius(hero))
    if not enemy or not enemy_dist then return false end
    local enemy_pos = Entity.GetAbsOrigin(enemy)
    if not enemy_pos then return false end
    local chase = math.min(900, range + 300)
    if enemy_dist > chase then return false end
    if enemy_dist > range + 30 then
        if now < (match.harass_move_at or 0) then return true end
        local point = stand_point(origin, enemy_pos, edge)
        if not point then return false end
        status("harass-move", "Подхожу к вражескому герою для хараса.")
        if move(hero, point, "harass-move", now) then match.harass_move_at = now + 0.25 end
        return true
    end
    if now < (match.harass_attack_at or 0) then return true end
    local orb = find_lane_orb(hero)
    if orb and enemy_dist <= orb.range + 30 and cast_orb_attack(orb, enemy) then
        status("harass-orb", "Харасю вражеского героя орб-способностью.")
        last_order = { kind = "attack", target = enemy, at = now }
    else
        status("harass", "Харасю вражеского героя.")
        attack(hero, player, enemy, now, true)
    end
    match.harass_attack_at = now + hero_attack_period(hero)
    if ui.hit_and_run and ui.hit_and_run:Get() then
        local windup = unit_attack_windup(hero)
        local turn = math.max(0, get_number(NPC.GetTimeToFace, 0, hero, enemy))
        local ready_at = now + windup + turn + outgoing_latency() + 0.08
        match.hit_run = { target = enemy, ready_at = ready_at, until_time = ready_at + 0.7 }
    end
    return true
end

local function lane_tick(hero, player, origin, current, level, now)
    local team = Entity.GetTeamNum(hero)
    local range = hero_attack_range(hero)
    local edge = math.max(75, range - math.min(55, range * 0.16))
    local speed = math.max(100, get_number(NPC.GetMoveSpeed, 300, hero))
    local windup = unit_attack_windup(hero)
    local latency = outgoing_latency()
    local lane_mode = ui.lane_mode and ui.lane_mode:Get() or 0
    local push = lane_mode == 1
    if current.anchor and Entity.IsAlive(current.anchor)
        and (not Entity.IsDormant or not Entity.IsDormant(current.anchor)) then
        current.point = Entity.GetAbsOrigin(current.anchor) or current.point
    end
    local center = current.point
    local filter = Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_ENEMY
    local entries = {}
    for _, unit in pairs(NPCs.InRadius(center, 1000, team, filter, true, true) or {}) do
        if is_lane_creep(unit) and unit_attackable(unit) then
            local pos = Entity.GetAbsOrigin(unit)
            if pos then
                entries[#entries + 1] = {
                    unit = unit, pos = pos, enemy = Entity.GetTeamNum(unit) ~= team,
                    dist = distance(origin, pos),
                    attack_range = get_number(NPC.GetAttackRange, 110, unit)
                        + get_number(NPC.GetAttackRangeBonus, 0, unit),
                    allied_side = allied_point(hero, pos),
                }
            end
        end
    end
    local threat_positions = {}
    local nearest_enemy, nearest_dist
    local max_enemy_range = 0
    local attackers = 0
    for _, entry in ipairs(entries) do
        if entry.enemy then
            if entry.dist <= 1000 then
                threat_positions[#threat_positions + 1] = entry.pos
                if entry.attack_range > max_enemy_range then max_enemy_range = entry.attack_range end
            end
            if not nearest_enemy or entry.dist < nearest_dist then
                nearest_enemy, nearest_dist = entry, entry.dist
            end
            if entry.dist <= 900 and unit_attack_target(entry.unit) == hero then
                attackers = attackers + 1
            end
        end
    end
    local hp, max_hp = Entity.GetHealth(hero), math.max(1, Entity.GetMaxHealth(hero))
    local hp_ratio = hp / max_hp
    local tower_danger, tower_pos = enemy_tower_targeting(hero, origin)
    if tower_danger and tower_pos then
        threat_positions[#threat_positions + 1] = tower_pos
    end
    local took_damage = match.hp_drop_at and now - match.hp_drop_at <= 0.4
        and nearest_enemy and nearest_dist <= 800
    if took_damage then match.creep_damage_at = now end
    local recent_creep_damage = match.creep_damage_at and now - match.creep_damage_at <= 0.8

    local function escape_step(extra)
        local need = math.max(extra or 260, range * 0.4)
        if nearest_enemy then
            need = math.max(need, 580 - nearest_dist + 70, max_enemy_range + 120 - nearest_dist + 70)
        end
        return math.min(720, need)
    end

    -- Low health / tower / multiple creeps: immediately break away from the wave.
    local severe = tower_danger
        or (hp_ratio <= 0.42 and nearest_enemy and nearest_dist <= 1000)
        or (attackers >= 2 and hp_ratio <= 0.72)
        or (attackers >= 1 and hp_ratio <= 0.5)
    if severe then
        match.hit_run = nil
        match.lane_safe_until = now + 0.6
        local back = retreat_point(hero, origin, threat_positions, escape_step(tower_danger and 620 or 360))
        if not back then
            local base = base_point(hero)
            if base and allied_point(hero, base) then back = base end
        end
        if back then
            status("lane-retreat", "Опасность рядом с крипами: немедленно отступаю.")
            move(hero, back, "lane-retreat", now)
            return true
        end
    end

    if not ui.hit_and_run:Get() then match.hit_run = nil end

    -- Hit and run: let the attack finish, then step back before the next one.
    local hit_run = match.hit_run
    if hit_run then
        if now >= hit_run.until_time or (hit_run.moved and now >= hit_run.ready_at + 0.2
            and (not nearest_enemy or nearest_dist > max_enemy_range + 120)) then
            match.hit_run = nil
        elseif now >= hit_run.ready_at then
            local back = retreat_point(hero, origin, threat_positions, escape_step(240))
            if back then
                hit_run.moved = true
                move(hero, back, "hit-run", now)
            else
                match.hit_run = nil
            end
            return true
        else
            return true
        end
    end

    -- Creeps are hitting the hero: kite out of their range first.
    if ui.hit_and_run:Get() and (attackers > 0 or recent_creep_damage) and nearest_enemy
        and nearest_dist <= max_enemy_range + 90 then
        local back = retreat_point(hero, origin, threat_positions, escape_step(280))
        if back then
            status("lane-kite", "Крипы бьют героя: отхожу (hit and run).")
            move(hero, back, "lane-kite", now)
            match.hit_run = nil
            match.lane_safe_until = now + 0.45
            return true
        end
    end

    local orb = find_lane_orb(hero)
    local attack_ready = now >= (match.lane_attack_at or 0)
    local can_engage = not tower_danger and (hp_ratio > 0.5 or (hp_ratio > 0.42 and attackers == 0 and not recent_creep_damage)) and now >= (match.lane_safe_until or 0)
    local candidate, candidate_score, candidate_in_range, candidate_enemy, candidate_orb
    for _, entry in ipairs(entries) do
        if can_engage and entry.allied_side and entry.dist <= 990 then
            local unit = entry.unit
            local health = Entity.GetHealth(unit)
            local max_health = math.max(1, Entity.GetMaxHealth(unit))
            if health > 0 then
                local low, high = hero_hit_damage(hero, unit)
                local orb_hit = orb and entry.enemy and entry.dist <= orb.range + 30
                local orb_bonus = orb_hit and orb.bonus > 0 and orb.bonus or 0
                local hit_high = low + orb_bonus
                local in_range = entry.dist <= range + 30
                local approach_time = 0
                if not in_range then
                    approach_time = math.max(0, entry.dist - edge) / speed
                end
                local attack_dist = in_range and entry.dist or edge
                local travel = 0
                if call_bool(NPC.IsRanged, hero) then
                    local projectile = get_number(NPC.GetAttackProjectileSpeed, 0, hero)
                    if projectile > 0 then travel = attack_dist / projectile end
                end
                local cooldown_wait = math.max(0, (match.lane_attack_at or 0) - now)
                local turn = math.max(0, get_number(NPC.GetTimeToFace, 0, hero, unit))
                local delay = math.max(approach_time, cooldown_wait) + turn + windup + travel + latency
                local allied = not entry.enemy
                local threshold = max_health * creep_deny_percent(unit) / 100
                local immediate = in_range and health <= hit_high
                    and (not allied or health <= threshold)
                local lethal, priority = false, 0
                if immediate then
                    lethal = true
                    if orb_bonus > 0 and health > high then
                        priority = 1.5
                    else
                        priority = health <= low and 3 or 2
                    end
                else
                    local inc_min, inc_max = predict_incoming_damage(hero, unit, delay)
                    local regen = math.max(0, get_number(NPC.GetHealthRegen, 0, unit)) * delay
                    local before_high = health + regen - inc_min
                    local before_low = health + regen - inc_max
                    -- Like the game (and self_play), deny eligibility is checked when
                    -- the attack order starts, killability when the hit lands.
                    if before_low > 0 and before_high > 0 and before_high <= hit_high
                        and (not allied or health <= threshold) then
                        lethal = true
                        local orb_only = orb_bonus > 0 and before_high > high
                        priority = ((not allied) and (orb_only and 0.9 or 1) or 0.6)
                            + (before_high <= low and 0.5 or 0)
                    end
                end
                if lethal then
                    local bounty = 0
                    if not allied then
                        local gmin = get_number(NPC.GetGoldBountyMin, 35, unit)
                        local gmax = get_number(NPC.GetGoldBountyMax, gmin, unit)
                        bounty = (gmin + gmax) * 0.5
                    end
                    local value = (allied and 1.15 or 1.45) + math.min(1.2, bounty / 60)
                    local score = priority * 100 + value * 10 + (allied and 0 or 125)
                        - math.max(0, delay - windup) * 14 - entry.dist * 0.012
                    if not candidate or score > candidate_score then
                        candidate, candidate_score = entry, score
                        candidate_in_range, candidate_enemy = in_range, not allied
                        candidate_orb = orb_hit and orb or nil
                    end
                end
            end
        end
    end

    if candidate then
        local main = candidate.unit
        if not candidate_in_range then
            local point = stand_point(origin, candidate.pos, edge)
                or stand_point(origin, candidate.pos, math.max(70, edge - 85))
            if point then
                status(candidate_enemy and "last-hit-move" or "deny-move",
                    candidate_enemy and "Подхожу для добивания крипа." or "Подхожу для деная союзного крипа.")
                move(hero, point, main, now)
                return true
            end
            return true
        end
        if not attack_ready then return true end
        local orb_attacked = false
        if candidate_enemy and candidate_orb and cast_orb_attack(candidate_orb, main) then
            status("last-hit-orb", "Добиваю вражеского крипа орб-способностью.")
            last_order = { kind = "attack", target = main, at = now }
            match.lane_attack_at = now + math.max(hero_attack_period(hero),
                get_number(Ability.GetCastPoint, 0, candidate_orb.spell) + 0.1)
            orb_attacked = true
        end
        if not orb_attacked then
            status(candidate_enemy and "last-hit" or "deny",
                candidate_enemy and "Добиваю вражеского крипа." or "Добиваю союзного крипа (deny).")
            attack(hero, player, main, now, true)
            match.lane_attack_at = now + hero_attack_period(hero)
        end
        if ui.hit_and_run:Get() and nearest_enemy
            and nearest_dist <= math.max(max_enemy_range, 500) + 120 then
            local turn = math.max(0, get_number(NPC.GetTimeToFace, 0, hero, main))
            local ready_at = now + windup + turn + latency + 0.08
            match.hit_run = {
                target = main,
                ready_at = ready_at,
                until_time = ready_at + 0.7,
            }
        else
            match.hit_run = nil
        end
        return true
    end

    if not push and lane_harass_tick(hero, player, origin, center, hp_ratio, tower_danger, now) then return true end

    if push and can_engage then
        local target, target_dist, target_pos, target_ratio
        for _, entry in ipairs(entries) do
            if entry.enemy and entry.allied_side and entry.dist <= 990 then
                local health = Entity.GetHealth(entry.unit)
                local max_health = math.max(1, Entity.GetMaxHealth(entry.unit))
                local ratio = health / max_health
                if health > 0 and (not target or ratio < target_ratio
                    or (ratio == target_ratio and entry.dist < target_dist)) then
                    target, target_dist, target_pos, target_ratio = entry.unit, entry.dist, entry.pos, ratio
                end
            end
        end
        if target then
            if target_dist > range + 30 then
                local point = stand_point(origin, target_pos, edge)
                    or stand_point(origin, target_pos, math.max(70, edge - 85))
                if point then
                    status("push-move", "Подхожу к крипам для пуша линии.")
                    move(hero, point, target, now)
                end
                return true
            end
            if not attack_ready then return true end
            status("lane-push", "Пушу линию: атакую крипов.")
            attack(hero, player, target, now, true)
            match.lane_attack_at = now + hero_attack_period(hero)
            if ui.hit_and_run:Get() and nearest_enemy
                and nearest_dist <= math.max(max_enemy_range, 500) + 120 then
                local turn = math.max(0, get_number(NPC.GetTimeToFace, 0, hero, target))
                local ready_at = now + windup + turn + latency + 0.08
                match.hit_run = { target = target, ready_at = ready_at, until_time = ready_at + 0.7 }
            else
                match.hit_run = nil
            end
            return true
        end
    end

    if nearest_enemy then
        -- With hit and run enabled, wait outside the ~500 lane-creep aggro range.
        local wait_distance
        if ui.hit_and_run:Get() then
            wait_distance = math.max(580, range + 120, math.min(860, max_enemy_range + 140))
        else
            wait_distance = math.max(250, range + 40, math.min(820, max_enemy_range + 80))
        end
        if not can_engage then
            if nearest_dist < wait_distance + 350 then
                local back = retreat_point(hero, origin, threat_positions, escape_step(300))
                if back then move(hero, back, "lane-hold", now) end
            end
        elseif nearest_dist < wait_distance - 25 then
            local point = stand_point(origin, nearest_enemy.pos, wait_distance, true)
            if point then move(hero, point, "lane-hold", now) end
        elseif nearest_dist > wait_distance + 170 and distance(origin, center) > wait_distance + 120 then
            local point = stand_point(origin, nearest_enemy.pos, wait_distance, false)
            if point then move(hero, point, "lane-hold", now) end
        end
        status("lane-wait", "Жду безопасное окно для добивания.")
    end
    return true
end

-- Only attempt to pull a camp that is already within attack range.
-- Hold the attack order long enough for the windup before retreating.
local function return_tp(hero, origin, base, now)
    if not ui.use_tp:Get() or not (NPC.GetItem and NPC.GetMana and Ability and Ability.IsCastable
        and Ability.CastPosition) or not base or distance(origin, base) < 2300
        or now < (match.tp_until or 0) or (NPC.IsRooted and NPC.IsRooted(hero)) then return false end
    local tp = NPC.GetItem(hero, "item_tpscroll", false)
    if not ready(hero, tp, NPC.GetMana(hero)) then return false end
    Ability.CastPosition(tp, base, false, false, true, "asf_tp_home")
    match.tp_until, last_order = now + 3.5, nil
    return true
end

local function purchase(hero, player, id, buyer)
    local order = Enum.UnitOrder and (Enum.UnitOrder.DOTA_UNIT_ORDER_PURCHASE_ITEM or 16)
    local issuer = Enum.PlayerOrderIssuer and Enum.PlayerOrderIssuer.DOTA_ORDER_ISSUER_PASSED_UNIT_ONLY
    if not (order and issuer and Player.PrepareUnitOrders) then return false end
    buyer = buyer or hero
    local ok, result = pcall(Player.PrepareUnitOrders, player, order, id, Vector(0, 0, 0), id,
        issuer, buyer, false, false, false, true, "asf_buy")
    return ok and result ~= false
end

local function player_gold(player)
    return get_number(Player.GetTotalGold, nil, player) or get_number(Player.GetGold, nil, player)
end

local function quickbuy_queue(player)
    local read = Player.GetQuickBuyItems or Player.GetQuickBuy
    if type(read) ~= "function" then return false, nil end
    local ok, queue = pcall(read, player)
    if not ok then ok, queue = pcall(read) end
    if not ok or queue == nil then return false, nil end
    if type(queue) ~= "table" then return true, queue end
    local head = queue[1] or queue[0]
    if not head and type(queue.items) == "table" then head = queue.items[1] or queue.items[0] end
    if not head then
        local first_key
        for key, value in pairs(queue) do
            if value ~= nil and (first_key == nil or (type(key) == "number" and key < first_key)) then
                first_key, head = key, value
            end
        end
    end
    return true, head
end

local function quickbuy_item_data(head)
    if head == nil then return nil, nil end
    if type(head) == "string" then return head, nil end
    local name, cost
    if type(head) == "table" or type(head) == "userdata" then
        for _, key in ipairs({ "name", "item_name", "itemName", "ability_name", "item" }) do
            local ok, value = pcall(function() return head[key] end)
            if ok and (type(value) == "string" or type(value) == "number") then
                name = value
                break
            end
        end
        for _, key in ipairs({ "cost", "gold_cost", "goldCost", "price" }) do
            local ok, value = pcall(function() return head[key] end)
            if ok and type(value) == "number" and value >= 0 then cost = value; break end
        end
    elseif type(head) == "number" then
        name = head
    end
    return name, cost
end

local function quickbuy_item_cost(head, name, explicit_cost)
    if explicit_cost ~= nil then return explicit_cost end
    local providers = {}
    for _, provider in pairs({ Player = Player, Item = Item, Items = Items,
        GameItems = GameItems, ItemSchema = ItemSchema, Engine = Engine, Ability = Ability }) do
        if provider then providers[#providers + 1] = provider end
    end
    local methods = { "GetQuickBuyItemCost", "GetItemCost", "GetCost", "GetGoldCost", "GetPrice" }
    for _, provider in ipairs(providers) do
        if provider then
            for _, method in ipairs(methods) do
                local ok, fn = pcall(function() return provider[method] end)
                if not ok then fn = nil end
                if type(fn) == "function" then
                    for _, argument in ipairs({ head, name }) do
                        if argument ~= nil then
                            local ok, value = pcall(fn, argument)
                            if not ok then ok, value = pcall(fn, provider, argument) end
                            if ok and type(value) == "number" and value >= 0 and value < 100000 then return value end
                        end
                    end
                end
            end
        end
    end
end

local function quickbuy_tick(player, now)
    local queue_known, head = quickbuy_queue(player)
    if queue_known and head == nil then
        match.quick_attempt, match.quick_wait = nil, nil
        return false
    end
    local gold = player_gold(player)
    if not gold then return false end
    local name, explicit_cost = quickbuy_item_data(head)
    local cost = quickbuy_item_cost(head, name, explicit_cost)
    local signature = tostring(name or head or "quickbuy")
    local attempt = match.quick_attempt
    if attempt then
        local head_changed = queue_known and signature ~= attempt.head
        local spent = gold < attempt.gold
        if head_changed or spent then
            match.quick_attempt = nil
        elseif now < attempt.retry_at or gold < attempt.gold + 100 then
            return true
        else
            match.quick_attempt = nil
        end
    end
    if cost ~= nil and gold < cost then
        match.quick_wait = { head = signature, cost = cost }
        return false
    end
    local quick = Player.PurchaseQuickBuy or Player.PurchaseQuickbuy
    local called = false
    if type(quick) == "function" then
        local ok, result = pcall(quick, player)
        if not ok then ok, result = pcall(quick) end
        called = ok and result ~= false
    end
    if not called and Engine then
        for _, method in ipairs({ "ExecuteClientCmd", "ExecuteCommand", "ExecuteConsoleCommand" }) do
            local execute = Engine[method]
            if type(execute) == "function" then
                local ok, result = pcall(execute, "dota_purchase_quickbuy")
                if ok then called = result ~= false; break end
            end
        end
    end
    if not called then
        if not match.quick_unsupported then
            match.quick_unsupported = true
            log("Quick Buy: нет доступной команды покупки.")
        end
        return false
    end
    match.quick_attempt = { head = signature, gold = gold, retry_at = now + 2.5 }
    return true
end

local function inventory_tick(hero, player, now)
    if now < (match.shop_at or 0) or not (ui.buy_quickbuy:Get() or ui.buy_tango:Get()) then return end
    match.shop_at = now + 1.3
    local home = Enum.ShopType and Enum.ShopType.DOTA_SHOP_HOME
    if ui.buy_tango:Get() and NPC.GetItem and now >= (match.tango_pending or 0) then
        local base = base_point(hero)
        local in_home = base and distance(Entity.GetAbsOrigin(hero), base) <= 650
        if home and NPC.IsInRangeOfShop then
            local ok, result = pcall(NPC.IsInRangeOfShop, hero, home, true)
            in_home = in_home or (ok and result == true)
        end
        local has_tango = false
        if NPC.GetItemByIndex then
            for slot = 0, 14 do
                local item = NPC.GetItemByIndex(hero, slot)
                if item and Ability.GetName and Ability.GetName(item) == "item_tango" then
                    has_tango = true
                    break
                end
            end
        else
            has_tango = NPC.GetItem(hero, "item_tango", true) ~= nil
        end
        local courier = Couriers and Couriers.GetLocal and Couriers.GetLocal()
        if courier and NPC.GetItemByIndex then
            for slot = 0, 8 do
                local item = NPC.GetItemByIndex(courier, slot)
                if item and Ability.GetName and Ability.GetName(item) == "item_tango" then
                    has_tango = true
                    break
                end
            end
        end
        local hp_ratio = Entity.GetHealth(hero) / math.max(1, Entity.GetMaxHealth(hero))
        if hp_ratio <= ui.tango_hp:Get() / 100 and not has_tango then
            local gold = player_gold(player)
            if gold and gold >= 90 then
                local buyer = in_home and hero or nil
                if not buyer and Couriers and Couriers.GetLocal and Courier
                    and Courier.GetCourierState and NPC.GetItemByIndex then
                    local courier = Couriers.GetLocal()
                    local courier_at_home = courier and base and distance(Entity.GetAbsOrigin(courier), base) <= 650
                    if courier and home and NPC.IsInRangeOfShop then
                        local ok, result = pcall(NPC.IsInRangeOfShop, courier, home, true)
                        courier_at_home = courier_at_home or (ok and result == true)
                    end
                    local state = courier and Courier.GetCourierState(courier)
                    local idle = state and Enum.CourierState
                        and (state == Enum.CourierState.COURIER_STATE_IDLE
                            or state == Enum.CourierState.COURIER_STATE_AT_BASE)
                    local courier_has_items = false
                    if courier then
                        for slot = 0, 8 do
                            if NPC.GetItemByIndex(courier, slot) then courier_has_items = true; break end
                        end
                    end
                    if courier and courier_at_home and idle and not courier_has_items then
                        buyer = courier
                    elseif courier and idle and not courier_at_home and not courier_has_items
                        and now >= (match.tango_courier_return_at or 0)
                        and Enum.UnitOrder and Enum.UnitOrder.DOTA_UNIT_ORDER_MOVE_TO_POSITION
                        and Enum.PlayerOrderIssuer
                        and Player.PrepareUnitOrders then
                        match.tango_courier_return_at = now + 3
                        pcall(Player.PrepareUnitOrders, player, Enum.UnitOrder.DOTA_UNIT_ORDER_MOVE_TO_POSITION,
                            nil, base, nil, Enum.PlayerOrderIssuer.DOTA_ORDER_ISSUER_PASSED_UNIT_ONLY,
                            courier, false, false, false, true, "asf_tango_courier_home")
                    end
                end
                if buyer and purchase(hero, player, 44, buyer) then
                    match.tango_pending = now + 8
                    return
                end
            end
        end
    end
    if ui.buy_quickbuy:Get() then quickbuy_tick(player, now) end
end

local function courier_tick(hero, player, now)
    if not (Couriers and Couriers.GetLocal and Courier and Courier.GetCourierState
        and NPC.GetAbility and NPC.GetItemByIndex and Player.PrepareUnitOrders
        and Enum.CourierState and Enum.UnitOrder and Enum.PlayerOrderIssuer) then return end
    if now < (match.courier_at or 0) then return end
    match.courier_at = now + 1
    local courier = Couriers.GetLocal()
    if not courier or (Couriers.Contains and not Couriers.Contains(courier))
        or not Entity.IsAlive(courier) or (Entity.IsDormant and Entity.IsDormant(courier))
        or (NPC.IsWaitingToSpawn and NPC.IsWaitingToSpawn(courier)) then return end
    local state = Courier.GetCourierState(courier)
    if state ~= Enum.CourierState.COURIER_STATE_IDLE
        and state ~= Enum.CourierState.COURIER_STATE_AT_BASE then return end

    local has_stash, has_courier_items = false, false
    for slot = 9, 14 do
        if NPC.GetItemByIndex(hero, slot) then has_stash = true; break end
    end
    for slot = 0, 8 do
        if NPC.GetItemByIndex(courier, slot) then has_courier_items = true; break end
    end
    if not has_stash and not has_courier_items then return end

    local ability = NPC.GetAbility(courier, "courier_take_stash_and_transfer_items")
        or NPC.GetAbility(courier, "courier_transfer_items_to_other_player")
    if not ability or not Ability.IsCastable(ability, NPC.GetMana and NPC.GetMana(courier) or 0) then return end
    local order = Enum.UnitOrder.DOTA_UNIT_ORDER_CAST_TARGET
    local issuer = Enum.PlayerOrderIssuer.DOTA_ORDER_ISSUER_PASSED_UNIT_ONLY
    if not (order and issuer) then return end
    local ok = pcall(Player.PrepareUnitOrders, player, order, hero, Entity.GetAbsOrigin(hero),
        ability, issuer, courier, false, false, false, false, "asf_courier_delivery", false)
    if ok then match.courier_at = now + 2.5 end
end

local function lotus_tick(hero, player, origin, wave, now)
    if not (ui.collect_lotuses:Get() and wave and wave.wave and Enum.UnitOrder
        and Enum.PlayerOrderIssuer and Player.PrepareUnitOrders) then return false end
    if match.lotus_channel and now < match.lotus_channel then return true end
    if now < (match.lotus_scan or 0) then return false end
    match.lotus_scan = now + 1
    local best, best_pos, best_d = nil, nil, 850
    local issuer = Enum.PlayerOrderIssuer.DOTA_ORDER_ISSUER_PASSED_UNIT_ONLY
    local order = Enum.UnitOrder.DOTA_UNIT_ORDER_HARVEST_LOTUS
        or Enum.UnitOrder.DOTA_UNIT_ORDER_INTERACT_WITH_ENTITY
        or Enum.UnitOrder.DOTA_UNIT_ORDER_MOVE_TO_TARGET
    if not (issuer and order) then return false end
    local team = Entity.GetTeamNum(hero)
    for _, unit in pairs(NPCs.InRadius(origin, 900, team, Enum.TeamType.TEAM_BOTH or Enum.TeamType.TEAM_ENEMY, true, true) or {}) do
        local name = tostring(NPC.GetUnitName and NPC.GetUnitName(unit) or ""):lower()
        if name:find("lotus_pool", 1, true) or name:find("healing_lotus", 1, true) then
            local point = Entity.GetAbsOrigin(unit)
            if allied_point(hero, point) and distance(wave.point, point) <= 650 then
                local d = distance(origin, point)
                local last = match.lotus_last and match.lotus_last[unit] or -math.huge
                if d < best_d and now >= last then best, best_pos, best_d = unit, point, d end
            end
        end
    end
    if not best then return false end
    if not allied_point(hero, best_pos) then return false end
    if best_d > 180 then
        move(hero, best_pos, "lotus", now)
        return true
    end
    match.lotus_last = match.lotus_last or {}
    match.lotus_last[best], match.lotus_channel, last_order = now + 5, now + 2.4, nil
    Player.PrepareUnitOrders(player, order, best, best_pos, nil, issuer, hero, false, false, false, true, "asf_lotus")
    return true
end

local function stack_exit(hero, origin, camp, other)
    local center = camp.point
    local dx, dy = origin.x - center.x, origin.y - center.y
    local angle = math.atan(dy, dx)
    for _, offset in ipairs({ 0, 0.6, -0.6, 1.2, -1.2, 2, -2, math.pi }) do
        local a = angle + offset
        local out = Vector(center.x + math.cos(a) * STACK_DISTANCE, center.y + math.sin(a) * STACK_DISTANCE, center.z)
        local box, outside = camp.box, true
        if box and box.min and box.max then
            outside = out.x < box.min.x - 200 or out.x > box.max.x + 200
                or out.y < box.min.y - 200 or out.y > box.max.y + 200
        end
        if outside and allied_point(hero, out)
            and (not other or distance(out, other.point) >= 850)
            and (not GridNav or not GridNav.IsTraversable or GridNav.IsTraversable(out)) then return out end
    end
end

local function stack_tick(hero, player, origin, level, range, now, game_time)
    if not ui.auto_stack:Get() or game_time < 0 then stack = nil; return false end
    local minute, second = math.floor(game_time / 60), game_time % 60
    if stack then
        if game_time >= stack.until_time then
            local pulled = stack
            stack = nil
            if game_time - pulled.until_time < 4 then
                match.recheck = {pulled.first}
                if pulled.second and pulled.nearby then table.insert(match.recheck, pulled.nearby) end
                match.recheck_until = now + 22
                current, route, travel_watch, last_order = nil, {}, nil, nil
                plan_at = now
            end
            return false
        end
        if game_time < stack.pull_at then return true end
        if ui.double_stack:Get() and not stack.second and second < 56.4 then
            local c = stack.nearby
            local target, d = nil, math.huge
            if c then target, d = find_creep(hero, origin, c, level) end
            if target and d <= range then
                local exit = stack_exit(hero, origin, c, stack.first)
                local speed = math.max(230, get_number(NPC.GetMoveSpeed, 300, hero))
                if exit and distance(exit, stack.first.point) >= 900 and distance(origin, exit) / speed + unit_attack_windup(hero) + 0.25 < 60 - second then
                    stack.second, stack.point = true, exit
                    stack.pull_at = game_time + math.max(0.25, get_number(NPC.GetAttackPoint, 0.4, hero) + 0.1)
                    attack(hero, player, target, now, true)
                    status("double-stack", "Пробую стакнуть два соседних кемпа.")
                    return true
                end
            end
        end
        move(hero, stack.point, "stack", now)
        return true
    end
    if second < 54 or second >= 56 or last_stack_minute == minute or (current and current.wave) then return false end
    local first, target, nearest = nil, nil, math.huge
    local camps = camp_list()
    for _, camp in ipairs(camps) do
        if ASF.campSelected(hero,camp) and allied_point(hero, camp.point) and distance(origin, camp.point) <= range + 550
            and (not manta_camp or camp.key ~= manta_camp.key) then
            local unit, d = find_creep(hero, origin, camp, level)
            if unit and d <= range and (not current or not current.had_creeps or current.key==camp.key) and d < nearest then first, target, nearest = camp, unit, d end
        end
    end
    if not target then return false end
    local exit = stack_exit(hero, origin, first)
    if not exit then return false end
    local speed=math.max(230,get_number(NPC.GetMoveSpeed,300,hero))
    local delay=unit_attack_windup(hero)+0.12
    local function feasible(c,p,extra)
        local box=c.box
        local dx,dy=p.x-c.point.x,p.y-c.point.y
        local length=math.max(1,math.sqrt(dx*dx+dy*dy))
        local extent=520
        if box and box.min and box.max then
            local tx=math.abs(dx)>0.01 and ((dx>0 and box.max.x or box.min.x)-c.point.x)*length/dx or math.huge
            local ty=math.abs(dy)>0.01 and ((dy>0 and box.max.y or box.min.y)-c.point.y)*length/dy or math.huge
            extent=math.min(tx,ty)+75
        end
        return delay+extra+extent/ math.max(200,math.min(speed,get_number(NPC.GetMoveSpeed,300,target))) < 60-second
    end
    if not feasible(first,exit,0) then return false end
    local nearby, next_distance = nil, 1100
    if ui.double_stack:Get() then
        for _, camp in ipairs(camps) do
            local d = distance(camp.point, first.point)
            if camp.key ~= first.key and ASF.campSelected(hero,camp) and d < next_distance and allied_point(hero, camp.point)
                and (not manta_camp or camp.key ~= manta_camp.key)
                and feasible(first,exit,delay) and find_creep(hero, origin, camp, level) then nearby, next_distance = camp, d end
        end
    end
    stack = { point = exit, first = first, nearby = nearby,
        pull_at = game_time + math.max(0.25, get_number(NPC.GetAttackPoint, 0.4, hero) + 0.1),
        until_time = (minute + 1) * 60 + 0.20 }
    last_stack_minute = minute
    status("stack", "Удар для стака. Отхожу за спавн-бокс.")
    attack(hero, player, target, now, true)
    return true
end

local function enemy_heroes(hero, origin, radius)
    local enemies, nearest, nearest_dist, targeted = {}, nil, math.huge, false
    local team = Entity.GetTeamNum(hero)
    for _, unit in pairs(NPCs.InRadius(origin, radius, team, Enum.TeamType.TEAM_ENEMY) or {}) do
        local name = NPC.GetUnitName and NPC.GetUnitName(unit) or ""
        if name:find("^npc_dota_hero_") and Entity.IsAlive(unit)
            and (not Entity.IsDormant or not Entity.IsDormant(unit)) then
            local point = Entity.GetAbsOrigin(unit)
            local d = point and distance(origin, point) or math.huge
            if point and d <= radius then
                enemies[#enemies + 1] = unit
                if d < nearest_dist then nearest, nearest_dist = unit, d end
                if NPC.GetAttackTarget then
                    local ok, victim = pcall(NPC.GetAttackTarget, unit)
                    if ok and victim == hero then targeted = true end
                end
            end
        end
    end
    return enemies, nearest, nearest_dist, targeted
end

local function send_decoy_illusions(hero, origin, enemy, now)
    if now < (match.decoy_order_at or 0) then return end
    match.decoy_order_at = now + 0.75
    local enemy_pos = enemy and Entity.GetAbsOrigin(enemy)
    if not enemy_pos then return end
    local away = math.atan(origin.y - enemy_pos.y, origin.x - enemy_pos.x)
    local offsets, index = { -1.15, 0, 1.15, -2.0, 2.0, math.pi }, 0
    for _, illusion in pairs(owned_illusions(hero, origin, 2100)) do
        index = index + 1
        local selected
        for attempt = 1, #offsets do
            local angle = away + offsets[((index + attempt - 2) % #offsets) + 1]
            local radius = 850 + ((index - 1) % 3) * 180
            local point = Vector(origin.x + math.cos(angle) * radius,
                origin.y + math.sin(angle) * radius, origin.z)
            if allied_point(hero, point) and (not (GridNav and GridNav.IsTraversable)
                or GridNav.IsTraversable(point)) then
                selected = point
                break
            end
        end
        if selected then NPC.MoveTo(illusion, selected, false, false) end
    end
end

local function cast_enemy_control(hero, enemy, distance_to_enemy, now)
    if ui.use_items:Get() and NPC.GetItem then
        for _, name in ipairs({ "item_sheepstick", "item_abyssal_blade", "item_bloodthorn",
            "item_orchid", "item_gungir", "item_rod_of_atos", "item_diffusal_blade",
            "item_cyclone", "item_wind_waker" }) do
            local item = NPC.GetItem(hero, name, true)
            local range = item and get_number(Ability.GetCastRange, 0, item) or 0
            if item and Ability.IsCastable(item, NPC.GetMana(hero))
                and (range <= 0 or distance_to_enemy <= range + 80) and Ability.CastTarget then
                Ability.CastTarget(item, enemy)
                return true
            end
        end
    end
    if not (ui.use_abilities:Get() and NPC.GetAbilityByIndex and Ability.GetBehavior
        and Ability.GetTargetTeam and Enum.AbilityBehavior and Enum.TargetTeam)
        or (NPC.IsSilenced and NPC.IsSilenced(hero)) or (NPC.IsStunned and NPC.IsStunned(hero)) then return false end

    local behavior, target_team = Enum.AbilityBehavior, Enum.TargetTeam
    local function has(value, flag)
        return type(value) == "number" and type(flag) == "number" and (value & flag) ~= 0
    end
    local mana = NPC.GetMana(hero)
    for slot = 0, 5 do
        local spell = NPC.GetAbilityByIndex(hero, slot)
        if spell and get_number(Ability.GetLevel, 0, spell) > 0
            and (not Ability.IsHidden or not Ability.IsHidden(spell))
            and Ability.IsCastable(spell, mana) then
            local name = Ability.GetName and Ability.GetName(spell) or ""
            local flags = get_number(Ability.GetBehavior, 0, spell)
            local teams = get_number(Ability.GetTargetTeam, 0, spell)
            local enemy_target = has(teams, target_team.DOTA_UNIT_TARGET_TEAM_ENEMY)
                and ability_enabled(name) and not movement_abilities[name]
            local point_cast = has(flags, behavior.DOTA_ABILITY_BEHAVIOR_POINT)
            local unit_cast = has(flags, behavior.DOTA_ABILITY_BEHAVIOR_UNIT_TARGET)
            local no_target = has(flags, behavior.DOTA_ABILITY_BEHAVIOR_NO_TARGET)
            local range = get_number(Ability.GetCastRange, 0, spell)
            if range <= 0 then range = 700 end
            if enemy_target and distance_to_enemy <= range + 70 then
                if unit_cast and Ability.CastTarget then
                    Ability.CastTarget(spell, enemy)
                    return true
                elseif point_cast and Ability.CastPosition then
                    Ability.CastPosition(spell, Entity.GetAbsOrigin(enemy))
                    return true
                elseif no_target and distance_to_enemy <= 600 and Ability.CastNoTarget then
                    Ability.CastNoTarget(spell)
                    return true
                end
            end
        end
    end
    return false
end

local function cast_enemy_defense(hero, enemy, hp_ratio, emergency)
    if not ui.use_items:Get() or not NPC.GetItem then return false end
    local mana = NPC.GetMana(hero)
    emergency = emergency or hp_ratio <= 0.68
    if emergency then
        for _, name in ipairs({ "item_manta", "item_black_king_bar", "item_blade_mail",
            "item_ghost", "item_shadow_blade", "item_silver_edge",
            "item_magic_wand", "item_magic_stick", "item_crimson_guard", "item_pipe",
            "item_shivas_guard" }) do
            local item = NPC.GetItem(hero, name, true)
            if item and Ability.IsCastable(item, mana) and Ability.CastNoTarget then
                Ability.CastNoTarget(item)
                if name == "item_manta" then
                    match.decoy_order_at = 0
                end
                return true
            end
        end
        for _, name in ipairs({ "item_glimmer_cape", "item_force_staff", "item_hurricane_pike",
            "item_lotus_orb", "item_solar_crest" }) do
            local item = NPC.GetItem(hero, name, true)
            if item and Ability.IsCastable(item, mana) and Ability.CastTarget then
                Ability.CastTarget(item, hero)
                return true
            end
        end
    end
    if hp_ratio <= 0.52 and not emergency then
        local satanic = NPC.GetItem(hero, "item_satanic", true)
        if satanic and Ability.IsCastable(satanic, mana) and Ability.CastNoTarget then
            Ability.CastNoTarget(satanic)
            return true
        end
    end
    return false
end

local function lane_wave_near(hero, origin)
    local team = Entity.GetTeamNum(hero)
    local radius = math.min(ui.lane_radius and ui.lane_radius:Get() or 1700, 1000)
    for _, unit in pairs(NPCs.InRadius(origin, radius, team, Enum.TeamType.TEAM_ENEMY) or {}) do
        if enemy_lane_creep(unit, team) and (not Entity.IsDormant or not Entity.IsDormant(unit)) then
            local pos = Entity.GetAbsOrigin(unit)
            if pos and allied_point(hero, pos) and distance(origin, pos) <= radius then return true end
        end
    end
    return false
end

local function enemy_response(hero, player, origin, now)
    local radius = ui.flee_radius:Get()
    if radius <= 0 then return false end
    local tower_danger, tower_pos = enemy_tower_targeting(hero, origin)
    local function tower_retreat()
        if not (tower_danger and tower_pos) then return false end
        local back = retreat_point(hero, origin, { tower_pos }, 520)
        if back and now >= (match.tower_move_at or 0) then
            match.tower_move_at = now + 0.2
            status("tower-retreat", "Вышка нацелена на героя: немедленно отступаю.")
            issue(now, "move", "tower-retreat",
                function() NPC.MoveTo(hero, back, false, false) end, true)
        end
        return true
    end
    local safe_distance = math.max(2200, radius + 500)
    local scan_radius = match.flee_active and safe_distance or radius
    local enemies, enemy, enemy_distance, threatened = enemy_heroes(hero, origin, scan_radius)
    if not enemy then
        local previous = match.flee_active and match.flee_enemy
        if previous and Entity.IsAlive(previous) then
            local previous_pos = Entity.GetAbsOrigin(previous)
            if previous_pos then
                enemy, enemy_distance, threatened = previous, distance(origin, previous_pos), false
                enemies = { previous }
            end
        end
        if not enemy then
            match.flee_active, match.flee_enemy, match.enemy_next, match.enemy_move_at = nil, nil, nil, nil
            return tower_retreat()
        end
    end
    if not match.flee_active then
        if enemy_distance > radius then return tower_retreat() end
        match.flee_active = true
    end
    match.flee_enemy = enemy
    if enemy_distance >= safe_distance then
        match.flee_active, match.flee_enemy, match.enemy_next, match.enemy_move_at = nil, nil, nil, nil
        return tower_retreat()
    end

    local hp_ratio = Entity.GetHealth(hero) / math.max(1, Entity.GetMaxHealth(hero))
    local danger_hp = ui.danger_hp and ui.danger_hp:Get() / 100 or 0.55
    local recent_damage = match.hp_drop_at and now - match.hp_drop_at <= 0.8
    local close_enemy = enemy_distance <= math.max(750, hero_attack_range(hero) + 260)
    local danger = threatened or tower_danger
        or (hp_ratio <= danger_hp and enemy_distance <= math.max(radius, 900))
        or (#enemies >= 2 and (hp_ratio <= 0.8 or enemy_distance <= 900))
        or (recent_damage and enemy_distance <= radius + 600)
        or (close_enemy and hp_ratio <= 0.72)
        or enemy_distance <= 350

    if ui.enemy_units:Get()==2 and not danger then
        match.flee_active, match.flee_enemy, match.enemy_next = nil,nil,nil
        return false
    end
    send_decoy_illusions(hero, origin, enemy, now)

    if danger then
        -- Immediate retreat has priority over control spells and attack orders.
        match.hit_run, match.creep_damage_at = nil, nil
        local emergency = hp_ratio <= math.max(0.45, danger_hp - 0.05)
            or (threatened and hp_ratio <= danger_hp + 0.1)
        if now >= (match.enemy_defense_until or 0)
            and cast_enemy_defense(hero, enemy, hp_ratio, emergency) then
            match.enemy_defense_until = now + 3
            match.enemy_move_at, match.enemy_next, last_order = 0, now + 0.15, nil
            return true
        end
        local enemy_pos = Entity.GetAbsOrigin(enemy)
        if not enemy_pos then return true end
        local retreat = enemy_retreat_point(hero, origin, enemy, enemies, enemy_distance, safe_distance)
        if retreat and allied_point(hero, retreat) and now >= (match.enemy_move_at or 0) then
            match.enemy_move_at = now + 0.18
            issue(now, "move", "enemy-retreat",
                function() NPC.MoveTo(hero, retreat, false, false) end, true)
        end
        match.enemy_next = now + 0.15
        return true
    end

    -- In lane a non-dangerous enemy hero is a target for harassment, not a reason to flee.
    local lane_ready = current and current.wave and find_creep(hero, origin, current, 0)
    if not lane_ready and not current and ui.waves and ui.waves:Get() then
        lane_ready = lane_wave_near(hero, origin)
    end
    if lane_ready and lane_harass_enabled(hero, origin, hp_ratio, tower_danger)
        and enemy and enemy_distance and enemy_distance <= lane_harass_radius(hero) then
        local enemy_pos = Entity.GetAbsOrigin(enemy)
        if enemy_pos and allied_point(hero, enemy_pos) and not enemy_tower_covers(hero, enemy_pos)
            and (not current or not current.point or distance(current.point, enemy_pos) <= 1200) then
            match.flee_active, match.flee_enemy, match.enemy_next, match.enemy_move_at = nil, nil, nil, nil
            return false
        end
    end

    if now < (match.enemy_next or 0) then return true end
    local emergency = threatened or enemy_distance <= 900 or #enemies > 1
    if ui.enemy_units:Get() == 0 and now >= (match.enemy_control_until or 0)
        and cast_enemy_control(hero, enemy, enemy_distance, now) then
        match.enemy_control_until = now + 1.25
        match.enemy_next = now + 0.25
        last_order = nil
        return true
    end
    if now >= (match.enemy_defense_until or 0)
        and cast_enemy_defense(hero, enemy, hp_ratio, emergency) then
        match.enemy_defense_until = now + 3
        match.enemy_next, last_order = now + 0.35, nil
        return true
    end
    local enemy_pos = Entity.GetAbsOrigin(enemy)
    if not enemy_pos then return true end
    local retreat = enemy_retreat_point(hero, origin, enemy, enemies, enemy_distance, safe_distance)
    if retreat and allied_point(hero, retreat) then move(hero, retreat, "enemy-retreat", now) end
    match.enemy_next = now + 0.35
    return true
end

local function update()
    local now = GameRules and GameRules.GetGameTime and GameRules.GetGameTime() or os.clock()
    if ui.toggle_key.IsPressed and ui.toggle_key:IsPressed()
        and (not Input or not Input.IsInputCaptured or not Input.IsInputCaptured()) then
        ui.enable:Set(not ui.enable:Get())
    end
    if last_game_time and now < last_game_time then reset() end
    last_game_time = now

    if not ui.enable:Get() then
        if active_hero then reset(); active_hero = nil end
        return
    end
    if not (Heroes and Heroes.GetLocal and Players and Players.GetLocal and Entity
        and NPC and NPC.MoveTo and NPCs and NPCs.InRadius and Player and Player.AttackTarget
        and Enum and Enum.TeamType and Enum.TeamType.TEAM_ENEMY) then
        status("api", "Не найден необходимый API движения, атаки или поиска NPC.")
        return
    end
    local hero, player = Heroes.GetLocal(), Players.GetLocal()
    if not hero or not player or not Entity.IsAlive(hero) then
        if active_hero then reset(); active_hero = nil end
        status("hero", "Ожидаю живого локального героя и игрока.")
        return
    end
    if hero ~= active_hero then reset(); active_hero = hero; ability_pick_sync() end
    if last_tick and now - last_tick < TICK then return end
    last_tick = now
    local hero_pos = Entity.GetAbsOrigin(hero)
    if not hero_pos then status("position", "Не удалось получить позицию героя."); return end

    local start = GameRules and get_number(GameRules.GetGameStartTime, nil)
    local game_time = GameRules and get_number(GameRules.GetDOTATime, nil, false, false)
        or (start and now - start or now)
    local minute = math.floor(game_time / 60)
    local level = get_number(NPC.GetCurrentLevel, math.huge, hero)
    manta_tick(hero, player, level, minute, now)
    local inventory_ok, inventory_error = pcall(inventory_tick, hero, player, now)
    if not inventory_ok and not match.inventory_error then
        match.inventory_error = true
        log("Покупка предметов: " .. tostring(inventory_error))
    end
    local courier_ok, courier_error = pcall(courier_tick, hero, player, now)
    if not courier_ok and not match.courier_error then
        match.courier_error = true
        log("Курьер: " .. tostring(courier_error))
    end

    local max_hp, hp = Entity.GetMaxHealth(hero), Entity.GetHealth(hero)
    if match.last_hp and hp < match.last_hp - 0.5 then match.hp_drop_at = now end
    match.last_hp = hp
    if max_hp > 0 and hp / max_hp < 0.30 then returning = true end
    if returning then
        match.recheck, match.resume = nil, nil
        stack, current, route = nil, nil, {}
        local base = base_point(hero)
        if max_hp > 0 and hp / max_hp >= 0.95 then
            returning, plan_at = false, now
        elseif base then
            status("heal", "Возвращаюсь к фонтану. Фарм продолжится при 95% HP.")
            if now < (match.tp_until or 0)
                or (NPC.IsChannellingAbility and NPC.IsChannellingAbility(hero)) then return end
            if distance(hero_pos, base) > 275 and now >= next_cast
                and not return_tp(hero, hero_pos, base, now) and not try_blink(hero, hero_pos, base, now) then
                travel_items(hero, now)
                move(hero, base, "base", now)
            end
            return
        else
            status("base", "Неизвестна позиция фонтана для команды героя.")
            return
        end
    end

    if enemy_response(hero, player, hero_pos, now) then return end
    if (NPC.IsChanneling and NPC.IsChanneling(hero))
        or (NPC.IsChannellingAbility and NPC.IsChannellingAbility(hero)) then return end
    if match.meld_target then
        local target=match.meld_target
        match.meld_target=nil
        if now<=match.meld_until and unit_attackable(target) and distance(hero_pos,Entity.GetAbsOrigin(target))<=hero_attack_range(hero) then
            attack(hero,player,target,now,true)
            next_cast=now+unit_attack_windup(hero)+0.08
            return
        end
    end
    if now < next_cast then return end
    local settings = table.concat({ ui.role:Get(), tostring(ui.busy:Get()), ui.route_mode:Get(), ui.route_radius:Get(), ui.leg:Get(), ui.route_depth:Get(),
        tostring(ui.ancients:Get()), tostring(ui.waves:Get()), tostring(ui.unknown:Get()),
        tostring(ui.safe:Get()), tostring(ui.defend_nearby:Get()),
        (ui.lane_mode and ui.lane_mode:Get() or 0), tostring(ui.harass and ui.harass:Get() or false),
        ui.lane_radius:Get(), ui.lane_interval:Get(), ui.min_level:Get() }, ":")
    if settings ~= route_settings then
        route_settings, current, route, plan_at = settings, nil, {}, now
        wave_at = -math.huge
        match.lane_at = nil
        match.defense_at, match.recheck, match.resume, match.hit_run = nil, nil, nil, nil
    end
    local limit = camp_limit()
    local function valid(c)
        return c and ASF.campSelected(hero,c) and allied_point(hero, c.point) and distance(hero_pos, c.point) <= limit
            and now >= (blocked_until[c.key] or 0) and (not manta_camp or c.key ~= manta_camp.key)
            and (not (c.ancient or c.kind == 3) or (ui.ancients:Get() and level >= ui.min_level:Get()))
    end
    local function select_point(c)
        current, route, travel_watch, last_approach, last_order = c, {}, nil, nil, nil
        match.hit_run = nil
    end
    if current and not current.wave and not valid(current) then select_point(nil) end
    local function take_wave(w)
        if current and not current.wave and not current.pulled then
            match.resume, match.resume_until = current, now + 30
        end
        select_point(w)
        status("wave-switch", "Переключаюсь на волну: " .. w.key)
    end
    if not stack and now >= (match.defense_at or 0) then
        match.defense_at = now + 0.5
        local defense = nearby_tower_wave(hero, hero_pos, now)
        if defense then
            if not current or current.key ~= defense.key then take_wave(defense)
            else current.anchor, current.point = defense.anchor, defense.point end
        end
    end
    if stack_tick(hero, player, hero_pos, level, math.max(75, get_number(NPC.GetAttackRange, 150, hero)),
        now, game_time) then return end
    if match.recheck and now > match.recheck_until then match.recheck = nil end
    while not current and match.recheck and #match.recheck > 0 do
        local c = table.remove(match.recheck, 1)
        if valid(c) then
            c.pulled, c.verify_until = true, now + 3
            select_point(c)
            status("stack-back", "Возвращаюсь проверить стак: " .. c.key)
        end
    end
    -- Scan independently of jungle combat, without rescoring every camp.
    local fighting = current and not current.wave and current.combat_at and now-current.combat_at<1
        and now-current.combat_start<12
    if ui.waves:Get() and not fighting and (not current or not current.wave) and now >= (match.lane_at or 0)
        and not (current and current.pulled and now < current.verify_until) then
        match.lane_at = now + ui.lane_interval:Get()
        local wave = plan_route(hero, hero_pos, level, minute, now, true)[1]
        if wave then take_wave(wave) end
    end
    if not current and match.resume then
        local c = match.resume
        match.resume = nil
        if now <= match.resume_until and valid(c) and distance(hero_pos, c.point) <= 2200
            and (find_creep(hero, hero_pos, c, level) or not (FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(c.point))) then
            select_point(c)
        end
    end
    if not current and now >= plan_at then
        local leaving = last_order and last_order.target == "leave-base"
        local fresh = plan_route(hero, hero_pos, level, minute, now)
        select_point(table.remove(fresh, 1))
        route, plan_at = fresh, now + 0.8
        -- A fountain can be farther from the forest than one allowed leg.
        -- Leave only toward the nearest eligible spot and reassess on the way.
        local base = not current and base_point(hero)
        local restricted = ui.role:Get() ~= 0
        if base and (distance(hero_pos, base) <= 2400 or (restricted and leaving)) and ui.unknown:Get() then
            local nearest, best = nil, math.min(restricted and 10000 or 5400, ui.route_radius:Get())
            for _, c in ipairs(camp_list()) do
                local d = distance(hero_pos, c.point)
                if ASF.campSelected(hero,c) and d > limit and d <= best and allied_point(hero, c.point)
                    and (not c.team or c.team == Entity.GetTeamNum(hero))
                    and (not (c.ancient or c.kind == 3) or (ui.ancients:Get() and level >= ui.min_level:Get()))
                    and visited[c.key] ~= minute and now >= (blocked_until[c.key] or 0)
                    and not (manta_camp and c.key == manta_camp.key)
                    and not (FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(c.point)
                        and not find_creep(hero, hero_pos, c, level)) then
                    nearest, best = c, d
                end
            end
            if nearest then
                local p = nearest.point
                local fraction = math.min(1200, best - limit + 100) / best
                local dest = Vector(hero_pos.x + (p.x - hero_pos.x) * fraction,
                    hero_pos.y + (p.y - hero_pos.y) * fraction, hero_pos.z)
                if not GridNav or not GridNav.IsTraversable or GridNav.IsTraversable(dest) then
                    move(hero, dest, "leave-base", now)
                    status("leave-base", "Выхожу с базы к ближнему лесу.")
                    return
                end
            end
        end
    end
    if not current then
        if last_order and last_order.target == "leave-base" and now < plan_at then return end
        status("empty", "Нет доступных точек поблизости. Проверьте радиус фарма.")
        return
    end

    if match.logged_target ~= current.key then
        match.logged_target = current.key
        log(string.format("Цель %s, дистанция %.0f", tostring(current.key), distance(hero_pos, current.point)))
    end
    local creep, creep_dist, has_ancient = find_creep(hero, hero_pos, current, level)
    if current.wave and (ASF.waveBusy(hero,current.point) or distance(hero_pos, current.point) > ui.lane_radius:Get()
        or not allied_point(hero, current.point)) then
        select_point(nil)
        plan_at, wave_at = now, -math.huge
        return
    end
    if current.wave and not current.tower and lotus_tick(hero, player, hero_pos, current, now) then return end
    if current.wave and creep then
        if not current.anchor or not Entity.IsAlive(current.anchor) or (Entity.IsDormant and Entity.IsDormant(current.anchor)) then
            current.anchor, current.point = creep, Entity.GetAbsOrigin(creep)
        end
        current.had_creeps = true
        lane_tick(hero, player, hero_pos, current, level, now)
        return
    end
    local range = math.max(75, get_number(NPC.GetAttackRange, 150, hero))
    if not creep then
        local visible = FogOfWar and FogOfWar.IsPointVisible and FogOfWar.IsPointVisible(current.point)
        local near = distance(hero_pos, current.point) <= SCOUT_RADIUS
        if current.wave or has_ancient or near or (visible and not current.pulled) then
            if not current.wave and not has_ancient and (current.had_creeps or current.pulled) then
                current.empty_since = current.empty_since or now
                if now - current.empty_since < 0.65 then return end
            end
            visited[current.key] = minute
            if not current.wave and current.had_creeps and not has_ancient then cleared[current.key] = minute end
            select_point(nil)
            plan_at, match.lane_at, wave_at = now, now, -math.huge
            -- Reserve the illusions' destination before assigning the hero a new leg.
            if manta_origin and cleared[manta_origin.key] then
                manta_at = now
                manta_tick(hero, player, level, minute, now)
            end
            return
        end
        if travel_stalled(hero_pos, current.key, now) then
            blocked_until[current.key] = now + 12
            visited[current.key], current, travel_watch = minute, nil, nil
            status("blocked", "Не могу дойти до точки. Пробую следующую.")
            return
        end
        status("move", "Иду к точке маршрута.")
        if not try_blink(hero, hero_pos, current.point, now) then
            move(hero, current.point, current.key, now)
        end
        -- Keep the movement order, then apply self buffs. This mirrors the
        -- framework's order handling and prevents a cast from cancelling travel.
        travel_items(hero, now)
        return
    end
    current.had_creeps, current.empty_since = true, nil

    local target_pos = Entity.GetAbsOrigin(creep)
    if not target_pos then return end
    local wants_range = ui.keep_range:Get()
    local edge = math.max(75, range - math.min(55, range * 0.16))
    if wants_range and creep_dist > range then
        if travel_stalled(hero_pos, current.key, now) then
            blocked_until[current.key] = now + 12
            visited[current.key] = minute
            current, travel_watch = nil, nil
            status("blocked", "Не могу занять позицию у точки. Пробую следующую.")
            return
        end
        local point = stand_point(hero_pos, target_pos, edge)
            or stand_point(hero_pos, target_pos, math.max(70, edge - 85))
        if point then
            status("approach", "Занимаю позицию на дистанции атаки.")
            last_approach = creep
            if not try_blink(hero, hero_pos, point, now) then
                move(hero, point, creep, now)
            end
            travel_items(hero, now)
            return
        end
        attack(hero, player, creep, now)
        return
    end
    travel_watch = nil
    if last_approach then last_order, last_approach = nil, nil end

    current.combat_at, current.combat_start = now, current.combat_start or now
    status("farm", "Фармлю точку маршрута.")
    if ui.meld:Get() and ui.use_abilities:Get() and NPC.GetUnitName and NPC.GetUnitName(hero)=="npc_dota_hero_templar_assassin"
        and Ability and Ability.CastNoTarget and Ability.IsCastable and NPC.GetAbility and NPC.GetMana
        and creep_dist <= hero_attack_range(hero)-15 and now>=attack_at+hero_attack_period(hero)
        and now >= (match.meld_after or 0) and unit_attackable(creep)
        and not call_bool(NPC.IsSilenced,hero) and not call_bool(NPC.IsStunned,hero)
        and not (ui.auto_stack:Get() and game_time%60 >= 52 and game_time%60 < 57) then
        local meld=NPC.GetAbility(hero,"templar_assassin_meld",true)
        if meld and get_number(Ability.GetLevel,0,meld)>0 and ready(hero,meld,NPC.GetMana(hero)) then
            match.meld_after=now+1.5
            Ability.CastNoTarget(meld)
            match.meld_target, match.meld_until = creep, now+0.65
            return
        end
    end
    if (not match.combat_buff_at or now >= match.combat_buff_at) then
        match.combat_buff_at = now + 1
        if not last_order or last_order.kind ~= "attack" then travel_items(hero, now) end
    end
    if try_cast(hero, hero_pos, creep, creep_dist, current, now) then
        next_cast, last_order = now + 0.25, nil
        return
    end
    if wants_range and range >= 300 and creep_dist < edge - 100 and now >= next_range_move
        and unit_attack_target(creep) == hero and (not ui.auto_stack:Get() or game_time%60 < 52)
        and last_order and last_order.kind == "attack" and last_order.target == creep
        and now - attack_at >= 0.45 then
        local point = stand_point(hero_pos, target_pos, edge, true)
        if point then
            move(hero, point, "range-retreat", now)
            next_range_move = now + 1.1
            return
        end
    end
    if last_order and last_order.kind == "move" and last_order.target == "range-retreat"
        and now - last_order.at < 0.8 and creep_dist < edge - 45 then return end
    attack(hero, player, creep, now)
end

local route_font
local function draw_route()
    if not (ui.enable:Get() and ui.route_draw:Get() and current and active_hero
        and Entity.IsAlive(active_hero) and Render and Render.WorldToScreen and Render.Line
        and Render.LoadFont and Render.Text and Color and Vec2) then return end
    local origin = Entity.GetAbsOrigin(active_hero)
    if not origin then return end
    route_font = route_font or Render.LoadFont("Arial", 0, 600)
    local from, from_visible = Render.WorldToScreen(origin)
    local function draw_leg(camp, index)
        local point, visible = Render.WorldToScreen(camp.point)
        local color = index == 1 and Color(90, 240, 125, 240) or Color(255, 214, 90, 240)
        if point and visible then
            if from and from_visible then
                Render.Line(from, point, color, 2)
                local dx, dy = point.x - from.x, point.y - from.y
                local d = math.sqrt(dx * dx + dy * dy)
                if d > 12 then
                    dx, dy = dx / d, dy / d
                    Render.Line(point, Vec2(point.x - 11 * dx + 5 * dy, point.y - 11 * dy - 5 * dx), color, 2)
                    Render.Line(point, Vec2(point.x - 11 * dx - 5 * dy, point.y - 11 * dy + 5 * dx), color, 2)
                end
            end
            Render.Text(route_font, 14, tostring(index), Vec2(point.x + 6, point.y - 18), color)
        end
        from, from_visible = point, visible
    end
    draw_leg(current, 1)
    for i, camp in ipairs(route) do draw_leg(camp, i + 1) end
end

local map_image, map_font
function ASF.editingCamps()
    if ui.role:Get() ~= 4 then pin_camps = false; return false end
    return pin_camps or (Menu.Opened and Menu.Opened())
end

local function draw_territory_map()
    match.map_hits = nil
    local editing = ASF.editingCamps()
    if not editing and (not ui.enable:Get() or not ui.territory_map:Get()) then return end
    local hero = Heroes.GetLocal()
    if not hero then return end
        if not (Render and Render.ScreenSize and Render.LoadImage and Render.Image and Render.FilledRect
            and Render.Line and Render.FilledCircle and Render.Circle and Render.Text and Color and Vec2) then return end
    local screen = Render.ScreenSize()
    local size = math.min(ui.role:Get()==4 and 360 or 240, math.max(165, screen.y * 0.38))
    local x, y = screen.x - size - 24, 84
    Render.FilledRect(Vec2(x - 5, y - 25), Vec2(x + size + 5, y + size + 5), Color(12, 18, 24, 220), 5)
    map_image = map_image or Render.LoadImage("panorama/images/textures/minimap_game_png.vtex_c")
    if map_image then Render.Image(map_image, Vec2(x, y), Vec2(size, size), Color(255, 255, 255, 235)) end
    local function world_point(wx, wy)
        local px = x + (wx + 9024) * size / (9024 + 8896)
        local py = y + (8896 - wy) * size / (8896 + 8896)
        return Vec2(px, py)
    end
    local top_left = world_point(-8896, 8896)
    local top_right = world_point(8896, 8896)
    local bottom_left = world_point(-9024, -8896)
    local bottom_right = world_point(8896, -8896)
    if Render.FilledTriangle then
        local ally = Entity.GetTeamNum(hero)
        if ally == 2 then
            Render.FilledTriangle({ top_left, bottom_left, bottom_right }, Color(55, 210, 115, 48))
            Render.FilledTriangle({ top_left, top_right, bottom_right }, Color(235, 65, 65, 48))
        else
            Render.FilledTriangle({ top_left, bottom_left, bottom_right }, Color(235, 65, 65, 48))
            Render.FilledTriangle({ top_left, top_right, bottom_right }, Color(55, 210, 115, 48))
        end
    end
    Render.Line(top_left, bottom_right, Color(255, 100, 100, 220), 2)
    local now = GameRules and GameRules.GetGameTime and GameRules.GetGameTime() or os.clock()
    if not match.map_camps or now >= (match.map_scan or 0) then
        match.map_camps, match.map_scan = camp_list(), now + 2
    end
    local selected_count = 0
    match.map_hits = {}
    for _, camp in ipairs(match.map_camps) do
        local p = world_point(camp.point.x, camp.point.y)
        local color = allied_point(hero, camp.point) and Color(95, 230, 130, 240) or Color(235, 75, 75, 210)
        if ui.role:Get() == 4 and allied_point(hero,camp.point) then
            local selected,key=ASF.campSelected(hero,camp)
            if selected then selected_count = selected_count + 1 end
            match.map_hits[#match.map_hits+1]={key=key,x=p.x,y=p.y}
            Render.FilledCircle(p,editing and 7 or 5,selected and color or Color(144,148,160,245))
        else
            Render.FilledCircle(p, 3.2, color)
        end
    end
    local current_point = current and current.point
    if current_point then Render.Circle(world_point(current_point.x, current_point.y), 7, Color(255, 220, 80, 255), 2) end
    for _, camp in ipairs(route) do
        Render.Circle(world_point(camp.point.x, camp.point.y), 5, Color(255, 220, 80, 210), 1.5)
    end
    local hero_pos = hero and Entity.IsAlive(hero) and Entity.GetAbsOrigin(hero)
    if hero_pos then Render.FilledCircle(world_point(hero_pos.x, hero_pos.y), 4, Color(100, 180, 255, 255)) end
    map_font = map_font or Render.LoadFont("Arial", 0, 600)
    if map_font then
        local own_left = Entity.GetTeamNum(hero) == 2
        local own_text = own_left and "СВОЯ" or "СВОЯ"
        local enemy_text = "ЧУЖАЯ"
        local own_x, own_y = own_left and (x + 5) or (x + size - 48), own_left and (y + size - 15) or (y + 5)
        local enemy_x, enemy_y = own_left and (x + size - 48) or (x + 5), own_left and (y + 5) or (y + size - 15)
        Render.Text(map_font, 12, editing and ("ЛКМ • Выбрано " .. selected_count .. (pin_camps and " • Esc" or "")) or "Auto Farm", Vec2(x + 4, y - 20), Color(235, 240, 245, 255))
        Render.Text(map_font, 10, own_text, Vec2(own_x, own_y), Color(90, 240, 130, 255))
        Render.Text(map_font, 10, enemy_text, Vec2(enemy_x, enemy_y), Color(255, 115, 115, 255))
    end
end

local banner_title_font, banner_body_font, banner_small_font
local function banner_text_width(font, size, text)
    if Render.TextSize then
        local ok, size_vec = pcall(Render.TextSize, font, size, text)
        if ok and size_vec and type(size_vec.x) == "number" then return size_vec.x end
    end
    return #tostring(text) * size * 0.55
end

local function banner_wrap(font, size, text, max_width)
    local lines, line = {}, ""
    for word in tostring(text):gmatch("%S+") do
        local candidate = line == "" and word or (line .. " " .. word)
        if line ~= "" and banner_text_width(font, size, candidate) > max_width then
            lines[#lines + 1] = line
            line = word
        else
            line = candidate
        end
    end
    if line ~= "" then lines[#lines + 1] = line end
    return lines
end

-- Top-of-screen banner shown when a newer version is found (with changelog).
local function draw_update_banner()
    if not (Render and Render.ScreenSize and Render.FilledRect and Render.Text and Render.LoadFont
        and Color and Vec2) then return end
    local until_time = updater.banner_until or 0
    local version = updater.banner_ver
    if not version or os.clock() >= until_time then return end
    local is_current = updater.banner_is_current and version == VERSION
    if not is_current then
        local lv, cv = upd_parse_ver(version), upd_parse_ver(VERSION)
        if not lv or not cv or upd_ver_cmp(lv, cv) <= 0 then return end
    end
    local screen = Render.ScreenSize()
    if not screen or type(screen.x) ~= "number" or type(screen.y) ~= "number" then return end
    banner_title_font = banner_title_font or Render.LoadFont("Inter", Enum.FontCreate.FONTFLAG_ANTIALIAS, Enum.FontWeight.BOLD)
    banner_body_font = banner_body_font or Render.LoadFont("Inter", Enum.FontCreate.FONTFLAG_ANTIALIAS, Enum.FontWeight.NORMAL)
    banner_small_font = banner_body_font
    if not banner_title_font or not banner_body_font then
        if not updater.banner_font_error then
            updater.banner_font_error = true
            log("Баннер обновления: не удалось загрузить шрифт")
        end
        return
    end
    banner_small_font = banner_small_font or banner_body_font

    local st = updater.state
    local title
    if is_current then
        title = upd_fmt("asf_upd_banner_whats_new", version)
    elseif st == "downloading" then
        title = upd_fmt("asf_upd_banner_downloading", version)
    elseif st == "done" or st == "reloading" then
        title = upd_fmt("asf_upd_banner_updated", version)
    else
        title = upd_fmt("asf_upd_banner_title", version)
    end
    local subtitle = upd_fmt("asf_upd_banner_sub", VERSION)
    if is_current then title = upd_text("asf_v5_whats") .. "  •  v" .. version end
    local ready = st == "done" or st == "reloading"
    if ready then title = upd_text("asf_v5_ready") .. "  •  v" .. version end
    local width = math.min(880, screen.x - 24)
    local inner = width - 48
    local notes = (updater.changelog_ver == version and updater.changelog) or LOCAL_CHANGELOG[version] or {}
    local lines = {}
    for _, note in ipairs(notes) do
        for _, line in ipairs(banner_wrap(banner_body_font, 20, "• " .. note, inner)) do
            lines[#lines+1] = line
        end
    end
    if #lines == 0 then lines[1] = upd_text("asf_upd_banner_no_notes") end
    local rows = math.max(1, math.min(8, math.floor((screen.y - 190) / 28)))
    local pages = math.ceil(#lines / rows)
    local page = math.max(1, math.min(updater.page or 1, pages))
    local x, y = math.floor((screen.x - width)/2), 20
    local h = 156 + math.min(rows, #lines) * 28
    local function rect(l,t,w,h,c,r) Render.FilledRect(Vec2(l,t), Vec2(l+w,t+h), c, r or 0) end
    local function text(font,size,label,l,t,c) Render.Text(font,size,label,Vec2(l,t),c) end
    local white, accent = Color(240,245,251,255), Color(93,232,174,255)
    rect(x,y,width,h,Color(13,21,32,248),12)
    rect(x+10,y,width-20,4,accent,2)
    text(banner_title_font,27,title,x+24,y+16,white)
    text(banner_body_font,17,subtitle .. "   •   " .. page .. "/" .. pages,x+24,y+51,accent)
    for i=1,rows do
        local line = lines[(page-1)*rows+i]
        if not line then break end
        text(banner_body_font,20,line,x+24,y+84+(i-1)*28,white)
    end
    local mx,my = -1,-1
    if Input and Input.GetCursorPos then mx,my = Input.GetCursorPos() end
    local buttons = {}
    local function button(id,label,l,w,primary)
        local top=y+h-56
        local hover=mx and my and mx>=l and mx<=l+w and my>=top and my<=top+40
        rect(l,top,w,40,primary and (hover and Color(142,255,201,255) or accent)
            or (hover and Color(65,84,108,255) or Color(40,54,74,255)),7)
        local size=17
        while size>12 and banner_text_width(banner_title_font,size,label)>w-12 do size=size-1 end
        local left=l+math.max(5,(w-banner_text_width(banner_title_font,size,label))/2)
        text(banner_title_font,size,label,left,top+10,primary and Color(11,30,30,255) or white)
        buttons[#buttons+1]={id=id,x=l,y=top,w=w}
    end
    local right=x+width-24
    local closeWidth=math.min(135,inner*0.24)
    button("close",upd_text(is_current and "asf_v5_ok" or "asf_v5_later"),right-closeWidth,closeWidth,is_current)
    if not is_current and not updater.downloading and not updater.checking then
        local w=math.min(245,inner*0.4)
        button("apply",upd_text(ready and "asf_upd_btn_reload" or "asf_upd_btn_install"),right-closeWidth-w-10,w,true)
    end
    if pages>1 then
        local w=math.min(100,inner*0.14)
        if page>1 then button("prev","<",x+24,w) end
        if page<pages then button("next",">",x+32+w,w) end
    end
    updater.buttons = buttons
    if is_current and updater.seen ~= VERSION then
        updater.seen=VERSION
        upd_save("seen_notes",VERSION)
    end
end

function ASF.pickCamp()
    if match.map_press or not match.map_hits or not ASF.editingCamps() then return false end
    local x,y=Input.GetCursorPos()
    if x and not y and type(x) ~= "number" then x,y=x.x,x.y end
    if not x or not y then return false end
    if updater.banner_ver and updater.banner_until ~= 0 then
        for _,b in ipairs(updater.buttons or {}) do
            if x>=b.x and x<=b.x+b.w and y>=b.y and y<=b.y+40 then return false end
        end
    end
    local best,d=nil,144
    for _,p in ipairs(match.map_hits or {}) do
        local delta=(x-p.x)^2+(y-p.y)^2
        if delta<d then best,d=p,delta end
    end
    if best then
        match.selected[best.key]=not match.selected[best.key]
        upd_save(best.key,match.selected[best.key] and "1" or "0")
        route_settings,match.map_press=nil,true
        return true
    end
    return false
end

function ASF.OnKeyEvent(data)
    if not data or not Enum.EKeyEvent or not Input or not Input.GetCursorPos then return true end
    local down = data.event == Enum.EKeyEvent.EKeyEvent_KEY_DOWN
    if data.key==Enum.ButtonCode.KEY_MOUSE1 and match.map_press and data.event==Enum.EKeyEvent.EKeyEvent_KEY_UP then
        match.map_press=nil
        return false
    end
    if down and data.key==Enum.ButtonCode.KEY_ESCAPE and pin_camps then
        pin_camps=false
        return false
    end
    if down and data.key==Enum.ButtonCode.KEY_MOUSE1 and (match.map_press or ASF.pickCamp()) then return false end
    if not updater.banner_ver or updater.banner_until == 0 then return true end
    if down and data.key == Enum.ButtonCode.KEY_ESCAPE then updater.dismiss(); return false end
    if data.key ~= Enum.ButtonCode.KEY_MOUSE1 then return true end
    local mx,my = Input.GetCursorPos()
    if not mx or not my then return true end
    local hit
    for _,b in ipairs(updater.buttons or {}) do
        if mx>=b.x and mx<=b.x+b.w and my>=b.y and my<=b.y+40 then hit=b.id; break end
    end
    if down then
        updater.pressed=hit
        return not hit
    elseif data.event == Enum.EKeyEvent.EKeyEvent_KEY_UP and updater.pressed then
        local pressed=updater.pressed
        updater.pressed=nil
        if pressed==hit then
            if hit=="close" then updater.dismiss()
            elseif hit=="next" then updater.page=(updater.page or 1)+1
            elseif hit=="prev" then updater.page=math.max(1,(updater.page or 1)-1)
            elseif hit=="apply" then updater.later=nil; upd_click() end
        end
        return false
    end
    return true
end

local function follow_camera()
    if not (ui.enable:Get() and ui.lock_camera:Get() and Engine and Engine.LookAt
        and Heroes and Heroes.GetLocal) then return end
    if Engine.IsInGame and not Engine.IsInGame() then return end
    local hero = Heroes.GetLocal()
    if not hero then return end
    local point = Entity.GetAbsOrigin(hero)
    if not point then return end
    local now = os.clock()
    local cam = match.camera
    if not cam or now - cam.at > 0.3 or distance(cam, point) > 1600 then
        cam = {x = point.x, y = point.y, at = now}
        match.camera = cam
    else
        local alpha = 1 - math.exp(-12 * math.max(0, now - cam.at))
        cam.x, cam.y, cam.at = cam.x + (point.x - cam.x) * alpha, cam.y + (point.y - cam.y) * alpha, now
    end
    Engine.LookAt(cam.x, cam.y)
end

function ASF.OnDraw()
    local camera_ok, camera_error = pcall(follow_camera)
    if not camera_ok and not match.camera_error then
        match.camera_error = true
        log("Камера: " .. tostring(camera_error))
    end
    local ok, err = pcall(draw_route)
    if not ok then status("draw-error", "Отрисовка маршрута: " .. tostring(err)) end
end

function ASF.drawMap()
    draw_territory_map()
    if not match.map_hits or not ASF.editingCamps() then match.mouse_held, match.map_press=nil,nil; return end
    if not (Input and Input.IsKeyDown and Input.GetCursorPos) then return end
    local held = Input.IsKeyDown(Enum.ButtonCode.KEY_MOUSE1, true)
    if not held then match.map_press=nil
    elseif not match.mouse_held then ASF.pickCamp() end
    match.mouse_held=held
end

function ASF.OnFrame()
    local ok, err = pcall(ASF.drawMap)
    if not ok and not match.map_error then
        match.map_error = true
        log("Карта лагерей: " .. tostring(err))
    end
    local banner_ok, banner_err = pcall(draw_update_banner)
    if not banner_ok and not updater.banner_draw_error then
        updater.banner_draw_error = true
        log("Баннер обновления: " .. tostring(banner_err))
    end
end

function ASF.OnGameEnd()
    pin_camps=false
    reset()
    active_hero, last_game_time = nil, nil
end

function ASF.OnUpdateEx()
    local tick_ok, tick_err = pcall(upd_tick)
    if not tick_ok then
        if not updater.tick_error_logged then
            updater.tick_error_logged = true
            log("Auto Update: " .. tostring(tick_err))
        end
    end
end

function ASF.OnUpdate()
    if Engine and Engine.IsInGame and not Engine.IsInGame() then return end
    local clock = os.clock()
    if clock >= next_ability_pick_sync then
        next_ability_pick_sync = clock + 0.5
        local picker_ok, picker_error = pcall(ability_pick_sync)
        if not picker_ok and not ability_picker.error_logged then
            ability_picker.error_logged = true
            log("Список способностей: " .. tostring(picker_error))
        end
    end
    local ok, err = pcall(update)
    if not ok and os.clock() - last_error_at >= 5 then
        last_error_at = os.clock()
        log("OnUpdate: " .. tostring(err))
    end
end


log("Загружен. Обновление подключено.")
return ASF
