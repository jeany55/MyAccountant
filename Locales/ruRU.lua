--------------------------------
--   Translator ZamestoTV
--   RUSSIAN
--------------------------------
local L = LibStub("AceLocale-3.0"):NewLocale("MyAccountant", "ruRU")

if not L then
  return
end

-----------------------------------------
--- VERSION 1.15
-----------------------------------------
L["error_unsupported_wow_version"] = "Обнаружена неподдерживаемая версия WoW"
L["option_profiles"] = "Профили"
L["profile_reload_confirm"] = "Профиль MyAccountant изменен. Для полного применения некоторых настроек, таких как сводки и информационное окно, требуется перезагрузка интерфейса. Перезагрузить сейчас?"
L["profile_reload_confirm_yes"] = "Перезагрузить"
L["profile_reload_confirm_no"] = "Позже"

-----------------------------------------
--- VERSION 1.14
-----------------------------------------
L["WARBAND"] = "Банк отряда"
L["option_treat_warband_neutral"] = "Считать переводы в банк отряда нейтральными"
L["option_treat_warband_neutral_desc"] =
  "Если включено, перемещение золота в банк отряда или из него по-прежнему отображается в отдельном источнике, но исключается из общих сумм доходов, расходов и прибыли. Золото не покинуло вашу учетную запись, поэтому оно не учитывается ни как прибыль, ни как убыток."
L["neutral_source_marker"] = "|cffffff00*|r"
L["option_income_sources_neutral_note"] =
  "|cffffff00*|r Перемещение золота между вашими собственными хранилищами. По-прежнему отображается здесь и на панели доходов, но не учитывается в общих суммах доходов, расходов или прибыли. Вы можете отключить это во вкладке |cffffff00%s|r."

-----------------------------------------
--- VERSION 1.13
-----------------------------------------

L["option_views"] = "Сводки"
L["option_new_view"] = "Новая сводка"
L["option_view_text"] =
  "Настройка сводок позволяет создавать и настраивать сводки (наборы данных). Выберите нужную сводку слева для настройки или используйте расширенный режим для создания новой."
L["option_view_name"] = "Название сводки"
L["option_view_name_desc"] = "Название сводки - отображается в LDB, подсказке у мини-карты, информационном окне и на вкладках панели доходов. |cffff0000Изменение этого параметра сбросит настройки LDB для данной сводки!|r"
L["option_view_tab_enabled"] = "Зарегистрировать как вкладку на |cffffff00панели доходов|r."
L["option_view_tab_enabled_desc"] = "Если включено, эта сводка будет доступна в виде вкладки на панели доходов. Дополнительные параметры см. в разделе вкладок в настройках панели доходов."
L["option_view_minimap_enabled"] = "Зарегистрировать как пункт |cffffff00подсказки у мини-карты|r."
L["option_view_minimap_enabled_desc"] = "Если включено, эта сводка будет доступна в качестве параметра в разделе настроек подсказки у мини-карты."
L["option_view_information_frame_enabled"] = "Зарегистрировать как пункт |cffffff00информационного окна|r."
L["option_view_information_frame_enabled_desc"] = "Если включено, эта сводка будет доступна в качестве параметра в разделе настроек информационного окна."
L["option_view_ldb"] = "LDB"
L["option_view_ldb_desc"] = "Выберите данные, которые нужно зарегистрировать в |cffffff00LibDataBroker|r:"
L["option_ldb_disable_info"] = "Отключение или переименование параметра LDB может потребовать перезагрузки интерфейса, чтобы удалить устаревшие данные из других аддонов, использующих LDB (например, Titan Panel или Bazooka)."
L["unknown"] = "Неизвестно"
L["option_tabs_info"] = "Зарегистрируйте сводку как вкладку в настройках сводок, чтобы она появилась в этом разделе. Выберите вкладку, чтобы изменить порядок или вставить разрыв строки."
L["option_delete_view"] = "Удалить сводку"
L["option_delete_view_desc"] = "Удалить эту сводку с панели доходов, из подсказки у мини-карты, информационного окна и LDB. |cffff0000Это действие необратимо!|r"
L["option_delete_view_confirm"] = "Вы уверены, что хотите удалить эту сводку? |cffff0000Это действие необратимо!|r"
L["option_tab_advanced_desc"] =
  "Расширенный режим позволяет создавать новые вкладки, удалять существующие и выполнять тонкую настройку. Для создания новых вкладок потребуются базовые знания Lua - в качестве примера можно посмотреть уже существующие вкладки."
L["option_new_view_info"] = "После создания выберите новую сводку слева, чтобы настроить ее."
L["option_view_type"] = "Тип сводки"
L["option_view_type_desc"] =
  "Какие данные будет отображать эта сводка (сессия, баланс игрового мира или дата). Вариант с датой позволяет задать точные параметры."
L["option_view_create"] = "Создать сводку"
L["option_view_create_fail"] = "Сводка с таким названием уже существует!"

-----------------------------------------
--- VERSION 1.12
-----------------------------------------
L["option_tab_characters"] = "Персонажи"
L["option_tab_characters_desc"] =
  "Каких персонажей отслеживать. Используйте выпадающий список для выбора шаблона или выберите 'Вручную', чтобы указать конкретных персонажей."
L["option_tab_characters_preset"] = "Отслеживаемые персонажи"
L["option_tab_characters_preset_desc"] =
  "Выберите шаблон отслеживания персонажей. Выбор варианта 'Вручную' позволит указать конкретных персонажей."
L["option_tab_characters_preset_all"] = "Все персонажи"
L["option_tab_characters_preset_current_realm"] = "Текущий игровой мир (обе фракции)"
L["option_tab_characters_preset_current_realm_faction"] = "Текущий игровой мир (текущая фракция)"
L["option_tab_characters_preset_alliance"] = "Все персонажи Альянса"
L["option_tab_characters_preset_horde"] = "Все персонажи Орды"
L["option_tab_characters_preset_custom"] = "Вручную"
L["option_tab_characters_delete_character"] = "Удалить"
L["option_tab_characters_delete_character_desc"] = "Полностью удалить этого персонажа из базы данных. Необратимо!"
L["option_tab_characters_delete_confirm"] =
  "Вы уверены, что хотите удалить данные этого персонажа? |cffff0000Это действие необратимо!|r"
L["migrate_start"] = "Перенос данных из устаревшей версии MyAccountant..."
L["migrate_complete"] = "Перенос завершен."
L["option_realm_characters_option"] = "Каких персонажей показывать для баланса игрового мира"
L["option_realm_characters_option_desc"] =
  "Выберите, каких персонажей учитывать при отображении баланса игрового мира. Это влияет только на сводку баланса игрового мира и не затрагивает общий список отслеживаемых аддоном персонажей."
L["option_realm_characters_all"] = "Все персонажи в игровом мире"
L["option_realm_characters_selected"] = "Только отслеживаемые персонажи в игровом мире"
L["option_realm_characters_current_faction"] = "Все персонажи текущей фракции в игровом мире"
L["option_realm_characters_account"] = "Все персонажи на учетной записи (все игровые миры)"

-----------------------------------------
--- VERSION 1.11
-----------------------------------------
L["option_session_storage"] = "Хранить данные сессии до"
L["option_session_storage_desc"] =
  "Когда очищать данные сессии. По умолчанию (Выход/Перезагрузка) данные сессии очищаются при выходе из игры или перезагрузке интерфейса. Если выбрать До сброса пользователем, данные сессии никогда не будут очищаться автоматически и сохранятся бессрочно, пока вы не сбросите их вручную в настройках, с помощью консольной команды, кнопки у мини-карты или кнопки на панели доходов."
L["option_session_storage_logout"] = "Выход/Перезагрузка"
L["option_session_storage_indefinite"] = "До сброса пользователем"

-----------------------------------------
--- VERSION 1.10
-----------------------------------------
L["option_starting_day_of_week_offset"] = "Начало недели"
L["option_starting_day_of_week_offset_desc"] = "Какой день считается началом недели (для вкладок, LDB и информационного окна)"

L["option_starting_day_of_week_monday"] = "Понедельник"
L["option_starting_day_of_week_tuesday"] = "Вторник"
L["option_starting_day_of_week_wednesday"] = "Среда"
L["option_starting_day_of_week_thursday"] = "Четверг"
L["option_starting_day_of_week_friday"] = "Пятница"
L["option_starting_day_of_week_saturday"] = "Суббота"
L["option_starting_day_of_week_sunday"] = "Воскресенье"

----------------------------------------
--- VERSION 1.9
----------------------------------------
L["option_calendar_summary"] = "Показывать данные в календаре"
L["option_calendar_summary_desc"] =
  "Если включено, MyAccountant добавит значок на дни с данными в календаре WoW. Наведите курсор, чтобы увидеть подробную информацию."

L["option_calendar_source"] = "Показывать данные из"
L["option_calendar_source_desc"] = "Откуда брать данные для календаря"

L["option_calendar_click"] = "<ЛКМ, чтобы открыть день на панели доходов>"
L["option_calendar_click_right_add"] = "<ПКМ, чтобы добавить день в отчет>"
L["option_calendar_click_right_remove"] = "<ПКМ, чтобы удалить день из отчета>"
L["option_calendar_show_report"] = "<Shift + ПКМ, чтобы показать отчет>"

L["option_calendar"] = "Календарь"

L["report_started"] = "Начат новый отчет. Используйте |cffffff00/mya report add <дата>|r, чтобы добавить дни в отчет (ГГГГ-ММ-ДД)."
L["report_no_active"] = "Нет активного отчета. Используйте |cffffff00/mya report start|r, чтобы начать новый отчет."
L["report_day_added"] = "День %s добавлен в отчет."
L["report_showing"] = "Отображается отчет за %d дн. Используйте |cffffff00/mya report start|r, чтобы начать новый отчет."

L["report_date_info"] = "%d дн."

L["report_info"] = " |cffff9300Дней в текущем отчете: %d:|r"

L["report_empty"] = "Отчет пуст. Используйте |cffffff00/mya report add <дата>|r, чтобы добавить дни в отчет (ГГГГ-ММ-ДД)."

L["invalid_report_date"] = "Неверный формат даты '%s'. Пожалуйста, используйте формат ГГГГ-ММ-ДД."

L["help_separator"] = "----------------------"

L["mya_open"] = "%s |cffffff00/mya open|r - Показать/скрыть окно доходов"
L["mya_options"] = "%s |cffffff00/mya options|r - Открыть окно настроек"
L["mya_gph"] = "%s |cffffff00/mya gph|r - Сбросить золото в час"
L["mya_reset_session"] = "%s |cffffff00/mya reset_session|r - Сбросить данные сессии"
L["mya_info_frame_toggle"] = "%s |cffffff00/mya info|r - Показать/скрыть информационное окно"
L["mya_lock_info_frame"] = "%s |cffffff00/mya lock|r - Закрепить/открепить позицию информационного окна"
L["mya_report_start"] = "%s |cffffff00/mya report start|r - Начать новый отчет (удаляет существующий)"
L["mya_report_add"] = "%s |cffffff00/mya report add <дата>|r - Добавить день в отчет (формат даты: ГГГГ-ММ-ДД)"
L["mya_report_info"] = "%s |cffffff00/mya report info|r - Показать текущие дни в отчете"
L["mya_report_show"] = "%s |cffffff00/mya report show|r - Завершить и показать текущий отчет на панели доходов"

L["help2"] = "%s %s/mya open%s - Показать/скрыть окно доходов"
L["help3"] = "- /mya options - Открыть окно настроек"
L["help4"] = "- /mya gph - Сбросить золото в час"
L["help5"] = "- /mya reset_session - Сбросить данные сессии"

----------------------------------------
--- VERSION 1.8
----------------------------------------
L["ldb_name_income"] = "%s - Доходы"
L["ldb_name_profit"] = "%s - Прибыль"
L["ldb_name_outcome"] = "%s - Расходы"

L["option_tab_additional_options"] = "Дополнительные параметры"

L["warband"] = "Отряд"
L["option_show_warband_in_realm_balance"] = "Показывать баланс отряда в общем балансе игрового мира"
L["option_show_warband_in_realm_balance_desc"] =
  "Если включено, баланс отряда будет учитываться во всплывающих подсказках баланса игрового мира. Баланс отряда обновляется при открытии банка."

L["option_tab_developer_export"] = "Экспорт библиотеки вкладок"
L["option_tab_developer_export_desc"] =
  "[Для разработчиков]: Показывает код Lua, необходимый для добавления этой вкладки в стандартную библиотеку вкладок аддона."

L["ldb_name_income_character"] = "Доходы - %s"
L["ldb_name_outcome_character"] = "Расходы - %s"
L["ldb_name_profit_character"] = "Прибыль - %s"
L["ldb_name_income_realm"] = "Доходы - %s (Игровой мир)"
L["ldb_name_outcome_realm"] = "Расходы - %s (Игровой мир)"
L["ldb_name_profit_realm"] = "Прибыль - %s (Игровой мир)"

L["option_tab_linebreak"] = "Перенос строки после этой вкладки"
L["option_tab_linebreak_desc"] =
  "Если включено, эта вкладка будет последней в текущем ряду на панели доходов. Следующая вкладка начнется с нового ряда."

L["option_income_frame_width"] = "Ширина окна доходов"
L["option_income_frame_width_desc"] = "Ширина окна доходов."

L["version_welcome_message"] =
  "Добро пожаловать в %s! Настройки подсказки у мини-карты и информационного окна были сброшены до значений по умолчанию. Откройте настройки аддона, чтобы настроить их и свои вкладки по своему вкусу."
L["version_first_install_message"] =
  "Все настройки установлены по умолчанию. Откройте настройки аддона, чтобы настроить подсказку у мини-карты, параметры данных информационного окна, а также свои вкладки!"

L["random_day"] = "Случайный день (месяц)"
L["yesterday"] = "Вчера"
L["two_days_ago"] = "Два дня назад"
L["three_days_ago"] = "Три дня назад"
L["four_days_ago"] = "Четыре дня назад"
L["last_month"] = "Прошлый месяц"
L["last_week"] = "Прошлая неделя"
L["two_weeks_ago"] = "Две недели назад"
L["last_weekend"] = "Прошлые выходные"
L["option_tab_text"] =
  "Настройка вкладок позволяет указать, какие вкладки отображаются и в каком порядке. Выберите нужную вкладку слева, чтобы включить или отключить ее."

L["option_tab_advanced"] = "Расширенный режим"
L["option_tab_advanced_desc"] =
  "Расширенный режим позволяет создавать новые вкладки, удалять существующие и выполнять тонкую настройку. Для создания новых вкладок потребуются базовые знания Lua - в качестве примера можно посмотреть уже существующие вкладки."

L["option_tabs"] = "Вкладки"
L["option_new_tab"] = "Новая вкладка"

L["option_reset_tabs"] = "Сбросить вкладки по умолчанию"
L["option_reset_tabs_desc"] = "Сбросить настройки вкладок к стандартным. |cffff0000Все пользовательские вкладки будут удалены! Необратимо!|r"

L["option_reset_tabs_confirm"] =
  "Вы уверены, что хотите сбросить все вкладки до значений по умолчанию? Это удалит все пользовательские настройки вкладок и вернет их к стандартным параметрам. |cffff0000Это действие необратимо!|r"

L["option_tab_name"] = "Название вкладки"
L["option_tab_name_desc"] = "Название вкладки, отображаемое на панели доходов"

L["option_tab_date_expression"] = "Выражение даты"

L["option_tab_create"] = "Создать вкладку"

L["option_tab_date_expression_desc"] = "Выражения даты позволяют выполнять расширенную настройку с помощью кода Lua."

L["option_tab_type"] = "Тип вкладки"
L["option_tab_type_desc"] =
  "Какие данные будет отображать эта вкладка (сессия, баланс игрового мира или дата). Вариант с датой позволяет задать точные параметры."
L["option_tab_type_date"] = "Дата"
L["option_tab_type_session"] = "Сессия"
L["option_tab_type_balance"] = "Баланс игрового мира"

L["option_tab_create_fail"] = "Вкладка с таким названием уже существует!"

L["option_tab_expression_invalid_lua"] = "Похоже, этот код Lua некорректен"
L["option_tab_expression_invalid_lua_bad"] = "Не удалось выполнить выражение Lua - проверьте синтаксические ошибки!"

L["option_tab_expression_missing_startDate"] = "Необходимо задать дату начала с помощью вызова Tab:setStartDate()"
L["option_tab_expression_missing_endDate"] = "Необходимо задать дату окончания с помощью вызова Tab:setEndDate()"

L["option_tab_expression_invalid_startDate"] = "Дата начала должна быть корректной меткой времени Unix (числом)"
L["option_tab_expression_invalid_endDate"] = "Дата окончания должна быть корректной меткой времени Unix (числом)"

L["option_tab_visible"] = "Видимость"
L["option_tab_visible_desc"] = "Показывать эту вкладку в окне доходов"

L["option_tab_advanced"] = "Расширенная настройка"

L["option_tab_info_frame"] = "Зарегистрировать данные в информационном окне"
L["option_tab_info_frame_desc"] =
  "Если выбрано, данные, возвращаемые этой вкладкой, будут доступны в информационном окне. Настраивается в параметрах информационного окна."

L["option_tab_minimap"] = "Зарегистрировать данные в параметрах подсказки у мини-карты"
L["option_tab_minimap_desc"] =
  "Если включено, данные с этой вкладки будут доступны в качестве сводных данных на странице настроек подсказки у мини-карты."

L["option_tab_ldb"] = "Зарегистрировать данные в LDB"
L["option_tab_ldb_desc"] =
  "Если выбрано, данные, возвращаемые этой вкладкой, будут зарегистрированы в LibDataBroker, что позволит просматривать их в других аддонах, таких как Titan Panel или Bazooka."

L["option_tab_move_left"] = "Сдвинуть влево"
L["option_tab_move_left_desc"] = "Переместить эту вкладку влево."

L["option_tab_move_right"] = "Сдвинуть вправо"
L["option_tab_move_right_desc"] = "Переместить эту вкладку вправо."

L["option_tab_delete"] = "Удалить вкладку"
L["option_tab_delete_desc"] = "Удалить эту вкладку с панели доходов"
L["option_tab_delete_confirm"] = "Удаление этой вкладки уберет ее с панели доходов. |cffff0000Вы уверены?|r"

L["option_minimap_tooltip"] = "Подсказка у мини-карты"
L["option_income_panel"] = "Панель доходов"
L["option_addon_data"] = "Данные аддона"
L["options_developer_options"] = "Параметры разработчика"

L["about_author"] = "Автор: %s"
L["about_github"] = "GitHub"
L["about_github_desc"] = "Нашли ошибку? Есть предложение? Создайте обращение!"
L["about_languages"] = "Поддерживаемые языки"
L["english"] = "Английский"
L["russian"] = "Русский (перевод: ZamestoTV)"
L["german"] = "Немецкий (перевод: LaDzi)"
L["simplified_chinese"] = "Упрощенный китайский (перевод: cclolz)"
L["spanish_mx"] = "Мексиканский испанский (перевод: DarkChiken)"

L["about_special_thanks_to"] = "Особая благодарность"

----------------------------------------
--- VERSION 1.7
----------------------------------------

L["balance"] = "Баланс"

L["option_info_frame"] = "Информационное окно"
L["option_info_frame_desc"] =
  "Информационное окно - это небольшое перетаскиваемое окно, которое может отображать такую информацию, как баланс игрового мира, данные сессии или другие сведения."

L["option_info_frame_show"] = "Показывать информационное окно"
L["option_info_frame_show_desc"] = "Отображать или скрывать информационное окно."

L["option_info_frame_drag_shift"] = "Перемещение только при зажатой клавише Shift"
L["option_info_frame_drag_shift_desc"] =
  "Требуется ли удерживать клавишу Shift для перетаскивания информационного окна. Окно должно быть откреплено."

L["option_info_frame_lock"] = "Закрепить позицию окна"
L["option_info_frame_lock_desc"] = "Если включено, предотвращает перемещение информационного окна."

L["option_info_frame_right_align"] = "Выравнивать текст данных по правому краю"
L["option_info_frame_right_align_desc"] = "Если отключено, данные будут выравниваться по левому краю вместо правого."

L["option_info_frame_items"] = "Отображаемая информация"
L["option_info_frame_lock_desc"] = "Какую информацию показывать в информационном окне."

L["option_minimap_data"] = "Показывать сводные данные из"
L["option_minimap_data_desc"] = "Какие данные отображать во всплывающей подсказке у мини-карты"

----------------------------------------
--- VERSION 1.6
-----------------------------------------
L["ldb_loading"] = "Загрузка"

L["option_minimap_balance_style"] = "Показывать общий баланс для"
L["option_minimap_balance_style_desc"] = "Какой общий баланс отображается во всплывающей подсказке"

L["option_minimap_balance_style_character"] = "Этого персонажа"
L["option_minimap_balance_style_realm"] = "Игрового мира"

----------------------------------------
--- VERSION 1.5
-----------------------------------------
L["income_panel_hover_realm_total"] = "Баланс игрового мира"
L["income_panel_hover_account_total"] = "Баланс учетной записи"
L["income_panel_other_characters"] = "Другие персонажи"

L["option_show_realm_total_tooltip"] = "Показывать значок фракции (наведите курсор для просмотра баланса игрового мира)"
L["option_show_realm_total_tooltip_desc"] =
  "Если включено, при наведении курсора на значок фракции в нижней части панели доходов будет отображаться общее количество золота в вашем игровом мире. Показывается только в том случае, если аддону известно более одного персонажа - зайдите на них, чтобы обновить данные."

-----------------------------------------
--- VERSION 1.4
-----------------------------------------
L["income_panel_sources"] = "Источники"
L["income_panel_zone"] = "Зона"
L["income_panel_other_sources"] = "Другие источники"

L["option_income_panel_default_show"] = "Сводка по умолчанию при открытии"
L["option_income_panel_default_show_desc"] =
  "Показывать ли при открытии панели ваши доходы с разбивкой преимущественно по источникам или по зонам"
L["option_income_panel_default_show_source"] = "Источник"
L["option_income_panel_default_show_zone"] = "Зона"

L["option_income_panel_show_view_button"] = "Показывать кнопку переключения сводок"
L["option_income_panel_show_view_button_desc"] = "Скрыть или показать кнопку переключения сводок на панели доходов"

-----------------------------------------
--- VERSION 1.3
-----------------------------------------
L["income_panel_zones"] = "Зоны"
L["option_income_panel_hover_max"] = "Макс. число пунктов во всплывающей подсказке при наведении"
L["option_reset_zone_data"] = "Очистить данные о зонах для всех персонажей"
L["option_reset_zone_data_desc"] = "Очищает данные о зонах для всех персонажей, сохраняя данные об источниках без изменений"
L["option_reset_zone_data_confirm"] =
  "Это действие |cffff0000навсегда удалит всю информацию о зонах для всех ваших персонажей|r. Отменить это будет невозможно. Вы уверены, что хотите продолжить?"
L["option_income_panel_hover_max_desc"] =
  "Сколько зон или источников показывать при наведении курсора на доходы или расходы. Остальные будут просуммированы. Установите значение 0, чтобы отключить всплывающие подсказки при наведении"
L["income_panel_other_zones"] = "Другие зоны"

-----------------------------------------
--- VERSION 1.2
-----------------------------------------

-- 1.2
L["option_income_panel_bottom"] = "Показывать золото и кнопки внизу"
L["option_income_panel_bottom_desc"] = "Показывает ваше текущее золото и кнопки аддона в нижней части панели доходов"

L["option_income_panel_button_1"] = "Действие кнопки 1"
L["option_income_panel_button_1_desc"] = "Что делать при нажатии первой кнопки на панели доходов"
L["option_income_panel_button_2"] = "Действие кнопки 2"
L["option_income_panel_button_2_desc"] = "Что делать при нажатии второй кнопки на панели доходов"
L["option_income_panel_button_3"] = "Действие кнопки 3"
L["option_income_panel_button_3_desc"] = "Что делать при нажатии третьей кнопки на панели доходов"

L["income_panel_action_nothing"] = "Ничего не делать (скрыть кнопку)"
L["income_panel_action_options"] = "Открыть настройки аддона"
L["income_panel_action_session"] = "Очистить данные сессии"
L["income_panel_action_gph"] = "Сбросить золото в час"

L["income_panel_button_OPTIONS"] = "Настройки"
L["income_panel_button_CLEAR_SESSION"] = "Очистить сессию"
L["income_panel_button_RESET_GPH"] = "Сброс З/Ч"

L["character_selection_all"] = "Все персонажи"

-- Options, general header
L["option_general"] = "Общие"

-- Options, general
L["option_hide_zero"] = "Скрывать нулевую валюту в заголовке"
L["option_hide_zero_desc"] = "Если сумма доходов, расходов или прибыли равна нулю, скрывать строку денег, чтобы не отображалось 0 медных."

L["option_minimap"] = "Показывать кнопку у мини-карты"
L["option_minimap_desc"] = "Показывает или скрывает кнопку у мини-карты"

L["option_color_income"] = "Выделять цветом доходы и расходы на панели доходов"
L["option_color_income_desc"] = "Использовать ли цветовую маркировку для доходов и расходов на панели доходов (для каждого источника)"

L["option_gold_per_hour"] = "Показывать доход золота в час"
L["option_gold_per_hour_desc"] = "Показывать количество заработанного золота в час во всплывающей подсказке значка у мини-карты"

L["option_slash_behav"] = "При вводе команды /mya"
L["option_slash_behav_desc"] = "Укажите действие при вводе /mya в чат"

L["option_slash_behav_chat"] = "Показать команды в чате"
L["option_slash_behav_open"] = "Открыть окно бухгалтерии"

-- Options, minimap

L["option_minimap_left_click"] = "При нажатии ЛКМ"
L["option_minimap_left_click_desc"] = "Действие при нажатии левой кнопкой мыши по значку у мини-карты"

L["option_minimap_right_click"] = "При нажатии ПКМ"
L["option_minimap_right_click_desc"] = "Действие при нажатии ПКМ по значку у мини-карты"

L["option_minimap_click_nothing"] = "Ничего не делать"
L["option_minimap_click_income_panel"] = "Открыть/закрыть панель доходов"
L["option_minimap_click_options"] = "Открыть настройки аддона"
L["option_minimap_click_reset_session"] = "Сбросить доходы и расходы за сессию"
L["option_minimap_click_reset_gold_per_hour"] = "Сбросить золото в час"

-- Options, income panel
L["option_close_entering_combat"] = "Закрывать панель при входе в бой"
L["option_close_entering_combat_desc"] = "Если включено, панель доходов будет автоматически закрываться (если открыта) при входе в бой"

L["option_show_all_sources"] = "Скрывать неактивные источники"
L["option_show_all_sources_desc"] = "Показывать в окне доходов только те источники, по которым есть доходы или расходы"

L["option_income_panel_default_sort"] = "При открытии панели сортировать по"
L["option_income_panel_default_sort_desc"] = "Как автоматически сортировать доходы и расходы при открытии панели доходов"

L["option_income_panel_default_sort_none"] = "Без сортировки (порядок по умолчанию)"
L["option_income_panel_default_sort_source"] = "Источнику / зоне"
L["option_income_panel_default_sort_income"] = "Доходам"
L["option_income_panel_default_sort_outcome"] = "Расходам"
L["option_income_panel_default_sort_net"] = "Чистой прибыли"

L["option_income_panel_grid"] = "Показывать линии сетки"
L["option_income_panel_grid_desc"] = "Показывать или скрывать линии сетки, оформляющие окно в виде электронной таблицы"

-- Options, sources
L["option_income_sources"] = "Активные источники дохода"
L["option_income_sources_desc"] = "Какие источники дохода отслеживать. Неотслеживаемые источники будут объединены в категорию 'Другое'"
L["option_income_sources_additional_1"] = "Неактивные источники будут учитываться в категории 'Другое'"
L["option_income_sources_additional_2"] = "Некоторые источники могут быть недоступны в вашей версии WoW"

L["option_income_desc"] = "Включить или отключить этот источник дохода"
L["option_income_required"] = "|cffff0000(Обязательно)|r"

-- Options, clear data
L["option_clear_gph"] = "Очистить данные о золоте в час"
L["option_clear_gph_desc"] = "Очистить всю статистику золота в час и начать отсчет заново"

L["option_clear_session_data"] = "Очистить данные сессии для этого персонажа"
L["option_clear_session_data_desc"] = "Удалить все данные о доходах и расходах за текущую сессию. Дневная статистика останется без изменений."
L["option_clear_session_data_confirm"] = "Это действие очистит все данные за текущую сессию. Вы уверены, что хотите продолжить?"

L["option_clear_character_data"] = "Очистить все данные для этого персонажа"
L["option_clear_character_data_desc"] =
  "Удалить все данные о доходах и расходах только для этого персонажа. Данные других персонажей останутся без изменений. |cffff0000Это действие необратимо!|r"
L["option_clear_character_data_confirm"] =
  "Это действие |cffff0000навсегда удалит все данные вашего персонажа|r. Отменить это будет невозможно. Вы уверены, что хотите продолжить?"

L["option_clear_all_data"] = "Очистить все данные"
L["option_clear_all_data_desc"] = "Удалить все данные о доходах и расходах в этом аддоне. |cffff0000Это действие необратимо!|r"
L["option_clear_all_data_confirm"] =
  "Это действие |cffff0000навсегда удалит все данные для всех ваших персонажей и начнет учет с нуля|r. Отменить это будет невозможно. Вы уверены, что хотите продолжить?"

-- Options, developer options
L["option_debug_messages"] = "Показывать отладочные сообщения"
L["option_debug_messages_desc"] = "Выводить в чат сообщения, предназначенные для отладки"

-- Minimap
L["minimap_gph"] = "Заработано золота в час:"

L["minimap_left_click"] = "<ЛКМ, чтобы %s>"
L["minimap_right_click"] = "<ПКМ, чтобы %s>"

L["option_minimap_income_panel"] = "открыть/закрыть панель доходов"
L["option_minimap_options"] = "открыть настройки"
L["option_minimap_reset_gph"] = "сбросить золото в час"
L["option_minimap_session"] = "сбросить сессию"

L["reset_gph_confirm"] = "Вы уверены, что хотите сбросить счетчик золота в час?"
L["reset_gph_confirm_yes"] = "Да"
L["reset_gph_confirm_no"] = "Нет"

L["header_total_income"] = "Общий доход"
L["header_total_outcome"] = "Общий расход"
L["header_total_net"] = "Чистая прибыль / убыток"

-- Income panel tabs
L["session"] = "Сессия"
L["today"] = "Сегодня"
L["this_week"] = "Эта неделя"
L["this_month"] = "Этот месяц"
L["this_year"] = "Этот год"
L["all_time"] = "Все время"

-- Income panel
L["source_header"] = "Источник"
L["incoming_header"] = "Доходы"
L["outcoming_header"] = "Расходы"

-- General

-- Available sources
L["TRAINING_COSTS"] = "Обучение"
L["TAXI_FARES"] = "Перелеты"
L["LOOT"] = "Добыча"
L["GUILD"] = "Гильдия"
L["TRADE"] = "Обмен"
L["MERCHANTS"] = "Торговцы"
L["MAIL"] = "Почта"
L["REPAIR"] = "Ремонт"
L["AUCTIONS"] = "Аукцион"
L["QUESTS"] = "Задания"
L["TRANSMOGRIFY"] = "Трансмогрификация"
L["GARRISONS"] = "Гарнизоны"
L["TALENTS"] = "Таланты"
L["BARBER"] = "Парикмахерская"
L["LFG"] = "Поиск группы"
L["OTHER"] = "Другое"
