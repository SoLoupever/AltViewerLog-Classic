local _, ns = ...

-- ====================================================
-- TRADUCTIONS ANGLAISES (enUS)
-- ====================================================
ns.locales["enUS"] = {
    -- Settings & management
    -- Interface / themes
    UI_TITLE         = "ALTVIEWERLOG",
    UI_AUTHOR        = "By Soloup_ever",
    THEME_NAME_AVL      = "AltViewerLog",
    THEME_NAME_BLIZZARD = "Blizzard",

    SETTINGS_TITLE   = "Settings and Management",
    THEME_TITLE              = "Interface Theme:",
    EXPANSION_FILTER_TITLE   = "Expansion Display",
    EXPANSION_FILTER_TOOLTIP = "Show / hide expansions",
    EXPANSION_SHOW_ALL       = "Show all",
    EXPANSION_HIDE_ALL       = "Hide all",
    EXPANSION_CLOSE          = "Close",
    RELOAD_REQUIRED  = "UI reload required",

    -- Sidebar tabs
    BTN_SETTINGS     = "Settings",
    BTN_PROFESSIONS  = "Professions",
    BTN_GRAPH        = "Graph",
    BTN_DISCORD      = "Discord",
    DISCORD_HINT     = "Select all (Ctrl+A) then copy (Ctrl+C).",

    -- Character list
    NO_DATA          = "No data available",

    -- Bottom bar

    -- Search & Bags

    -- Misc
    TIME_FORMAT      = "%dd %dh %dm",
    CLASS_WARRIOR    = "Warrior",
    CLASS_PALADIN    = "Paladin",
    CLASS_HUNTER     = "Hunter",
    CLASS_ROGUE      = "Rogue",
    CLASS_PRIEST     = "Priest",
    CLASS_DEATHKNIGHT= "Death Knight",
    CLASS_SHAMAN     = "Shaman",
    CLASS_MAGE       = "Mage",
    CLASS_WARLOCK    = "Warlock",
    CLASS_MONK       = "Monk",
    CLASS_DRUID      = "Druid",
    CLASS_DEMONHUNTER= "Demon Hunter",
    CLASS_EVOKER     = "Evoker",

    -- Professions plugin
    SCAN_BTN          = "Scan my professions",
    NO_CHARS          = "No characters found.",
    LEVEL_SHORT       = "Lvl. ",
    -- Settings
    CAT_MODE          = "Display bags by item category (instead of bag by bag)",
    DEBUG_MODE        = "Debug mode — show internal messages in chat",
    -- Bank
    CHAR_SWITCH_TT    = "Switch character",
    -- Bag view by category
    CAT_AUTRE         = "Other",

    -- Blizzard item categories, translated to the addon language (used when
    -- it differs from the client; otherwise the WoW API string wins).
    -- Stable keys per classID / subclass. Not covered → API string fallback.
    ICAT_0  = "Consumable",
    ICAT_1  = "Container",
    ICAT_2  = "Weapon",
    ICAT_3  = "Gem",
    ICAT_4  = "Armor",
    ICAT_5  = "Reagent",
    ICAT_7  = "Trade Goods",
    ICAT_8  = "Item Enhancement",
    ICAT_9  = "Recipe",
    ICAT_12 = "Quest",
    ICAT_13 = "Key",
    ICAT_15 = "Miscellaneous",
    ICAT_16 = "Glyph",
    ICAT_19 = "Profession",
    ICATSUB_4_1 = "Cloth",
    ICATSUB_4_2 = "Leather",
    ICATSUB_4_3 = "Mail",
    ICATSUB_4_4 = "Plate",
    ICATSUB_4_5 = "Cosmetic",
    ICATSUB_4_6 = "Shield",

    -- Category management ("Category order" window) + drag & drop
    CATMGR_TITLE         = "Category management",
    CATMGR_HINT          = "Drag a row or use the arrows to reorder",
    CATMGR_MOVE_UP       = "Move up",
    CATMGR_MOVE_DOWN     = "Move down",
    CATMGR_DELETE        = "Delete category",
    CATMGR_NEW_NAME      = "New category:",
    CATMGR_ADD_BTN       = "Add",
    CATMGR_ERR_EMPTY     = "The name cannot be empty.",
    CATMGR_ERR_EXISTS    = "This category already exists.",
    CATMGR_SELECT_HINT   = "Select a category to manage its items",
    CATMGR_ITEMS_OF      = "Items assigned to %s",
    CATMGR_MORE          = "+%d more",
    CATMGR_ITEM_REMOVE_TT = "Click: remove from category",
    CATMGR_ITEM_ID       = "Item ID:",
    CATMGR_ITEM_ADD      = "Add item",
    CATMGR_ERR_NO_SEL    = "Select a category first.",
    CATMGR_ERR_BAD_ITEM  = "Invalid item ID.",
    CATDND_PLUS_TT       = "Drop an item here to add it to this category",

    -- Search filters
    -- Professions plugin filter window
    PROF_FILTER_TITLE  = "Profession Filter",
    PROF_FILTER_TT     = "Show / hide professions",
    -- Stuff & Gear
    -- Slots

    -- Gear view (status messages)

    -- Characters (status messages)

    -- Misc tooltips
    TT_CATEGORY_ORDER  = "Category order",

    -- Minimap icon
    MINIMAP_SUBTITLE  = "Inventory Log",
    MINIMAP_CLICK     = "Left-click: Open / Close",

    -- /av slash commands
    SLASH_VLDB_MISSING      = "[AVL] ViewerLogClassicDB not found — is ViewerLog active?",
    SLASH_META_HEADER       = "AltViewerLog — /av meta dump:",

    -- Events (ViewerLog missing warnings)
    EVENTS_VL_MISSING_1 = "[AltViewerLog]|r ViewerLog not found — the inventory will not be displayed.",
    EVENTS_VL_MISSING_2 = "[AltViewerLog]|r Make sure ViewerLog is enabled.",

    -- DataProvider status
    STATUS_VL_ACTIVE  = "ViewerLog active",
    STATUS_VL_MISSING = "ViewerLog not found",
    STATUS_VL_OUTDATED = "ViewerLog incompatible (update required)",

    -- Vue Personnages
    SETTINGS_CHARS_TITLE     = "Characters",
    BTN_CHARS                = "Characters",
    SORT_POP                 = "Show most populated realms at the top",
    REALM_CHAR_COUNT         = "%d characters saved",
    CHAR_LEVEL               = "Lvl %d",
    CHAR_ILVL                = "ilvl %d",
    PLAYED_LABEL             = "Time played: %s",
    TIME_AGO_DH              = "%dd %dh ago",
    TIME_AGO_HM              = "%dh %dm ago",
    TIME_AGO_M               = "%dm ago",
    TIME_DH                  = "%dd %dh",
    TIME_HM                  = "%dh %dm",
    TIME_M                   = "%dm",
    REALM_MOVE_UP            = "Move realm up",
    REALM_MOVE_DOWN          = "Move realm down",
    REALM_COLLAPSE           = "Collapse this realm",
    REALM_EXPAND             = "Expand this realm",
    ONLINE                   = "Online",
    RESTED_XP                = "Rested",
    CHAR_SEARCH_PLACEHOLDER  = "Search a character...",
    CHAR_SEARCH_NONE         = "No character matches.",
    CHARS_NO_DATA            = "No character data found.\nMake sure |cff00ff00ViewerLog|r|cffff9900 is active.",
}
