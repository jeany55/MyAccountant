-- Addon namespace
--- @type nil, MyAccountantPrivate
local _, private = ...

--- @type AceConfig.OptionsTable
local incomePanelOptions

--- @type AceConfig.OptionsTable
local viewsOptions

local infoFrameConfig
local infoFrameOptionsTabMap = {}
local charactersOptions

--- Shows minimap icon and registers if it doesn't exist
local function showMinimap()
  local libIcon = LibStub("LibDBIcon-1.0", true)
  if libIcon:IsRegistered(private.ADDON_NAME) == false then
    MyAccountant:RegisterMinimapIcon()
  end

  libIcon:Show(private.ADDON_NAME)
end

--- Hides minimap option
local function hideMinimap()
  local libIcon = LibStub("LibDBIcon-1.0", true)
  libIcon:Hide(private.ADDON_NAME)
end

local function forceConfigRerender()
  local registry = LibStub("AceConfigRegistry-3.0")
  registry:NotifyChange(private.ADDON_NAME)
end

--- Opens the addon's options panel in the Blizzard settings UI
function private.openOptions()
  Settings.OpenToCategory(private.optionsCategory)
end

--- Rebuilds Tab objects from saved (or default library) tab data. Saved variables only
--- keep the raw fields, so tabs need to be reconstructed on every load and profile change.
--- @param tabs table[] Tab-shaped tables with the private `_` fields
--- @return Tab[]
local function instantiateTabs(tabs)
  local instantiatedTabs = {}
  for _, tab in ipairs(tabs) do
    table.insert(
      instantiatedTabs,
      private.Tab:construct({
        tabName = tab._tabName,
        tabType = tab._tabType,
        ldbEnabled = tab._ldbEnabled,
        ldbEnabledData = tab._ldbEnabledData,
        infoFrameEnabled = tab._infoFrameEnabled,
        minimapSummaryEnabled = tab._minimapSummaryEnabled,
        luaExpression = tab._luaExpression,
        lineBreak = tab._lineBreak,
        id = tab._id,
        customOptionValues = tab._customOptionValues,
        individualDays = tab._individualDays,
        visible = tab._visible,
        initLdbAutomatically = true,
      })
    )
  end
  return instantiatedTabs
end

--- Fills in anything missing from the active profile and deserializes its tabs. Runs on
--- login and again whenever the profile is switched, copied or reset, since any of those
--- can leave db.profile empty or holding raw (non-Tab) data.
function MyAccountant:InitializeProfile()
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)

  -- Defaults are copied rather than registered with AceDB. AceDB strips values equal to
  -- their default on logout and merges table defaults key by key, which corrupts array
  -- settings like `sources` when the user removes an entry.
  for k, v in pairs(private.default_settings.profile) do
    if self.db.profile[k] == nil then
      self.db.profile[k] = private.utils.copy(v)
    end
  end

  -- Existing characters have a saved sources list that predates WARBAND, so the new
  -- default source would never reach them. Add it once, then remember that we did - a
  -- user who deliberately unticks it should not have it forced back on every login.
  if private.wowVersion == GameTypes.RETAIL and not self.db.profile.addedWarbandSource then
    if not MyAccountant:IsSourceActive("WARBAND") then
      table.insert(self.db.profile.sources, "WARBAND")
      MyAccountant:PrintDebugMessage("Added WARBAND to tracked sources")
    end
    self.db.profile.addedWarbandSource = true
  end

  -- Fresh profile: instantiate the default tab library so LDB data instances are
  -- registered (initLdbAutomatically), matching the deserialization path for saved tabs.
  -- Without this, enabled instances have no initializedLdb entry and
  -- updateSummaryDataIfNeeded errors on login.
  self.db.profile.tabs = instantiateTabs(self.db.profile.tabs or private.tabLibrary)

  if not self.db.profile.knownTabsv2 then
    self.db.profile.knownTabsv2 = private.utils.transformArray(
      private.tabLibrary, --
      --- @param tab Tab
      function(tab)
        return tab:getId()
      end
    )
  end

  if not self.db.profile.minimapIconOptions then
    self.db.profile.minimapIconOptions = {}
  end

  if not self.db.profile.minimapTooltipData then
    self.db.profile.minimapTooltipData = {
      [format(L["ldb_name_profit"], L["session"])] = true,
    }
  end
end

-- Initializes Ace3 Addon options table
function MyAccountant:SetupAddonOptions()
  --- @type AceLocale-3.0
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)

  for k, v in pairs(private.default_settings.char) do
    if self.db.char[k] == nil then
      self.db.char[k] = private.utils.copy(v)
    end
  end

  MyAccountant:InitializeProfile()

  if self.db.profile.sessionStorageType == "SESSION" then
    self.db.char.addonStartTime = time()
    self.db.char.totalGoldMade = 0
    self.db.char.sessionDb = {}
  end

  if not self.db.char.seenVersionMessage1p8 then
    self.db.char.seenVersionMessage1p8 = true
    if self.db.char.lastVersion then
      print("|cffff2ebd" ..
        private.ADDON_NAME .. "|r: " .. string.format(L["version_welcome_message"], private.ADDON_VERSION))
    else
      print("|cffff2ebd" .. private.ADDON_NAME .. "|r: " .. L["version_first_install_message"])
    end
  end

  -- Set first version for later upgrades
  if not self.db.char.lastVersion then
    self.db.char.lastVersion = private.ADDON_VERSION
  end

  local function makeTabConfig()
    local inputName = ""
    local inputType = "DATE"
    local luaExpression = ""

    local tabConfig = {
      tabDesc = { type = "description", name = L["option_view_text"], order = 0 },
      tabGeneral = {
        type = "group",
        inline = true,
        name = L["option_general"],
        args = {
          advancedMode = {
            type = "toggle",
            order = 1,
            name = L["option_tab_advanced"],
            desc = L["option_tab_advanced_desc"],
            get = function()
              return self.db.profile.tabAdvancedMode
            end,
            set = function(_, val)
              self.db.profile.tabAdvancedMode = val
            end,
          },
          showTabExport = {
            type = "toggle",
            order = 2,
            disabled = function()
              return not self.db.profile.tabAdvancedMode
            end,
            name = L["option_tab_developer_export"],
            desc = L["option_tab_developer_export_desc"],
            get = function()
              return self.db.profile.showTabExport
            end,
            set = function(_, val)
              self.db.profile.showTabExport = val
            end,
          },
        },
        order = 1,
      },
      create = {
        name = "|T" .. private.constants.PLUS .. ":0|t  |cff67ff7d" .. L["option_new_view"] .. "|r",
        order = 0,
        type = "group",
        hidden = function()
          return not self.db.profile.tabAdvancedMode
        end,
        args = {
          info = {
            order = 0.1,
            type = "description",
            name = L["option_new_view_info"],
          },
          add_new_tab = {
            type = "input",
            name = L["option_view_name"],
            desc = L["option_view_name_desc"],
            order = 1,
            width = 1.5,
            validate = function(_, val)
              local trimmedVal = string.trim(val)

              if
                  private.utils.arrayHas(self.db.profile.tabs, function(item)
                    return string.lower(item:getName()) == string.lower(trimmedVal)
                  end)
              then
                return L["option_view_create_fail"]
              end

              return true
            end,
            get = function()
              return inputName
            end,
            set = function(_, val)
              inputName = string.trim(val)
            end,
          },
          lineBreak = {
            type = "description",
            order = 2,
            name = "",
          },
          type = {
            type = "select",
            order = 2.5,
            name = L["option_view_type"],
            desc = L["option_view_type_desc"],
            values = {
              DATE = L["option_tab_type_date"],
              BALANCE = L["option_tab_type_balance"],
              SESSION = L["option_tab_type_session"],
            },
            disabled = function()
              return inputName == ""
            end,
            get = function()
              return inputType
            end,
            set = function(_, val)
              inputType = val
            end,
          },
          luaExpression = {
            type = "input",
            name = L["option_tab_date_expression"],
            desc = L["option_tab_date_expression_desc"],
            disabled = function()
              return inputType ~= "DATE" or inputName == ""
            end,
            order = 3,
            multiline = 15,
            width = "full",
            validate = function(_, val)
              if string.trim(val) == "" then
                return L["option_tab_expression_invalid_lua"]
              end
              local success, result = MyAccountant:validateDateFunction(val)
              if not success then
                return result
              else
                MyAccountant:PrintDebugMessage(
                  "Lua snippet evaluation successful - returned start "
                  .. result:getStartDate()
                  .. " and end "
                  .. result:getEndDate()
                  .. " -- label: "
                  .. result:getLabel()
                  .. "dateSummaryText: "
                  .. result:getDateSummaryText()
                )
                return true
              end
            end,
            get = function()
              return luaExpression
            end,
            set = function(_, val)
              luaExpression = val
            end,
          },
          createTab = {
            type = "execute",
            name = L["option_view_create"],
            disabled = function()
              return inputName == ""
            end,
            order = 5,
            func = function()
              table.insert(
                self.db.profile.tabs,
                private.Tab:construct({
                  tabType = inputType,
                  tabName = inputName,
                  luaExpression = luaExpression,
                  visible = false,
                  minimapSummaryEnabled = false,
                  infoFrameEnabled = false,
                  ldbEnabled = false,
                  customOptionFields = {},
                  initLdbAutomatically = false
                })
              )

              makeTabConfig()
              forceConfigRerender()
              MyAccountant:SetupTabs()
            end,
          },
        },
      },
    }

    local function makeIncomePanelFrameTabConfig()
      local incomePanelTabs = {
        info = {
          order = 0.1,
          type = "description",
          name = L["option_tabs_info"],
        }
      }

      -- Holds index of actual tabs shown on the income panel
      local tabOrder = 1
      -- Holds the index of the actual tab in the self.db.profile.tabs array
      -- To move a tab left or right we need to actually swap it with the closest visible tab, not just the next tab in the array.
      local incomePanelTabInstances = {}
      local index = 1
      for _, tab in ipairs(self.db.profile.tabs) do
        if tab:getVisible() then
          table.insert(incomePanelTabInstances, {
            index = index,
          })
        end
        index = index + 1
      end

      local moveTabLeft = function()
        local index = tabOrder

        return function()
          local currentIndex = incomePanelTabInstances[index].index
          local swapIndex = incomePanelTabInstances[index - 1].index
          private.utils.swapItemInArray(MyAccountant.db.profile.tabs, currentIndex, swapIndex)
          makeTabConfig()
          forceConfigRerender()
          MyAccountant:SetupTabs()
        end
      end

      local moveTabRight = function()
        local index = tabOrder

        return function()
          local currentIndex = incomePanelTabInstances[index].index
          local swapIndex = incomePanelTabInstances[index + 1].index
          private.utils.swapItemInArray(MyAccountant.db.profile.tabs, currentIndex, swapIndex)
          makeTabConfig()
          forceConfigRerender()
          MyAccountant:SetupTabs()
        end
      end

      index = 1
      for _, tab in ipairs(self.db.profile.tabs) do
        if tab:getVisible() then
          incomePanelTabs[tab:getId()] = {
            type = "group",
            name = tab:getLabel(),
            order = tabOrder,
            args = {
              moveLeft = {
                type = "execute",
                name = L["option_tab_move_left"],
                desc = L["option_tab_move_left_desc"],
                order = 0.1,
                disabled = tabOrder == 1,
                func = moveTabLeft(),
              },
              moveRight = {
                type = "execute",
                name = L["option_tab_move_right"],
                desc = L["option_tab_move_right_desc"],
                order = 0.2,
                disabled = tabOrder == #incomePanelTabInstances,
                func = moveTabRight(),
              },
              lineBreak = {
                type = "toggle",
                width = "full",
                order = 1.12,
                name = L["option_tab_linebreak"],
                desc = L["option_tab_linebreak_desc"],
                get = function()
                  return tab:getLineBreak()
                end,
                set = function(_, val)
                  tab:setLineBreak(val)
                  MyAccountant:SetupTabs()
                end,
              },
            }
          }
          tabOrder = tabOrder + 1
        end
        index = index + 1
      end

      incomePanelOptions.args.tabConfig.args = incomePanelTabs
    end

    makeIncomePanelFrameTabConfig()

    local tabOrder = 1

    local deleteTab = function()
      local index = tabOrder

      return function()
        table.remove(self.db.profile.tabs, index)
        makeTabConfig()
        forceConfigRerender()
        MyAccountant:SetupTabs()
      end
    end

    local infoFrameOptions = {}
    infoFrameOptionsTabMap = {}

    for _, tab in ipairs(self.db.profile.tabs) do
      -- Make available info frame options from tab data
      if tab:getInfoFrameEnabled() then
        for _, dataInstance in ipairs(tab:getDataInstances()) do
          infoFrameOptions[dataInstance.label] = dataInstance.label
          infoFrameOptionsTabMap[dataInstance.label] = tab
        end
      end

      local extraOptions = {}
      local optionOrder = 0

      for tabName, option in pairs(tab._customOptionFields) do
        extraOptions[tabName] = {
          type = option.fieldType,
          name = option.label,
          desc = option.desc,
          order = optionOrder,
          get = function()
            return tab:getCustomOptionData(tabName)
          end,
          set = function(_, val)
            tab:setCustomOptionData(tabName, val)
          end,
        }
        optionOrder = optionOrder + 1
      end

      local function setLdbCheckboxes()
        local ldbOptions = {}
        local ldbFields = tab:getLdbFields()

        ldbOptions["desc"] = {
          type = "description",
          order = 0,
          name = L["option_view_ldb_desc"],
        }

        local index = 1
        for tabName, _ in pairs(ldbFields) do
          ldbOptions[tabName] = {
            type = "toggle",
            name = function()
              return tabName
            end,
            desc = L["option_ldb_disable_info"],
            order = index,
            width = "full",
            get = function()
              return tab:getLdbFields()[tabName]
            end,
            set = function(_, val)
              tab:setLdbFieldEnabled(tabName, val)
            end,
          }
          index = index + 1
        end

        tabConfig[tab:getId()].args.ldb_frame.args = ldbOptions
      end

      tabConfig[tab:getId()] = {
        name = function()
          return tab:getIsActive() and
              tab:getName() or "|cff777777" .. tab:getName() .. "|r"
        end,
        order = tabOrder,
        type = "group",
        args = {
          delete = {
            type = "execute",
            name = L["option_delete_view"],
            order = 0,
            hidden = function()
              return not self.db.profile.tabAdvancedMode
            end,
            desc = L["option_delete_view_desc"],
            confirm = function()
              return L["option_delete_view_confirm"]
            end,
            func = deleteTab(),
          },
          break1 = { type = "description", order = 0.05, name = "" },
          break2 = { type = "description", order = 1.3, name = "" },
          add = {
            type = "input",
            name = L["option_view_name"],
            desc = L["option_view_name_desc"],
            order = 1,
            width = 1.5,
            get = function()
              return tab:getName()
            end,
            validate = function(_, val)
              local trimmedVal = string.trim(val)

              if
                  private.utils.arrayHas(
                    self.db.profile.tabs, ---
                    --- @param item Tab
                    function(item)
                      return string.lower(item:getName()) == string.lower(trimmedVal)
                    end
                  )
              then
                return L["option_view_create_fail"]
              end

              return true
            end,
            set = function(_, val)
              tab:setName(val)
              tab:resetLdb()
              setLdbCheckboxes()
              makeIncomePanelFrameTabConfig()
              makeTabConfig()
              forceConfigRerender()
              MyAccountant:SetupTabs()
            end,
          },
          tab_enabled = {
            type = "toggle",
            width = "full",
            order = 1.1,
            name = L["option_view_tab_enabled"],
            desc = L["option_view_tab_enabled_desc"],
            get = function()
              return tab:getVisible()
            end,
            set = function(_, val)
              tab:setVisible(val)
              makeIncomePanelFrameTabConfig()
              makeTabConfig()
              MyAccountant:SetupTabs()
              forceConfigRerender()
            end,
          },
          minimapShow = {
            type = "toggle",
            width = "full",
            order = 1.15,
            name = L["option_view_minimap_enabled"],
            desc = L["option_view_minimap_enabled_desc"],
            get = function()
              return tab:getMinimapSummaryEnabled()
            end,
            set = function(_, val)
              tab:setMinimapSummaryEnabled(val)
              makeTabConfig()
            end,
          },
          infoFrameShow = {
            type = "toggle",
            width = "full",
            order = 1.17,
            name = L["option_view_information_frame_enabled"],
            desc = L["option_view_information_frame_enabled_desc"],
            get = function()
              return tab:getInfoFrameEnabled()
            end,
            set = function(_, val)
              tab:setInfoFrameEnabled(val)
              makeTabConfig()
            end,
          },
          ldb_frame = {
            type = "group",
            inline = true,
            order = 1.99,
            name = L["option_view_ldb"],
            desc = L["option_view_ldb_desc"],
            args = nil, -- set later
          },
          additionalTabOptions = {
            type = "group",
            inline = true,
            name = L["option_tab_additional_options"],
            order = 1.25,
            args = extraOptions,
            hidden = function()
              return optionOrder == 0
            end,
          },
          break3 = {
            type = "header",
            order = 2,
            name = L["option_tab_advanced"],
            hidden = function()
              return not self.db.profile.tabAdvancedMode
            end,
          },
          type = {
            type = "select",
            order = 2.5,
            name = L["option_tab_type"],
            desc = L["option_tab_type_desc"],
            hidden = function()
              return not self.db.profile.tabAdvancedMode
            end,
            values = {
              DATE = L["option_tab_type_date"],
              BALANCE = L["option_tab_type_balance"],
              SESSION = L["option_tab_type_session"],
            },
            disabled = true,
            get = function()
              return tab:getType()
            end,
            set = function(_, val) end,
          },
          luaExpression = {
            type = "input",
            name = L["option_tab_date_expression"],
            desc = L["option_tab_date_expression_desc"],
            hidden = function()
              return not self.db.profile.tabAdvancedMode
            end,
            order = 3,
            multiline = 9,
            width = "full",
            disabled = function()
              return tab:getType() ~= "DATE"
            end,
            validate = function(_, val)
              if string.trim(val) == "" then
                return L["option_tab_expression_invalid_lua"]
              end
              local success, result = MyAccountant:validateDateFunction(val)
              if not success then
                return result
              else
                MyAccountant:PrintDebugMessage(
                  "Lua snippet evaluation successful - returned start "
                  .. result:getStartDate()
                  .. " and end "
                  .. result:getEndDate()
                  .. " -- label: "
                  .. result:getLabel()
                  .. "dateSummaryText: "
                  .. result:getDateSummaryText()
                )
                return true
              end
            end,
            get = function()
              return tab:getLuaExpression()
            end,
            set = function(_, val)
              tab._customOptionFields = {}
              tab:setLuaExpression(val)
              makeTabConfig()
              makeIncomePanelFrameTabConfig()
              forceConfigRerender()
              MyAccountant:SetupTabs()
            end,
          },
          devExport = {
            order = 4,
            name = L["option_tab_developer_export"],
            desc = L["option_tab_developer_export_desc"],
            hidden = function()
              return (not self.db.profile.tabAdvancedMode) or not self.db.profile.showTabExport
            end,
            type = "input",
            multiline = 9,
            width = "full",
            get = function()
              local stringTemplate = [=[Tab:construct({
  id = "%s",
  tabName = "%s",
  tabType = "%s",
  visible = %s,
  ldbEnabled = %s,
  infoFrameEnabled = %s,
  minimapSummaryEnabled = %s,
  luaExpression = [[%s]]
})]=]

              return format(
                stringTemplate,
                tab:getId(),
                tab:getName(),
                tab:getType(),
                tostring(tab:getVisible()),
                tostring(tab:getLdbEnabled()),
                tostring(tab:getInfoFrameEnabled()),
                tostring(tab:getMinimapSummaryEnabled()),
                tab:getLuaExpression() or ""
              )
            end,
            set = function() end,
          },
        },
      }
      setLdbCheckboxes()
      tabOrder = tabOrder + 1
    end

    viewsOptions.args = tabConfig

    infoFrameConfig.args.data_to_show.values = infoFrameOptions
  end

  -- Addon options entry page
  --- @type AceConfig.OptionsTable
  local launchOptionsConfig = {
    type = "group",
    name = "",
    args = {
      logo = { name = "|T" .. private.constants.ABOUT .. ":91:350|t", type = "description", order = 0 },
      version = {
        type = "description",
        fontSize = "large",
        order = 0.1,
        name = " |T" .. private.constants.ADDON_ICON .. ":0|t |cffecad19v." .. private.ADDON_VERSION .. "|r",
      },
      author = {
        name = " ",
        type = "group",
        inline = true,
        order = 0.2,
        args = {
          author = {
            type = "description",
            width = "full",
            order = 1,
            name = "|T" .. private.constants.HEART .. ":0|t " .. format(
              L["about_author"],
              "|cffff2ebd" .. private.constants.AUTHOR
            ) .. "|r",
          },
          authorbreak = { type = "description", width = "full", fontSize = "medium", name = "", order = 1.05 },
          github = {
            type = "input",
            width = 3,
            order = 1.1,
            name = "|T" .. private.constants.GITHUB_ICON .. ":15:15|t  " .. L["about_github"],
            desc = L["about_github_desc"],
            get = function()
              return private.constants.GITHUB
            end,
          },
        },
      },
      languages = {
        name = L["about_languages"],
        type = "group",
        inline = true,
        order = 0.3,
        args = {
          en = {
            order = 1,
            type = "description",
            name = " |T" .. private.constants.FLAGS.ENGLISH .. ":14:21|t   " .. L["english"],
          },
          ru = {
            order = 2,
            type = "description",
            name = " |T" .. private.constants.FLAGS.RUSSIAN .. ":14:21|t   " .. L["russian"],
          },
          cn = {
            order = 3,
            type = "description",
            name = " |T" .. private.constants.FLAGS.SIMPLIFIED_CHINESE .. ":14:21|t   " .. L["simplified_chinese"],
          },
          de = {
            order = 4,
            type = "description",
            name = " |T" .. private.constants.FLAGS.GERMAN .. ":14:21|t   " .. L["german"],
          },
          mx = {
            order = 5,
            type = "description",
            name = " |T" .. private.constants.FLAGS.SPANISH_MX .. ":14:21|t   " .. L["spanish_mx"],
          },
        },
      },
      thanks = {
        type = "group",
        inline = true,
        order = 16,
        name = L["about_special_thanks_to"],
        args = {
          quetz = {
            type = "description",
            width = "full",
            order = 17,
            name = " |T" .. private.constants.HEART .. ":15:15|t " .. "Quetz" .. "  |T" .. private.constants.HEART .. ":15:15|t",
          },
        },
      },
    },
  }

  -- General Options
  local generalOptions = {
    type = "group",
    name = L["option_general"],
    args = {
      general = {
        type = "group",
        order = 1,
        inline = true,
        name = L["option_general"],
        args = {
          show_minimap = {
            order = 1,
            name = L["option_minimap"],
            desc = L["option_minimap_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.showMinimap = val
              if val == true then
                showMinimap()
              else
                hideMinimap()
              end
            end,
            get = function(info)
              return self.db.profile.showMinimap
            end,
          },
          starting_day_of_week_offset = {
            order = 1.5,
            name = L["option_starting_day_of_week_offset"],
            desc = L["option_starting_day_of_week_offset_desc"],
            type = "select",
            values = {
              [0] = L["option_starting_day_of_week_sunday"],
              [1] = L["option_starting_day_of_week_monday"],
              [2] = L["option_starting_day_of_week_tuesday"],
              [3] = L["option_starting_day_of_week_wednesday"],
              [4] = L["option_starting_day_of_week_thursday"],
              [5] = L["option_starting_day_of_week_friday"],
              [6] = L["option_starting_day_of_week_saturday"],
            },
            set = function(info, val)
              self.db.profile.startingDayOfWeekOffset = val
            end,
            get = function(info)
              return self.db.profile.startingDayOfWeekOffset
            end,
          },
          general_linebreak = {
            type = "description",
            order = 1.55,
            name = "",
          },
          session_storage_type = {
            order = 1.65,
            name = L["option_session_storage"],
            desc = L["option_session_storage_desc"],
            type = "select",
            values = {
              SESSION = L["option_session_storage_logout"],
              INDEFINITE = L["option_session_storage_indefinite"],
            },
            set = function(info, val)
              self.db.profile.sessionStorageType = val
            end,
            get = function(info)
              return self.db.profile.sessionStorageType
            end,
          },
          hide_zero = {
            order = 2,
            name = L["option_hide_zero"],
            desc = L["option_hide_zero_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.hideZero = val
            end,
            get = function(info)
              return self.db.profile.hideZero
            end,
          },
          show_income_colors = {
            order = 3,
            name = L["option_color_income"],
            desc = L["option_color_income_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.colorGoldInIncomePanel = val
            end,
            get = function(info)
              return self.db.profile.colorGoldInIncomePanel
            end,
          },
          show_warband_in_realm_balance = {
            order = 3.5,
            name = L["option_show_warband_in_realm_balance"],
            desc = L["option_show_warband_in_realm_balance_desc"],
            type = "toggle",
            width = "full",
            disabled = function()
              return private.wowVersion ~= GameTypes.RETAIL
            end,
            set = function(info, val)
              self.db.profile.showWarbandInRealmBalance = val
            end,
            get = function(info)
              if private.wowVersion ~= GameTypes.RETAIL then
                return false
              end

              return self.db.profile.showWarbandInRealmBalance
            end,
          },
          treat_warband_neutral = {
            order = 3.6,
            name = L["option_treat_warband_neutral"],
            desc = L["option_treat_warband_neutral_desc"],
            type = "toggle",
            width = "full",
            disabled = function()
              return private.wowVersion ~= GameTypes.RETAIL
            end,
            set = function(info, val)
              self.db.profile.treatWarbandTransfersAsNeutral = val
              MyAccountant:updateFrameIfOpen()
              MyAccountant:UpdateAllTabSummaryData()
            end,
            get = function(info)
              if private.wowVersion ~= GameTypes.RETAIL then
                return false
              end

              return self.db.profile.treatWarbandTransfersAsNeutral
            end,
          },
          slash_behav = {
            order = 4,
            name = L["option_slash_behav"],
            desc = L["option_slash_behav_desc"],
            type = "select",
            values = { SHOW_OPTIONS = L["option_slash_behav_chat"], OPEN_WINDOW = L["option_slash_behav_open"] },
            set = function(info, val)
              self.db.profile.slashBehaviour = val
            end,
            get = function(info)
              return self.db.profile.slashBehaviour
            end,
          },
        },
      },
      calendar = {
        type = "group",
        inline = true,
        name = L["option_calendar"],
        order = 5,
        args = {
          calendar = {
            order = 1,
            name = L["option_calendar_summary"],
            desc = L["option_calendar_summary_desc"],
            disabled = function()
              return private.wowVersion == GameTypes.CLASSIC_ERA
            end,
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.showCalendarSummary = val
            end,
            get = function(info)
              return self.db.profile.showCalendarSummary
            end,
          },
          calendar_data = {
            order = 2,
            name = L["option_calendar_source"],
            desc = L["option_calendar_source_desc"],
            type = "select",
            set = function(info, val)
              self.db.profile.calendarDataSource = val
            end,
            disabled = function()
              return private.wowVersion == GameTypes.CLASSIC_ERA or not self.db.profile.showCalendarSummary
            end,
            get = function(info)
              return self.db.profile.calendarDataSource
            end,
            values = { CHARACTER = L["option_minimap_balance_style_character"], REALM = L["option_minimap_balance_style_realm"] },
          },
        },
      },
      developer_options = {
        type = "group",
        inline = true,
        name = L["options_developer_options"],
        order = 6,
        args = {
          show_debug_messages = {
            name = L["option_debug_messages"],
            desc = L["option_debug_messages_desc"],
            order = 1,
            width = "full",
            type = "toggle",
            set = function(info, val)
              self.db.profile.showDebugMessages = val
            end,
            get = function(info)
              return self.db.profile.showDebugMessages
            end,
          },
        },
      },
    },
  }

  local function getCheckedState(characterGuid)
    return private.utils.isCharacterTracked(
      characterGuid,
      self.db.global[characterGuid],
      self.db.profile.characterPresetTrack,
      self.db.profile.customCharacterTracking
    )
  end

  local function makeCharactersRows()
    local character_rows = {}
    local order = 1
    local disabled = self.db.profile.characterPresetTrack ~= "CUSTOM"

    for characterGuid, data in pairs(self.db.global) do
      if type(data) == "table" and data.name then
        local classtexture = GetClassAtlas(data.class)

        local icon
        if data.faction == "Horde" then
          icon = "Interface\\PVPFrame\\PVP-Currency-Horde"
        else
          icon = "Interface\\PVPFrame\\PVP-Currency-Alliance"
        end

        character_rows[data.name .. "_name"] = {
          type = "toggle",
          order = order,
          disabled = disabled,
          width = 2.8,
          name = "|T"
              .. icon
              .. ":18:18|t ("
              .. data.realm
              .. ") - "
              .. "|A:"
              .. classtexture
              .. ":14:14|a  |c"
              .. data.classColor
              .. data.name
              .. "|r",
          desc = "",
          get = function()
            return getCheckedState(characterGuid)
          end,
          set = function(_, val)
            self.db.profile.customCharacterTracking[characterGuid] = val
          end,
        }
        character_rows[data.name .. "_delete"] = {
          name = L["option_tab_characters_delete_character"],
          type = "execute",
          width = 0.8,
          order = order + 1,
          disabled = data.name == UnitName("player"),
          desc = L["option_tab_characters_delete_character_desc"],
          confirm = true,
          confirmText = L["option_tab_characters_delete_confirm"],
          func = function()
            self.db.global[characterGuid] = nil
            self.db.profile.customCharacterTracking[characterGuid] = nil
            makeCharactersRows()
            forceConfigRerender()
          end,
        }

        order = order + 2
      end
    end
    charactersOptions.args.characters.args = character_rows
  end

  --- @type AceConfig.OptionsTable
  charactersOptions = {
    type = "group",
    name = L["option_tab_characters"],
    args = {
      info = {
        order = 0,
        type = "description",
        name = L["option_tab_characters_desc"],
      },
      realm_characters = {
        order = 1,
        type = "select",
        width = 1.5,
        name = L["option_realm_characters_option"],
        desc = L["option_realm_characters_option_desc"],
        values = {
          ALL = L["option_realm_characters_all"],
          SELECTED = L["option_realm_characters_selected"],
          CURRENT_FACTION = L["option_realm_characters_current_faction"],
          ACCOUNT = L["option_realm_characters_account"],
        },
        set = function(info, val)
          self.db.profile.realmCharactersOption = val
        end,
        get = function(info)
          return self.db.profile.realmCharactersOption
        end,
      },
      characters_linebreak = {
        order = 1.5,
        type = "description",
        name = "",
      },
      preset_track = {
        order = 2,
        type = "select",
        width = 1.5,
        name = L["option_tab_characters_preset"],
        desc = L["option_tab_characters_preset_desc"],
        values = {
          ALL = L["option_tab_characters_preset_all"],
          CURRENT_REALM = L["option_tab_characters_preset_current_realm"],
          CURRENT_REALM_FACTION = L["option_tab_characters_preset_current_realm_faction"],
          ALLIANCE = L["option_tab_characters_preset_alliance"],
          HORDE = L["option_tab_characters_preset_horde"],
          CUSTOM = L["option_tab_characters_preset_custom"],
        },
        set = function(info, val)
          self.db.profile.characterPresetTrack = val
          makeCharactersRows()
          forceConfigRerender()
        end,
        get = function(info)
          return self.db.profile.characterPresetTrack
        end,
      },
      characters = {
        order = 3,
        type = "group",
        inline = true,
        name = L["option_tab_characters"],
        args = {},
      },
    },
  }

  makeCharactersRows()

  --- @type AceConfig.OptionsTable
  local minimapIconOptions = {
    type = "group",
    name = L["option_minimap_tooltip"],
    args = {
      minimap = {
        type = "group",
        inline = true,
        name = L["option_minimap_tooltip"],
        args = {
          balanceStyle = {
            order = 1,
            name = L["option_minimap_balance_style"],
            desc = L["option_minimap_balance_style_desc"],
            type = "select",
            values = { CHARACTER = L["option_minimap_balance_style_character"], REALM = L["option_minimap_balance_style_realm"] },
            set = function(info, val)
              self.db.profile.minimapTotalBalance = val
            end,
            get = function(info)
              return self.db.profile.minimapTotalBalance
            end,
          },
          data_type = {
            order = 7,
            name = L["option_minimap_data"],
            desc = L["option_minimap_data_desc"],
            type = "multiselect",
            width = "full",
            values = function()
              local options = {}
              for _, tab in ipairs(self.db.profile.tabs) do
                if tab:getMinimapSummaryEnabled() then
                  for _, dataInstance in ipairs(tab:getDataInstances()) do
                    options[dataInstance.label] = dataInstance.label
                  end
                end
              end
              return options
            end,
            set = function(_, key, val)
              self.db.profile.minimapTooltipData[key] = val
            end,
            get = function(_, key)
              return self.db.profile.minimapTooltipData[key] == true
            end,
          },
          linebreak = { order = 1.1, type = "description", name = "" },
          show_gold_per_hour = {
            order = 2,
            name = L["option_gold_per_hour"],
            desc = L["option_gold_per_hour_desc"],
            width = "full",
            type = "toggle",
            set = function(info, val)
              self.db.profile.goldPerHour = val
            end,
            get = function(info)
              return self.db.profile.goldPerHour
            end,
          },
          left_click = {
            order = 5,
            name = L["option_minimap_left_click"],
            desc = L["option_minimap_left_click_desc"],
            type = "select",
            width = 1.3,
            values = {
              NOTHING = L["option_minimap_click_nothing"],
              OPEN_INCOME_PANEL = L["option_minimap_click_income_panel"],
              OPEN_OPTIONS = L["option_minimap_click_options"],
              RESET_GOLD_PER_HOUR = L["option_minimap_click_reset_gold_per_hour"],
              RESET_SESSION = L["option_minimap_click_reset_session"],
            },
            set = function(info, val)
              self.db.profile.leftClickMinimap = val
            end,
            get = function(info)
              return self.db.profile.leftClickMinimap
            end,
          },
          right_click = {
            order = 6,
            name = L["option_minimap_right_click"],
            desc = L["option_minimap_right_click_desc"],
            type = "select",
            width = 1.3,
            values = {
              NOTHING = L["option_minimap_click_nothing"],
              OPEN_INCOME_PANEL = L["option_minimap_click_income_panel"],
              OPEN_OPTIONS = L["option_minimap_click_options"],
              RESET_GOLD_PER_HOUR = L["option_minimap_click_reset_gold_per_hour"],
              RESET_SESSION = L["option_minimap_click_reset_session"],
            },
            set = function(info, val)
              self.db.profile.rightClickMinimap = val
            end,
            get = function(info)
              return self.db.profile.rightClickMinimap
            end,
          },
        },
      },
    },
  }

  local sources_options = {}
  -- Handler for checking/getting check box status for active sources
  local function handleSetSourceCheck(checked, item)
    -- If setting, just append onto the array
    if checked == true then
      table.insert(self.db.profile.sources, item)
    else
      local newSources = {}
      for _, v in ipairs(self.db.profile.sources) do
        if v ~= item then
          table.insert(newSources, v)
        end
      end
      self.db.profile.sources = newSources
    end
  end

  local function handleGetSourceCheck(item)
    for _, v in ipairs(self.db.profile.sources) do
      if v == item then
        return true
      end
    end
    return false
  end

  -- Generate all source checkboxes
  for k, v in pairs(private.sources) do
    local versions = v.versions
    local disabled = false
    local tooltip = L["option_income_desc"]
    local baseName = v.title

    if not private.utils.supportsWoWVersions(versions) then
      -- This source isn't supported in current version. Mark just for clarity.
      disabled = true
    elseif v.required then
      baseName = baseName .. " " .. L["option_income_required"]
      disabled = true
      tooltip = ""
    end

    sources_options[k] = {
      type = "toggle",
      order = 2,
      -- A function so the neutral marker appears and disappears with the setting,
      -- matching how the income panel labels the same source.
      name = function()
        if MyAccountant:IsNeutralSource(k) then
          return baseName .. L["neutral_source_marker"]
        end
        return baseName
      end,
      desc = tooltip,
      disabled = disabled,
      get = function(_)
        return handleGetSourceCheck(k)
      end,
      set = function(_, val)
        handleSetSourceCheck(val, k)
      end,
    }
  end

  --- Whether any source is currently being treated as neutral, used to decide if the
  --- note explaining the marker is worth showing.
  local function hasNeutralSource()
    for sourceName in pairs(private.sources) do
      if MyAccountant:IsNeutralSource(sourceName) then
        return true
      end
    end
    return false
  end

  local incomeSources = {
    type = "group",
    inline = true,
    name = L["income_panel_sources"],
    args = {
      label1 = { type = "description", order = 0, name = L["option_income_sources_additional_1"] },
      label2 = { type = "description", order = 1, name = L["option_income_sources_additional_2"] },
      sources = {
        type = "group",
        order = 2,
        inline = true,
        name = L["option_income_sources"],
        desc = L["option_income_sources_desc"],
        args = sources_options,
      },
      label3 = {
        type = "description",
        order = 3,
        name = format(L["option_income_sources_neutral_note"], L["option_general"]),
        hidden = function()
          return not hasNeutralSource()
        end,
      },
    },
  }

  --- @type AceConfig.OptionsTable
  infoFrameConfig = {
    type = "group",
    name = L["option_info_frame"],
    args = {
      desc = { order = 1, type = "description", name = L["option_info_frame_desc"] },
      show_frame = {
        order = 2,
        width = "full",
        type = "toggle",
        name = L["option_info_frame_show"],
        desc = L["option_info_frame_show_desc"],
        get = function(info)
          return self.db.profile.showInfoFrameV2
        end,
        set = function(info, val)
          self.db.profile.showInfoFrameV2 = val
          MyAccountant:UpdateInformationFrameStatus()
        end,
      },
      require_shift = {
        order = 2.5,
        width = "full",
        type = "toggle",
        disabled = function()
          return self.db.profile.showInfoFrameV2 == false
        end,
        name = L["option_info_frame_drag_shift"],
        desc = L["option_info_frame_drag_shift_desc"],
        get = function(info)
          return self.db.profile.requireShiftToMove
        end,
        set = function(info, val)
          self.db.profile.requireShiftToMove = val
        end,
      },
      lock_frame = {
        order = 3,
        width = "full",
        type = "toggle",
        disabled = function()
          return self.db.profile.showInfoFrameV2 == false
        end,
        name = L["option_info_frame_lock"],
        desc = L["option_info_frame_lock_desc"],
        get = function(info)
          return self.db.profile.lockInfoFrame
        end,
        set = function(info, val)
          self.db.profile.lockInfoFrame = val
          MyAccountant:UpdateInformationFrameStatus()
        end,
      },
      right_align_text = {
        order = 3.5,
        width = "full",
        type = "toggle",
        disabled = function()
          return self.db.profile.showInfoFrameV2 == false
        end,
        name = L["option_info_frame_right_align"],
        desc = L["option_info_frame_right_align_desc"],
        get = function(info)
          return self.db.profile.rightAlignInfoValues
        end,
        set = function(info, val)
          self.db.profile.rightAlignInfoValues = val
          MyAccountant:UpdateInformationFrameStatus()
        end,
      },
      data_to_show = {
        order = 4,
        type = "multiselect",
        disabled = function()
          return self.db.profile.showInfoFrameV2 == false
        end,
        values = {},
        width = "full",
        name = L["option_info_frame_items"],
        desc = L["option_info_frame_items"],
        get = function(_, key)
          return self.db.profile.infoFrameDataToShowV2[key]
        end,
        set = function(_, key, val)
          self.db.profile.infoFrameDataToShowV2[key] = val
          --- @type Tab
          local tab = infoFrameOptionsTabMap[key]
          tab:updateSummaryDataIfNeeded()
          MyAccountant:InformInfoFrameOfSettingsChange(key, val, infoFrameOptionsTabMap[key])
        end,
      },
    },
  }

  --- @type AceConfig.OptionsTable
  incomePanelOptions = {
    type = "group",
    name = L["option_income_panel"],
    args = {
      income_panel = {
        type = "group",
        name = L["option_general"],
        args = {
          hide_combat = {
            order = 3,
            name = L["option_close_entering_combat"],
            desc = L["option_close_entering_combat_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.closeWhenEnteringCombat = val
            end,
            get = function(info)
              return self.db.profile.closeWhenEnteringCombat
            end,
          },
          show_bottom = {
            order = 1,
            name = L["option_income_panel_bottom"],
            desc = L["option_income_panel_bottom_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.showIncomePanelBottom = val
            end,
            get = function(info)
              return self.db.profile.showIncomePanelBottom
            end,
          },
          show_views_button = {
            order = 1.3,
            name = L["option_income_panel_show_view_button"],
            desc = L["option_income_panel_show_view_button_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.showViewsButton = val
            end,
            get = function(info)
              return self.db.profile.showViewsButton
            end,
          },
          show_default_view = {
            name = L["option_income_panel_default_show"],
            desc = L["option_income_panel_default_show_desc"],
            width = 1.5,
            order = 1.2,
            type = "select",
            values = { SOURCE = L["option_income_panel_default_show_source"], ZONE = L["option_income_panel_default_show_zone"] },
            set = function(info, val)
              self.db.profile.defaultView = val
            end,
            get = function(info)
              return self.db.profile.defaultView
            end,
          },
          button_action_1 = {
            name = L["option_income_panel_button_1"],
            desc = L["option_income_panel_button_1_desc"],
            order = 2,
            disabled = function()
              return self.db.profile.showIncomePanelBottom == false
            end,
            type = "select",
            values = {
              NOTHING = L["income_panel_action_nothing"],
              OPTIONS = L["income_panel_action_options"],
              CLEAR_SESSION = L["income_panel_action_session"],
              RESET_GPH = L["income_panel_action_gph"],
            },
            set = function(info, val)
              self.db.profile.incomePanelButton1 = val
            end,
            get = function(info)
              return self.db.profile.incomePanelButton1
            end,
          },
          button_action_2 = {
            name = L["option_income_panel_button_2"],
            desc = L["option_income_panel_button_2_desc"],
            order = 2,
            disabled = function()
              return self.db.profile.showIncomePanelBottom == false
            end,
            type = "select",
            values = {
              NOTHING = L["income_panel_action_nothing"],
              OPTIONS = L["income_panel_action_options"],
              CLEAR_SESSION = L["income_panel_action_session"],
              RESET_GPH = L["income_panel_action_gph"],
            },
            set = function(info, val)
              self.db.profile.incomePanelButton2 = val
            end,
            get = function(info)
              return self.db.profile.incomePanelButton2
            end,
          },
          button_action_3 = {
            name = L["option_income_panel_button_3"],
            desc = L["option_income_panel_button_3_desc"],
            order = 2,
            disabled = function()
              return self.db.profile.showIncomePanelBottom == false
            end,
            type = "select",
            values = {
              NOTHING = L["income_panel_action_nothing"],
              OPTIONS = L["income_panel_action_options"],
              CLEAR_SESSION = L["income_panel_action_session"],
              RESET_GPH = L["income_panel_action_gph"],
            },
            set = function(info, val)
              self.db.profile.incomePanelButton3 = val
            end,
            get = function(info)
              return self.db.profile.incomePanelButton3
            end,
          },
          show_grid = {
            order = 4,
            name = L["option_income_panel_grid"],
            desc = L["option_income_panel_grid_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.showLines = val
            end,
            get = function(info)
              return self.db.profile.showLines
            end,
          },
          show_empty_rows = {
            order = 5,
            name = L["option_show_all_sources"],
            desc = L["option_show_all_sources_desc"],
            type = "toggle",
            width = "full",
            set = function(info, val)
              self.db.profile.hideInactiveSources = val
            end,
            get = function(info)
              return self.db.profile.hideInactiveSources
            end,
          },
          show_realm_total_hover = {
            order = 6,
            name = L["option_show_realm_total_tooltip"],
            desc = L["option_show_realm_total_tooltip_desc"],
            type = "toggle",
            width = "full",
            disabled = function()
              return self.db.profile.showIncomePanelBottom == false
            end,
            set = function(info, val)
              self.db.profile.showRealmGoldTotals = val
            end,
            get = function(info)
              return self.db.profile.showRealmGoldTotals
            end,
          },
          income_frame_width = {
            order = 6.5,
            name = L["option_income_frame_width"],
            desc = L["option_income_frame_width_desc"],
            type = "range",
            width = "full",
            min = 450,
            max = 800,
            step = 1,
            set = function(info, val)
              self.db.profile.incomeFrameWidth = val
            end,
            get = function(info)
              return self.db.profile.incomeFrameWidth
            end,
          },
          max_zones = {
            order = 7,
            name = L["option_income_panel_hover_max"],
            desc = L["option_income_panel_hover_max_desc"],
            type = "range",
            width = "full",
            min = 0,
            max = 10,
            step = 1,
            set = function(info, val)
              self.db.profile.maxZonesIncomePanel = val
            end,
            get = function(info)
              return self.db.profile.maxZonesIncomePanel
            end,
          },
          default_sort = {
            order = 8,
            name = L["option_income_panel_default_sort"],
            desc = L["option_income_panel_default_sort_desc"],
            type = "select",
            -- disabled = false,
            width = 1.3,
            values = {
              NOTHING = L["option_income_panel_default_sort_none"],
              SOURCE_ASC = L["option_income_panel_default_sort_source"],
              INCOME_DESC = L["option_income_panel_default_sort_income"],
              OUTCOME_DESC = L["option_income_panel_default_sort_outcome"],
              NET = L["option_income_panel_default_sort_net"],
            },
            set = function(info, val)
              self.db.profile.defaultIncomePanelSort = val
            end,
            get = function(info)
              return self.db.profile.defaultIncomePanelSort
            end,
          },
        },
      },
      tabConfig = {
        type = "group",
        -- inline = true,
        name = L["option_tabs"],
        args = {},
      }
    },
  }

  viewsOptions = { type = "group", name = L["option_views"], args = {} }
  makeTabConfig()

  --- @type AceConfig.OptionsTable
  local clearDataOptions = {
    type = "group",
    name = L["option_addon_data"],
    args = {
      clear_gph = {
        name = L["option_clear_gph"],
        desc = L["option_clear_gph_desc"],
        type = "execute",
        width = 1.7,
        order = 1,
        confirm = true,
        confirmText = L["reset_gph_confirm"],
        func = function()
          MyAccountant:ResetGoldPerHour()
        end,
      },
      linebreak1 = { type = "description", name = "", order = 1.1 },
      clear_session_data = {
        name = L["option_clear_session_data"],
        desc = L["option_clear_session_data_desc"],
        type = "execute",
        order = 2,
        width = 1.7,
        confirm = true,
        confirmText = L["option_clear_session_data_confirm"],
        func = function()
          MyAccountant:ClearSessionAndRefresh()
        end,
      },
      linebreak2 = { type = "description", name = "", order = 2.1 },
      reset_tabs = {
        order = 2.5,
        name = L["option_reset_tabs"],
        desc = L["option_reset_tabs_desc"],
        type = "execute",
        width = 1.7,
        confirm = true,
        confirmText = L["option_reset_tabs_confirm"],
        func = function()
          -- Need to deserialize saved data back into Tab objects
          local instantiatedTabs = {}
          for _, tab in ipairs(private.tabLibrary) do
            table.insert(
              instantiatedTabs,
              private.Tab:construct({
                tabName = tab._tabName,
                tabType = tab._tabType,
                ldbEnabled = tab._ldbEnabled,
                infoFrameEnabled = tab._infoFrameEnabled,
                minimapSummaryEnabled = tab._minimapSummaryEnabled,
                luaExpression = tab._luaExpression,
                lineBreak = tab._lineBreak,
                id = tab._id,
                visible = tab._visible,
                initLdbAutomatically = false
              })
            )
          end
          self.db.profile.tabs = instantiatedTabs

          makeTabConfig()
          forceConfigRerender()
        end,
      },
      linebreak3 = { type = "description", name = "", order = 2.6 },
      clear_character_data = {
        name = L["option_clear_character_data"],
        desc = L["option_clear_character_data_desc"],
        type = "execute",
        order = 3,
        width = 1.7,
        confirm = true,
        confirmText = L["option_clear_character_data_confirm"],
        func = function()
          MyAccountant:ResetCharacterData()
        end,
      },
      linebreak4 = { type = "description", name = "", order = 3.1 },
      clear_zone_data = {
        name = L["option_reset_zone_data"],
        desc = L["option_reset_zone_data_desc"],
        order = 5,
        width = 1.7,
        type = "execute",
        confirm = true,
        confirmText = L["option_reset_zone_data_confirm"],
        func = function()
          MyAccountant:ResetZoneData()
        end,
      },
      linebreak5 = { type = "description", name = "", order = 5.1 },
      clear_all_data = {
        name = L["option_clear_all_data"],
        desc = L["option_clear_all_data_desc"],
        order = 6,
        type = "execute",
        width = 1.7,
        confirm = true,
        confirmText = L["option_clear_all_data_confirm"],
        func = function()
          MyAccountant:ResetAllData()
        end,
      },
    },
  }

  local profiles = LibStub("AceDBOptions-3.0"):GetOptionsTable(self.db)

  -- Main entry
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME, launchOptionsConfig)
  _, private.optionsCategory = LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME, private.ADDON_NAME)

  -- General
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-General", generalOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-General", generalOptions.name,
    private.ADDON_NAME)

  -- Views
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-Views", viewsOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-Views", viewsOptions.name,
    private.ADDON_NAME)

  -- Characters
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-Characters", charactersOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-Characters", charactersOptions.name,
    private.ADDON_NAME)

  -- Minimap Icon Options
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-MinimapIcon", minimapIconOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(
    private.ADDON_NAME .. "-MinimapIcon",
    minimapIconOptions.name,
    private.ADDON_NAME
  )

  -- Income Sources
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-Sources", incomeSources)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-Sources", incomeSources.name,
    private.ADDON_NAME)

  -- Income panel
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-IncomePanel", incomePanelOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(
    private.ADDON_NAME .. "-IncomePanel",
    incomePanelOptions.name,
    private.ADDON_NAME
  )

  -- Info frame
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-InfoPanel", infoFrameConfig)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-InfoPanel", infoFrameConfig.name,
    private.ADDON_NAME)

  -- Profiles
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-Profiles", profiles)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-Profiles", profiles.name,
    private.ADDON_NAME)

  -- Addon Data
  LibStub("AceConfig-3.0"):RegisterOptionsTable(private.ADDON_NAME .. "-Data", clearDataOptions)
  LibStub("AceConfigDialog-3.0"):AddToBlizOptions(private.ADDON_NAME .. "-Data", clearDataOptions.name,
    private.ADDON_NAME)

  -- Always create the LDB launcher, the minimap icon is optional on top of it
  MyAccountant:GetLauncherDataObject()

  if self.db.profile.showMinimap == true then
    showMinimap()
  end
end

local function getClassFromColor(hex)
  -- if it's AARRGGBB, strip alpha
  if #hex == 8 then
    hex = hex:sub(3)
  end

  if #hex ~= 6 then
    return nil
  end

  local r = tonumber(hex:sub(1, 2), 16)
  local g = tonumber(hex:sub(3, 4), 16)
  local b = tonumber(hex:sub(5, 6), 16)

  if not r or not g or not b then
    return nil
  end

  r = r / 255
  g = g / 255
  b = b / 255

  for classToken, colorTable in pairs(RAID_CLASS_COLORS) do
    -- Comparing with a small margin for rounding errors is often safer
    if math.abs(colorTable.r - r) < 0.01 and math.abs(colorTable.g - g) < 0.01 and math.abs(colorTable.b - b) < 0.01 then
      return classToken
    end
  end
  return nil
end

function MyAccountant:MigrateLegacyData()
  local realm = GetRealmName()
  for playerName, data in pairs(self.db.factionrealm) do
    if playerName ~= "config" and type(data) == "table" and data.config then
      local matchedClass = getClassFromColor(data.config.classColor) or "UNKNOWN"

      self.db.global[playerName .. "-" .. realm] = {
        guid = playerName .. "-" .. realm,
        faction = data.config.faction,
        class = matchedClass,
        classColor = data.config.classColor,
        realm = realm,
        name = playerName,
        gold = data.config.gold,
        migrated = true,
      }

      local db = {}
      for k, v in pairs(data) do
        if k ~= "config" then
          db[k] = v
        end
      end

      self.db.global[playerName .. "-" .. realm].db = db
    end
  end

  MyAccountant:PrintDebugMessage("Migrated legacy data for " .. realm)
end
