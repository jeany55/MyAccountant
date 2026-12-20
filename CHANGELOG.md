# Changelog

## [v1.17.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.17.3)

### Bugfixes
* On the calendar, MyAccountant's income icon was hidden behind calendar events, so on days with events you couldn't see it or hover over it for the day's income. The icon now sits in the top-right corner of the day, clear of events.
* Clearing the session didn't update the income panel if it was open, or the minimap tooltip, until you made or spent gold. Both now update straight away.
* Clicking **Clear session** in the income panel made the button's text wrap onto two lines and spill out of the button. It now stays on one line.

### Other
* The calendar icons have a thicker black outline and are slightly larger, so they're easier to make out against the calendar's artwork.

## [v1.17.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.17.2)

* Updated **Russian** and **Simplified Chinese** localizations

## [v1.17.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.17.1)

### Bugfixes
* After opening a flight map, gold from untracked sources could be filed under **Taxi Fares**, sometimes showing up as taxi *income*. This lasted until something else tracked happened. Taxi Fares now only records the fare itself: the flight map stays tracked for a few seconds after it closes so the fare is still caught, and gold gained is never counted as a taxi fare.

### Other
* Existing data is not reclassified. Gold already filed under **Taxi Fares** stays there.

## [v1.17.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.17.0)

### New Features
* **LibDataBroker launcher without the minimap icon**: The main MyAccountant launcher is now always available to LibDataBroker displays (Titan Panel, ChocolateBar, Bazooka, etc.), even when the minimap icon is turned off. Previously hiding the minimap icon also removed the launcher from your display bar.

### Bugfixes
* The income panel could be covered by bags and other windows. It now sits above regular windows and comes to the front when clicked.
* The income panel title floated at the top of the screen instead of sitting in the panel's title bar _(Forever only)_.

### Other
* If you had the minimap icon turned off, the MyAccountant launcher may now appear in your LibDataBroker display. Hide it there if you don't want it.

## [v1.16.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.16.0)

### New Features
* In the character options there is now an option to see your total account's balance
* Added **Mexican Spanish** localization

### Bugfixes
* Fixed TBC being undetected

## [v1.15.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.15.1)

* Updated **Russian** localization

## [v1.15.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.15.0)

### New Features
* Added support for WoW Forever
* Added user profiles - see the new addition in addon options

## [v1.14.5](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.5)

* Updated Ace3 libraries to latest

## [v1.14.4](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.4)

* Updated version compatibility for Midnight 12.1

## [v1.14.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.3)

* Updated **Russian** localization

## [v1.14.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.2)

* Added **German** localization (thanks LaDzi!)

## [v1.14.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.1)

* Updated **Russian** localization

## [v1.14.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.14.0)

### New Features
* **Warband bank transfers are no longer counted as profit or loss** _(Retail only)_: Moving gold to or from the Warband bank is now tracked under its own **Warband Bank** source. Because the gold is still on your account — just in shared storage — these transfers are listed on the income panel but left out of your incoming, outgoing and profit totals by default. Depositing gold no longer drags down your weekly or monthly profit, and withdrawing it no longer shows up as income or inflates gold per hour.
* **Can be turned off**: If you would rather have transfers count towards your totals, untick *Treat Warband bank transfers as neutral* in the **General** options tab.
* Sources excluded from your totals are marked with a yellow asterisk on the income panel and in the Sources options list, with a note explaining what it means.

### Bugfixes
* Gold spent at the bank on bank tabs or bag slots could be filed under whatever you did last — often **Loot** or **Taxi Fares** — because opening the bank never cleared the previously active source. It is now correctly recorded as an expense. Bank purchases are told apart from transfers, so buying a tab still counts as a real loss.
* The Warband balance was stored per realm even though the Warband bank is account-wide, so the realm balance tooltip could show a stale or empty figure after switching realms. It is now stored account-wide, and any previously stored value is carried over.

### Other
* The **Warband Bank** source is added to your tracked sources automatically on first login. If you untick it, it stays unticked.
* Existing data is not reclassified. Transfers recorded before this update remain under whichever source they were originally filed as, so your historical totals do not shift.

## [v1.13.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.13.2)

* Updated **Russian** localization

## [v1.13.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.13.1)

* Updated version compatibility for Burning Crusade Classic

## [v1.13.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.13.0)

### New Features
* **Views**: Tabs have been reworked into **views** — data sets like your current session, realm balance, or any date range you define. Each view can be surfaced independently as a tab on the income panel, an entry in the minimap tooltip, an entry on the information frame, or as LibDataBroker data. Manage everything from the new **Views** options page.
* **Multi-select minimap tooltip**: The minimap tooltip can now show summary data from as many of your views as you like — pick exactly what appears on hover in the minimap tooltip settings.
* **Per-value LibDataBroker config**: For each view you can now pick exactly which values are exposed to LDB using individual checkboxes, rather than a single per-tab toggle.

### Other
* Tab reordering and line-break configuration have moved to the Tabs subsection in Income Panel options.
* Gold per hour has been moved above the minimap tooltip selections.

## [v1.12.5](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.5)

* Updated version compatibility for Retail

## [v1.12.4](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.4)

* Updated version compatibility for Mists of Pandaria
* Fixed Addon settings not opening via `/mya options` or the minimap tooltip options

## [v1.12.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.3)

* Updated version compatibility for retail (12.0.5)

## [v1.12.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.2)

* Fix week label showing extra day, this is only cosmetic. (Will require tab reset in addon options)

## [v1.12.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.1)

* Fixes custom starting day of the week calculation

## [v1.12.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.12.0)

### New Features
* **Character tracking**: New Characters options tab lets you configure which characters to track. Choose from presets (all characters, current realm, current faction, Alliance, Horde) or build a custom selection of specific characters.
* **Character deletion**: You can now delete characters from the database entirely via the Characters options tab.
* **Realm balance filtering**: New option to control which characters are included in realm balance — all characters on realm, only tracked characters, or current faction only.

### Other
* Data migration from legacy storage format is performed automatically on first login. You will need to log in on each faction on each realm to migrate all your data.

## [v1.11.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.11.2)

* Updated Ace3 libraries to latest

## [v1.11.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.11.1)

* All info will automatically refresh on startup so it doesn't say 'Loading' until you get income/outcome
* Code improvements

## [v1.11.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.11.0)

### New Features
* Added ability to configure when session storage resets

### Bugfixes
* Improved repair cost not being calculated properly

## [v1.10.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.10.1)

### Bugfixes
* Corrected start of week tooltip

## [v1.10.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.10.0)

### New Features
* You can now configure your preferred starting day of the week via the General settings tab

### Bugfixes
* Resolved an issue where addon options weren't launching correctly

## [v1.9.6](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.6)

* Updated version compatibility for the latest retail game version

## [v1.9.5](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.5)

* Updated **Russian** localization

## [v1.9.4](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.4)

* Updated version compatibility for Midnight

## [v1.9.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.3)

* Updated version compatibility for The Burning Crusade Classic anniversary update

## [v1.9.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.2)

* Updates toc version for Mists

## [v1.9.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.1)

### Bugfixes
* Added calendar check to make sure it's initialized first
  
### Other
* Updated **Russian** localization
* Updated **Simplified Chinese** localization
  
## [v1.9.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.9.0)

### New Features
* **Calendar integration**: MyAccountant now adds icons to days with data on the WoW calendar (not available in Classic WoW). You can hover over days to see income/outcome information, and interact with the calendar to create custom reports.
* **Report functionality**: Create custom reports by selecting specific days. Right-click on calendar days to add them to a report, or use `/mya report` commands to build reports programmatically. Shift + right click on the calendar to view your report or use `/mya report show`.
* **New chat commands**: Added `/mya report` commands for managing custom reports:
  * `/mya report start` - Start a new report (removes any existing)
  * `/mya report add <date>` - Add a day to the report (date format: YYYY-MM-DD)
  * `/mya report info` - Show current days in the report
  * `/mya report show` - Finalize and show the current report in the income panel

### Bugfixes
* Fixed horizontal line positioning in income frame when scrollbar is shown
* Fixed tab not remembering properly when reopening income frame

## [v1.8.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.8.1)

* Updates **Simplified Chinese** localization

## [v1.8.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.8.0)

### New Features
* Addon options have been split out into multiple pages,
* A new tab configuration page allows you to toggle visiblity, move them left/right, and even add your own.
* LDB data, minimap summary, and info screen data is now configured per tab, allowing fine tuning of what data you want to make available. Minimap, info screen options, and LDB have been reset to defaults as a result.
* You can now configure income frame width. Set default to slightly higher than it was to fix the tab overflow on Retail.
* **(Retail only)**: Realm balance will now show your warband. Configurable in options.

### Other
* Updated toc version for Retail 

## [v1.7.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.7.2)

* Fixes errors when logging in on new characters the addon is unaware of

## [v1.7.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.7.1)

* Updates **Simplified Chinese** localization

## [v1.7.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.7.0)

### New Features
* You can now view `Realm Balance` as a new tab on the bottom of the income frame. You can disable this in options.
* Adds new information frame. This is a small little frame you can configure in Addon options to show data like session or weekly income.

## [v1.6.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.6.3)

* Fix simplified chinese not being available

## [v1.6.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.6.2)

* Adds **Simplified Chinese** localization (thanks cclolz!)

## [v1.6.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.6.1)

### Bugfix
* Fixes realm totals not updating properly

## [v1.6.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.6.0)

### New Features
* Data is now sent to `LibDataBroker` for realm balance, session, daily, and weekly info. This lets you see data in any addon supporting LDB (eg. Titan Panel or Bazooka)
* A new option has been added to the minimap tooltip to show realm balance instead of character balance

## [v1.5.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.5.0)

### New Feature
#### Realm balance
If you have logged into more than one character, a new faction icon will appear to the left of your gold total on the income frame. Hovering over it will show your total gold across your realm. You can disable this in the addon options.
  * If you are upgrading from a previous version, you will need to log into each character once to get a total

## [v1.4.5](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.5)

* Update to latest MOP and classic versions

## [v1.4.4](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.4)

* Updates Russian translation

## [v1.4.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.3)

* Upgraded retail

## [v1.4.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.2)

* Update version for MOP 5.5.1

## [v1.4.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.1)

* Updated retail version for `11.2.0`

## [v1.4.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.4.0)

### New Feature
* A new button has been added to the income panel that allows you to swap to a `Zone view` - this lets you see the same data visualized by zone
  * You can hide this button and set default view in options

### Bugfix
* Guild tracking has been a bit wonky so a few events have been removed for now

## [v1.3.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.3.1)

* **Bugfix**: Viewing `All Characters` was causing zone income to increase
  * If you are affected by this you'll need to reset your data - a new `Clear zone data for all characters` button is available in Options.

## [v1.3.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.3.0)

**New Feature**
* Zone income is now tracked! If you hover over a source income or outcome in the panel you can see a breakdown by zone
  * This is not retroactive and is only shown for new data, old income/outcome will not have a zone breakdown
  * Configurable in options - you can turn off the tooltip or configure the number of zones shown

## [v1.2.4](https://github.com/jeany55/MyAccountant/releases/tag/v1.2.4)

* Fixes `Hide Inactive Sources` option not working properly
* Fixes the scrollbar showing when it shouldn't
* Fixes the table overflowing the boundaries of the window slightly

## [v1.2.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.2.3)

* Fix `other` category causing error

## [v1.2.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.2.2)

* Refactor, code cleanup

## [v1.2.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.2.1)

* **Bugfix:** Income panel will now update if open when money changes
* Can now use `/mya o` as shorthand to open panel
* Updated Russian translation

## [v1.2.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.2.0)

### New Features
* Added current money and buttons on bottom of income frame - configurable in options
* Added character dropdown and date display to top right of income panel. This allows you to view other characters on your realm
  * This shows on any tab that isn't 'Session'
* Added date indicator when viewing week, month, etc to income panel

### Bugfixes
* Fixed locale not applying to tabs at bottom
* Fixed Vanilla text on the tabs jumping when selected

## [v1.1.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.1.3)

* Fixes error when attempting to reset player character data

## [v1.1.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.1.2)

* Fix tab error on Retail
* Add icon to Addon on Retail

## [v1.1.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.1.1)

_No release notes provided_

## [v1.1.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.1.0)

_No release notes provided_

## [v1.0.3](https://github.com/jeany55/MyAccountant/releases/tag/v1.0.3)

_No release notes provided_

## [v1.0.2](https://github.com/jeany55/MyAccountant/releases/tag/v1.0.2)

_No release notes provided_

## [v1.0.1](https://github.com/jeany55/MyAccountant/releases/tag/v1.0.1)

_No release notes provided_

## [v1.0.0](https://github.com/jeany55/MyAccountant/releases/tag/v1.0.0)

_No release notes provided_
