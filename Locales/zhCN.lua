-- MyAccountant Locale File
-- SIMPLIFIED CHINESE
local L = LibStub("AceLocale-3.0"):NewLocale("MyAccountant", "zhCN")

if not L then
  return
end

-- ========================================
--- VERSION 1.15
----------------------------------------
L["error_unsupported_wow_version"] = "不支持这个版本的魔兽世界"
L["option_profiles"] = "配置文件"
L["profile_reload_confirm"] =
  "MyAccountant 的配置文件换了。视图、信息框等设置要重载界面才能完全生效，现在重载吗？"
L["profile_reload_confirm_yes"] = "重载"
L["profile_reload_confirm_no"] = "稍后"

-- ========================================
--- VERSION 1.14
----------------------------------------
L["german"] = "德语（LaDzi 翻译）"
L["WARBAND"] = "战团银行"
L["option_treat_warband_neutral"] = "存取战团银行不算收支"
L["option_treat_warband_neutral_desc"] =
  "勾选后，存入或取出战团银行的金币仍单独列出，但不计入收入、支出和利润合计：钱还在你的账号里，不算赚也不算花。"
L["neutral_source_marker"] = "|cffffff00*|r"
L["option_income_sources_neutral_note"] =
  "|cffffff00*|r 只是在你自己的存放处之间挪金币。仍列在这里和收支窗口里，但不计入收入、支出和利润合计。可以在|cffffff00%s|r页关掉。"

-- ========================================
--- VERSION 1.13
----------------------------------------
L["option_views"] = "视图"
L["option_new_view"] = "新建视图"
L["option_view_text"] =
  "视图就是一组统计数据，在这里新建和设置。在左边选一个视图设置它，或者用高级模式新建。"
L["option_view_name"] = "视图名称"
L["option_view_name_desc"] =
  "视图的名字，显示在 LDB、小地图提示、信息框和收支窗口的标签上。|cffff0000改名会重置这个视图的 LDB 设置！|r"
L["option_view_tab_enabled"] = "作为|cffffff00收支窗口|r的标签"
L["option_view_tab_enabled_desc"] =
  "勾选后，这个视图会成为收支窗口上的一个标签。标签的顺序在收支窗口设置的“标签”部分调整。"
L["option_view_minimap_enabled"] = "可以显示在|cffffff00小地图提示|r里"
L["option_view_minimap_enabled_desc"] = "勾选后，小地图提示的设置里可以选这个视图。"
L["option_view_information_frame_enabled"] = "可以显示在|cffffff00信息框|r里"
L["option_view_information_frame_enabled_desc"] = "勾选后，信息框的设置里可以选这个视图。"
L["option_view_ldb"] = "LDB"
L["option_view_ldb_desc"] = "选择要提供给 |cffffff00LibDataBroker|r 的数据："
L["option_ldb_disable_info"] =
  "关掉或改名 LDB 数据后，可能要重载界面，Titan Panel、Bazooka 这类用 LDB 的插件里的旧数据才会消失。"
L["unknown"] = "未知"
L["option_tabs_info"] =
  "在视图设置里把视图设成标签，它才会出现在这里。选中一个标签可以调整顺序，或在它后面换行。"
L["option_delete_view"] = "删除视图"
L["option_delete_view_desc"] =
  "从收支窗口、小地图提示、信息框和 LDB 里删除这个视图。|cffff0000删了不能恢复！|r"
L["option_delete_view_confirm"] = "确定要删除这个视图吗？|cffff0000删了不能恢复！|r"
L["option_new_view_info"] = "建好后，在左边选中新视图设置它。"
L["option_view_type"] = "视图类型"
L["option_view_type_desc"] =
  "这个视图显示哪种数据（本次登录、服务器余额或日期）。选日期可以进一步设置。"
L["option_view_create"] = "创建视图"
L["option_view_create_fail"] = "已经有同名的视图了！"
L["option_tab_characters"] = "角色"
L["option_tab_characters_desc"] = "统计哪些角色。下拉菜单里选预设，或者选“自定义”逐个指定。"
L["option_tab_characters_preset"] = "统计哪些角色"
L["option_tab_characters_preset_desc"] = "选要统计的角色。选“自定义”可以逐个指定。"
L["option_tab_characters_preset_all"] = "所有角色"
L["option_tab_characters_preset_current_realm"] = "本服务器（两个阵营）"
L["option_tab_characters_preset_current_realm_faction"] = "本服务器（本阵营）"
L["option_tab_characters_preset_alliance"] = "所有联盟角色"
L["option_tab_characters_preset_horde"] = "所有部落角色"
L["option_tab_characters_preset_custom"] = "自定义"
L["option_tab_characters_delete_character"] = "删除"
L["option_tab_characters_delete_character_desc"] = "把这个角色的记录全部删掉，不能恢复！"
L["option_tab_characters_delete_confirm"] = "确定要删除这个角色的记录吗？|cffff0000删了不能恢复！|r"
L["migrate_start"] = "正在搬旧版 MyAccountant 的数据……"
L["migrate_complete"] = "搬完了。"
L["option_realm_characters_option"] = "服务器余额算哪些角色"
L["option_realm_characters_option_desc"] =
  "显示服务器余额时算上哪些角色。只影响余额汇总，不影响插件记哪些角色的账。"
L["option_realm_characters_all"] = "本服务器所有角色"
L["option_realm_characters_selected"] = "本服务器统计中的角色"
L["option_realm_characters_current_faction"] = "本服务器本阵营的所有角色"
L["option_realm_characters_account"] = "账号下所有角色（所有服务器）"
L["option_session_storage"] = "本次登录的数据保留到"
L["option_session_storage_desc"] =
  "什么时候清空本次登录的数据。默认在退出游戏或重载界面时清空；选“手动清空为止”就一直留着，直到你在设置里、用命令、点小地图按钮或收支窗口里的按钮清空。"
L["option_session_storage_logout"] = "退出或重载界面"
L["option_session_storage_indefinite"] = "手动清空为止"
L["option_starting_day_of_week_offset"] = "每周从哪天开始"
L["option_starting_day_of_week_offset_desc"] = "哪天算一周的第一天（影响标签、LDB 和信息框）"
L["option_starting_day_of_week_monday"] = "星期一"
L["option_starting_day_of_week_tuesday"] = "星期二"
L["option_starting_day_of_week_wednesday"] = "星期三"
L["option_starting_day_of_week_thursday"] = "星期四"
L["option_starting_day_of_week_friday"] = "星期五"
L["option_starting_day_of_week_saturday"] = "星期六"
L["option_starting_day_of_week_sunday"] = "星期日"

-- ========================================
--- VERSION 1.9
----------------------------------------
L["option_calendar_summary"] = "在日历上显示数据"
L["option_calendar_summary_desc"] =
  "如果启用，MyAccountant 将在魔兽世界日历上有数据的日期添加一个图标。悬停在上面可查看更多信息。"

L["option_calendar_source"] = "显示数据来自"
L["option_calendar_source_desc"] = "日历数据的来源位置"

L["option_calendar_click"] = "<左键点击在收支窗口中查看当天>"
L["option_calendar_click_right_add"] = "<右键点击添加当天到报告>"
L["option_calendar_click_right_remove"] = "<右键点击从报告中删除当天>"
L["option_calendar_show_report"] = "<Shift + 右键点击显示报告>"

L["option_calendar"] = "日历"

L["report_started"] = "已开始新报告。使用 |cffffff00/mya report add <日期>|r 向报告添加日期（YYYY-MM-DD）。"
L["report_no_active"] = "没有活动报告。使用 |cffffff00/mya report start|r 开始新报告。"
L["report_day_added"] = "已将 %s 添加到报告。"
L["report_showing"] = "显示包含 %d 天的报告。使用 |cffffff00/mya report start|r 开始新报告。"

L["report_date_info"] = "%d 天"

L["report_info"] = " |cffff9300当前报告中有 %d 天：|r"

L["report_empty"] = "报告为空。使用 |cffffff00/mya report add <日期>|r 向报告添加日期（YYYY-MM-DD）。"

L["invalid_report_date"] = "无效的日期格式 '%s'。请使用 YYYY-MM-DD 格式。"

L["help_separator"] = "----------------------"

L["mya_open"] = "%s |cffffff00/mya open|r - 显示/隐藏收支窗口"
L["mya_options"] = "%s |cffffff00/mya options|r - 打开选项窗口"
L["mya_gph"] = "%s |cffffff00/mya gph|r - 重置每小时金币数"
L["mya_reset_session"] = "%s |cffffff00/mya reset_session|r - 清空本次登录的数据"
L["mya_info_frame_toggle"] = "%s |cffffff00/mya info|r - 显示/隐藏信息框"
L["mya_lock_info_frame"] = "%s |cffffff00/mya lock|r - 锁定/解锁信息框位置"
L["mya_report_start"] = "%s |cffffff00/mya report start|r - 开始新报告（删除任何现有报告）"
L["mya_report_add"] = "%s |cffffff00/mya report add <日期>|r - 向报告添加一天（日期格式：YYYY-MM-DD）"
L["mya_report_info"] = "%s |cffffff00/mya report info|r - 显示报告中的当前日期"
L["mya_report_show"] = "%s |cffffff00/mya report show|r - 完成并在收支窗口中显示当前报告"

L["help2"] = "%s %s/mya open%s - 显示/隐藏收支窗口"
L["help3"] = "- /mya options - 打开选项窗口"
L["help4"] = "- /mya gph - 重置每小时金币数"
L["help5"] = "- /mya reset_session - 重置本次登录信息"

----------------------------------------
--- VERSION 1.8
----------------------------------------
L["ldb_name_income"] = "%s - 收入"
L["ldb_name_profit"] = "%s - 利润"
L["ldb_name_outcome"] = "%s - 支出"

L["option_tab_additional_options"] = "附加选项"

L["warband"] = "战团"
L["option_show_warband_in_realm_balance"] = "在服务器余额总计中显示战团余额"
L["option_show_warband_in_realm_balance_desc"] =
  "如果启用，战团余额将包含在服务器余额提示中。战团余额会在你打开银行时更新。"

L["option_tab_developer_export"] = "标签库导出"
L["option_tab_developer_export_desc"] =
  "[开发者选项]：显示将此标签添加到插件默认标签库所需的 LUA 代码。"

L["ldb_name_income_character"] = "收入 - %s"
L["ldb_name_outcome_character"] = "支出 - %s"
L["ldb_name_profit_character"] = "利润 - %s"
L["ldb_name_income_realm"] = "收入 - %s（服务器）"
L["ldb_name_outcome_realm"] = "支出 - %s（服务器）"
L["ldb_name_profit_realm"] = "利润 - %s（服务器）"

L["option_tab_linebreak"] = "在此标签后换行"
L["option_tab_linebreak_desc"] =
  "勾选后，此标签将是当前行的最后一个标签。下一个标签将在新行显示。"

L["option_income_frame_width"] = "收支窗口宽度"
L["option_income_frame_width_desc"] = "收支窗口的宽度。"

L["version_welcome_message"] =
  "欢迎使用 %s！小地图提示设置和信息框设置已重置为默认值。请检查插件选项以自定义它们和你的标签。"
L["version_first_install_message"] =
  "所有设置已设置为默认值。请检查插件选项以自定义你的小地图提示、信息框数据选项以及你的标签！"

L["random_day"] = "随机日期（月）"
L["yesterday"] = "昨天"
L["two_days_ago"] = "两天前"
L["three_days_ago"] = "三天前"
L["four_days_ago"] = "四天前"
L["last_month"] = "上个月"
L["last_week"] = "上周"
L["two_weeks_ago"] = "两周前"
L["last_weekend"] = "上周末"
L["option_tab_text"] =
  "标签配置允许你指定你看到哪些标签以及它们的顺序。在左侧选择所需的标签以启用或禁用。"

L["option_tab_advanced"] = "高级模式"
L["option_tab_advanced_desc"] =
  "高级模式允许你创建新标签、删除现有标签，并允许高级配置。新标签需要一些 Lua 知识 - 你可以查看现有标签作为示例。"

L["option_tabs"] = "标签"
L["option_new_tab"] = "新建标签"

L["option_reset_tabs"] = "重置标签为默认"
L["option_reset_tabs_desc"] = "将标签配置重置为默认标签。|cffff0000将删除所有自定义标签！不可逆！|r"

L["option_reset_tabs_confirm"] =
  "你确定要将所有标签重置为默认吗？这将删除所有标签配置并将所有标签重置为默认设置。|cffff0000这是不可逆的！|r"

L["option_tab_name"] = "标签名称"
L["option_tab_name_desc"] = "在收支窗口上显示的标签名称"

L["option_tab_date_expression"] = "日期表达式"

L["option_tab_create"] = "创建标签"

L["option_tab_date_expression_desc"] = "日期表达式允许使用 Lua 代码进行高级配置。"

L["option_tab_type"] = "标签类型"
L["option_tab_type_desc"] =
  "此标签将显示什么类型的数据（本次登录、服务器余额或日期）。日期允许特定配置。"
L["option_tab_type_date"] = "日期"
L["option_tab_type_session"] = "本次登录"
L["option_tab_type_balance"] = "服务器余额"

L["option_tab_create_fail"] = "已存在同名标签！"

L["option_tab_expression_invalid_lua"] = "此 Lua 似乎无效"
L["option_tab_expression_invalid_lua_bad"] = "此 Lua 表达式执行失败 - 检查语法错误！"

L["option_tab_expression_missing_startDate"] = "你必须通过调用 Tab:setStartDate() 设置开始日期"
L["option_tab_expression_missing_endDate"] = "你必须通过调用 Tab:setEndDate() 设置结束日期"

L["option_tab_expression_invalid_startDate"] = "开始日期必须是有效的 Unix 时间戳（数字）"
L["option_tab_expression_invalid_endDate"] = "结束日期必须是有效的 Unix 时间戳（数字）"

L["option_tab_visible"] = "可见"
L["option_tab_visible_desc"] = "在收支窗口上显示此标签"

L["option_tab_advanced"] = "高级配置"

L["option_tab_info_frame"] = "向信息框注册数据"
L["option_tab_info_frame_desc"] =
  "如果选中，此标签返回的数据将在信息框上可用。在信息框选项中配置。"

L["option_tab_minimap"] = "向小地图提示选项注册数据"
L["option_tab_minimap_desc"] =
  "勾选后，来自此标签的数据将作为摘要数据在小地图提示选项页面上可用。"

L["option_tab_ldb"] = "向 LDB 注册数据"
L["option_tab_ldb_desc"] =
  "如果选中，此标签返回的数据将注册到 LibDataBroker，允许你在其他插件（如 Titan Panel 或 Bazooka）中查看它。"

L["option_tab_move_left"] = "向左移动"
L["option_tab_move_left_desc"] = "将此标签向左移动。"

L["option_tab_move_right"] = "向右移动"
L["option_tab_move_right_desc"] = "将此标签向右移动。"

L["option_tab_delete"] = "删除标签"
L["option_tab_delete_desc"] = "从收支窗口中删除此标签"
L["option_tab_delete_confirm"] = "删除此标签将从收支窗口中删除它。|cffff0000你确定吗？|r"

L["option_minimap_tooltip"] = "小地图提示"
L["option_income_panel"] = "收支窗口"
L["option_addon_data"] = "插件数据"
L["options_developer_options"] = "开发者选项"

L["about_author"] = "作者 %s"
L["about_github"] = "Github"
L["about_github_desc"] = "发现错误？有建议？创建一个问题！"
L["about_languages"] = "支持的语言"
L["english"] = "英语"
L["russian"] = "俄语（由 ZamestoTv 翻译）"
L["simplified_chinese"] = "简体中文（由 cclolz 翻译）"
L["spanish_mx"] = "墨西哥西班牙语（由 DarkChiken 翻译）"

L["about_special_thanks_to"] = "特别感谢"

----------------------------------------
--- VERSION 1.7
----------------------------------------

L["balance"] = "余额"

L["option_info_frame"] = "信息框"
L["option_info_frame_desc"] =
  "信息框是一个可拖动的小框架，可以显示服务器余额、本次登录信息或其他数据等信息。"

L["option_info_frame_show"] = "显示信息框"
L["option_info_frame_show_desc"] = "是否显示信息框。"

L["option_info_frame_drag_shift"] = "需要按住 Shift 键才能移动"
L["option_info_frame_drag_shift_desc"] = "是否需要按住 Shift 键才能拖动信息框。需要解锁后才能移动。"

L["option_info_frame_lock"] = "锁定框架位置"
L["option_info_frame_lock_desc"] = "勾选后，则防止信息框被移动。"

L["option_info_frame_right_align"] = "数据文本右对齐"
L["option_info_frame_right_align_desc"] = "不勾选时，数据将左对齐而不是右对齐。"

L["option_info_frame_items"] = "要显示的信息"
L["option_info_frame_lock_desc"] = "在信息框上显示哪些信息。"

L["option_minimap_data"] = "显示摘要数据来自"
L["option_minimap_data_desc"] = "在小地图提示上显示什么数据"
L["option_minimap_balance_style"] = "显示来自的总余额"
L["option_minimap_balance_style_desc"] = "提示中显示的总余额"
L["option_minimap_balance_style_character"] = "此角色"
L["option_minimap_balance_style_realm"] = "服务器"
L["option_ldb"] = "向 LDB 注册并更新数据"
L["option_ldb_desc"] =
  "勾选后，MyAccountant 的'本次登录收入'、'本次登录利润'、'今日收入'、'今日利润'数据将在与 LDB 兼容的插件（如 Bazooka 或 Titan Panel）中提供。更改此项将需要重新加载 UI 才能生效。"
L["ldb_loading"] = "加载中"
L["income_panel_hover_realm_total"] = "服务器余额"
L["income_panel_hover_account_total"] = "账号余额"
L["income_panel_other_characters"] = "其他角色"
L["option_show_realm_total_tooltip"] = "显示阵营图标（悬停查看服务器余额）"
L["option_show_realm_total_tooltip_desc"] =
  "勾选后，悬停在收支窗口底部的阵营图标上将显示你在服务器上的总金币。仅在插件了解多个角色时显示，登录它们以更新。"
L["income_panel_sources"] = "来源"
L["income_panel_zone"] = "区域"
L["income_panel_other_sources"] = "其他来源"
L["option_income_panel_default_show"] = "打开时显示的默认视图"
L["option_income_panel_default_show_desc"] = "打开面板时，是否按来源或按区域显示收入明细"
L["option_income_panel_default_show_source"] = "来源"
L["option_income_panel_default_show_zone"] = "区域"
L["option_income_panel_show_view_button"] = "显示切换视图按钮"
L["option_income_panel_show_view_button_desc"] = "在收支窗口上显示或隐藏切换视图按钮"
L["income_panel_zones"] = "区域"
L["option_income_panel_hover_max"] = "悬停提示中显示的最大项目数"
L["option_reset_zone_data"] = "清除所有角色的区域数据"
L["option_reset_zone_data_desc"] = "清除所有角色的区域数据，保留来源数据"
L["option_reset_zone_data_confirm"] =
  "这将 |cffff0000永久清除所有角色的所有区域信息|r。这无法撤销。确定要执行此操作吗？"
L["option_income_panel_hover_max_desc"] =
  "悬停在收入或支出上时显示多少个区域/来源。其余的将被求和。设置为零以禁用悬停提示"
L["income_panel_other_zones"] = "其他区域"
L["option_income_panel_bottom"] = "在底部显示金币和按钮"
L["option_income_panel_bottom_desc"] = "在收支窗口底部显示当前金币和插件按钮"
L["option_income_panel_button_1"] = "按钮 1 操作"
L["option_income_panel_button_1_desc"] = "点击收支窗口中第一个按钮时执行的操作"
L["option_income_panel_button_2"] = "按钮 2 操作"
L["option_income_panel_button_2_desc"] = "点击收支窗口中第二个按钮时执行的操作"
L["option_income_panel_button_3"] = "按钮 3 操作"
L["option_income_panel_button_3_desc"] = "点击收支窗口中第三个按钮时执行的操作"
L["income_panel_action_nothing"] = "不执行任何操作（隐藏按钮）"
L["income_panel_action_options"] = "打开插件选项"
L["income_panel_action_session"] = "清空本次登录的数据"
L["income_panel_action_gph"] = "重置每小时金币数"
L["income_panel_button_OPTIONS"] = "选项"
L["income_panel_button_CLEAR_SESSION"] = "清空本次"
L["income_panel_button_RESET_GPH"] = "重算每小时"
L["character_selection_all"] = "所有角色"
L["help1"] = "有效选项包括"
L["help_separator"] = "----------------------"
L["help2"] = "- /mya open - 显示/隐藏收支窗口"
L["help3"] = "- /mya options - 打开选项窗口"
L["help4"] = "- /mya gph - 重置每小时金币数"
L["help5"] = "- /mya reset_session - 重置本次登录信息"
L["option_general"] = "通用"
L["option_hide_zero"] = "如果货币为零则隐藏标题货币"
L["option_hide_zero_desc"] = "如果收入/支出/净值为零，隐藏金币字符串，这样就不会显示 0 铜币。"
L["option_minimap"] = "显示小地图按钮"
L["option_minimap_desc"] = "显示/隐藏小地图按钮"
L["option_color_income"] = "在收支窗口上对收入/支出进行颜色编码"
L["option_color_income_desc"] = "是否在收支窗口中对收入和支出进行颜色编码（对于每个来源）"
L["option_gold_per_hour"] = "显示每小时赚多少"
L["option_gold_per_hour_desc"] = "在小地图按钮的提示里显示每小时赚了多少金币"
L["option_slash_behav"] = "输入 /mya 时"
L["option_slash_behav_desc"] = "指定在聊天中输入 /mya 时的行为"
L["option_slash_behav_chat"] = "在聊天框列出命令"
L["option_slash_behav_open"] = "打开账本窗口"
L["option_minimap_left_click"] = "左键点击时"
L["option_minimap_left_click_desc"] = "左键点击小地图图标时的行为"
L["option_minimap_right_click"] = "右键点击时"
L["option_minimap_right_click_desc"] = "右键点击小地图图标时的行为"
L["option_minimap_click_nothing"] = "不执行任何操作"
L["option_minimap_click_income_panel"] = "打开/关闭收支窗口"
L["option_minimap_click_options"] = "打开插件选项"
L["option_minimap_click_reset_session"] = "清空本次登录的收支"
L["option_minimap_click_reset_gold_per_hour"] = "重置每小时金币数"
L["option_close_entering_combat"] = "进入战斗时关闭面板"
L["option_close_entering_combat_desc"] = "勾选后，进入战斗时收支窗口将被关闭（如果打开）"
L["option_show_all_sources"] = "隐藏非活跃来源"
L["option_show_all_sources_desc"] = "仅在收支窗口中显示有收入或支出的来源"
L["option_income_panel_default_sort"] = "打开面板时，按以下方式排序"
L["option_income_panel_default_sort_desc"] = "打开收支窗口时如何自动排序收入/支出"
L["option_income_panel_default_sort_none"] = "无（默认顺序）"
L["option_income_panel_default_sort_source"] = "来源 / 区域"
L["option_income_panel_default_sort_income"] = "收入"
L["option_income_panel_default_sort_outcome"] = "支出"
L["option_income_panel_default_sort_net"] = "净收入"
L["option_income_panel_grid"] = "显示网格线"
L["option_income_panel_grid_desc"] = "是否显示模拟电子表格的网格线"
L["option_income_sources"] = "活跃收入来源"
L["option_income_sources_desc"] = "要跟踪的收入来源。如果未跟踪，它将被分组到'其他'类别下"
L["option_income_sources_additional_1"] = "非活跃来源将合计为'其他'"
L["option_income_sources_additional_2"] = "某些来源在你的魔兽世界版本中可能不可用"
L["option_income_desc"] = "打开/关闭此收入"
L["option_income_required"] = "|cffff0000（必需）|r"
L["option_clear_gph"] = "清除每小时金币信息"
L["option_clear_gph_desc"] = "清除所有每小时金币信息，重新开始"
L["option_clear_session_data"] = "清空这个角色本次登录的数据"
L["option_clear_session_data_desc"] = "删除本次登录的收支记录，每天的记录不受影响。"
L["option_clear_session_data_confirm"] = "这会清空本次登录的所有数据，确定吗？"
L["option_clear_character_data"] = "清除此角色的所有数据"
L["option_clear_character_data_desc"] =
  "删除此角色的所有收入/支出数据。其他角色的数据将保持不变。 |cffff0000这是不可逆的！|r"
L["option_clear_character_data_confirm"] =
  "这将 |cffff0000永久清除你角色的所有数据|r。这无法撤销。你确定要执行此操作吗？"
L["option_clear_all_data"] = "清除所有数据"
L["option_clear_all_data_desc"] = "删除此插件的所有收入/支出数据。 |cffff0000这是不可逆的！|r"
L["option_clear_all_data_confirm"] =
  "这将 |cffff0000永久清除所有角色的所有数据，从头开始|r。这无法撤销。你确定要执行此操作吗？"
L["option_debug_messages"] = "显示调试消息"
L["option_debug_messages_desc"] = "显示用于调试目的的聊天消息"
L["minimap_gph"] = "每小时赚："
L["minimap_left_click"] = "<左键：%s>"
L["minimap_right_click"] = "<右键：%s>"
L["option_minimap_income_panel"] = "打开/关闭收支窗口"
L["option_minimap_options"] = "打开选项"
L["option_minimap_reset_gph"] = "重置每小时金币数"
L["option_minimap_session"] = "清空本次登录的数据"
L["reset_gph_confirm"] = "你确定要重置每小时金币数吗？"
L["reset_gph_confirm_yes"] = "是"
L["reset_gph_confirm_no"] = "否"
L["header_total_income"] = "总收入"
L["header_total_outcome"] = "总支出"
L["header_total_net"] = "净利润 / 亏损"
L["session"] = "本次登录"
L["today"] = "今天"
L["this_week"] = "本周"
L["this_month"] = "本月"
L["this_year"] = "今年"
L["all_time"] = "总计"
L["source_header"] = "来源"
L["incoming_header"] = "收入"
L["outcoming_header"] = "支出"
L["TRAINING_COSTS"] = "训练费用"
L["TAXI_FARES"] = "飞行花费"
L["LOOT"] = "战利品"
L["GUILD"] = "公会"
L["TRADE"] = "交易窗口"
L["MERCHANTS"] = "商人"
L["MAIL"] = "邮件"
L["REPAIR"] = "修理费用"
L["AUCTIONS"] = "拍卖"
L["QUESTS"] = "任务"
L["TRANSMOGRIFY"] = "幻化"
L["GARRISONS"] = "要塞"
L["TALENTS"] = "天赋"
L["BARBER"] = "理发师"
L["LFG"] = "副本查找器"
L["OTHER"] = "其他"