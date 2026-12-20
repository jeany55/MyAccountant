--- @type nil, MyAccountantPrivate
local _, private = ...

local LibDD = LibStub:GetLibrary("LibUIDropDownMenu-4.0")
local characterDropdown
local viewingType

local selectedCharacter

-- Which tab is current selected?
--- @type Tab
local ActiveTab = nil
local ActiveTabIndex = 1

-- Holds whether viewing by source or by zone
local ViewType

-- Hold grid lines to show/hide if user doesn't want to see them
RenderedLines = {}

-- If the user sorts manually (ie: clicking on table header) this will hold the overriding sort
UserSetSort = nil

local tabFrames = {}

--- @type table<string, IncomeFrameTab>
local incomeFrameTabs = {}

--- @class Frame
IncomeFrame = IncomeFrame

local frameCreationIndex = 1

--- Gets tab frame
--- @param index number
--- @return Frame
local function getTabFrame(index)
  if tabFrames[index] then
    return tabFrames[index]
  else
    local frame =
      CreateFrame("Button", "$parentTab" .. frameCreationIndex, IncomeFrame, "MyAccountantTabTemplate", frameCreationIndex)

    table.insert(tabFrames, frame)
    frameCreationIndex = frameCreationIndex + 1
    return frame
  end
end

-- Holds a tab instance that is invisible for when no tab is selected
local unselectedTab

--- Makes tabs and positions them
function MyAccountant:SetupTabs()
  --- @type number
  local tabIndex = 1

  for _, tabFrame in ipairs(tabFrames) do
    tabFrame:ClearAllPoints()
    tabFrame:Hide()
  end

  for _, tab in ipairs(self.db.profile.tabs) do
    --- @type Tab
    tab = tab

    if tab:getVisible() then
      if not ActiveTab or ActiveTabIndex == 0 then
        ActiveTab = tab
        ActiveTabIndex = tabIndex
      end
      tab:runLoadedFunction()
      local tabframe = getTabFrame(tabIndex)
      tabframe:SetText(tab:getLabel())
      tabframe:Show()
      tabframe:SetPoint("TOPLEFT", IncomeFrame, "BOTTOMLEFT", 0, 2)
      tabIndex = tabIndex + 1
    end
  end

  if not unselectedTab then
    unselectedTab = CreateFrame("Button", "$parentTab0", IncomeFrame, "MyAccountantTabTemplate", 0)
    unselectedTab:SetWidth(0)
    unselectedTab:Hide()
  end

  PanelTemplates_SetNumTabs(IncomeFrame, tabIndex - 1)
  PanelTemplates_SetTab(IncomeFrame, ActiveTabIndex)

  -- On retail, it rerenders all the tabs (breaking linebreaks) so we need to reposition them after creating them
  local previousTab = nil
  local firstItemInRow = nil
  local lineBreak = false
  local row = 1
  local tabIndex = 1
  for _, tab in ipairs(self.db.profile.tabs) do
    --- @type Tab
    local tab = tab
    local currentTabIndex = tabIndex
    if tab:getVisible() then
      local frame = getTabFrame(tabIndex)
      frame:ClearAllPoints()
      if not firstItemInRow then
        firstItemInRow = frame
      end

      if not previousTab then
        frame:SetPoint("TOPLEFT", IncomeFrame, "BOTTOMLEFT", 0, 2)
      elseif lineBreak then
        frame:SetPoint("TOPLEFT", firstItemInRow, "BOTTOMLEFT", 15, 7)
        firstItemInRow = frame
        row = row + 1
      else
        frame:SetPoint("LEFT", previousTab, "RIGHT", private.constants.TAB_PADDING, 0)
      end

      frame:SetFrameLevel(250 - row)
      frame:SetScript("OnClick", function()
        if row == 1 then
          frame:SetFrameLevel(400)
        end

        MyAccountant:TabClick(tab, frame:GetID())
        PanelTemplates_SetTab(IncomeFrame, currentTabIndex)
      end)
      lineBreak = tab:getLineBreak()
      previousTab = frame
      tabIndex = tabIndex + 1
    end
  end
end

--- Returns a sorted list of income and outcome data
--- @param tab Tab Tab instance
--- @param viewType ViewType View type (by source or by zone)
function MyAccountant:GetSortedTable(tab, viewType)
  local sortType = UserSetSort and UserSetSort or self.db.profile.defaultIncomePanelSort
  local incomeTable = {}

  if tab:getType() == "BALANCE" then
    local index = 1
    local data = MyAccountant:GetRealmBalanceTotalDataTable()

    for _, value in ipairs(data) do
      if index > 1 then
        local classColor = value.classColor
        local factionIcon
        if value.faction == "Horde" then
          factionIcon = "Interface\\PVPFrame\\PVP-Currency-Horde"
        else
          factionIcon = "Interface\\PVPFrame\\PVP-Currency-Alliance"
        end

        if classColor then
          table.insert(incomeTable, {
            titleColor = value.classColor,
            title = "|T" .. factionIcon .. ":0|t " .. value.name,
            outcome = value.gold,
            income = 0,
          })
        else
          table.insert(incomeTable, {
            title = value.name,
            outcome = value.gold,
            income = 0,
          })
        end
      end
      index = index + 1
    end
  else
    incomeTable = MyAccountant:GetIncomeOutcomeTable(tab, nil, selectedCharacter, viewType)
  end

  local function sortingFunction(source1, source2)
    if sortType == "SOURCE_ASC" then
      return source1.title < source2.title
    elseif sortType == "SOURCE_DESC" then
      return source1.title > source2.title
    elseif sortType == "INCOME_ASC" then
      return source1.income < source2.income
    elseif sortType == "INCOME_DESC" then
      return source1.income > source2.income
    elseif sortType == "OUTCOME_ASC" then
      return source1.outcome < source2.outcome
    elseif sortType == "OUTCOME_DESC" then
      return source1.outcome > source2.outcome
    elseif sortType == "NET" then
      return (source1.income - source1.outcome) > (source2.income - source2.outcome)
    end
  end

  local preppedSortList = {}
  -- Prep table for sort
  for k, v in pairs(incomeTable) do
    local zoneList = {}
    if v.zones then
      for zoneKey, zoneValue in pairs(v.zones) do
        local payload = zoneValue
        payload.zoneName = zoneKey
        table.insert(zoneList, payload)
      end
    end
    incomeTable[k].zones = zoneList

    if not self.db.profile.hideInactiveSources then
      table.insert(preppedSortList, incomeTable[k])
    elseif incomeTable[k].outcome > 0 or incomeTable[k].income > 0 then
      table.insert(preppedSortList, incomeTable[k])
    end
  end

  if sortType == "NOTHING" then
    return preppedSortList
  end

  table.sort(preppedSortList, sortingFunction)

  return preppedSortList
end

function MyAccountant:InitializeUI()
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)
  selectedCharacter = MyAccountant:GetCharacterDatabaseReference()

  -- Setup Title
  IncomeFrame.title = IncomeFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  -- Not every client's PortraitFrameTemplate has a TitleBg (retail, Forever), and anchoring to nil
  -- pins the title to the screen instead of the frame
  if private.wowVersion ~= GameTypes.RETAIL and IncomeFrame.TitleBg then
    IncomeFrame.title:SetPoint("CENTER", IncomeFrame.TitleBg, "TOP", 3, -9)
  else
    IncomeFrame.title:SetPoint("TOP", IncomeFrame, "TOP", 3, -9)
  end
  IncomeFrame.title:SetText(private.ADDON_NAME)

  characterDropdown = LibDD:Create_UIDropDownMenu("CharacterDropDownMenu", IncomeFrame)
  LibDD:UIDropDownMenu_SetWidth(characterDropdown, 107)

  characterDropdown:SetPoint("RIGHT", IncomeFrame, "RIGHT", 0, 0)
  characterDropdown:SetPoint("TOP", totalIncomeText, "TOP", 0, 5)

  viewingType = IncomeFrame:CreateFontString(ni, "OVERLAY", "GameFontNormalSmall")
  viewingType:SetPoint("RIGHT", characterDropdown, "BOTTOMRIGHT", -20, -2)

  swapViewButton:SetPoint("BOTTOM", outcomeHeader, "TOP", 0, 6)
  swapViewButton:SetPoint("RIGHT", viewingType, "RIGHT", 0, 0)

  -- Setup player icon
  playerCharacter.Portrait = playerCharacter:CreateTexture()
  playerCharacter.Portrait:SetAllPoints()
  SetPortraitTexture(playerCharacter.Portrait, "player")

  IncomeFrame:SetWidth(self.db.profile.incomeFrameWidth)

  -- Setup character dropdown
  LibDD:UIDropDownMenu_Initialize(characterDropdown, function()
    for _, playerData in ipairs(MyAccountant:GetListOfTrackableCharacters()) do
      local row = LibDD:UIDropDownMenu_CreateInfo()
      local icon
      if "Horde" == playerData.faction then
        icon = "Interface\\PVPFrame\\PVP-Currency-Horde"
      else
        icon = "Interface\\PVPFrame\\PVP-Currency-Alliance"
      end
      row.icon = icon
      row.padding = 0
      row.text = playerData.name
      row.value = playerData.guid
      row.colorCode = "|c" .. playerData.classColor
      row.func = function()
        LibDD:UIDropDownMenu_SetSelectedValue(characterDropdown, playerData.guid)
        selectedCharacter = playerData
        MyAccountant:updateFrame()
      end
      LibDD:UIDropDownMenu_AddButton(row)
    end

    LibDD:UIDropDownMenu_AddSeparator()
    local all = LibDD:UIDropDownMenu_CreateInfo()
    all.icon = icon
    all.text = L["character_selection_all"]
    all.value = "ALL_CHARACTERS"
    all.minWidth = 150
    all.func = function()
      LibDD:UIDropDownMenu_SetSelectedValue(characterDropdown, "ALL_CHARACTERS")
      selectedCharacter = "ALL_CHARACTERS"
      MyAccountant:updateFrame()
    end
    LibDD:UIDropDownMenu_AddButton(all)
    local dropdownValue = selectedCharacter == "ALL_CHARACTERS" and "ALL_CHARACTERS" or selectedCharacter.guid
    LibDD:UIDropDownMenu_SetSelectedValue(characterDropdown, dropdownValue)
  end)

  -- Set width on income label
  totalProfit:SetPoint("LEFT", totalProfitText, totalProfitText:GetSize() + 20, 0)

  -- Drag support
  IncomeFrame:EnableMouse(true)
  IncomeFrame:SetMovable(true)
  IncomeFrame:RegisterForDrag("LeftButton")
  IncomeFrame:SetScript("OnDragStart", function(self)
    self:StartMoving()
  end)
  IncomeFrame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
  end)

  IncomeFrame:SetFrameLevel(100)

  -- Backdrop
  legendFrame:SetFrameLevel(2)
  legendFrame:SetBackdrop({
    bgFile = "Interface/FrameGeneral/UI-Background-Rock",
    -- edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
    -- edgeSize = 16,
    insets = { left = 7, right = 5, top = 4, bottom = 4 },
    tile = true,
    tileSize = 100,
  })
  legendFrame:SetBackdropColor(0.8, 1, 1, 1)

  -- Setup column 1
  local column1 = legendFrame:CreateLine()
  column1:SetThickness(1)
  column1:SetStartPoint("BOTTOMRIGHT", "sourceHeader", 70, 15)
  column1:SetEndPoint("BOTTOMRIGHT", "sourceHeader", 70, -(infoFrame:GetHeight() - legendFrame:GetHeight() + 5))
  column1:SetColorTexture(1, 1, 1, 0.1)
  table.insert(RenderedLines, column1)

  -- Setup column 2
  local column2 = legendFrame:CreateLine()
  column2:SetThickness(1)
  column2:SetStartPoint("TOPRIGHT", "incomeHeader", 5, 1)
  column2:SetEndPoint("BOTTOMRIGHT", "incomeHeader", 5, -(infoFrame:GetHeight() - legendFrame:GetHeight() + 3))
  column2:SetColorTexture(1, 1, 1, 0.1)
  table.insert(RenderedLines, column2)

  local startingRowHeight = -17
  -- Make rows
  for _ = 1, 11 do
    local row = legendFrame:CreateLine()
    row:SetThickness(1)
    row:SetColorTexture(1, 1, 1, 0.1)
    row:SetStartPoint("BOTTOMLEFT", "legendFrame", 7, startingRowHeight)
    row:SetEndPoint("RIGHT", IncomeFrame, -3, startingRowHeight + 80)
    table.insert(RenderedLines, row)
    startingRowHeight = startingRowHeight - 20
  end

  scrollBar:SetBackdrop({ bgFile = "Interface/FrameGeneral/UI-Background-Marble", tile = true, tileSize = 200 })
  scrollBar:SetFrameLevel(4)
  IncomeFrame:SetFrameLevel(2)

  bottomButton1:SetFrameLevel(5)
  bottomButton2:SetFrameLevel(5)
  bottomButton3:SetFrameLevel(5)

  -- A button label should never wrap onto a second line
  for _, button in ipairs({ bottomButton1, bottomButton2, bottomButton3 }) do
    button:GetFontString():SetWordWrap(false)
  end

  -- Close on ESC
  table.insert(UISpecialFrames, IncomeFrame:GetName())

  IncomeFrame:SetScript("OnHide", function()
    private.panelOpen = false
  end)
  IncomeFrame:Hide()

  -- Header click handlers for sorting
  sourceHeader:SetScript("OnClick", function()
    if UserSetSort == "SOURCE_ASC" then
      UserSetSort = "SOURCE_DESC"
    else
      UserSetSort = "SOURCE_ASC"
    end

    MyAccountant:DrawRows()
  end)
  incomeHeader:SetScript("OnClick", function()
    if UserSetSort == "INCOME_DESC" then
      UserSetSort = "INCOME_ASC"
    else
      UserSetSort = "INCOME_DESC"
    end

    MyAccountant:DrawRows()
  end)
  outcomeHeader:SetScript("OnClick", function()
    if UserSetSort == "OUTCOME_DESC" then
      UserSetSort = "OUTCOME_ASC"
    else
      UserSetSort = "OUTCOME_DESC"
    end

    MyAccountant:DrawRows()
  end)

  swapViewButton:SetScript("OnClick", function()
    if ViewType == "SOURCE" then
      ViewType = "ZONE"
    else
      ViewType = "SOURCE"
    end
    PlaySound(841)
    MyAccountant:updateFrame()
  end)

  ViewType = self.db.profile.defaultView

  -- Localization
  totalIncomeText:SetText(L["header_total_income"])
  totalOutcomeText:SetText(L["header_total_outcome"])
  totalProfitText:SetText(L["header_total_net"])

  -- Find first active tab
  local tabIndex = 1
  for _, tab in ipairs(self.db.profile.tabs) do
    if tab:getVisible() then
      ActiveTab = tab
      ActiveTabIndex = tabIndex
      break
    end
    tabIndex = tabIndex + 1
  end

  -- Tab config
  MyAccountant:SetupTabs()
end

local function updateSortingIcons()
  if UserSetSort == "SOURCE_ASC" then
    sourceHeaderIcon:Show()
    incomeHeaderIcon:Hide()
    outcomeHeaderIcon:Hide()

    sourceHeaderIcon:SetTexture(private.constants.UP_ARROW)
  elseif UserSetSort == "SOURCE_DESC" then
    sourceHeaderIcon:Show()
    incomeHeaderIcon:Hide()
    outcomeHeaderIcon:Hide()

    sourceHeaderIcon:SetTexture(private.constants.DOWN_ARROW)
  elseif UserSetSort == "INCOME_ASC" then
    sourceHeaderIcon:Hide()
    incomeHeaderIcon:Show()
    outcomeHeaderIcon:Hide()

    incomeHeaderIcon:SetTexture(private.constants.UP_ARROW)
  elseif UserSetSort == "INCOME_DESC" then
    sourceHeaderIcon:Hide()
    incomeHeaderIcon:Show()
    outcomeHeaderIcon:Hide()

    incomeHeaderIcon:SetTexture(private.constants.DOWN_ARROW)
  elseif UserSetSort == "OUTCOME_ASC" then
    sourceHeaderIcon:Hide()
    incomeHeaderIcon:Hide()
    outcomeHeaderIcon:Show()

    outcomeHeaderIcon:SetTexture(private.constants.UP_ARROW)
  elseif UserSetSort == "OUTCOME_DESC" then
    sourceHeaderIcon:Hide()
    incomeHeaderIcon:Hide()
    outcomeHeaderIcon:Show()

    outcomeHeaderIcon:SetTexture(private.constants.DOWN_ARROW)
  else
    sourceHeaderIcon:Hide()
    incomeHeaderIcon:Hide()
    outcomeHeaderIcon:Hide()
  end
end

local function bottomButtonClickHandler(action)
  if action == "OPTIONS" then
    private.openOptions()
  elseif action == "CLEAR_SESSION" then
    StaticPopup_Show("MYACCOUNTANT_RESET_SESSION")
  elseif action == "RESET_GPH" then
    StaticPopup_Show("MYACCOUNTANT_RESET_GPH")
  end
end

function MyAccountant:updateFrameIfOpen()
  if private.panelOpen then
    MyAccountant:updateFrame()
  end
end

-- Creates a one time data show
--- @param tempTab Tab Tab to show temporarily
function MyAccountant:showIncomeFrameTemporaryTab(tempTab)
  PanelTemplates_SetTab(IncomeFrame, 0)
  if not private.panelOpen then
    IncomeFrame:Show()
    private.panelOpen = true
  end
  ActiveTab = tempTab
  ActiveTabIndex = 0
  if self.db.profile.calendarDataSource == "REALM" then
    selectedCharacter = "ALL_CHARACTERS"
  else
    selectedCharacter = MyAccountant:GetCharacterDatabaseReference()
  end
  local dropdownValue = selectedCharacter == "ALL_CHARACTERS" and "ALL_CHARACTERS" or selectedCharacter.guid
  LibDD:UIDropDownMenu_SetSelectedValue(characterDropdown, dropdownValue)
  MyAccountant:updateFrame()
end

function MyAccountant:updateFrame()
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)

  -- Update portrait
  SetPortraitTexture(playerCharacter.Portrait, "player")

  local selectedTab = ActiveTab

  -- Character selection
  if selectedTab:getType() == "DATE" then
    characterDropdown:Show()
  else
    characterDropdown:Hide()
  end

  viewingType:SetText(selectedTab:getDateSummaryText() or "")

  local frameX = self.db.profile.incomeFrameWidth
  local frameY = 347

  if ViewType == "SOURCE" then
    swapViewButton:SetText(L["income_panel_zones"])
    sourceHeaderText:SetText(L["source_header"])
  else
    swapViewButton:SetText(L["income_panel_sources"])
    sourceHeaderText:SetText(L["income_panel_zone"])
  end

  if self.db.profile.showViewsButton and selectedTab:getType() ~= "BALANCE" then
    swapViewButton:Show()
  else
    swapViewButton:Hide()
  end

  -- Set height
  if self.db.profile.showIncomePanelBottom then
    bottomInfoPanel:Show()
    frameY = frameY + 23

    -- Bottom frame buttons
    -- Function will go through settings and assign to an unused button first (starting at 1)
    local button1 = nil
    local button2 = nil
    local button3 = nil

    local function setToButtonVar(item)
      if not item or item == "NOTHING" then
        return
      end

      if button1 == nil then
        button1 = item
        return
      elseif button2 == nil then
        button2 = item
      else
        button3 = item
      end
    end

    setToButtonVar(self.db.profile.incomePanelButton1)
    setToButtonVar(self.db.profile.incomePanelButton2)
    setToButtonVar(self.db.profile.incomePanelButton3)

    if button1 == nil then
      -- All buttons are hidden
      bottomButton1:Hide()
      bottomButton2:Hide()
      bottomButton3:Hide()
    elseif button2 == nil then
      bottomButton1:Hide()
      bottomButton2:Hide()
      bottomButton3:Show()
      bottomButton3:SetText(L["income_panel_button_" .. button1])
      bottomButton3:SetScript("OnClick", function()
        bottomButtonClickHandler(button1)
      end)

      bottomButton1:SetSize(100, 0)
      bottomButton2:SetSize(60, 0)
    elseif button3 == nil then
      bottomButton1:Hide()
      bottomButton2:Show()
      bottomButton3:Show()

      bottomButton2:SetText(L["income_panel_button_" .. button1])
      bottomButton3:SetText(L["income_panel_button_" .. button2])

      bottomButton2:SetScript("OnClick", function()
        bottomButtonClickHandler(button1)
      end)
      bottomButton3:SetScript("OnClick", function()
        bottomButtonClickHandler(button2)
      end)

      bottomButton1:SetSize(60, 0)
      bottomButton2:SetSize(120, 0)
    else
      bottomButton1:Show()
      bottomButton2:Show()
      bottomButton3:Show()
      bottomButton1:SetSize(100, 0)
      bottomButton2:SetSize(100, 0)

      bottomButton1:SetScript("OnClick", function()
        bottomButtonClickHandler(button1)
      end)
      bottomButton2:SetScript("OnClick", function()
        bottomButtonClickHandler(button2)
      end)
      bottomButton3:SetScript("OnClick", function()
        bottomButtonClickHandler(button3)
      end)

      bottomButton1:SetText(L["income_panel_button_" .. button1])
      bottomButton2:SetText(L["income_panel_button_" .. button2])
      bottomButton3:SetText(L["income_panel_button_" .. button3])
    end
  else
    bottomInfoPanel:Hide()
  end

  IncomeFrame:SetSize(frameX, frameY)

  -- bottomButton3 is stretched by its LEFT/RIGHT anchors, so without this its own width stays at
  -- the template's 40px. Clicking the button lays its label out against that stored width, which
  -- wrapped "Clear session" onto two lines. The bottom panel is inset 5px on each side and starts
  -- with the 200px money display, then buttons 1 and 2 (hidden ones still take up their width).
  if self.db.profile.showIncomePanelBottom then
    local bottomButton3Width = frameX - 10 - 200 - bottomButton1:GetWidth() - bottomButton2:GetWidth()
    bottomButton3:SetWidth(math.max(bottomButton3Width, 40))
  end

  -- Update header labels
  local income = 0
  local outcome = 0

  totalIncomeText:Show()
  totalOutcomeText:Show()
  totalIncome:Show()
  totalOutcome:Show()
  totalProfitText:SetText(L["header_total_net"])

  incomeHeaderText:SetText(L["incoming_header"])
  outcomeHeaderText:SetText(L["outcoming_header"])

  if selectedTab:getType() == "SESSION" then
    income = MyAccountant:GetSessionIncome()
    outcome = MyAccountant:GetSessionOutcome()
  elseif selectedTab:getType() == "BALANCE" then
    local summary = MyAccountant:GetRealmBalanceTotalDataTable()
    income = summary[1].gold
    outcome = 0
    totalIncomeText:Hide()
    totalOutcomeText:Hide()
    totalIncome:Hide()
    totalOutcome:Hide()
    totalProfitText:SetText(summary[1].name)
    incomeHeaderText:SetText("")
    outcomeHeaderText:SetText(L["balance"])
  else
    local summary = MyAccountant:SummarizeData(MyAccountant:GetHistoricalData(selectedTab, nil, selectedCharacter))
    income = summary.income
    outcome = summary.outcome
  end

  local profit = income - outcome

  totalProfit:SetText(MyAccountant:GetHeaderMoneyString(abs(profit)))

  if profit > 0 then
    totalProfit:SetTextColor(0, 255, 0)
  elseif profit < 0 then
    totalProfit:SetTextColor(255, 0, 0)
  else
    totalProfit:SetTextColor(255, 255, 0)
  end

  totalOutcome:SetText(MyAccountant:GetHeaderMoneyString(outcome))
  totalIncome:SetText(MyAccountant:GetHeaderMoneyString(income))

  -- Hide/show grid lines depending on user preference
  for _, v in ipairs(RenderedLines) do
    if self.db.profile.showLines then
      v:Show()
    else
      v:Hide()
    end
  end

  MyAccountant:DrawRows()
end

local sortZoneIncome = function(source1, source2)
  return source1.income > source2.income
end
local sortZoneOutcome = function(source1, source2)
  return source1.outcome > source2.outcome
end

local function addHoverTooltip(owner, type, itemList, maxLines, colorIncome)
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)

  if maxLines == 0 then
    return
  end

  local showTooltip = false
  local linesShown = 0
  local restSum = 0
  local goldColor

  if colorIncome and type == "INCOME" then
    goldColor = "|cff00ff00"
  elseif colorIncome and type == "OUTCOME" then
    goldColor = "|cffff0000"
  else
    goldColor = "|cffffffff"
  end

  if type == "INCOME" then
    table.sort(itemList, sortZoneIncome)
  else
    table.sort(itemList, sortZoneOutcome)
  end

  if #itemList > 0 then
    GameTooltip:SetOwner(owner, "ANCHOR_CURSOR")
    if ViewType == "SOURCE" then
      GameTooltip:AddLine(L["income_panel_zones"])
    else
      GameTooltip:AddLine(L["income_panel_sources"])
    end

    for _, zone in ipairs(itemList) do
      local amount
      if type == "INCOME" then
        amount = zone.income
      else
        amount = zone.outcome
      end

      if amount > 0 then
        showTooltip = true
        if linesShown >= maxLines then
          restSum = restSum + amount
        else
          GameTooltip:AddLine(zone.zoneName .. ": " .. goldColor .. GetMoneyString(amount) .. "|r")
          linesShown = linesShown + 1
        end
      end
    end

    if restSum > 0 then
      if ViewType == "SOURCE" then
        GameTooltip:AddLine(L["income_panel_other_zones"] .. ": " .. goldColor .. GetMoneyString(restSum) .. "|r")
      else
        GameTooltip:AddLine(L["income_panel_other_sources"] .. ": " .. goldColor .. GetMoneyString(restSum) .. "|r")
      end
    end

    if showTooltip then
      GameTooltip:Show()
    end
  end
end

--- @param realmBalanceInfo table? Realm balance data (fetched if nil)
--- @param tooltip table? Tooltip frame to populate (defaults to GameTooltip). LDB displays pass their own frame here.
function MyAccountant:MakeRealmTotalTooltip(realmBalanceInfo, tooltip)
  realmBalanceInfo = realmBalanceInfo and realmBalanceInfo or MyAccountant:GetRealmBalanceTotalDataTable()
  tooltip = tooltip or GameTooltip

  -- First row is the total. Anything past the row limit is summed into a single line so
  -- an account with a lot of characters doesn't run the tooltip off the screen.
  local maxRows = 26
  local restSum = 0

  for index, data in ipairs(realmBalanceInfo) do
    if index > maxRows then
      restSum = restSum + data.gold
    else
      local classColor = data.classColor
      local factionIcon
      if data.faction == "Horde" then
        factionIcon = "Interface\\PVPFrame\\PVP-Currency-Horde"
      else
        factionIcon = "Interface\\PVPFrame\\PVP-Currency-Alliance"
      end

      if classColor then
        local characterName = "|T" .. factionIcon .. ":0|t |c" .. classColor .. data.name .. "|r"

        tooltip:AddDoubleLine(characterName, "|cffffffff" .. GetMoneyString(data.gold, true) .. "|r")
      else
        tooltip:AddDoubleLine(data.name, GetMoneyString(data.gold, true))
      end
    end
  end

  if #realmBalanceInfo > maxRows then
    local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)
    tooltip:AddDoubleLine(L["income_panel_other_characters"], "|cffffffff" .. GetMoneyString(restSum, true) .. "|r")
  end
end

function MyAccountant:DrawRows()
  local L = LibStub("AceLocale-3.0"):GetLocale(private.ADDON_NAME)

  -- If no scrollbar is shown, starting index comes back as zero
  local scrollIndex = FauxScrollFrame_GetOffset(scrollFrame)
  local incomeTable = MyAccountant:GetSortedTable(ActiveTab, ViewType)
  local maxHoverLines = self.db.profile.maxZonesIncomePanel
  local colorIncome = self.db.profile.colorGoldInIncomePanel

  local showScrollbar = #incomeTable > 12
  if showScrollbar then
    scrollBar:Show()
  else
    -- Scrollbar not needed - not enough items
    scrollBar:Hide()
  end

  -- Start at 3 because first two lines are column dividers
  local lineIndex = 3
  local startingRowHeight = -17

  local scrollBarUpdateFunction = function()
    if #incomeTable > 12 then
      FauxScrollFrame_Update(scrollFrame, #incomeTable, 12, 20)
    end

    MyAccountant:DrawRows()
  end

  -- Setup scrollbar
  scrollFrame:SetScript("OnVerticalScroll", function(self, offset)
    FauxScrollFrame_OnVerticalScroll(self, offset, 20, scrollBarUpdateFunction)
  end)
  FauxScrollFrame_Update(scrollFrame, #incomeTable, 12, 20)

  local realmBalanceInfo = MyAccountant:GetRealmBalanceTotalDataTable()
  local showRealmBalanceTooltip = self.db.profile.showRealmGoldTotals and (#realmBalanceInfo > 2)

  local factionIcon
  if UnitFactionGroup("player") == "Horde" then
    factionIcon = "Interface\\PVPFrame\\PVP-Currency-Horde"
  else
    factionIcon = "Interface\\PVPFrame\\PVP-Currency-Alliance"
  end
  -- Setup realm balance totals when hovering over bottom character balance
  if showRealmBalanceTooltip then
    realmInfo:SetText("|T" .. factionIcon .. ":18:18|t")
    realmInfo:SetScript("OnEnter", function()
      GameTooltip:SetOwner(realmInfo, "ANCHOR_CURSOR")
      MyAccountant:MakeRealmTotalTooltip(realmBalanceInfo)
      GameTooltip:Show()
    end)
    realmInfo:SetScript("OnLeave", function()
      GameTooltip:Hide()
    end)
  else
    realmInfo:SetText("")
    realmInfo:SetScript("OnEnter", function() end)
  end

  updateSortingIcons()

  for i = 1, 12 do
    local title = "infoFrame" .. i .. "Title"
    local incoming = "infoFrame" .. i .. "Incoming"
    local outgoing = "infoFrame" .. i .. "Outgoing"

    -- Update right hand spacing to adjust for scrollbar if needed
    local offset = showScrollbar and -15 or 0
    _G[outgoing]:SetPoint("RIGHT", outcomeHeader, "RIGHT", offset, 0)

    local currentRow = incomeTable[i + scrollIndex]

    if currentRow then
      local titleValue = currentRow.title
      if currentRow.titleColor then
        titleValue = "|c" .. currentRow.titleColor .. titleValue .. "|r"
      end

      _G[title]:SetText(titleValue)

      local income = currentRow.income
      local outcome = currentRow.outcome

      local incomeText = ""
      local outcomeText = ""

      if income > 0 then
        incomeText = GetMoneyString(income, true)
      end

      if outcome > 0 then
        outcomeText = GetMoneyString(outcome, true)
      end

      if self.db.profile.colorGoldInIncomePanel then
        _G[incoming]:SetTextColor(0, 1, 0, 1)
        _G[outgoing]:SetTextColor(1, 0, 0, 1)
      else
        _G[incoming]:SetTextColor(0.8, 0.8, 0.8, 1)
        _G[outgoing]:SetTextColor(0.8, 0.8, 0.8, 1)
      end

      _G[incoming]:SetText(incomeText)
      _G[outgoing]:SetText(outcomeText)

      _G[outgoing]:SetScript("OnEnter", function(self)
        addHoverTooltip(self, "OUTCOME", currentRow.zones, maxHoverLines, colorIncome)
      end)
      _G[outgoing]:SetScript("OnLeave", function()
        GameTooltip:Hide()
      end)
      _G[incoming]:SetScript("OnEnter", function(self)
        addHoverTooltip(self, "INCOME", currentRow.zones, maxHoverLines, colorIncome)
      end)
      _G[incoming]:SetScript("OnLeave", function()
        GameTooltip:Hide()
      end)
    else
      _G[title]:SetText("")
      _G[incoming]:SetText("")
      _G[outgoing]:SetText("")
    end

    -- Update grid line positioning to handle the scrollbar showing/hiding
    local line = RenderedLines[lineIndex]
    if line then
      local xPadding = -3
      if showScrollbar then
        xPadding = -25
      end

      line:SetEndPoint("RIGHT", IncomeFrame, xPadding, startingRowHeight + 80)
    end
    startingRowHeight = startingRowHeight - 20
    lineIndex = lineIndex + 1
  end
end

--- Handles tab click
--- @param tab Tab
--- @param tabCreationId integer Id assigned when creating the tab frame
function MyAccountant:TabClick(tab, tabCreationId)
  PanelTemplates_SetTab(IncomeFrame, tabCreationId)
  ActiveTab = tab
  ActiveTabIndex = tabCreationId
  MyAccountant:updateFrame()
end

function MyAccountant:HidePanel()
  if private.panelOpen then
    MyAccountant:PrintDebugMessage("Hiding income panel")
    IncomeFrame:Hide()
  end
end

function MyAccountant:ShowPanel()
  if private.panelOpen then
    MyAccountant:PrintDebugMessage("Hiding income panel")
    IncomeFrame:Hide()
  else
    MyAccountant:PrintDebugMessage("Showing income panel")
    private.panelOpen = true
    UserSetSort = self.db.profile.defaultIncomePanelSort
    MyAccountant:SetupTabs()
    MyAccountant:updateFrame()
    IncomeFrame:Show()
  end
end
